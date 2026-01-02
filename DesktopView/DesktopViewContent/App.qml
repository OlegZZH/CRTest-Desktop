import QtQuick
import DesktopView
import QtQuick.Controls
import QtQuick.Layouts
import "components"

Window {
    id: window
    width: Constants.width
    height: Constants.height

    visible: true
    color: "#0d140c"
    flags: Qt.Window | Qt.FramelessWindowHint
    title: "DesktopView"

    Rectangle {
        id: rectangle
        width: 50
        color: "#293f27"
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.leftMargin: 0
        anchors.topMargin: 0
        anchors.bottomMargin: 0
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
}
