import QtQuick

Item {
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
    opacity: enabled ? 1 : 0.6

    Rectangle {
        anchors.fill: parent
        radius: 16
        color: Theme.surfaceHighest
        border.width: 2
        border.color: root.error ? Theme.onErrorContainer : input.activeFocus ? Theme.primary : "transparent"
    }

    Text {
        x: 16
        y: 8
        width: parent.width - 32
        text: root.label
        color: root.error ? Theme.onErrorContainer : input.activeFocus ? Theme.primary : Theme.onSurfaceVariant
        font.pixelSize: 12
        elide: Text.ElideRight
    }

    TextInput {
        id: input
        x: 16
        y: 26
        width: parent.width - 32 - (toggle.visible ? 44 : 0)
        height: 24
        verticalAlignment: TextInput.AlignVCenter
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
    }

    IconButton {
        id: toggle
        visible: !root.echo
        anchors.right: parent.right
        anchors.rightMargin: 8
        anchors.verticalCenter: parent.verticalCenter
        icon: root.revealed ? "visibility_off" : "visibility"
        label: root.revealed ? Tr.t("Hide password") : Tr.t("Show password")
        onClicked: root.revealed = !root.revealed
    }
}
