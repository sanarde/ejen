import QtQuick
import QtQuick.Layouts
import Sanar.Style

Rectangle {
    id: root

    property string label
    property bool echo: false
    property bool error: false
    property bool revealed: false
    property alias text: input.text

    signal accepted

    function clear() {
        input.clear()
        revealed = false
    }

    function focusInput() {
        input.forceActiveFocus()
    }

    implicitHeight: 56
    radius: 28
    color: Theme.surfaceHigh
    border.width: 2
    border.color: error ? Theme.onErrorContainer : input.activeFocus ? Theme.primary : "transparent"
    opacity: enabled ? 1 : 0.6

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 20
        anchors.rightMargin: 8
        spacing: 12

        Icon {
            name: "lock"
        }

        TextInput {
            id: input
            Layout.fillWidth: true
            echoMode: root.echo || root.revealed ? TextInput.Normal : TextInput.Password
            inputMethodHints: Qt.ImhSensitiveData | Qt.ImhNoPredictiveText
            color: Theme.onSurface
            font.pixelSize: 16
            clip: true
            selectByMouse: true
            selectionColor: Theme.primaryContainer
            selectedTextColor: Theme.onPrimaryContainer
            Accessible.name: root.label
            onAccepted: root.accepted()

            Text {
                anchors.fill: parent
                visible: !input.text
                text: root.label
                color: Theme.onSurfaceVariant
                font: input.font
                verticalAlignment: Text.AlignVCenter
            }
        }

        IconButton {
            visible: !root.echo
            icon: root.revealed ? "visibility_off" : "visibility"
            label: root.revealed ? Tr.t("Hide password") : Tr.t("Show password")
            onClicked: root.revealed = !root.revealed
        }
    }
}
