import QtQuick

Rectangle {
    id: baseTestBlock
    height: 200
    width: 1000
    color: "#00ffffff"
    border.color: "#50b150"
    border.width: 5
    property alias imageSource: image.source
    property alias textLabel: text1.text

    Rectangle {
        id: background
        width: text1.width + image.width + 12
        height: text1.height
        color: "#0d140c"
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.leftMargin: 16
        anchors.topMargin: -6
        Text {
            id: text1
            color: "#50b150"
            text: qsTr("Text")
            font.pixelSize: 24
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            lineHeight: 0
            leftPadding: 2
            font.family: "Classic Console Neue"
        }

        Image {
            id: image
            width: 20
            height: 20
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: text1.right
            anchors.leftMargin: 8

            source: "../images/cpu.svg"
            fillMode: Image.PreserveAspectFit
        }
    }
}
