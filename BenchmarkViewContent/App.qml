import QtQuick
import QtQuick.Controls.Material
import "widgets"
import "pages"
import "modals"
import QtQuick.Layouts
import Generated.Effects.CRTEffect
import QtCore

Window {
    id: mainWindow
    width: 1200
    height: 800
    visible: true
    color: "#0d140c"
    visibility: Window.AutomaticVisibility
    title: "BenchmarkView"
    flags: Qt.MaximizeUsingFullscreenGeometryHint
    FontLoader {
        id: consoleFont
        source: "fonts/clacon2.ttf"
    }
    Settings {
        property alias store: crtEffect.visible
    }

    property bool crtEffectVisible
    Component.onCompleted: {
        crtEffectVisible = crtEffect.visible
    }
    Rectangle {
        color: "#0d140c"
        anchors.fill: parent
        StackView {
            id: mainStackView
            anchors.fill: parent
            initialItem: mainPage
        }

        CRTEffect {
            id: crtEffect
        }
    }
    Component {
        id: mainPage
        MainPage {}
    }
    Component {
        id: gpuTestPage
        GPUTestPage {}
    }
    Component {
        id: displayPage
        DisplayTestPage {}
    }
    Component {
        id: touchPage
        TouchTestPage {}
    }
    Component {
        id: settingsPage
        SettingsPage {}
    }
    CustomModal {
        id: messageDialog
        contentItem: MessageModal {
            id: messageDialogContent
        }
        function fillAndOpen(message) {
            messageDialogContent.messageText = message
            messageDialog.open()
        }
    }
    Connections {
        target: benchController
        function onMessageSignal(message) {
            messageDialog.fillAndOpen(message)
        }
    }

}
