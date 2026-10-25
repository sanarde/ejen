import QtQuick

Window {
    width: 420
    height: 300
    visible: Agent.active
    title: "Sanar Ejen"
    color: Theme.background

    Text {
        anchors.centerIn: parent
        text: Agent.message
        color: Theme.onSurface
    }
}
