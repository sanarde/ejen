import QtQuick

Rectangle {
    id: root

    property string text

    signal clicked

    implicitWidth: label.implicitWidth + 24
    implicitHeight: 40
    radius: height / 2
    color: tap.pressed ? Qt.alpha(Theme.primary, 0.1)
           : hover.hovered ? Qt.alpha(Theme.primary, 0.08) : "transparent"
    opacity: enabled ? 1 : 0.38

    Accessible.role: Accessible.Button
    Accessible.name: text
    Accessible.onPressAction: root.clicked()

    Text {
        id: label
        anchors.centerIn: parent
        text: root.text
        color: Theme.primary
        font.pixelSize: 14
        font.weight: Font.Medium
    }

    HoverHandler {
        id: hover
        cursorShape: Qt.PointingHandCursor
    }

    TapHandler {
        id: tap
        onTapped: root.clicked()
    }
}
