import QtQuick
import Sanar.Style

Column {
    id: root

    property var entries: []

    spacing: 8

    Repeater {
        model: root.entries

        Column {
            required property var modelData

            width: root.width
            spacing: 2

            Text {
                width: parent.width
                text: parent.modelData.key
                color: Theme.onSurfaceVariant
                font.pixelSize: 12
                font.weight: Font.Medium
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
