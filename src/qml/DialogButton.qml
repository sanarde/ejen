import QtQuick
import Sanar.Style

Rectangle {
    id: root

    property string text
    property bool filled: false

    signal clicked

    implicitWidth: label.implicitWidth + 40
    implicitHeight: 44
    radius: height / 2
    color: filled ? Theme.primary : hover.hovered ? Qt.alpha(Theme.onSurface, 0.08) : "transparent"
    opacity: enabled ? (filled && hover.hovered ? 0.92 : 1) : 0.5

    Accessible.role: Accessible.Button
    Accessible.name: text
    Accessible.onPressAction: root.clicked()

    Text {
        id: label
        anchors.centerIn: parent
        text: root.text
        color: root.filled ? Theme.onPrimary : Theme.primary
        font.pixelSize: 15
        font.weight: Font.Medium
    }

    HoverHandler {
        id: hover
        cursorShape: Qt.PointingHandCursor
    }

    TapHandler {
        onTapped: root.clicked()
    }
}
