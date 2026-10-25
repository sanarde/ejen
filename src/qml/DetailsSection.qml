import QtQuick

Item {
    id: root

    property var entries: []
    property bool expanded: false

    implicitHeight: column.implicitHeight
    onEntriesChanged: expanded = false

    Column {
        id: column
        width: parent.width
        spacing: 8

        Item {
            width: parent.width
            height: 40

            Text {
                x: 4
                anchors.verticalCenter: parent.verticalCenter
                text: Tr.t("Details")
                color: Theme.primary
                font.pixelSize: 14
                font.weight: Font.Medium
            }

            Icon {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                name: "expand_more"
                rotation: root.expanded ? 180 : 0

                Behavior on rotation {
                    NumberAnimation {
                        duration: 200
                        easing.type: Easing.OutCubic
                    }
                }
            }

            HoverHandler {
                cursorShape: Qt.PointingHandCursor
            }

            TapHandler {
                onTapped: root.expanded = !root.expanded
            }

            Accessible.role: Accessible.Button
            Accessible.name: Tr.t("Details")
            Accessible.onPressAction: root.expanded = !root.expanded
        }

        Repeater {
            model: root.expanded ? root.entries : []

            Column {
                required property var modelData

                width: column.width
                spacing: 2

                Text {
                    width: parent.width
                    text: parent.modelData.key
                    color: Theme.onSurfaceVariant
                    font.pixelSize: 12
                    elide: Text.ElideRight
                }

                Text {
                    width: parent.width
                    text: parent.modelData.value
                    color: Theme.onSurface
                    font.pixelSize: 14
                    wrapMode: Text.WrapAnywhere
                    textFormat: Text.PlainText
                }
            }
        }
    }
}
