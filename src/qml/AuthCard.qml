import QtQuick
import QtQuick.Layouts
import Sanar.Style

Rectangle {
    id: root

    required property Window window
    property bool detailsOpen: false

    implicitHeight: column.implicitHeight + 48
    radius: 28
    color: Theme.surface

    Connections {
        target: Agent

        function onChanged() {
            if (!Agent.active)
                root.detailsOpen = false
        }
    }

    ColumnLayout {
        id: column
        x: 24
        y: 24
        width: parent.width - 48
        spacing: 16

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 12

            DragHandler {
                target: null
                onActiveChanged: if (active) root.window.startSystemMove()
            }

            Text {
                Layout.fillWidth: true
                text: Tr.t("Authentication required")
                color: Theme.onSurface
                font.pixelSize: 22
                font.weight: Font.DemiBold
                wrapMode: Text.WordWrap
            }

            Text {
                Layout.fillWidth: true
                text: Agent.message
                color: Theme.onSurfaceVariant
                font.pixelSize: 15
                wrapMode: Text.WordWrap
            }

            RowLayout {
                visible: Agent.identities.length === 1
                spacing: 8

                Icon {
                    name: "person"
                    filled: true
                    color: Theme.primary
                    font.pixelSize: 20
                }

                Text {
                    text: Agent.identities[0] ?? ""
                    color: Theme.onSurface
                    font.pixelSize: 15
                    font.weight: Font.Medium
                }
            }
        }

        IdentitySelector {
            Layout.fillWidth: true
            visible: Agent.identities.length > 1
            names: Agent.identities
            currentIndex: Agent.identityIndex
            onSelected: index => Agent.identityIndex = index
        }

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
            visible: Agent.failed
            text: Tr.t("Authentication failed. Try again.")
            color: Theme.onErrorContainer
            font.pixelSize: 14
            wrapMode: Text.WordWrap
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
            visible: root.detailsOpen
            entries: [{key: Tr.t("Action"), value: Agent.actionId}].concat(Agent.details)
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.topMargin: 8
            spacing: 8

            Button {
                text: Tr.t("Details")
                tonal: true
                onClicked: root.detailsOpen = !root.detailsOpen
            }

            Item {
                Layout.fillWidth: true
            }

            Button {
                text: Tr.t("Cancel")
                tonal: true
                onClicked: Agent.cancel()
            }

            Button {
                text: Tr.t("Authenticate")
                enabled: field.enabled
                onClicked: Agent.respond(field.text)
            }
        }
    }
}
