import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    required property Window window

    implicitHeight: column.implicitHeight + 48
    radius: 28
    color: Theme.surfaceHigh

    ColumnLayout {
        id: column
        x: 24
        y: 24
        width: parent.width - 48
        spacing: 16

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 16

            DragHandler {
                target: null
                onActiveChanged: if (active) root.window.startSystemMove()
            }

            Icon {
                Layout.alignment: Qt.AlignHCenter
                name: "shield_person"
                color: Theme.primary
                font.pixelSize: 24
            }

            Text {
                Layout.fillWidth: true
                text: Tr.t("Authentication required")
                color: Theme.onSurface
                font.pixelSize: 24
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
            }

            Text {
                Layout.fillWidth: true
                text: Agent.message
                color: Theme.onSurfaceVariant
                font.pixelSize: 14
                wrapMode: Text.WordWrap
            }
        }

        IdentitySelector {
            Layout.fillWidth: true
            names: Agent.identities
            currentIndex: Agent.identityIndex
            onSelected: index => Agent.identityIndex = index
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 4

            PasswordField {
                id: field
                Layout.fillWidth: true
                enabled: Agent.prompt !== ""
                echo: Agent.echo
                error: Agent.failed
                label: Agent.prompt.trim() === "Password:" || Agent.prompt === "" ? Tr.t("Password")
                       : Agent.prompt.trim().replace(/:$/, "")
                onEnabledChanged: if (enabled) {
                    clear()
                    focusInput()
                }
                onAccepted: Agent.respond(text)
            }

            Text {
                Layout.fillWidth: true
                Layout.leftMargin: 16
                Layout.rightMargin: 16
                visible: Agent.failed
                text: Tr.t("Authentication failed. Try again.")
                color: Theme.onErrorContainer
                font.pixelSize: 12
                wrapMode: Text.WordWrap
            }
        }

        Text {
            Layout.fillWidth: true
            visible: Agent.info !== ""
            text: Agent.info
            color: Theme.onSurfaceVariant
            font.pixelSize: 14
            wrapMode: Text.WordWrap
        }

        DetailsSection {
            Layout.fillWidth: true
            entries: [{key: Tr.t("Action"), value: Agent.actionId}].concat(Agent.details)
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.topMargin: 8
            spacing: 8

            Item {
                Layout.fillWidth: true
            }

            DialogButton {
                text: Tr.t("Cancel")
                onClicked: Agent.cancel()
            }

            DialogButton {
                text: Tr.t("Authenticate")
                enabled: field.enabled
                onClicked: Agent.respond(field.text)
            }
        }
    }
}
