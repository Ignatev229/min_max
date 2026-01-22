import threading
import time
import cv2
from queue import Queue

import config
from config import DebugLog
from struct_define import *
from Inspection.lib import *
from Inspection.inspection_core import (
    InspectTop, InspectMid, InspectBot,
    CalibrationTop, CalibrationBot,
    InspectNonRoundShape, InspectTopRotate,
    InspectCorrection, MLCore
)


class InspectThread(threading.Thread):
    def __init__(self, id: int) -> None:
        super(InspectThread, self).__init__()
        self.daemon = True

        self.isRun = threading.Event()
        self.startEvent = threading.Event()
        self.isFinishInspectEvent = threading.Event()
        self.isFinishInspectEvent.clear()

        self.input = Queue()
        self.output = Queue()

        self.id = id

        self.infoManager = {}
        self.infoManager["RECIPE_PATH"] = ""

        self.resultManager = {}

        # shareData используется как "общая область" между вызовами одного потока,
        # сюда можно складывать флаги/состояние (например, загрузка модели).
        self.shareData = {}
        self.shareData["IS_MODEL_LOADED"] = False

        # NonRoundShape accumulation (как было)
        self.nonRoundShapeData = []
        for _ in range(NonRoundShapeInspectParam.instance.maxNumberDimension):
            self.nonRoundShapeData.append(InspectNonRoundShapeData())

        # Top / correction / number reader (как было)
        self.topInspectData = TopInspectData()
        self.correctionInspectData = CorrectinInspectData()
        self.numberReaderData = NumberReaderData()

        # BodyR accumulation (min/max/oval in same style as NonRoundShape)
        self.bodyRData = []
        try:
            n = BodyRInspectParam.instance.numberDimension
        except Exception:
            n = 0
        for _ in range(n):
            self.bodyRData.append(InspectBodyRData())

    def _reset_bodyr_series(self):
        """Сброс накопителей BodyR (старт новой серии)."""
        try:
            for d in self.bodyRData:
                d.Reset()
        except Exception:
            pass

    def run(self):
        self.isRun.set()
        try:
            DebugLog("InspectThread", f"Start thread")
            self.isRun.set()

            ImageTopMask = cv2.imread("TopMask.bmp", 0)

            mlCore = None
            if self.id == 0:
                # load model for bottom cam
                mlCore = MLCore(self.id)
                self.shareData["IS_MODEL_LOADED"] = mlCore.isLoadModelSuccess

            while self.isRun.is_set():
                # wait for run again
                self.startEvent.wait()
                if not self.isRun.is_set():
                    self.startEvent.clear()
                    break

                data = self.input.get()
                command = data[-1]

                ImageBOTTOP = None
                ImageTOPOVL = None  # store flange/knockout ovl (top)
                ImageBOTOVL = None  # store code number ovl (bottom)

                if command == TCP_COMMAND.INSPECT or command == TCP_COMMAND.VALIDATION_INSPECT \
                        or command == TCP_COMMAND.CALIBRATION_INSPECT:

                    if len(data) == 4:
                        # offline
                        ImageBOT, ImageTOP, dataStr, command = data
                    else:
                        # online
                        ImageBOTTOP, ImageBOT, ImageTOP, dataStr, command = data

                        # Top: если уже нашли flange/knockout на одном кадре — отдаём тот кадр
                        if self.topInspectData.image is not None and self.id == 1:
                            ImageTOP = self.topInspectData.image
                            ImageTOPOVL = self.topInspectData.imageOVL

                        # Bottom: если уже нашли code number — отдаём тот кадр
                        if self.numberReaderData.image is not None and self.id == 0:
                            ImageBOT = self.numberReaderData.image
                            ImageBOTOVL = self.numberReaderData.imageOVL

                    ImageMID = None

                elif command == TCP_COMMAND.NON_ROUND_SHAPE_INSPECT or \
                        command == TCP_COMMAND.NON_ROUND_SHAPE_INSPECT_START:
                    ImageBOT, dataStr, command = data

                elif command == TCP_COMMAND.TOP_INSPECT or \
                        command == TCP_COMMAND.TOP_INSPECT_START or \
                        command == TCP_COMMAND.CORRECTION_FIRST_INSPECT or \
                        command == TCP_COMMAND.CORRECTION_INSPECT:
                    ImageTOP, dataStr, command = data

                defectInfo = []
                overlayInfos = []
                defectCodes = []
                moldResult = ""

                # MAIN INSPECT / VALIDATION
                if command == TCP_COMMAND.INSPECT or command == TCP_COMMAND.VALIDATION_INSPECT:
                    if self.id == 1:
                        imageOVL, defectInfo, overlayInfos, defectCodes, moldResult = InspectTop(
                            ImageTOP, ImageMID, ImageBOT, ImageTopMask,
                            self.topInspectData, ImageTOPOVL
                        )
                    elif self.id == 0:
                        imageOVL, defectInfo, overlayInfos, defectCodes, moldResult = InspectBot(
                            ImageTOP, ImageMID, ImageBOT, ImageBOTTOP, dataStr,
                            self.nonRoundShapeData, self.bodyRData, self.numberReaderData,
                            mlCore, ImageBOTOVL
                        )

                # CALIBRATION
                elif command == TCP_COMMAND.CALIBRATION_INSPECT:
                    if self.id == 1:
                        imageOVL, defectInfo, overlayInfos, defectCodes, moldResult = CalibrationTop(
                            ImageTOP, ImageMID, ImageBOT, ImageTopMask
                        )
                    elif self.id == 0:
                        imageOVL, defectInfo, overlayInfos, defectCodes, moldResult = CalibrationBot(
                            ImageTOP, ImageMID, ImageBOT, ImageBOTTOP
                        )

                # NON ROUND SHAPE (SERIES START/CONTINUE)
                elif command == TCP_COMMAND.NON_ROUND_SHAPE_INSPECT or \
                        command == TCP_COMMAND.NON_ROUND_SHAPE_INSPECT_START:

                    if command == TCP_COMMAND.NON_ROUND_SHAPE_INSPECT_START:
                        # старт серии: сбрасываем всё накопленное
                        for i in range(NonRoundShapeInspectParam.instance.maxNumberDimension):
                            self.nonRoundShapeData[i].Reset()
                        self.numberReaderData.Reset()
                        self._reset_bodyr_series()

                    imageOVL, defectInfo, overlayInfos, defectCodes, self.nonRoundShapeData, self.numberReaderData = \
                        InspectNonRoundShape(ImageBOT, self.nonRoundShapeData, self.numberReaderData, mlCore)

                # TOP INSPECT (SERIES START/CONTINUE)
                elif command == TCP_COMMAND.TOP_INSPECT or command == TCP_COMMAND.TOP_INSPECT_START:
                    if command == TCP_COMMAND.TOP_INSPECT_START:
                        self.topInspectData.Reset()
                        self._reset_bodyr_series()

                    imageOVL, defectInfo, overlayInfos, defectCodes, self.topInspectData = \
                        InspectTopRotate(ImageTOP, ImageTopMask, self.topInspectData)

                # CORRECTION INSPECT
                elif command == TCP_COMMAND.CORRECTION_INSPECT or command == TCP_COMMAND.CORRECTION_FIRST_INSPECT:
                    if command == TCP_COMMAND.CORRECTION_FIRST_INSPECT:
                        self.correctionInspectData.Reset()
                        self._reset_bodyr_series()

                    imageOVL, defectInfo, overlayInfos, defectCodes, self.correctionInspectData = \
                        InspectCorrection(ImageTOP, ImageTopMask, dataStr, self.correctionInspectData)

                # STORE RESULT
                self.resultManager["IMAGE_OVL"] = imageOVL
                self.resultManager["DEFECT_INFO"] = defectInfo
                self.resultManager["OVERLAY_INFO"] = overlayInfos
                self.resultManager["DEFECT_CODE"] = defectCodes
                self.resultManager["MOLD_RESULT"] = moldResult

                self.isFinishInspectEvent.set()
                self.startEvent.clear()

        except Exception:
            self.Kill()
            DebugLog("InspectThread", f"Crash thread {self.id}")

        DebugLog("InspectThread", f"End thread {self.id}")

    def Inspect(self, input):
        if not self.isRun.is_set():
            DebugLog("InspectThread", f"Thread already killed")
            return
        self.isFinishInspectEvent.clear()
        self.input.put(input)
        self.startEvent.set()

    def Kill(self):
        self.isRun.clear()
        self.startEvent.set()
