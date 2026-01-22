import config
from config import DebugLog
from struct_define import *
from Communication.tcp_server import TCPServer
from inspect_thread import InspectThread
from Inspection.inspection_core import Teach, ReadRecipe, WarmingUp, UpdateCalibCameraPositionToFile
# from Inspection.vision_param import TeachData
import time
import cv2
import os


def _img_info(img):
    try:
        if img is None:
            return "None"
        if hasattr(img, "shape"):
            return f"ndarray shape={img.shape} dtype={getattr(img, 'dtype', None)}"
        return f"type={type(img)}"
    except Exception as e:
        return f"bad_img({e})"


class ManageThread():
    def __init__(self, tcpServer: TCPServer) -> None:
        super(ManageThread, self).__init__()
        self.inspThread = []
        self.tcpServer = tcpServer

        DebugLog("ManageThread", f"Init: NUMBER_PROCESS={config.NUMBER_PROCESS}")

        for i in range(config.NUMBER_PROCESS):
            p = InspectThread(i)
            p.start()
            self.inspThread.append(p)
            DebugLog("ManageThread", f"Started InspectThread[{i}]")

        DebugLog("ManageThread", "WarmingUp() x2")
        WarmingUp()
        WarmingUp()

    def Inspect(self, input: PackageInfo):
        # Process general
        t1 = time.time()

        # IMPORTANT: never mutate input.images (it can be reused / referenced elsewhere)
        data = list(input.images)
        data.append(input.dataStr)
        data.append(input.command)

        DebugLog(
            "ManageThread",
            f"Inspect() IN: cmd={input.command} images_len={len(input.images)} "
            f"data_len={len(data)} dataStr_len={len(input.dataStr) if input.dataStr is not None else 'None'}"
        )
        for idx, im in enumerate(input.images):
            DebugLog("ManageThread", f"Inspect() IN img[{idx}] {_img_info(im)}")

        for i in range(config.NUMBER_PROCESS):
            DebugLog("ManageThread", f"Dispatch to InspectThread[{i}] data_len={len(data)}")
            self.inspThread[i].Inspect(data)

        # wait for all thread complete and send to client
        for i in range(config.NUMBER_PROCESS):
            self.inspThread[i].isFinishInspectEvent.wait()

        # log per-thread results
        for i in range(config.NUMBER_PROCESS):
            rm = self.inspThread[i].resultManager
            DebugLog(
                "ManageThread",
                f"Thread[{i}] done: "
                f"DEFECT_INFO={len(rm.get('DEFECT_INFO', []))} "
                f"OVERLAY_INFO={len(rm.get('OVERLAY_INFO', []))} "
                f"DEFECT_CODE={len(list(rm.get('DEFECT_CODE', [])))} "
                f"MOLD_RESULT={rm.get('MOLD_RESULT', '')} "
                f"IMAGE_OVL={_img_info(rm.get('IMAGE_OVL', None))}"
            )

        defectInfos = []
        overlayInfos = []
        defectCodes = []
        imageOVLs = []
        moldResults = []

        for i in range(config.NUMBER_PROCESS):
            defectInfos += self.inspThread[i].resultManager["DEFECT_INFO"]
            overlayInfos += self.inspThread[i].resultManager["OVERLAY_INFO"]
            defectCodes += list(self.inspThread[i].resultManager["DEFECT_CODE"])
            imageOVLs.append(self.inspThread[i].resultManager["IMAGE_OVL"])
            moldResults.append(self.inspThread[i].resultManager["MOLD_RESULT"])

        moldResult = max(moldResults) if len(moldResults) > 0 else MOLD_RESULT.PASS.value
        moldResult = MOLD_RESULT.PASS.value  # keep existing behavior

        defectInfos = "$".join(defectInfos)
        # overlayInfos = "$".join(overlayInfos)
        defectCodes = "$".join(defectCodes)

        # dataStr = f"{defectCodes}&{defectInfos}&{overlayInfos}"
        dataStr = f"{defectCodes}&{defectInfos}&{moldResult}"

        inspectOutputInfo = InspectOutputInfo()
        if input.command == TCP_COMMAND.INSPECT:
            inspectOutputInfo.command = TCP_COMMAND.INSPECT_DONE
        elif input.command == TCP_COMMAND.VALIDATION_INSPECT:
            inspectOutputInfo.command = TCP_COMMAND.VALIDATION_INSPECT_DONE
        elif input.command == TCP_COMMAND.CALIBRATION_INSPECT:
            inspectOutputInfo.command = TCP_COMMAND.CALIBRATION_INSPECT_DONE
            # if success 2 camera write to temp file
            # if defectCodes == '':
            #     UpdateCalibCameraPositionToFile()

        inspectOutputInfo.dataStr = dataStr
        inspectOutputInfo.imageOVLs = imageOVLs

        DebugLog(
            "ManageThread",
            f"TCP SEND: out_cmd={inspectOutputInfo.command} "
            f"dataStr_len={len(inspectOutputInfo.dataStr) if inspectOutputInfo.dataStr else 0} "
            f"imageOVLs_count={len(inspectOutputInfo.imageOVLs) if inspectOutputInfo.imageOVLs else 0}"
        )
        if inspectOutputInfo.imageOVLs:
            for idx, im in enumerate(inspectOutputInfo.imageOVLs):
                DebugLog("ManageThread", f"TCP SEND imageOVLs[{idx}] {_img_info(im)}")

        self.tcpServer.Send(inspectOutputInfo)

        DebugLog("ManageThread", f"---Total inspection time: {time.time() - t1}")

    def GlassContainerShapeInspect(self, input: PackageInfo):
        # only inspect bottom image
        t1 = time.time()

        data = list(input.images)
        data.append(input.dataStr)
        data.append(input.command)

        DebugLog(
            "ManageThread",
            f"GlassContainerShapeInspect() IN: cmd={input.command} images_len={len(input.images)} "
            f"data_len={len(data)} dataStr_len={len(input.dataStr) if input.dataStr is not None else 'None'}"
        )
        for idx, im in enumerate(input.images):
            DebugLog("ManageThread", f"GlassContainerShapeInspect() IN img[{idx}] {_img_info(im)}")

        self.inspThread[TRACK_ID.BOTTOM.value].Inspect(data)

        # wait for thread complete and send to client
        self.inspThread[TRACK_ID.BOTTOM.value].isFinishInspectEvent.wait()

        rm = self.inspThread[TRACK_ID.BOTTOM.value].resultManager
        DebugLog(
            "ManageThread",
            f"Bottom thread done: "
            f"DEFECT_INFO={len(rm.get('DEFECT_INFO', []))} "
            f"OVERLAY_INFO={len(rm.get('OVERLAY_INFO', []))} "
            f"DEFECT_CODE={len(list(rm.get('DEFECT_CODE', [])))} "
            f"MOLD_RESULT={rm.get('MOLD_RESULT', '')} "
            f"IMAGE_OVL={_img_info(rm.get('IMAGE_OVL', None))}"
        )

        defectInfos = []
        overlayInfos = []
        defectCodes = []
        imageOVLs = []

        defectInfos += rm["DEFECT_INFO"]
        overlayInfos += rm["OVERLAY_INFO"]
        defectCodes += list(rm["DEFECT_CODE"])
        imageOVLs.append(rm["IMAGE_OVL"])

        defectInfos = "$".join(defectInfos)
        defectCodes = "$".join(defectCodes)

        dataStr = f"{defectCodes}&{defectInfos}"

        inspectOutputInfo = InspectOutputInfo()
        inspectOutputInfo.command = TCP_COMMAND.NON_ROUND_SHAPE_INSPECT_DONE
        inspectOutputInfo.dataStr = dataStr
        inspectOutputInfo.imageOVLs = imageOVLs

        DebugLog(
            "ManageThread",
            f"TCP SEND (NonRoundShape): out_cmd={inspectOutputInfo.command} "
            f"dataStr_len={len(inspectOutputInfo.dataStr) if inspectOutputInfo.dataStr else 0} "
            f"imageOVLs_count={len(inspectOutputInfo.imageOVLs) if inspectOutputInfo.imageOVLs else 0}"
        )
        if inspectOutputInfo.imageOVLs:
            for idx, im in enumerate(inspectOutputInfo.imageOVLs):
                DebugLog("ManageThread", f"TCP SEND imageOVLs[{idx}] {_img_info(im)}")

        self.tcpServer.Send(inspectOutputInfo)

        DebugLog("ManageThread", f"---Glass container shape inspection time: {time.time() - t1}")

    def TopInspect(self, input: PackageInfo):
        # only inspect top image
        t1 = time.time()

        data = list(input.images)  # 1 image expected
        data.append(input.dataStr)
        data.append(input.command)

        DebugLog(
            "ManageThread",
            f"TopInspect() IN: cmd={input.command} images_len={len(input.images)} "
            f"data_len={len(data)} dataStr_len={len(input.dataStr) if input.dataStr is not None else 'None'}"
        )
        for idx, im in enumerate(input.images):
            DebugLog("ManageThread", f"TopInspect() IN img[{idx}] {_img_info(im)}")

        self.inspThread[TRACK_ID.TOP.value].Inspect(data)

        # wait for thread complete and send to client
        self.inspThread[TRACK_ID.TOP.value].isFinishInspectEvent.wait()

        rm = self.inspThread[TRACK_ID.TOP.value].resultManager
        DebugLog(
            "ManageThread",
            f"Top thread done: "
            f"DEFECT_INFO={len(rm.get('DEFECT_INFO', []))} "
            f"OVERLAY_INFO={len(rm.get('OVERLAY_INFO', []))} "
            f"DEFECT_CODE={len(list(rm.get('DEFECT_CODE', [])))} "
            f"MOLD_RESULT={rm.get('MOLD_RESULT', '')} "
            f"IMAGE_OVL={_img_info(rm.get('IMAGE_OVL', None))}"
        )

        defectInfos = []
        overlayInfos = []
        defectCodes = []
        imageOVLs = []

        defectInfos += rm["DEFECT_INFO"]
        overlayInfos += rm["OVERLAY_INFO"]
        defectCodes += list(rm["DEFECT_CODE"])
        imageOVLs.append(rm["IMAGE_OVL"])

        defectInfos = "$".join(defectInfos)
        defectCodes = "$".join(defectCodes)

        dataStr = f"{defectCodes}&{defectInfos}"

        inspectOutputInfo = InspectOutputInfo()
        if input.command == TCP_COMMAND.TOP_INSPECT:
            inspectOutputInfo.command = TCP_COMMAND.TOP_INSPECT_DONE
        else:
            inspectOutputInfo.command = TCP_COMMAND.CORRECTION_INSPECT_DONE

        inspectOutputInfo.dataStr = dataStr
        inspectOutputInfo.imageOVLs = imageOVLs

        DebugLog(
            "ManageThread",
            f"TCP SEND (Top): out_cmd={inspectOutputInfo.command} "
            f"dataStr_len={len(inspectOutputInfo.dataStr) if inspectOutputInfo.dataStr else 0} "
            f"imageOVLs_count={len(inspectOutputInfo.imageOVLs) if inspectOutputInfo.imageOVLs else 0}"
        )
        if inspectOutputInfo.imageOVLs:
            for idx, im in enumerate(inspectOutputInfo.imageOVLs):
                DebugLog("ManageThread", f"TCP SEND imageOVLs[{idx}] {_img_info(im)}")

        self.tcpServer.Send(inspectOutputInfo)

        DebugLog("ManageThread", f"---Top inspection time: {time.time() - t1}")

    def Teach(self, input: PackageInfo):
        DebugLog("ManageThread", f"Teach() IN: imageTOP={_img_info(getattr(input, 'imageTOP', None))}")

        isTeachSuccess, defectInfos, overlayInfos = Teach(input.imageTOP)
        defectInfos = "$".join(defectInfos)
        overlayInfos = "$".join(overlayInfos)
        dataStr = f"{isTeachSuccess}&{defectInfos}&{overlayInfos}"

        inspectOutputInfo = InspectOutputInfo()
        inspectOutputInfo.command = TCP_COMMAND.TEACH_DONE
        inspectOutputInfo.dataStr = dataStr

        DebugLog(
            "ManageThread",
            f"TCP SEND (Teach): out_cmd={inspectOutputInfo.command} dataStr_len={len(inspectOutputInfo.dataStr) if inspectOutputInfo.dataStr else 0}"
        )

        self.tcpServer.Send(inspectOutputInfo)

    def LoadRecipe(self, recipePath):
        DebugLog("ManageThread", f"LoadRecipe() IN: path={recipePath}")

        inspectOutputInfo = InspectOutputInfo()
        inspectOutputInfo.command = TCP_COMMAND.CHANGE_RECIPE_DONE
        if ReadRecipe(recipePath):
            inspectOutputInfo.dataStr = "True"
        else:
            inspectOutputInfo.dataStr = "False"

        DebugLog(
            "ManageThread",
            f"TCP SEND (LoadRecipe): out_cmd={inspectOutputInfo.command} dataStr={inspectOutputInfo.dataStr}"
        )

        self.tcpServer.Send(inspectOutputInfo)

    def Kill(self):
        DebugLog("ManageThread", "Kill(): stopping all InspectThreads")
        for i in range(config.NUMBER_PROCESS):
            try:
                self.inspThread[i].Kill()
                DebugLog("ManageThread", f"Killed InspectThread[{i}]")
            except Exception as e:
                DebugLog("ManageThread", f"Kill() error on InspectThread[{i}]: {e}")
