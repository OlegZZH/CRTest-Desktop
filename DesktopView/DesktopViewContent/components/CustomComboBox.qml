import QtQuick
import QtQuick.Controls.Material

ComboBox {
    id: customComboBox
    implicitHeight: 44
    model: ["disk1", "disk2"]

    background: Rectangle {
        color: "#00ffffff"
        border.color: "#50b150"
        border.width: 3
        implicitWidth: 120
    }
    contentItem: Text {
        color: "#50b150"
        text: customComboBox.displayText
        verticalAlignment: Text.AlignVCenter
        font.pointSize: 14
        font.family: "Classic Console Neue"
        elide: Text.ElideRight
        horizontalAlignment: Text.AlignHCenter
    }
    indicator: Image {
        width: height
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.rightMargin: 8
        anchors.topMargin: 12
        anchors.bottomMargin: 12
        source: "../images/down-one.svg"
    }
    delegate: ItemDelegate {
        id: delegate

        required property var model
        required property int index

        width: customComboBox.width
        contentItem: Text {
            text: delegate.model[customComboBox.textRole]
            color: "#50b150"
            font.pointSize: 14
            font.family: "Classic Console Neue"
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
        }
        highlighted: customComboBox.highlightedIndex === index
    }
    popup: Popup {
        y: customComboBox.height + 1
        width: customComboBox.width
        height: Math.min(contentItem.implicitHeight, customComboBox.Window.height - topMargin - bottomMargin)
        padding: 0

        contentItem: ListView {
            interactive: false
            clip: true
            implicitHeight: contentHeight
            model: customComboBox.popup.visible ? customComboBox.delegateModel : null
            currentIndex: customComboBox.highlightedIndex
        }

        background: Rectangle {
            color: "#17331b"
            border.color: "#0d140c"
        }
    }
}
