import QtQuick

Item {
    id: root

    property string label
    property bool echo: false
    property bool error: false
    property bool revealed: false
    property alias text: input.text
    readonly property bool floating: input.activeFocus || input.text !== ""
    readonly property color accent: error ? Theme.onErrorContainer
                                          : input.activeFocus ? Theme.primary : Theme.onSurfaceVariant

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
        radius: 0
        topLeftRadius: 4
        topRightRadius: 4
        color: Theme.surfaceHighest
    }

    Rectangle {
        anchors.fill: parent
        radius: 0
        topLeftRadius: 4
        topRightRadius: 4
        color: Qt.alpha(Theme.onSurface, 0.08)
        visible: hover.hovered && !input.activeFocus
    }

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: input.activeFocus || root.error ? 2 : 1
        color: root.error || input.activeFocus ? root.accent : Theme.onSurfaceVariant
    }

    Text {
        x: 16
        y: root.floating ? 8 : 18
        width: parent.width - 32 - (toggle.visible ? 44 : 0)
        text: root.label
        color: root.accent
        font.pixelSize: root.floating ? 12 : 16
        elide: Text.ElideRight

        Behavior on y {
            NumberAnimation {
                duration: 150
                easing.type: Easing.OutCubic
            }
        }

        Behavior on font.pixelSize {
            NumberAnimation {
                duration: 150
                easing.type: Easing.OutCubic
            }
        }
    }

    TextInput {
        id: input
        x: 16
        y: 24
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

    HoverHandler {
        id: hover
        cursorShape: Qt.IBeamCursor
    }

    TapHandler {
        onTapped: input.forceActiveFocus()
    }

    IconButton {
        id: toggle
        visible: !root.echo
        anchors.right: parent.right
        anchors.rightMargin: 4
        anchors.verticalCenter: parent.verticalCenter
        icon: root.revealed ? "visibility_off" : "visibility"
        label: root.revealed ? Tr.t("Hide password") : Tr.t("Show password")
        onClicked: root.revealed = !root.revealed
    }
}
