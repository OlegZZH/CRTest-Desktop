import QtQuick
import QtQuick.Controls.Material
import QtQuick.Layouts

BaseTestBlock {
    id: cpuBlock
    implicitHeight: columnLayout.implicitHeight
    textLabel: "gpu"
    ColumnLayout {
        id: columnLayout
        anchors.fill: parent
        RowLayout {
            id: buttonLayout
            Layout.topMargin: 25
            spacing: 20
            Layout.leftMargin: 20
            Layout.fillWidth: true
            CustomButton {
                id: perfButton
                text: "synthetic test"
                enabled: benchModel.currentTest == null
                onClicked: {
                    startSynteticTest()
                }
            }

            CustomButton {
                id: infinityButton
                enabled: benchModel.currentTest == null

                text: "real test"
                onClicked: {
                    mainStackView.push(gpuTestPage)
                }
            }
        }

        Flow {
            id: flowLayout
            Layout.bottomMargin: 20
            Layout.rightMargin: 20
            Layout.leftMargin: 20
            Layout.fillWidth: true

            spacing: 15
            ValueLabel {
                valueText: (benchModel.gpuModel.gpuPixRateSec === 0 ? "-" : benchModel.gpuModel.gpuPixRateSec)
                id: pixRateLabel
                onValueTextChanged: state = ""
                units: " GPixel/s"
            }
            ValueLabel {
                id: texRateLabel
                valueText: (benchModel.gpuModel.gpuTexRateSec === 0 ? "-" : benchModel.gpuModel.gpuTexRateSec)
                titleText: "texture rate:"
                onValueTextChanged: state = ""
                units: " GTexel/s"
            }

            ValueLabel {
                id: fp32Label
                valueText: (benchModel.gpuModel.gpuFP32Sec === 0 ? "-" : benchModel.gpuModel.gpuFP32Sec)
                titleText: "FP32:"
                onValueTextChanged: state = ""
                units: " TFLOPS"
            }
        }
    }
    function startSynteticTest() {
        pixRateLabel.state = "loading"
        texRateLabel.state = "loading"
        fp32Label.state = "loading"
        return benchController.startGPUSyntheticTest()
    }
}
