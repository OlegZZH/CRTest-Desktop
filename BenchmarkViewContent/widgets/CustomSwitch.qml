import QtQuick
import QtQuick.Controls.Material

Switch {
    id: customSwitch
    width: 70
    height: 32
    text: qsTr("")
    indicator: Rectangle {
        id: rectangle
        implicitWidth: customSwitch.width
        implicitHeight: customSwitch.height
        y: parent.height / 2 - height / 2
        color: customSwitch.checked ? "#50b150" : "#00ffffff"
        border.color: "#50b150"
        border.width: 3

        Rectangle {
            x: customSwitch.checked ? parent.width - width - 6 : 6
            width: height
            height: parent.height - 12
            color: customSwitch.checked ? "#0d140c" : "#648e64"
            border.color: customSwitch.checked ? (customSwitch.down ? "#17a81a" : "#21be2b") : "#999999"
            border.width: 0
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}
