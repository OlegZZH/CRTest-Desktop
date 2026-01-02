import QtQuick
import QtQuick.Layouts
import QtGraphs

BaseTestBlock {
    id: ramBlock
    imageSource: "../images/ram.svg"
    textLabel: "ram"
    implicitHeight: columnLayout.implicitHeight + 44
    ColumnLayout {
        id: columnLayout
        anchors.fill: parent
        anchors.leftMargin: 20
        anchors.rightMargin: 20
        anchors.topMargin: 25
        anchors.bottomMargin: 20
        spacing: 20
        Flow {
            id: flowLayout
            Layout.fillHeight: true
            Layout.fillWidth: true

            spacing: 15

            ValueLabel {
                id: readLabel
                valueText: (benchModel.ramModel.ramWrite === 0 ? "-" : benchModel.ramModel.ramWrite)
                titleText: "read:"
                units: " GB/s"
                onValueTextChanged: state = ""
            }
            ValueLabel {
                id: writeLabel
                valueText: (benchModel.ramModel.ramRead === 0 ? "-" : benchModel.ramModel.ramRead)
                titleText: "write:"
                units: " GB/s"
                onValueTextChanged: state = ""
            }
            ValueLabel {
                id: copyLabel
                valueText: (benchModel.ramModel.ramCopy === 0 ? "-" : benchModel.ramModel.ramCopy)
                titleText: "copy:"
                units: " GB/s"
                onValueTextChanged: state = ""
            }
            ValueLabel {
                id: latencyLabel
                valueText: (benchModel.ramModel.ramLatency === 0 ? "-" : benchModel.ramModel.ramLatency)
                titleText: "latency:"
                units: " ns"
                onValueTextChanged: state = ""
            }
        }
        CustomButton {
            width: 96
            height: 44
            text: "Start"
            enabled: benchModel.currentTest == null

            onClicked: {
                startRamTest()
            }
        }
    }
    function startRamTest() {

        readLabel.state = "loading"
        writeLabel.state = "loading"
        copyLabel.state = "loading"
        latencyLabel.state = "loading"

        return benchController.startRAMTest()
    }
}
