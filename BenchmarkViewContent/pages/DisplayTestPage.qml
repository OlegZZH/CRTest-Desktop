import QtQuick
import QtQuick.Controls.Material
import "../widgets"
import QtQuick.Layouts

Item {
    id: displayTestPage
    implicitWidth: 540
    implicitHeight: 1200
    Component.onCompleted: {
        crtEffect.visible = false
    }
    Component.onDestruction: {
        crtEffect.visible = mainWindow.crtEffectVisible
    }
    SwipeView {
        id: swipeView
        anchors.fill: parent
        currentIndex: 0

        Rectangle {
            id: rectangle
            Text {
                color: "#7e7e7e"
                text: parent.color
                anchors.top: parent.top
                anchors.topMargin: 300
                font.pointSize: 26
                font.family: "Classic Console Neue"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }

        Rectangle {

            color: "#000000"
            Text {
                color: "#7e7e7e"

                text: parent.color
                anchors.top: parent.top
                anchors.topMargin: 300
                font.pointSize: 26
                font.family: "Classic Console Neue"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        Rectangle {
            color: "#ff0000"
            Text {
                color: "#1f1f1f"
                text: parent.color
                anchors.top: parent.top
                anchors.topMargin: 300
                font.pointSize: 26
                font.family: "Classic Console Neue"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        Rectangle {
            color: "#00ff00"
            Text {
                color: "#7e7e7e"

                text: parent.color
                anchors.top: parent.top
                anchors.topMargin: 300
                font.pointSize: 26
                font.family: "Classic Console Neue"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        Rectangle {
            color: "#0000ff"
            Text {
                color: "#7e7e7e"

                text: parent.color
                anchors.top: parent.top
                anchors.topMargin: 300
                font.pointSize: 26
                font.family: "Classic Console Neue"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        Rectangle {
            gradient: Gradient {
                GradientStop {
                    position: 0
                    color: "#000000"
                }

                GradientStop {
                    position: 1
                    color: "#ffffff"
                }
                orientation: Gradient.Vertical
            }
        }
        Rectangle {
            id: item1
            Canvas {
                anchors.fill: parent
                onPaint: {
                    const ctx = getContext("2d")
                    for (var y = 0; y < height; y += 50) {
                        for (var x = 0; x < width; x += 2) {
                            ctx.fillStyle = (x + y) % 2 === 0 ? "black" : "white"
                            ctx.fillRect(x, y, 1, 50)
                        }
                    }
                }
            }
            Rectangle {
                id: rectangle1
                width: 200
                height: 200
                anchors.centerIn: parent
                color: Qt.rgba(0.73, 0.73, 0.73, 1.0)
                border.width: 0
                Text {
                    id: name
                    text: qsTr("2.2")
                    font.family: "Classic Console Neue"
                    font.pointSize: 32
                    anchors.centerIn: parent
                }
            }
        }
        Item {
            RowLayout {
                anchors.fill: parent
                spacing: 0
                Rectangle {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    gradient: Gradient {
                        GradientStop {
                            position: 0
                            color: "#ff0000"
                        }

                        GradientStop {
                            position: 1
                            color: "#00ff00"
                        }
                        orientation: Gradient.Horizontal
                    }
                }
                Rectangle {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    gradient: Gradient {
                        GradientStop {
                            position: 0
                            color: "#00ff00"
                        }

                        GradientStop {
                            position: 1
                            color: "#0000ff"
                        }
                        orientation: Gradient.Horizontal
                    }
                }
                Rectangle {
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    gradient: Gradient {
                        GradientStop {
                            position: 0
                            color: "#0000ff"
                        }

                        GradientStop {
                            position: 1
                            color: "#ff0000"
                        }
                        orientation: Gradient.Horizontal
                    }
                }
            }
        }
        Rectangle {
            id: rectangle3
            color: "#000000"

            GridView {
                id: gridView
                anchors.fill: parent
                anchors.leftMargin: 50
                anchors.rightMargin: 50
                anchors.topMargin: 60
                anchors.bottomMargin: 0

                cellHeight: (displayTestPage.width - 100) / 3
                cellWidth: cellHeight
                clip: true

                model: Array.from({
                                      "length": 256
                                  }, (_, i) => i)
                delegate: Rectangle {
                    id: rectangle2
                    width: (displayTestPage.width - 100 - 20) / 3
                    height: width
                    color: Qt.rgba(gridView.model[index] / 255, gridView.model[index] / 255,
                                   gridView.model[index] / 255, 1.0)
                    Text {
                        text: gridView.model[index]
                        anchors.verticalCenter: parent.verticalCenter
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        font.pointSize: 16
                        color: Qt.rgba(1 - gridView.model[index] / 255, 1 - gridView.model[index] / 255,
                                       1 - gridView.model[index] / 255, 1.0)
                        font.family: "Classic Console Neue"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
            }
        }
        Rectangle {
            id: rectangle4
            color: "#ffffff"

            GridView {
                id: gridView1
                anchors.fill: parent
                anchors.leftMargin: 50
                anchors.rightMargin: 50
                anchors.topMargin: 60
                anchors.bottomMargin: 0
                clip: true

                cellHeight: (displayTestPage.width - 100) / 3
                cellWidth: cellHeight
                model: Array.from({
                                      "length": 256
                                  }, function (_, i) {
                                      return 255 - i
                                  })
                delegate: Rectangle {
                    id: rectangle21
                    width: (displayTestPage.width - 100 - 20) / 3
                    height: width
                    color: Qt.rgba(gridView1.model[index] / 255, gridView1.model[index] / 255,
                                   gridView1.model[index] / 255, 1.0)

                    Text {
                        text: gridView1.model[index]
                        anchors.verticalCenter: parent.verticalCenter
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        font.pointSize: 16
                        color: Qt.rgba(1 - gridView1.model[index] / 255, 1 - gridView1.model[index] / 255,
                                       1 - gridView1.model[index] / 255, 1.0)
                        font.family: "Classic Console Neue"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
            }
        }
        Image {
            source: "../images/SMPTE_Color_Bars.svg"
        }
        Rectangle {
            id: rectangle5
            color: "#000000"
            Grid {
                id: grid
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: 20
                anchors.rightMargin: 20
                spacing: 10
                columns: 4
                Repeater {
                    id: repeater
                    anchors.verticalCenter: parent.verticalCenter
                    model: ["#f3f3f3", "#383d96", "#d67e2c", "#735244", "#c8c8c8", "#469449", "#505ba6", "#c29682", "#a0a0a0", "#af363c", "#c15a63", "#627a9d", "#7a7a7a", "#e7c71f", "#5e3c6c", "#576c43", "#555555", "#bb5695", "#9dbc40", "#8580b1", "#343434", "#0885a1", "#e0a32e", "#67bdaa"]
                    delegate: Rectangle {
                        width: ((grid.width - grid.spacing * 3) / grid.columns)
                        height: width

                        color: repeater.model[index]
                    }
                }
            }
        }
        onCurrentIndexChanged: {
            tipsWidget.state = ""
        }
    }
    MouseArea {
        anchors.fill: parent
        propagateComposedEvents: true
        onPressed: mouse => {
                       resetInactivityTimer()
                       mouse.accepted = false
                   }
    }

    TipsWidget {
        id: tipsWidget
        anchors.right: parent.right
        anchors.rightMargin: 20
        anchors.top: parent.top
        anchors.topMargin: 40

        openedWidth: displayTestPage.width - 70 - customButton.width
        textLabel: {
            if (swipeView.currentIndex <= 4) {
                return "The purpose of solid colour screens is to eliminate dead pixels."
            }
            if (swipeView.currentIndex === 5) {
                return "On this screen you should see a smooth transition from black to white, with no visible steps or bands."
            }
            if (swipeView.currentIndex === 6) {
                return "On this screen you should see a smooth transition from black to white, with no visible steps or bands.On this screen you see a gamma test. At a certain distance (1-2 meters) the stripes should blur and merge in color with the square. If the gray square is lighter, then the gamma is too low; if it is darker, then the gamma is too high."
            }
            if (swipeView.currentIndex === 7) {
                return "What you should see:\n
- Smooth transition from one color to another.\n
- No sharp edges, stripes or jumps.\n
- Colors should not be \"dirty\" or muddy.\n
- The transition from red to green should be through yellow-green tones, not through dirty gray."
            }
            if (swipeView.currentIndex <= 9) {
                return "All squares should be distinguishable from each other, especially:\n
- Between 0 and 5 - differences between deep black and almost black should be visible.\n
- Between 250 and 255 - almost white differences should be visible.\n
- The color should be neutral gray - no shades of blue, green, purple.\n
- The background of the screen should not merge with weak levels."
            }
            if (swipeView.currentIndex === 10) {
                return "SMPTE Color Bars"
            }
            if (swipeView.currentIndex === 11) {
                return "For this test you will need a special palette with reference colors."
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
        onClicked: mainStackView.pop()
    }
    Image {
        id: swipeImage
        width: 200
        height: 200
        source: "../images/swipe.svg"
        sourceSize.height: 200
        sourceSize.width: 200
        anchors.centerIn: parent
        Timer {
            running: true
            interval: 1500

            repeat: false
            onTriggered: {
                swipeImage.visible = false
                tipsWidget.state = ""
            }
        }
    }
    Timer {
        id: inactivityTimer
        running: tipsWidget.state === ""
        interval: 2000

        repeat: false
        onTriggered: {
            customButton.visible = false
            tipsWidget.visible = false
        }
    }

    function resetInactivityTimer() {
        customButton.visible = true
        tipsWidget.visible = true
        inactivityTimer.restart()
    }
}
