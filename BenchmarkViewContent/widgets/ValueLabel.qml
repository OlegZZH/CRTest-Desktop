import QtQuick

Item {
    id: item1
    height: text1.height
    property var valueText: qsTr("210.6")
    property alias titleText: text1.text
    width: text1.width + text2.width + text2.anchors.leftMargin
    property var frames: ["⣶", "⣧", "⣏", "⡟", "⠿", "⢻", "⣹", "⣼"]
    property int frameIndex: 0
    property string units: " GPixel/s"
    Text {
        id: text1
        color: "#aeabab"
        text: qsTr("pixel rate:")

        font.pixelSize: 18
        font.family: "Classic Console Neue"
    }
    Timer {
        id: animationTimer
        interval: 100
        running: false
        repeat: true
        onTriggered: {

            frameIndex = (frameIndex + 1) % frames.length
        }
    }
    Text {
        id: text2
        color: "#50b150"
        text: {
            if (item1.state === "loading") {
                return parent.frames[parent.frameIndex] + units
            } else {
                if (typeof valueText === "number") {
                    return valueText.toFixed(3) + units
                } else {
                    return valueText + units
                }
            }
        }
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: text1.right
        anchors.leftMargin: 8
        font.pixelSize: 18
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        font.bold: false
        font.family: "Classic Console Neue"
    }
    states: [
        State {
            name: "loading"
            PropertyChanges {
                target: animationTimer
                running: true
            }
        }
    ]
}
