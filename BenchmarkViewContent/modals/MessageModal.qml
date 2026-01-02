import QtQuick
import QtQuick.Controls

BaseModalFrame {
    id: root
    property alias messageText: message.text
    closeFun: messageDialog.close
    Text {
        id: message
        color: "#50b150"
        text: qsTr("Text")
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.leftMargin: 100
        anchors.rightMargin: 100
        anchors.topMargin: 140
        font.pixelSize: 36
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        wrapMode: Text.WordWrap
        font.family: "Classic Console Neue"
    }
}
