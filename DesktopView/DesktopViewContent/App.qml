import QtQuick
import DesktopView
import QtQuick.Controls
import QtQuick.Layouts
import "components"
import "pages"

Window {
    id: window
    width: Constants.width
    height: Constants.height

    visible: true
    color: "#0d140c"
    flags: Qt.Window | Qt.FramelessWindowHint
    title: "DesktopView"
    FontLoader {
        id: consoleFont
        source: "fonts/clacon2.ttf"
    }
    Rectangle {
        id: titleBar
        y: 0
        height: 60
        color: "#3f593d"
        anchors.left: rectangle.right
        anchors.right: parent.right
        anchors.leftMargin: 0
        anchors.rightMargin: 0
        MouseArea {
            anchors.fill: parent

            onPressedChanged: {
                window.startSystemMove()
            }
        }
    }

    Rectangle {
        id: rectangle
        width: 80
        color: "#293f27"
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.leftMargin: 0
        anchors.topMargin: 0
        anchors.bottomMargin: 0

        Column {
            id: column
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            spacing: 20
            anchors.bottomMargin: 10
            anchors.topMargin: 10
            anchors.horizontalCenter: parent.horizontalCenter

            Chapter {
                id: cpuChapter
            }
            Chapter {
                id: gpuChapter
                iconSource: "images/gpu-card.svg"
                contentText: "GPU"
            }
            Chapter {
                id: ramChapter
                iconSource: "images/ram.svg"
                contentText: "RAM"
            }
            Chapter {
                id: diskChapter
                iconSource: "images/disk.svg"
                contentText: "Disk"
            }
            Chapter {
                id: displayChapter
                iconSource: "images/display.svg"
                contentText: "Display"
            }
            Chapter {
                id: speakerChapter
                iconSource: "images/speaker.svg"
                contentText: "Speaker"
            }
        }
    }

    RowLayout {
        id: rowLayout
        width: 36 * 4
        height: 36

        anchors.right: parent.right
        anchors.top: parent.top
        anchors.rightMargin: 10
        anchors.topMargin: 10

        TopButton {
            id: button
            icon.source: "images/subtract-fill.svg"
            onClicked: window.showMinimized()
        }
        TopButton {
            id: button2
            icon.source: "images/fullscreen.svg"
            onClicked: {
                if (window.visibility === Window.Maximized) {
                    window.showNormal()
                } else {
                    window.showMaximized()
                }
            }
        }
        TopButton {
            id: button3
            icon.source: "images/close.svg"
            onClicked: window.close()
        }
    }

    StackLayout {
        id: stackLayout
        anchors.left: rectangle.right
        anchors.right: parent.right
        anchors.top: titleBar.bottom
        anchors.bottom: parent.bottom
        anchors.leftMargin: 0
        anchors.topMargin: 0
        CpuPage {
            id: cpuPage
        }
    }
}
