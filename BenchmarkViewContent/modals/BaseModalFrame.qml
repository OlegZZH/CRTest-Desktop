import QtQuick
import QtQuick.Controls
import "../widgets"

Rectangle {
    id: root
    width: 500
    height: 380
    implicitWidth: 500
    implicitHeight: 380
    color: "#0d140c"
    border.color: "#50b150"
    border.width: 5
    property var closeFun: function () {}

    CustomButton {
        id: customButton
        height: 70
        text: "✕"
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.rightMargin: 0
        anchors.topMargin: 0
        font.pointSize: 28
        onClicked: {
            closeFun()
        }
    }
}
