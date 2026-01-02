import QtQuick
import QtQuick.Controls.Material
import QtQuick.Layouts
import "../widgets"
import QtCore

Item {
    id: settengsPage
    implicitWidth: 540
    implicitHeight: 1200

    ColumnLayout {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: customButton.bottom
        anchors.leftMargin: 20
        anchors.rightMargin: 20
        anchors.topMargin: 16

        spacing: 15

        Item {
            id: item1

            height: 50
            Layout.alignment: Qt.AlignLeft | Qt.AlignTop
            Layout.fillWidth: true

            Text {
                id: text1
                color: "#50b150"
                text: qsTr("CRT Effect")
                anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: 26
                font.family: "Classic Console Neue"
            }

            CustomSwitch {
                id: crtSwitch
                anchors.right: parent.right
                anchors.rightMargin: 20
                checked: crtEffect.visible
                anchors.verticalCenter: parent.verticalCenter
                onCheckedChanged: {
                    crtEffect.visible = checked
                    crtEffectVisible = checked
                }
            }
        }
        Rectangle {
            color: "#50b150"
            Layout.alignment: Qt.AlignLeft | Qt.AlignTop
            Layout.minimumHeight: 2
            Layout.minimumWidth: 2
            Layout.fillWidth: true
        }

        BaseTestBlock {
            id: baseTestBlock
            Layout.fillWidth: true
            textLabel: "cpu"

            Text {
                id: text2
                color: "#50b150"
                text: qsTr("1 point on graph = 1 GFLOPS FP32 operations")
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.leftMargin: 20
                anchors.rightMargin: 20
                anchors.topMargin: 20
                font.pixelSize: 20
                wrapMode: Text.WordWrap
                font.family: "Classic Console Neue"
            }

            Slider {
                id: useThreadSlider
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: text3.bottom
                anchors.leftMargin: 20
                anchors.rightMargin: 20
                anchors.topMargin: 20
                snapMode: RangeSlider.SnapOnRelease
                stepSize: 1
                to: benchModel.cpuModel.maxCpuThread
                value: benchModel.cpuModel.usedCpuThread
                from: 1
                background: Rectangle {
                    x: useThreadSlider.leftPadding
                    y: useThreadSlider.topPadding + useThreadSlider.availableHeight / 2 - height / 2
                    implicitWidth: 200
                    implicitHeight: 6
                    width: useThreadSlider.availableWidth
                    height: implicitHeight
                    radius: 0
                    color: "#bdbebf"

                    Rectangle {
                        width: useThreadSlider.visualPosition * parent.width
                        height: parent.height
                        color: "#21be2b"
                        radius: 2
                    }
                }

                handle: Rectangle {
                    x: useThreadSlider.leftPadding + useThreadSlider.visualPosition * (useThreadSlider.availableWidth - width)
                    y: useThreadSlider.topPadding + useThreadSlider.availableHeight / 2 - height / 2
                    color: "#a7c7a7"
                    implicitWidth: 12
                    implicitHeight: 26
                    radius: 0
                    border.width: 0
                }
                onPressedChanged: {
                    if (!pressed) {
                        benchController.changeCpuThread(value)
                    }
                }
            }

            Text {
                id: text3
                color: "#50b150"
                text: qsTr("Number of threads: ") + useThreadSlider.value
                anchors.left: parent.left
                anchors.top: text2.bottom
                anchors.leftMargin: 20
                anchors.topMargin: 20
                font.pixelSize: 20
                font.family: "Classic Console Neue"
            }
        }
    }

    CustomButton {
        id: customButton
        text: "<"
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.leftMargin: 20
        anchors.topMargin: 40
        onClicked: {
            mainStackView.pop()
        }
    }
}
