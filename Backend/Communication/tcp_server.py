import socket
import threading
import numpy as np
from datetime import datetime
from config import DebugLog
from struct_define import *


class TCPServer():
    def __init__(self, IPAddress: str, Port: int, InspectEvent: threading.Event, packageInfo: PackageInfo) -> None:
        self.inspectEvent = InspectEvent
        self.packageInfo = packageInfo
        self.inspectEvent.clear()
        self.isRun = True

        self.socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        self.socket.bind((IPAddress, Port))
        self.socket.listen(1)
        DebugLog("TCPServer", f"Listening on {(IPAddress, Port)}")

        # create thread while for connect
        self.client = None
        self.inCommingConnectThread = threading.Thread(target=self.InCommingConnection)
        self.inCommingConnectThread.daemon = True
        self.inCommingConnectThread.start()

    def InCommingConnection(self):
        self.client, addr = self.socket.accept()
        try:
            DebugLog("TCPServer", f"Connected by {addr}")
            while True:
                contentLength = self.client.recv(4)
                if not contentLength or len(contentLength) < 4:
                    DebugLog("TCPServer", f"Recv header failed/disconnected. contentLength={contentLength}")
                    break

                messageLenght = int.from_bytes(contentLength, "little")
                size = messageLenght - 4

                DebugLog("TCPServer", f"Header: messageLength={messageLenght} payload={size}")

                data = bytearray(contentLength)
                while size > 0:
                    chunk = self.client.recv(min(size, 65536))
                    if not chunk:
                        DebugLog("TCPServer", f"Recv payload failed/disconnected. remaining={size}")
                        break
                    data += chunk
                    size -= len(chunk)

                if size > 0:
                    DebugLog("TCPServer", f"Payload incomplete. remaining={size}. Drop packet.")
                    break

                DebugLog("TCPServer", f"Packet received fully. totalLen={len(data)}")

                if not self.Decode(data):
                    continue

                if self.packageInfo.command == TCP_COMMAND.DISCONNECT:
                    self.isRun = False
                    self.inspectEvent.set()
                    break
                else:
                    self.inspectEvent.set()

        except Exception as e:
            import traceback
            DebugLog("TCPServer", f"Close connect {addr}. Exception: {e}")
            DebugLog("TCPServer", traceback.format_exc())

        self.isRun = False
        self.inspectEvent.set()
        try:
            self.client.close()
        except Exception:
            pass

    def Decode(self, data):
        # buffer length = 4, function index = 4, isStepDebug = 2,
        # numberImage = 4,
        # [width = 4, height = 4, channel = 2, image bytes] * numberImage
        # data str

        try:
            headerLength = 14
            length = int.from_bytes(data[0:4], "little")

            self.packageInfo.command = TCP_COMMAND(int.from_bytes(data[4:8], "little"))
            self.packageInfo.isStepDebug = int.from_bytes(data[8:10], "little")
            self.packageInfo.numberImage = int.from_bytes(data[10:14], "little")

            currentIndex = headerLength
            self.packageInfo.images.clear()

            DebugLog(
                "TCPServer",
                f"Decode: lenField={length} realLen={len(data)} "
                f"cmd={self.packageInfo.command} step={self.packageInfo.isStepDebug} numImg={self.packageInfo.numberImage}"
            )

            # for inspection
            for i in range(self.packageInfo.numberImage):
                width = int.from_bytes(data[currentIndex:currentIndex + 4], "little")
                currentIndex += 4

                height = int.from_bytes(data[currentIndex:currentIndex + 4], "little")
                currentIndex += 4

                channel = int.from_bytes(data[currentIndex:currentIndex + 2], "little")
                currentIndex += 2

                imageLength = width * height * channel

                DebugLog(
                    "TCPServer",
                    f"Slot[{i}] header w={width} h={height} ch={channel} cur={currentIndex} imgLen={imageLength}"
                )

                # FIX: пустые слоты НЕ добавляем в images (но заголовок уже прочитан, bytes = 0)
                if imageLength == 0 or width == 0 or height == 0:
                    DebugLog("TCPServer", f"Slot[{i}] EMPTY -> skip append")
                    # currentIndex += 0
                    continue

                endIndex = currentIndex + imageLength
                if endIndex > len(data):
                    DebugLog(
                        "TCPServer",
                        f"Slot[{i}] ERROR: out of bounds endIndex={endIndex} > dataLen={len(data)}"
                    )
                    return False

                image = np.frombuffer(data[currentIndex:endIndex], np.uint8)

                if channel == 1:
                    img_np = image.reshape(height, width)
                else:
                    img_np = image.reshape(height, width, channel)

                self.packageInfo.images.append(img_np)

                DebugLog("TCPServer", f"Slot[{i}] OK -> appended img shape={img_np.shape} dtype={img_np.dtype}")

                currentIndex = endIndex

            DebugLog(
                "TCPServer",
                f"Before dataStr: cur={currentIndex} lengthField={length} remaining={length - currentIndex}"
            )

            self.packageInfo.dataStr = data[currentIndex:length].decode("utf-8", errors="replace")

            if self.packageInfo.command == TCP_COMMAND.DISCONNECT:
                return True

            DebugLog(
                "TCPServer",
                f"Receive: cmd={self.packageInfo.command} time={datetime.now().time()} "
                f"imagesCount={len(self.packageInfo.images)} dataStrLen={len(self.packageInfo.dataStr)}"
            )

        except Exception as e:
            import traceback
            DebugLog("TCPServer", f"Decode message error: {e}")
            DebugLog("TCPServer", traceback.format_exc())
            return False

        return True

    def Send(self, inspectOutputInfo: InspectOutputInfo):
        if self.client is None or not self.isRun:
            return

        imageByte = bytes()
        for i in range(len(inspectOutputInfo.imageOVLs)):
            imageByte += inspectOutputInfo.imageOVLs[i].shape[1].to_bytes(4, 'little')
            imageByte += inspectOutputInfo.imageOVLs[i].shape[0].to_bytes(4, 'little')

            # channel
            if len(inspectOutputInfo.imageOVLs[i].shape) == 2:
                ch = 1
            else:
                ch = inspectOutputInfo.imageOVLs[i].shape[2]

            imageByte += int(ch).to_bytes(2, 'little')
            imageByte += inspectOutputInfo.imageOVLs[i].tobytes()

        dataStrByte = bytes(inspectOutputInfo.dataStr, 'utf-8')
        functionIndex = int(inspectOutputInfo.command.value).to_bytes(4, 'little')

        data_byte = functionIndex + imageByte + dataStrByte
        length = 4 + len(data_byte)
        data_byte = length.to_bytes(4, 'little') + data_byte
        self.client.sendall(data_byte)

        DebugLog("TCPServer", f"Send to client: {inspectOutputInfo.command} {datetime.now().time()}")
