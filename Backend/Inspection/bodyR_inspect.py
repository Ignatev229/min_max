import cv2
import numpy as np
import config

def BodyRInspect(ImageOVL, LocationRegion, LocationRect, Height,
                Dimension, MinTolerance, MaxTolerance, DimensionName, Index, Color, ZOOM_RATIO, RESOLUTION):
    Height = int(Height / RESOLUTION / ZOOM_RATIO)  # distance from top finish line to bodyR

    # out:
    IsDefect = False
    DimensionOut = 0
    DiffDimensionOut = 0

    BLEFT, BTOP, BRIGHT, BBOTTOM = LocationRect
    leftROI = BRIGHT - Height
    rightROI = leftROI + 1

    # ROI valid flag (main fix)
    roiValid = (leftROI >= 0)

    # If ROI invalid -> mark defect, skip measurement & safe drawing
    if not roiValid:
        IsDefect = True
        return IsDefect, ImageOVL, DimensionOut, DiffDimensionOut, roiValid

    # Safe crop
    locationRegionCrop = LocationRegion[BTOP:BBOTTOM, leftROI:rightROI]

    # In rare cases crop can be empty (bad rect / bounds) -> treat as defect
    if locationRegionCrop is None or locationRegionCrop.size == 0:
        IsDefect = True
        roiValid = False
        return IsDefect, ImageOVL, DimensionOut, DiffDimensionOut, roiValid

    x, y, w, h = cv2.boundingRect(locationRegionCrop)

    DimensionOut = h
    DimensionOut = round(DimensionOut * RESOLUTION * ZOOM_RATIO, config.FLOAT_NUMBER)
    DiffDimensionOut = round(DimensionOut - Dimension, config.FLOAT_NUMBER)

    # Tolerance check only when ROI valid
    if DiffDimensionOut < MinTolerance * (-1) or DiffDimensionOut > MaxTolerance:
        IsDefect = True

    # Green if pass
    if not IsDefect:
        Color = (0, 255, 0)

    # Draw overlay arrows & text
    y1 = (BTOP + y) * ZOOM_RATIO
    y2 = (BTOP + y + h) * ZOOM_RATIO
    x_draw = (leftROI) * ZOOM_RATIO

    cv2.arrowedLine(ImageOVL, [x_draw, y1], [x_draw, y2], Color, config.OVLSIZE, tipLength=0.05)
    cv2.arrowedLine(ImageOVL, [x_draw, y2], [x_draw, y1], Color, config.OVLSIZE, tipLength=0.05)

    y_text = int((y1 + y2) / 2)
    text = f'Dimension {DimensionName}: {round(DimensionOut, config.FLOAT_NUMBER)}'
    textSize = cv2.getTextSize(text, config.FONT_FAMILY, config.FONT_SIZE, config.OVLSIZE)[0]

    ImageOVL = cv2.rotate(ImageOVL, cv2.ROTATE_90_COUNTERCLOCKWISE)
    cv2.putText(
        ImageOVL,
        text,
        (int(y_text - textSize[0] / 2), ImageOVL.shape[0] - (x_draw + 50)),
        config.FONT_FAMILY,
        config.FONT_SIZE,
        Color,
        config.OVLSIZE
    )
    ImageOVL = cv2.rotate(ImageOVL, cv2.ROTATE_90_CLOCKWISE)

    return IsDefect, ImageOVL, DimensionOut, DiffDimensionOut, roiValid
