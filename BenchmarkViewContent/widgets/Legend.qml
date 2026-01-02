import QtQuick

Item {
    id: item1
    property color rectangleColor
    property color rectangleBordercolor
    property alias legendText: text1.text
    property int rectangleBorderwidth
    z: 1
    Rectangle {
        id: rectangle
        width: 10
        height: 10
        color: rectangleColor
        border.color: rectangleBordercolor
        border.width: rectangleBorderwidth
        anchors.verticalCenter: parent.verticalCenter
    }
    Text {
        id: text1
        color: rectangleBordercolor
        text: qsTr("Read")
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: rectangle.right
        anchors.leftMargin: 8
        font.pointSize: 14
        font.family: "Classic Console Neue"
    }
}
