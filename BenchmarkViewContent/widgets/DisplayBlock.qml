import QtQuick.Layouts
import QtQuick

BaseTestBlock {
    id: displayBlock
    imageSource: "../images/display.svg"
    textLabel: "display"
    Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
    implicitHeight: row.implicitHeight
    Row {
        id: row
        anchors.fill: parent
        spacing: 20
        padding: 20
        leftPadding: 20
        topPadding: 25

        CustomButton {
            id: customButton
            text: "Color test"
            onClicked: mainStackView.push(displayPage)
        }
        CustomButton {
            id: customButton1
            text: "Touch test"
            onClicked: mainStackView.push(touchPage)
        }
    }
}
