import QtQuick 2.15
import QtQuick.Controls 2.0
import Qt.labs.qmlmodels 1.0
import QtQuick.Controls 1.4 as QtC1
import QtQuick.Controls.Styles 1.1
import QtQuick.Dialogs 1.3 as QDialog
import ConfigView 1.0

import "../../View"
import "../../Component"

Item {
    id: report_view
    width: parent.width
    height: parent.height

    property QtObject _viewModel: QtObject{}
    property string _fontFamily: ConfigView.fontFamily
    property color _textColor: ConfigView.mainWhiteColor
    property bool _lockReportCbbSignal: false

    property color _headerColor: ConfigView.addLightBlueColor 
    property color _borderColor: ConfigView.mainBlueColor
    property int _borderSize: 1
    property int _fontSize: 12
    property int _numberColumn: 11
    property int _numberRow: 9
    property int _selectedRow: 1
    property int _bodyRNumber: 1
    property int _nonRoundShapeNumber: 1
    property int _nonRoundShape: 0

    QtObject{
        id: tableObjectID
        property int widthCell: (tableview.width)/(report_view._numberColumn) + report_view._borderSize
        property int heightCell: (tableview.height)/(report_view._numberRow)
    }

    function clearData()
    {
        sectionedModel.clear();
    }

    function addData(data)
    {
        sectionedModel.append({
            "job": data.job.value,
            "moldNumber": data.moldNumber.value,
            "codeNumber": data.codeNumber.value + ((data.codeNumber.value === "" || data.codeNumber.isPass) ? "" : "$"),
            "height": data.height.value + (data.height.isPass ? "" : "$"),
            "weight": data.weight.value + (data.weight.isPass ? "" : "$"),
            "tilt": data.tilt.value + (data.tilt.isPass ? "" : "$"),
            "lean": data.lean.value + (data.lean.isPass ? "" : "$"),
            "f": data.dimensionF.value + (data.dimensionF.isPass ? "" : "$"),
            "a": data.dimensionA.value + (data.dimensionA.isPass ? "" : "$"),
            "t": data.dimensionT.value + (data.dimensionT.isPass ? "" : "$"),
            "e": data.dimensionE.value + (data.dimensionE.isPass ? "" : "$"),
            "b": data.dimensionB.value + (data.dimensionB.isPass ? "" : "$"),
            "d": data.dimensionD.value + (data.dimensionD.isPass ? "" : "$"),
            "s": data.dimensionS.value + (data.dimensionS.isPass ? "" : "$"),
            "h": data.dimensionH.value + (data.dimensionH.isPass ? "" : "$"),
            "lugT": data.dimensionLugT.value + ((data.dimensionLugT.value === "" || data.dimensionLugT.isPass) ? "" : "$"),
            "lugT1": data.dimensionLugT1.value + ((data.dimensionLugT1.value === "" || data.dimensionLugT1.isPass) ? "" : "$"),
            "dAngle": data.dAngle.value + ((data.dAngle.value === "" || data.dAngle.isPass) ? "" : "$"),
            "pushup": data.pushup.value + (data.pushup.isPass ? "" : "$"),

            "flange": data.flange.value + ((data.flange.value === "" || data.flange.isPass) ? "" : "$"),
            "knockout": data.knockout.value + ((data.knockout.value === "" || data.knockout.isPass) ? "" : "$"),

            /*"bodyR": data.bodyR.length > 0 ? data.bodyR[0].value + (data.bodyR[0].isPass ? "" : "$") : "",
            "body2R": data.bodyR.length > 1 ? data.bodyR[1].value + (data.bodyR[1].isPass ? "" : "$") : "",
            "body3R": data.bodyR.length > 2 ? data.bodyR[2].value + (data.bodyR[2].isPass ? "" : "$") : "",
            "body4R": data.bodyR.length > 3 ? data.bodyR[3].value + (data.bodyR[3].isPass ? "" : "$") : "",
            "body5R": data.bodyR.length > 4 ? data.bodyR[4].value + (data.bodyR[4].isPass ? "" : "$") : "",
            "body6R": data.bodyR.length > 5 ? data.bodyR[5].value + (data.bodyR[5].isPass ? "" : "$") : "",
            "body7R": data.bodyR.length > 6 ? data.bodyR[6].value + (data.bodyR[6].isPass ? "" : "$") : "",
            "body8R": data.bodyR.length > 7 ? data.bodyR[7].value + (data.bodyR[7].isPass ? "" : "$") : "",
            "body9R": data.bodyR.length > 8 ? data.bodyR[8].value + (data.bodyR[8].isPass ? "" : "$") : "",
            "body10R": data.bodyR.length > 9 ? data.bodyR[9].value + (data.bodyR[9].isPass ? "" : "$") : "",
            "body11R": data.bodyR.length > 10 ? data.bodyR[10].value + (data.bodyR[10].isPass ? "" : "$") : "",
            "body12R": data.bodyR.length > 11 ? data.bodyR[11].value + (data.bodyR[11].isPass ? "" : "$") : "",
            "body13R": data.bodyR.length > 12 ? data.bodyR[12].value + (data.bodyR[12].isPass ? "" : "$") : "",
            "body14R": data.bodyR.length > 13 ? data.bodyR[13].value + (data.bodyR[13].isPass ? "" : "$") : "",
            "body15R": data.bodyR.length > 14 ? data.bodyR[14].value + (data.bodyR[14].isPass ? "" : "$") : "",
            "body16R": data.bodyR.length > 15 ? data.bodyR[15].value + (data.bodyR[15].isPass ? "" : "$") : "",
            "body17R": data.bodyR.length > 16 ? data.bodyR[16].value + (data.bodyR[16].isPass ? "" : "$") : "",
            "body18R": data.bodyR.length > 17 ? data.bodyR[17].value + (data.bodyR[17].isPass ? "" : "$") : "",
            "body19R": data.bodyR.length > 18 ? data.bodyR[18].value + (data.bodyR[18].isPass ? "" : "$") : "",
            "body20R": data.bodyR.length > 19 ? data.bodyR[19].value + (data.bodyR[19].isPass ? "" : "$") : "",
            "body21R": data.bodyR.length > 20 ? data.bodyR[20].value + (data.bodyR[20].isPass ? "" : "$") : "",
            "body22R": data.bodyR.length > 21 ? data.bodyR[21].value + (data.bodyR[21].isPass ? "" : "$") : "",
            "body23R": data.bodyR.length > 22 ? data.bodyR[22].value + (data.bodyR[22].isPass ? "" : "$") : "",*/

            // BODYR: MIN/MAX/OVL
            "bodyRMin": data.bodyRMin.length > 0 ? (data.bodyRMin[0].value + (data.bodyRMin[0].isPass ? "" : "$")) : "",
            "bodyRMax": data.bodyRMax.length > 0 ? (data.bodyRMax[0].value + (data.bodyRMax[0].isPass ? "" : "$")) : "",
            "bodyROvl": data.bodyROvl.length > 0 ? (data.bodyROvl[0].value + (data.bodyROvl[0].isPass ? "" : "$")) : "",

            "body2RMin": data.bodyRMin.length > 1 ? (data.bodyRMin[1].value + (data.bodyRMin[1].isPass ? "" : "$")) : "",
            "body2RMax": data.bodyRMax.length > 1 ? (data.bodyRMax[1].value + (data.bodyRMax[1].isPass ? "" : "$")) : "",
            "body2ROvl": data.bodyROvl.length > 1 ? (data.bodyROvl[1].value + (data.bodyROvl[1].isPass ? "" : "$")) : "",

            "body3RMin": data.bodyRMin.length > 2 ? (data.bodyRMin[2].value + (data.bodyRMin[2].isPass ? "" : "$")) : "",
            "body3RMax": data.bodyRMax.length > 2 ? (data.bodyRMax[2].value + (data.bodyRMax[2].isPass ? "" : "$")) : "",
            "body3ROvl": data.bodyROvl.length > 2 ? (data.bodyROvl[2].value + (data.bodyROvl[2].isPass ? "" : "$")) : "",

            "body4RMin": data.bodyRMin.length > 3 ? (data.bodyRMin[3].value + (data.bodyRMin[3].isPass ? "" : "$")) : "",
            "body4RMax": data.bodyRMax.length > 3 ? (data.bodyRMax[3].value + (data.bodyRMax[3].isPass ? "" : "$")) : "",
            "body4ROvl": data.bodyROvl.length > 3 ? (data.bodyROvl[3].value + (data.bodyROvl[3].isPass ? "" : "$")) : "",

            "body5RMin": data.bodyRMin.length > 4 ? (data.bodyRMin[4].value + (data.bodyRMin[4].isPass ? "" : "$")) : "",
            "body5RMax": data.bodyRMax.length > 4 ? (data.bodyRMax[4].value + (data.bodyRMax[4].isPass ? "" : "$")) : "",
            "body5ROvl": data.bodyROvl.length > 4 ? (data.bodyROvl[4].value + (data.bodyROvl[4].isPass ? "" : "$")) : "",

            "body6RMin": data.bodyRMin.length > 5 ? (data.bodyRMin[5].value + (data.bodyRMin[5].isPass ? "" : "$")) : "",
            "body6RMax": data.bodyRMax.length > 5 ? (data.bodyRMax[5].value + (data.bodyRMax[5].isPass ? "" : "$")) : "",
            "body6ROvl": data.bodyROvl.length > 5 ? (data.bodyROvl[5].value + (data.bodyROvl[5].isPass ? "" : "$")) : "",

            "body7RMin": data.bodyRMin.length > 6 ? (data.bodyRMin[6].value + (data.bodyRMin[6].isPass ? "" : "$")) : "",
            "body7RMax": data.bodyRMax.length > 6 ? (data.bodyRMax[6].value + (data.bodyRMax[6].isPass ? "" : "$")) : "",
            "body7ROvl": data.bodyROvl.length > 6 ? (data.bodyROvl[6].value + (data.bodyROvl[6].isPass ? "" : "$")) : "",

            "body8RMin": data.bodyRMin.length > 7 ? (data.bodyRMin[7].value + (data.bodyRMin[7].isPass ? "" : "$")) : "",
            "body8RMax": data.bodyRMax.length > 7 ? (data.bodyRMax[7].value + (data.bodyRMax[7].isPass ? "" : "$")) : "",
            "body8ROvl": data.bodyROvl.length > 7 ? (data.bodyROvl[7].value + (data.bodyROvl[7].isPass ? "" : "$")) : "",

            "body9RMin": data.bodyRMin.length > 8 ? (data.bodyRMin[8].value + (data.bodyRMin[8].isPass ? "" : "$")) : "",
            "body9RMax": data.bodyRMax.length > 8 ? (data.bodyRMax[8].value + (data.bodyRMax[8].isPass ? "" : "$")) : "",
            "body9ROvl": data.bodyROvl.length > 8 ? (data.bodyROvl[8].value + (data.bodyROvl[8].isPass ? "" : "$")) : "",

            "body10RMin": data.bodyRMin.length > 9 ? (data.bodyRMin[9].value + (data.bodyRMin[9].isPass ? "" : "$")) : "",
            "body10RMax": data.bodyRMax.length > 9 ? (data.bodyRMax[9].value + (data.bodyRMax[9].isPass ? "" : "$")) : "",
            "body10ROvl": data.bodyROvl.length > 9 ? (data.bodyROvl[9].value + (data.bodyROvl[9].isPass ? "" : "$")) : "",

            "body11RMin": data.bodyRMin.length > 10 ? (data.bodyRMin[10].value + (data.bodyRMin[10].isPass ? "" : "$")) : "",
            "body11RMax": data.bodyRMax.length > 10 ? (data.bodyRMax[10].value + (data.bodyRMax[10].isPass ? "" : "$")) : "",
            "body11ROvl": data.bodyROvl.length > 10 ? (data.bodyROvl[10].value + (data.bodyROvl[10].isPass ? "" : "$")) : "",

            "body12RMin": data.bodyRMin.length > 11 ? (data.bodyRMin[11].value + (data.bodyRMin[11].isPass ? "" : "$")) : "",
            "body12RMax": data.bodyRMax.length > 11 ? (data.bodyRMax[11].value + (data.bodyRMax[11].isPass ? "" : "$")) : "",
            "body12ROvl": data.bodyROvl.length > 11 ? (data.bodyROvl[11].value + (data.bodyROvl[11].isPass ? "" : "$")) : "",

            "body13RMin": data.bodyRMin.length > 12 ? (data.bodyRMin[12].value + (data.bodyRMin[12].isPass ? "" : "$")) : "",
            "body13RMax": data.bodyRMax.length > 12 ? (data.bodyRMax[12].value + (data.bodyRMax[12].isPass ? "" : "$")) : "",
            "body13ROvl": data.bodyROvl.length > 12 ? (data.bodyROvl[12].value + (data.bodyROvl[12].isPass ? "" : "$")) : "",

            "body14RMin": data.bodyRMin.length > 13 ? (data.bodyRMin[13].value + (data.bodyRMin[13].isPass ? "" : "$")) : "",
            "body14RMax": data.bodyRMax.length > 13 ? (data.bodyRMax[13].value + (data.bodyRMax[13].isPass ? "" : "$")) : "",
            "body14ROvl": data.bodyROvl.length > 13 ? (data.bodyROvl[13].value + (data.bodyROvl[13].isPass ? "" : "$")) : "",

            "body15RMin": data.bodyRMin.length > 14 ? (data.bodyRMin[14].value + (data.bodyRMin[14].isPass ? "" : "$")) : "",
            "body15RMax": data.bodyRMax.length > 14 ? (data.bodyRMax[14].value + (data.bodyRMax[14].isPass ? "" : "$")) : "",
            "body15ROvl": data.bodyROvl.length > 14 ? (data.bodyROvl[14].value + (data.bodyROvl[14].isPass ? "" : "$")) : "",

            "body16RMin": data.bodyRMin.length > 15 ? (data.bodyRMin[15].value + (data.bodyRMin[15].isPass ? "" : "$")) : "",
            "body16RMax": data.bodyRMax.length > 15 ? (data.bodyRMax[15].value + (data.bodyRMax[15].isPass ? "" : "$")) : "",
            "body16ROvl": data.bodyROvl.length > 15 ? (data.bodyROvl[15].value + (data.bodyROvl[15].isPass ? "" : "$")) : "",

            "body17RMin": data.bodyRMin.length > 16 ? (data.bodyRMin[16].value + (data.bodyRMin[16].isPass ? "" : "$")) : "",
            "body17RMax": data.bodyRMax.length > 16 ? (data.bodyRMax[16].value + (data.bodyRMax[16].isPass ? "" : "$")) : "",
            "body17ROvl": data.bodyROvl.length > 16 ? (data.bodyROvl[16].value + (data.bodyROvl[16].isPass ? "" : "$")) : "",

            "body18RMin": data.bodyRMin.length > 17 ? (data.bodyRMin[17].value + (data.bodyRMin[17].isPass ? "" : "$")) : "",
            "body18RMax": data.bodyRMax.length > 17 ? (data.bodyRMax[17].value + (data.bodyRMax[17].isPass ? "" : "$")) : "",
            "body18ROvl": data.bodyROvl.length > 17 ? (data.bodyROvl[17].value + (data.bodyROvl[17].isPass ? "" : "$")) : "",

            "body19RMin": data.bodyRMin.length > 18 ? (data.bodyRMin[18].value + (data.bodyRMin[18].isPass ? "" : "$")) : "",
            "body19RMax": data.bodyRMax.length > 18 ? (data.bodyRMax[18].value + (data.bodyRMax[18].isPass ? "" : "$")) : "",
            "body19ROvl": data.bodyROvl.length > 18 ? (data.bodyROvl[18].value + (data.bodyROvl[18].isPass ? "" : "$")) : "",

            "body20RMin": data.bodyRMin.length > 19 ? (data.bodyRMin[19].value + (data.bodyRMin[19].isPass ? "" : "$")) : "",
            "body20RMax": data.bodyRMax.length > 19 ? (data.bodyRMax[19].value + (data.bodyRMax[19].isPass ? "" : "$")) : "",
            "body20ROvl": data.bodyROvl.length > 19 ? (data.bodyROvl[19].value + (data.bodyROvl[19].isPass ? "" : "$")) : "",

            "body21RMin": data.bodyRMin.length > 20 ? (data.bodyRMin[20].value + (data.bodyRMin[20].isPass ? "" : "$")) : "",
            "body21RMax": data.bodyRMax.length > 20 ? (data.bodyRMax[20].value + (data.bodyRMax[20].isPass ? "" : "$")) : "",
            "body21ROvl": data.bodyROvl.length > 20 ? (data.bodyROvl[20].value + (data.bodyROvl[20].isPass ? "" : "$")) : "",

            "body22RMin": data.bodyRMin.length > 21 ? (data.bodyRMin[21].value + (data.bodyRMin[21].isPass ? "" : "$")) : "",
            "body22RMax": data.bodyRMax.length > 21 ? (data.bodyRMax[21].value + (data.bodyRMax[21].isPass ? "" : "$")) : "",
            "body22ROvl": data.bodyROvl.length > 21 ? (data.bodyROvl[21].value + (data.bodyROvl[21].isPass ? "" : "$")) : "",

           "body23RMin": data.bodyRMin.length > 22 ? (data.bodyRMin[22].value + (data.bodyRMin[22].isPass ? "" : "$")) : "",
           "body23RMax": data.bodyRMax.length > 22 ? (data.bodyRMax[22].value + (data.bodyRMax[22].isPass ? "" : "$")) : "",
           "body23ROvl": data.bodyROvl.length > 22 ? (data.bodyROvl[22].value + (data.bodyROvl[22].isPass ? "" : "$")) : "",


            "recShrt1": data.recShrt.length > 0 ? (data.recShrt[0].value + ((data.recShrt[0].value === "" || data.recShrt[0].isPass) ? "" : "$")) : "",
            "recLong1": data.recLong.length > 0 ? (data.recLong[0].value + ((data.recLong[0].value === "" || data.recLong[0].isPass) ? "" : "$")) : "",
            "recDiag1": data.recDiag.length > 0 ? (data.recDiag[0].value + ((data.recDiag[0].value === "" || data.recDiag[0].isPass) ? "" : "$")) : "",
            "sqrSide1": data.sqrSide.length > 0 ? (data.sqrSide[0].value + ((data.sqrSide[0].value === "" || data.sqrSide[0].isPass) ? "" : "$")) : "",
            "sqrDiag1": data.sqrDiag.length > 0 ? (data.sqrDiag[0].value + ((data.sqrDiag[0].value === "" || data.sqrDiag[0].isPass) ? "" : "$")) : "",
            "ovlShrt1": data.ovlShrt.length > 0 ? (data.ovlShrt[0].value + ((data.ovlShrt[0].value === "" || data.ovlShrt[0].isPass) ? "" : "$")) : "",
            "ovlLong1": data.ovlLong.length > 0 ? (data.ovlLong[0].value + ((data.ovlLong[0].value === "" || data.ovlLong[0].isPass) ? "" : "$")) : "",

            "recShrt2": data.recShrt.length > 1 ? (data.recShrt[1].value + ((data.recShrt[1].value === "" || data.recShrt[1].isPass) ? "" : "$")) : "",
            "recLong2": data.recLong.length > 1 ? (data.recLong[1].value + ((data.recLong[1].value === "" || data.recLong[1].isPass) ? "" : "$")) : "",
            "recDiag2": data.recDiag.length > 1 ? (data.recDiag[1].value + ((data.recDiag[1].value === "" || data.recDiag[1].isPass) ? "" : "$")) : "",
            "sqrSide2": data.sqrSide.length > 1 ? (data.sqrSide[1].value + ((data.sqrSide[1].value === "" || data.sqrSide[1].isPass) ? "" : "$")) : "",
            "sqrDiag2": data.sqrDiag.length > 1 ? (data.sqrDiag[1].value + ((data.sqrDiag[1].value === "" || data.sqrDiag[1].isPass) ? "" : "$")) : "",
            "ovlShrt2": data.ovlShrt.length > 1 ? (data.ovlShrt[1].value + ((data.ovlShrt[1].value === "" || data.ovlShrt[1].isPass) ? "" : "$")) : "",
            "ovlLong2": data.ovlLong.length > 1 ? (data.ovlLong[1].value + ((data.ovlLong[1].value === "" || data.ovlLong[1].isPass) ? "" : "$")) : "",

            "recShrt3": data.recShrt.length > 2 ? (data.recShrt[2].value + ((data.recShrt[2].value === "" || data.recShrt[2].isPass) ? "" : "$")) : "",
            "recLong3": data.recLong.length > 2 ? (data.recLong[2].value + ((data.recLong[2].value === "" || data.recLong[2].isPass) ? "" : "$")) : "",
            "recDiag3": data.recDiag.length > 2 ? (data.recDiag[2].value + ((data.recDiag[2].value === "" || data.recDiag[2].isPass) ? "" : "$")) : "",
            "sqrSide3": data.sqrSide.length > 2 ? (data.sqrSide[2].value + ((data.sqrSide[2].value === "" || data.sqrSide[2].isPass) ? "" : "$")) : "",
            "sqrDiag3": data.sqrDiag.length > 2 ? (data.sqrDiag[2].value + ((data.sqrDiag[2].value === "" || data.sqrDiag[2].isPass) ? "" : "$")) : "",
            "ovlShrt3": data.ovlShrt.length > 2 ? (data.ovlShrt[2].value + ((data.ovlShrt[2].value === "" || data.ovlShrt[2].isPass) ? "" : "$")) : "",
            "ovlLong3": data.ovlLong.length > 2 ? (data.ovlLong[2].value + ((data.ovlLong[2].value === "" || data.ovlLong[2].isPass) ? "" : "$")) : "",

            "recShrt4": data.recShrt.length > 3 ? (data.recShrt[3].value + ((data.recShrt[3].value === "" || data.recShrt[3].isPass) ? "" : "$")) : "",
            "recLong4": data.recLong.length > 3 ? (data.recLong[3].value + ((data.recLong[3].value === "" || data.recLong[3].isPass) ? "" : "$")) : "",
            "recDiag4": data.recDiag.length > 3 ? (data.recDiag[3].value + ((data.recDiag[3].value === "" || data.recDiag[3].isPass) ? "" : "$")) : "",
            "sqrSide4": data.sqrSide.length > 3 ? (data.sqrSide[3].value + ((data.sqrSide[3].value === "" || data.sqrSide[3].isPass) ? "" : "$")) : "",
            "sqrDiag4": data.sqrDiag.length > 3 ? (data.sqrDiag[3].value + ((data.sqrDiag[3].value === "" || data.sqrDiag[3].isPass) ? "" : "$")) : "",
            "ovlShrt4": data.ovlShrt.length > 3 ? (data.ovlShrt[3].value + ((data.ovlShrt[3].value === "" || data.ovlShrt[3].isPass) ? "" : "$")) : "",
            "ovlLong4": data.ovlLong.length > 3 ? (data.ovlLong[3].value + ((data.ovlLong[3].value === "" || data.ovlLong[3].isPass) ? "" : "$")) : "",

            "recShrt5": data.recShrt.length > 4 ? (data.recShrt[4].value + ((data.recShrt[4].value === "" || data.recShrt[4].isPass) ? "" : "$")) : "",
            "recLong5": data.recLong.length > 4 ? (data.recLong[4].value + ((data.recLong[4].value === "" || data.recLong[4].isPass) ? "" : "$")) : "",
            "recDiag5": data.recDiag.length > 4 ? (data.recDiag[4].value + ((data.recDiag[4].value === "" || data.recDiag[4].isPass) ? "" : "$")) : "",
            "sqrSide5": data.sqrSide.length > 4 ? (data.sqrSide[4].value + ((data.sqrSide[4].value === "" || data.sqrSide[4].isPass) ? "" : "$")) : "",
            "sqrDiag5": data.sqrDiag.length > 4 ? (data.sqrDiag[4].value + ((data.sqrDiag[4].value === "" || data.sqrDiag[4].isPass) ? "" : "$")) : "",
            "ovlShrt5": data.ovlShrt.length > 4 ? (data.ovlShrt[4].value + ((data.ovlShrt[4].value === "" || data.ovlShrt[4].isPass) ? "" : "$")) : "",
            "ovlLong5": data.ovlLong.length > 4 ? (data.ovlLong[4].value + ((data.ovlLong[4].value === "" || data.ovlLong[4].isPass) ? "" : "$")) : "",

            "recShrt6": data.recShrt.length > 5 ? (data.recShrt[5].value + ((data.recShrt[5].value === "" || data.recShrt[5].isPass) ? "" : "$")) : "",
            "recLong6": data.recLong.length > 5 ? (data.recLong[5].value + ((data.recLong[5].value === "" || data.recLong[5].isPass) ? "" : "$")) : "",
            "recDiag6": data.recDiag.length > 5 ? (data.recDiag[5].value + ((data.recDiag[5].value === "" || data.recDiag[5].isPass) ? "" : "$")) : "",
            "sqrSide6": data.sqrSide.length > 5 ? (data.sqrSide[5].value + ((data.sqrSide[5].value === "" || data.sqrSide[5].isPass) ? "" : "$")) : "",
            "sqrDiag6": data.sqrDiag.length > 5 ? (data.sqrDiag[5].value + ((data.sqrDiag[5].value === "" || data.sqrDiag[5].isPass) ? "" : "$")) : "",
            "ovlShrt6": data.ovlShrt.length > 5 ? (data.ovlShrt[5].value + ((data.ovlShrt[5].value === "" || data.ovlShrt[5].isPass) ? "" : "$")) : "",
            "ovlLong6": data.ovlLong.length > 5 ? (data.ovlLong[5].value + ((data.ovlLong[5].value === "" || data.ovlLong[5].isPass) ? "" : "$")) : "",

            "recShrt7": data.recShrt.length > 6 ? (data.recShrt[6].value + ((data.recShrt[6].value === "" || data.recShrt[6].isPass) ? "" : "$")) : "",
            "recLong7": data.recLong.length > 6 ? (data.recLong[6].value + ((data.recLong[6].value === "" || data.recLong[6].isPass) ? "" : "$")) : "",
            "recDiag7": data.recDiag.length > 6 ? (data.recDiag[6].value + ((data.recDiag[6].value === "" || data.recDiag[6].isPass) ? "" : "$")) : "",
            "sqrSide7": data.sqrSide.length > 6 ? (data.sqrSide[6].value + ((data.sqrSide[6].value === "" || data.sqrSide[6].isPass) ? "" : "$")) : "",
            "sqrDiag7": data.sqrDiag.length > 6 ? (data.sqrDiag[6].value + ((data.sqrDiag[6].value === "" || data.sqrDiag[6].isPass) ? "" : "$")) : "",
            "ovlShrt7": data.ovlShrt.length > 6 ? (data.ovlShrt[6].value + ((data.ovlShrt[6].value === "" || data.ovlShrt[6].isPass) ? "" : "$")) : "",
            "ovlLong7": data.ovlLong.length > 6 ? (data.ovlLong[6].value + ((data.ovlLong[6].value === "" || data.ovlLong[6].isPass) ? "" : "$")) : "",

            "recShrt8": data.recShrt.length > 7 ? (data.recShrt[7].value + ((data.recShrt[7].value === "" || data.recShrt[7].isPass) ? "" : "$")) : "",
            "recLong8": data.recLong.length > 7 ? (data.recLong[7].value + ((data.recLong[7].value === "" || data.recLong[7].isPass) ? "" : "$")) : "",
            "recDiag8": data.recDiag.length > 7 ? (data.recDiag[7].value + ((data.recDiag[7].value === "" || data.recDiag[7].isPass) ? "" : "$")) : "",
            "sqrSide8": data.sqrSide.length > 7 ? (data.sqrSide[7].value + ((data.sqrSide[7].value === "" || data.sqrSide[7].isPass) ? "" : "$")) : "",
            "sqrDiag8": data.sqrDiag.length > 7 ? (data.sqrDiag[7].value + ((data.sqrDiag[7].value === "" || data.sqrDiag[7].isPass) ? "" : "$")) : "",
            "ovlShrt8": data.ovlShrt.length > 7 ? (data.ovlShrt[7].value + ((data.ovlShrt[7].value === "" || data.ovlShrt[7].isPass) ? "" : "$")) : "",
            "ovlLong8": data.ovlLong.length > 7 ? (data.ovlLong[7].value + ((data.ovlLong[7].value === "" || data.ovlLong[7].isPass) ? "" : "$")) : "",

        });
    }

    ListModel {
        id: sectionedModel
    }

    Column {
        height: parent.height*0.98
        width: parent.width
        spacing: parent.height*0.02
        anchors.verticalCenter: parent.verticalCenter
        Row {
            height: parent.height*0.1
            width: parent.width*0.96
            spacing: parent.width*0.03
            anchors.horizontalCenter: parent.horizontalCenter

            ComboBoxCustom{
                id: report_cbb
                ListModel {
                    id: report_cbb_model
                }
                _model: report_cbb_model
                width: parent.width*0.2
                height: parent.height
                _fontSize: report_view._fontSize
                _fontFamily: report_view._fontFamily
                currentIndex: 0
                anchors.verticalCenter: parent.verticalCenter
                onCurrentTextChanged:{
                    if(report_view._lockReportCbbSignal)
                        return
                    _viewModel.currentReportIndexChanged_Qml_Slot(currentIndex)
                }
            }


            GroupBox{
                id: page_group
                width: parent.width*0.15
                height: parent.height
                background:Rectangle{
                    color: "transparent"
                    width: parent.width
                    height: parent.height
                    radius: 10
                    border.width: 2
                    border.color: "#7F7F7F"
                }

                label:Rectangle{
                    color: ConfigView.addLightBlueColor
                    radius: 10
                    width: title.contentWidth*1.4
                    height: parent.height*0.25
                    anchors.left: parent.left
                    anchors.leftMargin: 10
                    anchors.bottom: parent.top
                    anchors.bottomMargin: - height/2
                    Text {
                        id: title
                        height: parent.height
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 10
                        verticalAlignment: Text.AlignVCenter
                        text: qsTr("Page")
                        color: _textColor
                        font.bold: true
                        font.pointSize: _fontSize
                        font.family: _fontFamily
                    }
                }

                Row {
                    width: parent.width*0.88
                    height: parent.height*0.9
                    spacing: parent.width*0.02
                    anchors.centerIn: parent
                    ButtonMaterial{
                        _width: parent.height
                        _height: parent.height
                        _size: _height*1
                        _iconSourceOn: "chevronLeftBox"
                        _colorBorder: " transparent"
                        _colorIconHigh: "#FFCE44"
                        _colorIconDefault: ConfigView.addLightBlueColor
                        anchors.verticalCenter: parent.verticalCenter
                        onClicked: {
                            var index = parseInt(page_index_text.getText()) - 1
                            if(index < 0)
                                return
                            page_index_text.setText(index)
                        }
                    }

                    InputText{
                        id: page_index_text
                        _width: _height*2
                        _height: parent.height
                        _fontSizeText: _fontSize
                        _text: "1"
                        _leftMagin: 0
                        _reg: RegExpValidator{regExp: /\d+/}
                        _inputMethodHints: Qt.ImhFormattedNumbersOnly
                    }

                    ButtonMaterial{
                        _width: parent.height
                        _height: parent.height
                        _size: _height*1
                        _iconSourceOn: "chevronRightBox"
                        _colorBorder: " transparent"
                        _colorIconHigh: "#FFCE44"
                        _colorIconDefault: ConfigView.addLightBlueColor
                        anchors.verticalCenter: parent.verticalCenter
                        onClicked: {
                            var index = parseInt(page_index_text.getText()) + 1
                            if(index > _viewModel.maxPageNumber)
                                return
                            page_index_text.setText(parseInt(page_index_text.getText()) + 1)
                        }
                    }

                }


            }


            ButtonMaterialTextHorizontal{
                id: export_btn
                height: parent.height*0.9
                _size: height*0.8
                _text: qsTr("Export")
                _iconSourceOn: "databaseExport"
                anchors.verticalCenter: parent.verticalCenter
                _fontFamily: report_view._fontFamily
                _textRatio: 0.4
                _colorIconMouseOver: _colorIconDefault
                onClicked: {
                    _viewModel.export_Qml_Slot(report_cbb.currentIndex,
                                page_index_text.getText());

                                //export_table_dlg.open();
                    //var fileHeader = report_cbb.currentText + " " + "Page " + page_index_text.getText()
                    //console.log(fileHeader)

                    export_table_dlg.open();
            
                }
            }

            ButtonMaterialTextHorizontal{
                id: print_btn
                height: parent.height*0.9
                _size: height*0.8
                _text: qsTr("Print")
                _iconSourceOn: "printer"
                anchors.verticalCenter: parent.verticalCenter
                _fontFamily: report_view._fontFamily
                _textRatio: 0.4
                _colorIconMouseOver: _colorIconDefault
                onClicked: {
                    _viewModel.print_Qml_Slot(report_cbb.currentIndex,
                                page_index_text.getText());


                    print_table_dlg.open();

                }
            }

        }

        Column {
            height: parent.height*0.87
            width: parent.width
            Rectangle {
                height: parent.height*0.1
                width: parent.width*0.96
                anchors.horizontalCenter: parent.horizontalCenter
                color: ConfigView.mainBlueColor
                Text {
                    text: report_cbb.currentText +
                          "        " + qsTr("Machine") + ": " + qsTr("MiniLab") + "        " + qsTr("Job name") + ": " +
                          recipeManagementVM.currentRecipe /*+
                          "        "+ qsTr("Date") + ": " +
                          _viewModel.lastReportTime*/
                    width: parent.width
                    font.pointSize: _fontSize + 2
                    color: ConfigView.textColor
                    font.family: _fontFamily
                    font.bold: true
                    verticalAlignment: Text.AlignVCenter
                    horizontalAlignment: Text.AlignHCenter
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            QtC1.TableView {
                id: tableview
                height: parent.height*0.9
                width: parent.width*0.96
                anchors.horizontalCenter: parent.horizontalCenter
                clip: true
                alternatingRowColors: true
                model: sectionedModel

                backgroundVisible: false

                verticalScrollBarPolicy: Qt.ScrollBarAsNeeded
                horizontalScrollBarPolicy: Qt.AsNeeded
                flickableItem.flickableDirection : Flickable.HorizontalAndVerticalFlick
                flickableItem.boundsBehavior: Flickable.StopAtBounds


            

                style: TableViewStyle{
                    textColor: "white"
                    alternateBackgroundColor: "#222222"
                }

                QtC1.TableViewColumn {
                    role: "job"
                    title: qsTr("Job")
                    width: tableObjectID.widthCell*1.5
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    role: "moldNumber"
                    title: qsTr("Mold Number")
                    width: tableObjectID.widthCell*1.5
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "codeNumber"
                    title: qsTr("Code Number")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "height"
                    title: qsTr("Height")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "weight"
                    title: qsTr("Weight")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn { visible: _bodyRNumber > 0;  role: "bodyRMin";   title: qsTr("BodyR Min");    width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 0;  role: "bodyRMax";   title: qsTr("BodyR Max");    width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 0;  role: "bodyROvl";   title: qsTr("BodyR Ovl");    width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 1;  role: "body2RMin";  title: qsTr("Body2R Min");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 1;  role: "body2RMax";  title: qsTr("Body2R Max");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 1;  role: "body2ROvl";  title: qsTr("Body2R Ovl");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 2;  role: "body3RMin";  title: qsTr("Body3R Min");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 2;  role: "body3RMax";  title: qsTr("Body3R Max");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 2;  role: "body3ROvl";  title: qsTr("Body3R Ovl");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 3;  role: "body4RMin";  title: qsTr("Body4R Min");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 3;  role: "body4RMax";  title: qsTr("Body4R Max");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 3;  role: "body4ROvl";  title: qsTr("Body4R Ovl");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 4;  role: "body5RMin";  title: qsTr("Body5R Min");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 4;  role: "body5RMax";  title: qsTr("Body5R Max");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 4;  role: "body5ROvl";  title: qsTr("Body5R Ovl");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 5;  role: "body6RMin";  title: qsTr("Body6R Min");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 5;  role: "body6RMax";  title: qsTr("Body6R Max");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 5;  role: "body6ROvl";  title: qsTr("Body6R Ovl");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 6;  role: "body7RMin";  title: qsTr("Body7R Min");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 6;  role: "body7RMax";  title: qsTr("Body7R Max");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 6;  role: "body7ROvl";  title: qsTr("Body7R Ovl");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 7;  role: "body8RMin";  title: qsTr("Body8R Min");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 7;  role: "body8RMax";  title: qsTr("Body8R Max");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 7;  role: "body8ROvl";  title: qsTr("Body8R Ovl");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 8;  role: "body9RMin";  title: qsTr("Body9R Min");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 8;  role: "body9RMax";  title: qsTr("Body9R Max");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 8;  role: "body9ROvl";  title: qsTr("Body9R Ovl");   width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 9;  role: "body10RMin"; title: qsTr("Body10R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 9;  role: "body10RMax"; title: qsTr("Body10R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 9;  role: "body10ROvl"; title: qsTr("Body10R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 10; role: "body11RMin"; title: qsTr("Body11R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 10; role: "body11RMax"; title: qsTr("Body11R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 10; role: "body11ROvl"; title: qsTr("Body11R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 11; role: "body12RMin"; title: qsTr("Body12R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 11; role: "body12RMax"; title: qsTr("Body12R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 11; role: "body12ROvl"; title: qsTr("Body12R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 12; role: "body13RMin"; title: qsTr("Body13R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 12; role: "body13RMax"; title: qsTr("Body13R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 12; role: "body13ROvl"; title: qsTr("Body13R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 13; role: "body14RMin"; title: qsTr("Body14R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 13; role: "body14RMax"; title: qsTr("Body14R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 13; role: "body14ROvl"; title: qsTr("Body14R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 14; role: "body15RMin"; title: qsTr("Body15R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 14; role: "body15RMax"; title: qsTr("Body15R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 14; role: "body15ROvl"; title: qsTr("Body15R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 15; role: "body16RMin"; title: qsTr("Body16R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 15; role: "body16RMax"; title: qsTr("Body16R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 15; role: "body16ROvl"; title: qsTr("Body16R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 16; role: "body17RMin"; title: qsTr("Body17R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 16; role: "body17RMax"; title: qsTr("Body17R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 16; role: "body17ROvl"; title: qsTr("Body17R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 17; role: "body18RMin"; title: qsTr("Body18R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 17; role: "body18RMax"; title: qsTr("Body18R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 17; role: "body18ROvl"; title: qsTr("Body18R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 18; role: "body19RMin"; title: qsTr("Body19R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 18; role: "body19RMax"; title: qsTr("Body19R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 18; role: "body19ROvl"; title: qsTr("Body19R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 19; role: "body20RMin"; title: qsTr("Body20R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 19; role: "body20RMax"; title: qsTr("Body20R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 19; role: "body20ROvl"; title: qsTr("Body20R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 20; role: "body21RMin"; title: qsTr("Body21R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 20; role: "body21RMax"; title: qsTr("Body21R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 20; role: "body21ROvl"; title: qsTr("Body21R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 21; role: "body22RMin"; title: qsTr("Body22R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 21; role: "body22RMax"; title: qsTr("Body22R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 21; role: "body22ROvl"; title: qsTr("Body22R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }

                QtC1.TableViewColumn { visible: _bodyRNumber > 22; role: "body23RMin"; title: qsTr("Body23R Min");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 22; role: "body23RMax"; title: qsTr("Body23R Max");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }
                QtC1.TableViewColumn { visible: _bodyRNumber > 22; role: "body23ROvl"; title: qsTr("Body23R Ovl");  width: tableObjectID.widthCell; horizontalAlignment: Text.AlignHCenter }


                QtC1.TableViewColumn {
                    role: "tilt"
                    title: qsTr("Tilt")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "lean"
                    title: qsTr("Lean")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "f"
                    title: qsTr("F")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "a"
                    title: qsTr("A")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "t"
                    title: qsTr("T")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "e"
                    title: qsTr("E")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "b"
                    title: qsTr("B")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "d"
                    title: qsTr("D")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "s"
                    title: qsTr("S")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "h"
                    title: qsTr("H")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "lugT"
                    title: qsTr("LugT")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "lugT1"
                    title: qsTr("LugT1")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "dAngle"
                    title: qsTr("D-Angle")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "pushup"
                    title: qsTr("Pushup")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }

                // 1
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 1 && _nonRoundShape == 0
                    role: "recShrt1"
                    title: qsTr("RecShrt") + "1"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 1 && _nonRoundShape == 0
                    role: "recLong1"
                    title: qsTr("RecLong") + "1"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 1 && _nonRoundShape == 0
                    role: "recDiag1"
                    title: qsTr("RecDiag") + "1"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 1 && _nonRoundShape == 1
                    role: "sqrSide1"
                    title: qsTr("SqrSide") + "1"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 1 && _nonRoundShape == 1
                    role: "sqrDiag1"
                    title: qsTr("SqrDiag") + "1"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 1 && _nonRoundShape == 2
                    role: "ovlShrt1"
                    title: qsTr("OvlShrt") + "1"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 1 && _nonRoundShape == 2
                    role: "ovlLong1"
                    title: qsTr("OvlLong") + "1"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                // 2
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 2 && _nonRoundShape == 0
                    role: "recShrt2"
                    title: qsTr("RecShrt") + "2"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 2 && _nonRoundShape == 0
                    role: "recLong2"
                    title: qsTr("RecLong") + "2"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 2 && _nonRoundShape == 0
                    role: "recDiag2"
                    title: qsTr("RecDiag") + "2"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 2 && _nonRoundShape == 1
                    role: "sqrSide2"
                    title: qsTr("SqrSide") + "2"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 2 && _nonRoundShape == 1
                    role: "sqrDiag2"
                    title: qsTr("SqrDiag") + "2"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 2 && _nonRoundShape == 2
                    role: "ovlShrt2"
                    title: qsTr("OvlShrt") + "2"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 2 && _nonRoundShape == 2
                    role: "ovlLong2"
                    title: qsTr("OvlLong") + "2"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                // 3
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 3 && _nonRoundShape == 0
                    role: "recShrt3"
                    title: qsTr("RecShrt") + "3"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 3 && _nonRoundShape == 0
                    role: "recLong3"
                    title: qsTr("RecLong") + "3"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 3 && _nonRoundShape == 0
                    role: "recDiag3"
                    title: qsTr("RecDiag") + "3"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 3 && _nonRoundShape == 1
                    role: "sqrSide3"
                    title: qsTr("SqrSide") + "3"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 3 && _nonRoundShape == 1
                    role: "sqrDiag3"
                    title: qsTr("SqrDiag") + "3"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 3 && _nonRoundShape == 2
                    role: "ovlShrt3"
                    title: qsTr("OvlShrt") + "3"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 3 && _nonRoundShape == 2
                    role: "ovlLong3"
                    title: qsTr("OvlLong") + "3"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                // 4
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 4 && _nonRoundShape == 0
                    role: "recShrt4"
                    title: qsTr("RecShrt") + "4"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 4 && _nonRoundShape == 0
                    role: "recLong4"
                    title: qsTr("RecLong") + "4"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 4 && _nonRoundShape == 0
                    role: "recDiag4"
                    title: qsTr("RecDiag") + "4"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 4 && _nonRoundShape == 1
                    role: "sqrSide4"
                    title: qsTr("SqrSide") + "4"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 4 && _nonRoundShape == 1
                    role: "sqrDiag4"
                    title: qsTr("SqrDiag") + "4"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 4 && _nonRoundShape == 2
                    role: "ovlShrt4"
                    title: qsTr("OvlShrt") + "4"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 4 && _nonRoundShape == 2
                    role: "ovlLong4"
                    title: qsTr("OvlLong") + "4"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                // 5
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 5 && _nonRoundShape == 0
                    role: "recShrt5"
                    title: qsTr("RecShrt") + "5"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 5 && _nonRoundShape == 0
                    role: "recLong5"
                    title: qsTr("RecLong") + "5"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 5 && _nonRoundShape == 0
                    role: "recDiag5"
                    title: qsTr("RecDiag") + "5"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 5 && _nonRoundShape == 1
                    role: "sqrSide5"
                    title: qsTr("SqrSide") + "5"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 5 && _nonRoundShape == 1
                    role: "sqrDiag5"
                    title: qsTr("SqrDiag") + "5"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 5 && _nonRoundShape == 2
                    role: "ovlShrt5"
                    title: qsTr("OvlShrt") + "5"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 5 && _nonRoundShape == 2
                    role: "ovlLong5"
                    title: qsTr("OvlLong") + "5"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                // 6
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 6 && _nonRoundShape == 0
                    role: "recShrt6"
                    title: qsTr("RecShrt") + "6"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 6 && _nonRoundShape == 0
                    role: "recLong6"
                    title: qsTr("RecLong") + "6"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 6 && _nonRoundShape == 0
                    role: "recDiag6"
                    title: qsTr("RecDiag") + "6"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 6 && _nonRoundShape == 1
                    role: "sqrSide6"
                    title: qsTr("SqrSide") + "6"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 6 && _nonRoundShape == 1
                    role: "sqrDiag6"
                    title: qsTr("SqrDiag") + "6"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 6 && _nonRoundShape == 2
                    role: "ovlShrt6"
                    title: qsTr("OvlShrt") + "6"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 6 && _nonRoundShape == 2
                    role: "ovlLong6"
                    title: qsTr("OvlLong") + "6"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                // 7
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 7 && _nonRoundShape == 0
                    role: "recShrt7"
                    title: qsTr("RecShrt") + "7"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 7 && _nonRoundShape == 0
                    role: "recLong7"
                    title: qsTr("RecLong") + "7"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 7 && _nonRoundShape == 0
                    role: "recDiag7"
                    title: qsTr("RecDiag") + "7"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 7 && _nonRoundShape == 1
                    role: "sqrSide7"
                    title: qsTr("SqrSide") + "7"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 7 && _nonRoundShape == 1
                    role: "sqrDiag7"
                    title: qsTr("SqrDiag") + "7"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 7 && _nonRoundShape == 2
                    role: "ovlShrt7"
                    title: qsTr("OvlShrt") + "7"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 7 && _nonRoundShape == 2
                    role: "ovlLong7"
                    title: qsTr("OvlLong") + "7"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                // 8
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 8 && _nonRoundShape == 0
                    role: "recShrt8"
                    title: qsTr("RecShrt") + "8"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 8 && _nonRoundShape == 0
                    role: "recLong8"
                    title: qsTr("RecLong") + "8"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 8 && _nonRoundShape == 0
                    role: "recDiag8"
                    title: qsTr("RecDiag") + "8"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 8 && _nonRoundShape == 1
                    role: "sqrSide8"
                    title: qsTr("SqrSide") + "8"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 8 && _nonRoundShape == 1
                    role: "sqrDiag8"
                    title: qsTr("SqrDiag") + "8"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }

                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 8 && _nonRoundShape == 2
                    role: "ovlShrt8"
                    title: qsTr("OvlShrt") + "8"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    visible: _nonRoundShapeNumber >= 8 && _nonRoundShape == 2
                    role: "ovlLong8"
                    title: qsTr("OvlLong") + "8"
                    width: tableObjectID.widthCell*2
                    horizontalAlignment: Text.AlignHCenter
                }


                QtC1.TableViewColumn {
                    role: "flange"
                    title: qsTr("Flange")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }
                QtC1.TableViewColumn {
                    role: "knockout"
                    title: qsTr("Knockout")
                    width: tableObjectID.widthCell
                    horizontalAlignment: Text.AlignHCenter
                }

                headerDelegate:Rectangle{
                    color: _headerColor
                    height: tableObjectID.heightCell
                    border.width: _borderSize
                    border.color: _borderColor
                    Text{
                        anchors.centerIn : parent
                        text: styleData.value
                        color: _textColor
                        font.pointSize: _fontSize + 1
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                }
                rowDelegate: Rectangle {
                    height: tableObjectID.heightCell
                }

                itemDelegate: Rectangle {
                    id: item_id
                    height: tableObjectID.heightCell
                    border.width: _borderSize
                    border.color: _borderColor
                    color:{
                        if(styleData.value.indexOf("$") !== -1)
                            return "red"
                        return styleData.row %2 ? ConfigView.mainWhiteColor : ConfigView.mainWhiteColor
                    }

                    Text {
                        id: content_text
                        width: parent.width
                        height: parent.height
                        text: {
                            if(styleData.role === "moldNumber")
                                return styleData.value
                            return styleData.value.replace("$", "")
                        }
                        font.bold: true
                        font.pointSize: _fontSize
                        anchors.centerIn : parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        wrapMode: Text.WrapAnywhere
                        color: ConfigView.mainBlueColor
                    }
                }
            }
        }
    }

    QDialog.FileDialog {
        id: print_table_dlg
        title: "Select Save Report PDF"
        selectExisting: false
        selectMultiple: false
        nameFilters: ["PDF Files (*.pdf)"]
        onAccepted: {
            var raw_text = String(print_table_dlg.fileUrl);
            var path = Qt.platform.os === "windows" ?
                        raw_text.substring(8, raw_text.length) :
                        raw_text.substring(7, raw_text.length)


            var extension = ".pdf"
            if (!path.endsWith(extension)) {
                path += extension; // Add '.csv' if not present
            }

            doPrintFilePDF(path);

            print_table_dlg.close()
        }
    }

    QDialog.FileDialog {
        id: export_table_dlg
        title: qsTr("Select Save Report CSV")
        selectMultiple: false
        selectExisting: false
        nameFilters: ["CSV Files (*.csv)", "All Files (*.*)"]
        onAccepted: {
            var raw_text = String(export_table_dlg.fileUrl);
            var path = Qt.platform.os === "windows" ?
                        raw_text.substring(8, raw_text.length) :
                        raw_text.substring(7, raw_text.length)


            var extension = ".csv"
            if (!path.endsWith(extension)) {
                path += extension; // Add '.csv' if not present
            }

            doExportFileCSV(path);

            export_table_dlg.close()
        }
    }
    property string reportData: ""
    property string reportHeader: ""

    function reportDataCSVBuilder()
    {
        // reset
        reportData = ""

        //build header
        for (var i = 0; i < tableview.columnCount; i++) {
            var column = tableview.getColumn(i);
            if(column.visible)
                reportData +=  column.title + ","
        }
        reportData += "\n"

        for (var i = 0; i < sectionedModel.count; i++) {
            var item = sectionedModel.get(i);

            reportData += Number(item.job.replace("$", "")) + ","
            reportData += Number(item.moldNumber.replace("$", "")) + ","
            reportData += Number(item.codeNumber.replace("$", "")) + ","
            reportData += Number(item.height.replace("$", "")).toFixed(2) + ","
            reportData += Number(item.weight.replace("$", "")).toFixed(2)  + ","

            // -1 mean not visible
            // BODYR: MIN/MAX/OVL
            function v(x) { return Number((x || "0").replace("$","")).toFixed(2) }

            if(_bodyRNumber >= 1)  { reportData += v(item.bodyRMin)  + "," + v(item.bodyRMax)  + "," + v(item.bodyROvl)  + "," }
            if(_bodyRNumber >= 2)  { reportData += v(item.body2RMin) + "," + v(item.body2RMax) + "," + v(item.body2ROvl) + "," }
            if(_bodyRNumber >= 3)  { reportData += v(item.body3RMin) + "," + v(item.body3RMax) + "," + v(item.body3ROvl) + "," }
            if(_bodyRNumber >= 4)  { reportData += v(item.body4RMin) + "," + v(item.body4RMax) + "," + v(item.body4ROvl) + "," }
            if(_bodyRNumber >= 5)  { reportData += v(item.body5RMin) + "," + v(item.body5RMax) + "," + v(item.body5ROvl) + "," }
            if(_bodyRNumber >= 6)  { reportData += v(item.body6RMin) + "," + v(item.body6RMax) + "," + v(item.body6ROvl) + "," }
            if(_bodyRNumber >= 7)  { reportData += v(item.body7RMin) + "," + v(item.body7RMax) + "," + v(item.body7ROvl) + "," }
            if(_bodyRNumber >= 8)  { reportData += v(item.body8RMin) + "," + v(item.body8RMax) + "," + v(item.body8ROvl) + "," }
            if(_bodyRNumber >= 9)  { reportData += v(item.body9RMin) + "," + v(item.body9RMax) + "," + v(item.body9ROvl) + "," }
            if(_bodyRNumber >= 10) { reportData += v(item.body10RMin)+ "," + v(item.body10RMax)+ "," + v(item.body10ROvl)+ "," }
            if(_bodyRNumber >= 11) { reportData += v(item.body11RMin)+ "," + v(item.body11RMax)+ "," + v(item.body11ROvl)+ "," }
            if(_bodyRNumber >= 12) { reportData += v(item.body12RMin)+ "," + v(item.body12RMax)+ "," + v(item.body12ROvl)+ "," }
            if(_bodyRNumber >= 13) { reportData += v(item.body13RMin)+ "," + v(item.body13RMax)+ "," + v(item.body13ROvl)+ "," }
            if(_bodyRNumber >= 14) { reportData += v(item.body14RMin)+ "," + v(item.body14RMax)+ "," + v(item.body14ROvl)+ "," }
            if(_bodyRNumber >= 15) { reportData += v(item.body15RMin)+ "," + v(item.body15RMax)+ "," + v(item.body15ROvl)+ "," }
            if(_bodyRNumber >= 16) { reportData += v(item.body16RMin)+ "," + v(item.body16RMax)+ "," + v(item.body16ROvl)+ "," }
            if(_bodyRNumber >= 17) { reportData += v(item.body17RMin)+ "," + v(item.body17RMax)+ "," + v(item.body17ROvl)+ "," }
            if(_bodyRNumber >= 18) { reportData += v(item.body18RMin)+ "," + v(item.body18RMax)+ "," + v(item.body18ROvl)+ "," }
            if(_bodyRNumber >= 19) { reportData += v(item.body19RMin)+ "," + v(item.body19RMax)+ "," + v(item.body19ROvl)+ "," }
            if(_bodyRNumber >= 20) { reportData += v(item.body20RMin)+ "," + v(item.body20RMax)+ "," + v(item.body20ROvl)+ "," }
            if(_bodyRNumber >= 21) { reportData += v(item.body21RMin)+ "," + v(item.body21RMax)+ "," + v(item.body21ROvl)+ "," }
            if(_bodyRNumber >= 22) { reportData += v(item.body22RMin)+ "," + v(item.body22RMax)+ "," + v(item.body22ROvl)+ "," }
            if(_bodyRNumber >= 23) { reportData += v(item.body23RMin)+ "," + v(item.body23RMax)+ "," + v(item.body23ROvl)+ "," }


            reportData += Number(item.tilt.replace("$", "")).toFixed(2)    + ","
            reportData += Number(item.lean.replace("$", "")).toFixed(2)    + ","
            reportData += Number(item.f.replace("$", "")).toFixed(2)       + ","
            reportData += Number(item.a.replace("$", "")).toFixed(2)       + ","
            reportData += Number(item.t.replace("$", "")).toFixed(2)       + ","
            reportData += Number(item.e.replace("$", "")).toFixed(2)       + ","
            reportData += Number(item.b.replace("$", "")).toFixed(2)       + ","
            reportData += Number(item.d.replace("$", "")).toFixed(2)       + ","
            reportData += Number(item.s.replace("$", "")).toFixed(2)       + ","
            reportData += Number(item.h.replace("$", "")).toFixed(2)       + ","
            reportData += Number(item.lugT.replace("$", "")).toFixed(2)    + ","
            reportData += Number(item.lugT1.replace("$", "")).toFixed(2)   + ","
            reportData += Number(item.dAngle.replace("$", "")).toFixed(2)  + ","
            reportData += Number(item.pushup.replace("$", "")).toFixed(2)  + ","

            if(_nonRoundShapeNumber >= 1)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt1.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recLong1.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recDiag1.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide1.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.sqrDiag1.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt1.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.ovlLong1.replace("$", "")).toFixed(2)   + ","
                }
            }

            if(_nonRoundShapeNumber >= 2)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt2.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recLong2.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recDiag2.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide2.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.sqrDiag2.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt2.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.ovlLong2.replace("$", "")).toFixed(2)   + ","
                }
            }

            if(_nonRoundShapeNumber >= 3)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt3.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recLong3.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recDiag3.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide3.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.sqrDiag3.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt3.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.ovlLong3.replace("$", "")).toFixed(2)   + ","
                }
            }

            if(_nonRoundShapeNumber >= 4)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt4.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recLong4.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recDiag4.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide4.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.sqrDiag4.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt4.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.ovlLong4.replace("$", "")).toFixed(2)   + ","
                }
            }

            if(_nonRoundShapeNumber >= 5)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt5.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recLong5.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recDiag5.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide5.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.sqrDiag5.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt5.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.ovlLong5.replace("$", "")).toFixed(2)   + ","
                }
            }

            if(_nonRoundShapeNumber >= 6)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt6.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recLong6.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recDiag6.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide6.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.sqrDiag6.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt6.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.ovlLong6.replace("$", "")).toFixed(2)   + ","
                }
            }

            if(_nonRoundShapeNumber >= 7)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt7.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recLong7.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recDiag7.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide7.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.sqrDiag7.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt7.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.ovlLong7.replace("$", "")).toFixed(2)   + ","
                }
            }

            if(_nonRoundShapeNumber >= 8)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt8.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recLong8.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.recDiag8.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide8.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.sqrDiag8.replace("$", "")).toFixed(2)   + ","
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt8.replace("$", "")).toFixed(2)   + ","
                    reportData += Number(item.ovlLong8.replace("$", "")).toFixed(2)   + ","
                }
            }

            reportData += "\n"
                
        }
    }

    function reportDataPDFBuilder()
    {
        // reset
        reportData = ""
        reportHeader = ""


        //build header
        for (var i = 0; i < tableview.columnCount; i++) {
            var column = tableview.getColumn(i);
            if(column.visible)
                reportHeader += column.title + "\n"
        }

        
        for (var i = 0; i < sectionedModel.count; i++) {
            var item = sectionedModel.get(i);

            reportData += Number(item.job.replace("$", "")) + "\n"
            reportData += Number(item.moldNumber.replace("$", "")) + "\n"
            reportData += Number(item.codeNumber.replace("$", "")) + "\n"
            reportData += Number(item.height.replace("$", "")).toFixed(2) + "\n"
            reportData += Number(item.weight.replace("$", "")).toFixed(2)  + "\n"

            // -1 mean not visible
            // BODYR: MIN / MAX / OVL
            function v(x) {
                return Number((x || "0").replace("$", "")).toFixed(2)
            }

            if (_bodyRNumber >= 1) {
                reportData += v(item.bodyRMin)  + "\n"
                reportData += v(item.bodyRMax)  + "\n"
                reportData += v(item.bodyROvl)  + "\n"
            }

            if (_bodyRNumber >= 2) {
                reportData += v(item.body2RMin) + "\n"
                reportData += v(item.body2RMax) + "\n"
                reportData += v(item.body2ROvl) + "\n"
            }

            if (_bodyRNumber >= 3) {
                reportData += v(item.body3RMin) + "\n"
                reportData += v(item.body3RMax) + "\n"
                reportData += v(item.body3ROvl) + "\n"
            }

            if (_bodyRNumber >= 4) {
                reportData += v(item.body4RMin) + "\n"
                reportData += v(item.body4RMax) + "\n"
                reportData += v(item.body4ROvl) + "\n"
            }

            if (_bodyRNumber >= 5) {
                reportData += v(item.body5RMin) + "\n"
                reportData += v(item.body5RMax) + "\n"
                reportData += v(item.body5ROvl) + "\n"
            }

            if (_bodyRNumber >= 6) {
                reportData += v(item.body6RMin) + "\n"
                reportData += v(item.body6RMax) + "\n"
                reportData += v(item.body6ROvl) + "\n"
            }

            if (_bodyRNumber >= 7) {
                reportData += v(item.body7RMin) + "\n"
                reportData += v(item.body7RMax) + "\n"
                reportData += v(item.body7ROvl) + "\n"
            }

            if (_bodyRNumber >= 8) {
                reportData += v(item.body8RMin) + "\n"
                reportData += v(item.body8RMax) + "\n"
                reportData += v(item.body8ROvl) + "\n"
            }

            if (_bodyRNumber >= 9) {
                reportData += v(item.body9RMin) + "\n"
                reportData += v(item.body9RMax) + "\n"
                reportData += v(item.body9ROvl) + "\n"
            }

            if (_bodyRNumber >= 10) {
                reportData += v(item.body10RMin) + "\n"
                reportData += v(item.body10RMax) + "\n"
                reportData += v(item.body10ROvl) + "\n"
            }

            if (_bodyRNumber >= 11) {
                reportData += v(item.body11RMin) + "\n"
                reportData += v(item.body11RMax) + "\n"
                reportData += v(item.body11ROvl) + "\n"
            }

            if (_bodyRNumber >= 12) {
                reportData += v(item.body12RMin) + "\n"
                reportData += v(item.body12RMax) + "\n"
                reportData += v(item.body12ROvl) + "\n"
            }

            if (_bodyRNumber >= 13) {
                reportData += v(item.body13RMin) + "\n"
                reportData += v(item.body13RMax) + "\n"
                reportData += v(item.body13ROvl) + "\n"
            }

            if (_bodyRNumber >= 14) {
                reportData += v(item.body14RMin) + "\n"
                reportData += v(item.body14RMax) + "\n"
                reportData += v(item.body14ROvl) + "\n"
            }

            if (_bodyRNumber >= 15) {
                reportData += v(item.body15RMin) + "\n"
                reportData += v(item.body15RMax) + "\n"
                reportData += v(item.body15ROvl) + "\n"
            }

            if (_bodyRNumber >= 16) {
                reportData += v(item.body16RMin) + "\n"
                reportData += v(item.body16RMax) + "\n"
                reportData += v(item.body16ROvl) + "\n"
            }

            if (_bodyRNumber >= 17) {
                reportData += v(item.body17RMin) + "\n"
                reportData += v(item.body17RMax) + "\n"
                reportData += v(item.body17ROvl) + "\n"
            }

            if (_bodyRNumber >= 18) {
                reportData += v(item.body18RMin) + "\n"
                reportData += v(item.body18RMax) + "\n"
                reportData += v(item.body18ROvl) + "\n"
            }

            if (_bodyRNumber >= 19) {
                reportData += v(item.body19RMin) + "\n"
                reportData += v(item.body19RMax) + "\n"
                reportData += v(item.body19ROvl) + "\n"
            }

            if (_bodyRNumber >= 20) {
                reportData += v(item.body20RMin) + "\n"
                reportData += v(item.body20RMax) + "\n"
                reportData += v(item.body20ROvl) + "\n"
            }

            if (_bodyRNumber >= 21) {
                reportData += v(item.body21RMin) + "\n"
                reportData += v(item.body21RMax) + "\n"
                reportData += v(item.body21ROvl) + "\n"
            }

            if (_bodyRNumber >= 22) {
                reportData += v(item.body22RMin) + "\n"
                reportData += v(item.body22RMax) + "\n"
                reportData += v(item.body22ROvl) + "\n"
            }

            if (_bodyRNumber >= 23) {
                reportData += v(item.body23RMin) + "\n"
                reportData += v(item.body23RMax) + "\n"
                reportData += v(item.body23ROvl) + "\n"
            }




            reportData += Number(item.tilt.replace("$", "")).toFixed(2)    + "\n"
            reportData += Number(item.lean.replace("$", "")).toFixed(2)    + "\n"
            reportData += Number(item.f.replace("$", "")).toFixed(2)       + "\n"
            reportData += Number(item.a.replace("$", "")).toFixed(2)       + "\n"
            reportData += Number(item.t.replace("$", "")).toFixed(2)       + "\n"
            reportData += Number(item.e.replace("$", "")).toFixed(2)       + "\n"
            reportData += Number(item.b.replace("$", "")).toFixed(2)       + "\n"
            reportData += Number(item.d.replace("$", "")).toFixed(2)       + "\n"
            reportData += Number(item.s.replace("$", "")).toFixed(2)       + "\n"
            reportData += Number(item.h.replace("$", "")).toFixed(2)       + "\n"
            reportData += Number(item.lugT.replace("$", "")).toFixed(2)       + "\n"
            reportData += Number(item.lugT1.replace("$", "")).toFixed(2)       + "\n"
            reportData += Number(item.dAngle.replace("$", "")).toFixed(2)       + "\n"
            reportData += Number(item.pushup.replace("$", "")).toFixed(2)  + "\n"


            if(_nonRoundShapeNumber >= 1)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt1.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recLong1.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recDiag1.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide1.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.sqrDiag1.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt1.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.ovlLong1.replace("$", "")).toFixed(2)   + "\n"
                }
            }

            if(_nonRoundShapeNumber >= 2)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt2.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recLong2.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recDiag2.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide2.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.sqrDiag2.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt2.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.ovlLong2.replace("$", "")).toFixed(2)   + "\n"
                }
            }

            if(_nonRoundShapeNumber >= 3)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt3.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recLong3.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recDiag3.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide3.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.sqrDiag3.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt3.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.ovlLong3.replace("$", "")).toFixed(2)   + "\n"
                }
            }

            if(_nonRoundShapeNumber >= 4)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt4.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recLong4.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recDiag4.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide4.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.sqrDiag4.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt4.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.ovlLong4.replace("$", "")).toFixed(2)   + "\n"
                }
            }

            if(_nonRoundShapeNumber >= 5)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt5.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recLong5.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recDiag5.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide5.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.sqrDiag5.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt5.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.ovlLong5.replace("$", "")).toFixed(2)   + "\n"
                }
            }

            if(_nonRoundShapeNumber >= 6)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt6.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recLong6.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recDiag6.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide6.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.sqrDiag6.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt6.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.ovlLong6.replace("$", "")).toFixed(2)   + "\n"
                }
            }

            if(_nonRoundShapeNumber >= 7)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt7.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recLong7.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recDiag7.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide7.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.sqrDiag7.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt7.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.ovlLong7.replace("$", "")).toFixed(2)   + "\n"
                }
            }

            if(_nonRoundShapeNumber >= 8)
            {
                if(_nonRoundShape == 0)
                {
                    reportData += Number(item.recShrt8.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recLong8.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.recDiag8.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 1)
                {
                    reportData += Number(item.sqrSide8.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.sqrDiag8.replace("$", "")).toFixed(2)   + "\n"
                }
                else if(_nonRoundShape == 2)
                {
                    reportData += Number(item.ovlShrt8.replace("$", "")).toFixed(2)   + "\n"
                    reportData += Number(item.ovlLong8.replace("$", "")).toFixed(2)   + "\n"
                }
            }

            reportData += "------\n"
        }
    }

    function doExportFileCSV(fullSavePath)
    {
        reportDataCSVBuilder()
        _viewModel.saveReportTableCSV(fullSavePath, reportData)
           
    }

    function doPrintFilePDF(fullSavePath)
    {
         reportDataPDFBuilder()
        _viewModel.saveReportTablePDF(fullSavePath, reportData, reportHeader)
    }

    Connections{
        target: _viewModel
        function onReportNumberChanged_Signal(number) {
            report_view._lockReportCbbSignal = true
            var temp = report_cbb.currentIndex
            report_cbb_model.clear();
            for(var i = 1; i <= number; i++)
            {
                report_cbb_model.append( { text: qsTr("Report") + " " + i } );
            }
            report_cbb.currentIndex = temp;
            report_view._lockReportCbbSignal = false
        }

        function onAddInspectionData_Signal(data) {
            addData(data)
        }

        function onClearInspectionData_Signal(){
            clearData()
        }

        function onUpdateVisionParamNumber_Signal(bodyRNumber, nonRoundShapeNumber, nonRoundShape){
            _bodyRNumber = bodyRNumber
            _nonRoundShapeNumber = nonRoundShapeNumber
            _nonRoundShape = nonRoundShape
        }

        function onUpdateCurrentReport(number) {
            report_view._lockReportCbbSignal = true
            report_cbb.currentIndex = number
            report_view._lockReportCbbSignal = false
        }
    }


}
