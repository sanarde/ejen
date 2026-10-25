import QtQuick

Item {
    id: root

    property var names: []
    property int currentIndex: 0
    property bool expanded: false
    readonly property bool selectable: names.length > 1

    signal selected(int index)

    implicitHeight: column.implicitHeight
    onNamesChanged: expanded = false

    Column {
        id: column
        width: parent.width
        spacing: 8

        Text {
            text: Tr.t("Authenticating as")
            color: Theme.onSurfaceVariant
            font.pixelSize: 13
            font.weight: Font.DemiBold
        }

        Item {
            width: parent.width
            height: 56

            Accessible.role: Accessible.ComboBox
            Accessible.name: Tr.t("Authenticating as")

            Rectangle {
                anchors.fill: parent
                radius: 28
                color: Theme.surfaceHigh
            }

            Rectangle {
                anchors.fill: parent
                radius: 28
                color: Qt.alpha(Theme.onSurface, 0.08)
                visible: root.selectable && header.hovered
            }

            Icon {
                id: glyph
                anchors.left: parent.left
                anchors.leftMargin: 20
                anchors.verticalCenter: parent.verticalCenter
                name: "person"
                filled: true
                color: Theme.primary
            }

            Text {
                anchors.left: glyph.right
                anchors.leftMargin: 12
                anchors.right: arrow.visible ? arrow.left : parent.right
                anchors.rightMargin: arrow.visible ? 8 : 20
                anchors.verticalCenter: parent.verticalCenter
                text: root.names[root.currentIndex] ?? ""
                color: Theme.onSurface
                font.pixelSize: 16
                elide: Text.ElideRight
            }

            Icon {
                id: arrow
                visible: root.selectable
                anchors.right: parent.right
                anchors.rightMargin: 16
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
                id: header
                enabled: root.selectable
                cursorShape: Qt.PointingHandCursor
            }

            TapHandler {
                enabled: root.selectable
                onTapped: root.expanded = !root.expanded
            }
        }

        Repeater {
            model: root.expanded ? root.names : []

            Item {
                id: option

                required property int index
                required property string modelData
                readonly property bool current: index === root.currentIndex

                width: column.width
                height: 52

                Accessible.role: Accessible.ListItem
                Accessible.name: modelData

                Rectangle {
                    anchors.fill: parent
                    radius: 26
                    color: option.current ? Theme.secondaryContainer
                           : optionHover.hovered ? Qt.alpha(Theme.onSurface, 0.08) : "transparent"
                }

                Text {
                    anchors.left: parent.left
                    anchors.leftMargin: 56
                    anchors.right: parent.right
                    anchors.rightMargin: 20
                    anchors.verticalCenter: parent.verticalCenter
                    text: option.modelData
                    color: option.current ? Theme.onSecondaryContainer : Theme.onSurfaceVariant
                    font.pixelSize: 14
                    font.weight: option.current ? Font.Bold : Font.Medium
                    elide: Text.ElideRight
                }

                HoverHandler {
                    id: optionHover
                    cursorShape: Qt.PointingHandCursor
                }

                TapHandler {
                    onTapped: {
                        root.selected(option.index)
                        root.expanded = false
                    }
                }
            }
        }
    }
}
