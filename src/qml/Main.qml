import QtQuick
import QtQuick.Effects
import Sanar.Style

Window {
    id: root

    width: card.width + 48
    height: card.implicitHeight + 48
    visible: Agent.active
    title: Tr.t("Authentication required")
    color: "transparent"
    flags: Qt.Window | Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint

    onClosing: close => {
        close.accepted = false
        Agent.cancel()
    }

    onVisibleChanged: if (visible) enter.restart()

    Shortcut {
        sequence: "Esc"
        onActivated: Agent.cancel()
    }

    ParallelAnimation {
        id: enter

        NumberAnimation {
            target: dialog
            property: "opacity"
            from: 0
            to: 1
            duration: 150
        }

        NumberAnimation {
            target: dialog
            property: "scale"
            from: 0.92
            to: 1
            duration: 250
            easing.type: Easing.OutCubic
        }
    }

    Item {
        id: dialog
        anchors.fill: parent

        Rectangle {
            id: shadowSource
            x: card.x
            y: card.y
            width: card.width
            height: card.height
            radius: card.radius
            color: card.color
            visible: false
            layer.enabled: true
        }

        MultiEffect {
            source: shadowSource
            anchors.fill: shadowSource
            shadowEnabled: true
            shadowColor: Qt.alpha("black", 0.4)
            shadowBlur: 1
            shadowVerticalOffset: 6
        }

        AuthCard {
            id: card
            x: 24
            y: 24
            width: 440
            window: root
        }
    }
}
