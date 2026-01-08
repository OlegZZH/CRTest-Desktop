import QtQuick
import DesktopView
import QtQuick.Controls
import QtQuick.Layouts

Button {
    id: button1
    width: 60
    height: 60
    property alias contentText: text1.text
    property alias iconSource: name.source
    display: AbstractButton.IconOnly
    background: Rectangle {
        color: "#00497c48"
        border.color: "#50b150"
        border.width: 3
    }
    contentItem: Item {
        id: item1
        Image {
            id: name
            width: 30
            height: 30
            anchors.top: parent.top
            source: "../images/cpu.svg"
            anchors.topMargin: 2
            anchors.horizontalCenter: parent.horizontalCenter
        }
        Text {
            id: text1
            color: "#50b150"
            text: qsTr("CPU")
            anchors.bottom: parent.bottom
            horizontalAlignment: Text.AlignHCenter
            font.bold: true
            anchors.bottomMargin: 0
            anchors.horizontalCenter: parent.horizontalCenter
            font.family: "Classic Console Neue"
        }
    }
}
