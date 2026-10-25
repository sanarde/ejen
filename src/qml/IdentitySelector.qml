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

    Rectangle {
        anchors.fill: parent
        radius: 0
        topLeftRadius: 4
        topRightRadius: 4
        color: Theme.surfaceHighest
    }

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 1
        color: Theme.onSurfaceVariant
    }

    Column {
        id: column
        width: parent.width

        Item {
            width: parent.width
            height: 56

            Rectangle {
                anchors.fill: parent
                radius: 0
                topLeftRadius: 4
                topRightRadius: 4
                color: Qt.alpha(Theme.onSurface, 0.08)
                visible: root.selectable && header.hovered
            }

            Icon {
                x: 16
                anchors.verticalCenter: parent.verticalCenter
                name: "person"
            }

            Column {
                x: 56
                width: parent.width - 56 - (root.selectable ? 56 : 16)
                anchors.verticalCenter: parent.verticalCenter

                Text {
                    width: parent.width
                    text: Tr.t("Authenticating as")
                    color: Theme.onSurfaceVariant
                    font.pixelSize: 12
                    elide: Text.ElideRight
                }

                Text {
                    width: parent.width
                    text: root.names[root.currentIndex] ?? ""
                    color: Theme.onSurface
                    font.pixelSize: 16
                    elide: Text.ElideRight
                }
            }

            Icon {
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

            Accessible.role: Accessible.ComboBox
            Accessible.name: Tr.t("Authenticating as")
        }

        Repeater {
            model: root.expanded ? root.names : []

            Item {
                id: option

                required property int index
                required property string modelData

                width: column.width
                height: 48

                Rectangle {
                    anchors.fill: parent
                    color: option.index === root.currentIndex ? Theme.secondaryContainer
                           : optionHover.hovered ? Qt.alpha(Theme.onSurface, 0.08) : "transparent"
                }

                Text {
                    x: 56
                    width: parent.width - 72
                    anchors.verticalCenter: parent.verticalCenter
                    text: option.modelData
                    color: option.index === root.currentIndex ? Theme.onSecondaryContainer : Theme.onSurface
                    font.pixelSize: 16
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

                Accessible.role: Accessible.ListItem
                Accessible.name: modelData
            }
        }
    }
}
