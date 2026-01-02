import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Button {
    id: button
    Layout.preferredHeight: 36
    Layout.preferredWidth: 36
    background: Rectangle {
        color: {
            if (button.down) {
                return "#3f5e3c"
            } else {
                if (button.hovered) {
                    return "#192718"
                } else {
                    return "#00192718"
                }
            }
        }
    }
    contentItem: Image {
        source: button.icon.source
        anchors.centerIn: parent
        width: height
        height: 30
    }
}
