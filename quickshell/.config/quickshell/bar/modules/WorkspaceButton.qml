import QtQuick
import Quickshell.Hyprland
import qs
import qs.services

// One workspace. States (same as the old waybar css):
//   focused  -> filled accent        urgent -> filled gold
//   active on another monitor -> bright text   occupied -> normal   empty -> dim
Item {
    id: root

    property int wsId
    property string icon

    readonly property var ws: Hyprland.workspaces.values.find(w => w.id === wsId) ?? null
    readonly property bool focused:  Hyprland.focusedWorkspace?.id === wsId
    readonly property bool active:   ws?.active ?? false
    readonly property bool urgent:   ws?.urgent ?? false
    readonly property bool occupied: (ws?.toplevels.values.length ?? 0) > 0

    implicitWidth: 34
    implicitHeight: Theme.pillHeight - 6

    Rectangle {
        anchors.fill: parent
        radius: Theme.pillRadius - 2
        color: root.focused ? Theme.rose
             : root.urgent  ? Theme.gold
             : mouse.containsMouse ? Theme.highlight
             : "transparent"
        Behavior on color { ColorAnimation { duration: 150 } }
    }

    Text {
        anchors.centerIn: parent
        text: root.icon
        color: (root.focused || root.urgent) ? Theme.bg
             : mouse.containsMouse ? Theme.fg
             : root.active ? Theme.fg
             : root.occupied ? Theme.subtle
             : Theme.muted
        font { family: Theme.font; pixelSize: Theme.fontSize + 2 }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: Hypr.focusWorkspace(root.wsId)
    }
}
