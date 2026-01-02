import "../widgets"
import QtQuick
import QtQuick.Controls.Material
import QtQuick.Layouts
import "../modals"

Item {
    id: name
    implicitWidth: 540
    implicitHeight: 1200

    ScrollView {
        id: scrollView
        anchors.fill: parent
        contentWidth: -1
        contentHeight: column.height
        clip: true

        ScrollBar.vertical.policy: ScrollBar.AlwaysOff
        ColumnLayout {
            id: column
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: 20
            anchors.rightMargin: 20
            Item {
                height: 20
            }
            spacing: 15
            RowLayout {
                id: settengsBlock
                Layout.topMargin: 10
                Layout.fillWidth: true

                Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                CustomButton {
                    text: " ▶ Run all"
                    font.pointSize: 22
                    Layout.fillWidth: true
                    enabled: benchModel.currentTest == null
                    onClicked: {
                        let cpuResult = cpuBlock.startCpuTest()
                        benchController.cpuTestFinished.connect(function cpuResultHandler(status) {
                            benchController.cpuTestFinished.disconnect(cpuResultHandler)

                            let gpuResult = gpuBlock.startSynteticTest()
                            gpuResult.statusChanged.connect(function gpuResultHandler(status) {
                                gpuResult.statusChanged.disconnect(gpuResultHandler)

                                let ramResult = ramBlock.startRamTest()
                                ramResult.statusChanged.connect(function ramResultHandler(status) {
                                    diskBlock.startDiskTest()
                                    ramResult.statusChanged.disconnect(ramResultHandler)
                                })
                            })
                        })
                    }
                }
                CustomButton {
                    id: customButton

                    text: ""
                    Layout.minimumWidth: 52
                    font.pointSize: 22
                    enabled: benchModel.currentTest == null

                    Image {
                        width: 40
                        height: 40
                        source: "../images/setting.svg"
                        anchors.centerIn: parent
                        sourceSize.height: 40
                        sourceSize.width: 40
                    }
                    onClicked: {
                        mainStackView.push(settingsPage)
                    }
                }
            }
            CpuBlock {
                id: cpuBlock
                Layout.fillWidth: true

                Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
            }
            GpuBlock {
                id: gpuBlock
                Layout.fillWidth: true

                Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
            }
            RamBlock {
                id: ramBlock
                Layout.fillWidth: true
            }
            DiskBlock {
                id: diskBlock
                Layout.fillWidth: true
            }
            DisplayBlock {
                id: displayBlock
                Layout.fillWidth: true
            }
            Item {
                height: 150
            }
            // SpeakerBlock {
            //     id: speakerBlock
            //     Layout.fillWidth: true
            // }
        }
    }
}
