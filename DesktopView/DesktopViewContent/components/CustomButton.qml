import QtQuick
import QtQuick.Controls.Material

Button {
    id: customButton
    text: "Button"
    font.pointSize: 14
    bottomInset: 0
    height: 36
    topInset: 0
    font.family: "Classic Console Neue"
    opacity: enabled ? 1 : 0.5
    background: Rectangle {
        color: customButton.down ? Qt.darker("#2c642c") : "#00ffffff"
        border.color: "#51b251"
        border.width: 3
    }
    contentItem: Text {
        color: "#50b150"
        font: customButton.font
        text: customButton.text
        anchors.verticalCenter: parent.verticalCenter
        verticalAlignment: Text.AlignVCenter
    }
}
