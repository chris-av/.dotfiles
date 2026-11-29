import QtQuick
import Quickshell.Hyprland
import qs

// Workspace strip. `persistent` ids are always shown; any other workspace
// appears while it exists (i.e. while it has windows or is focused).
Rectangle {
    id: root

    readonly property var persistent: [1, 2, 3, 8, 9]
    readonly property var icons: ({
        1: Icons.wsTerminal,
        2: Icons.wsCode,
        3: Icons.wsBrowser,
        8: Icons.wsSpotify,
        9: Icons.wsDiscord,
    })
    readonly property string defaultIcon: Icons.wsDefault

    readonly property var ids: {
        const set = new Set(persistent)
        for (const ws of Hyprland.workspaces.values)
            if (ws.id > 0) set.add(ws.id)       // skip special (negative) workspaces
        return Array.from(set).sort((a, b) => a - b)
    }

    implicitWidth: row.implicitWidth + 8
    implicitHeight: Theme.pillHeight
    radius: Theme.pillRadius
    color: Theme.surface

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 2

        Repeater {
            model: root.ids
            delegate: WorkspaceButton {
                required property int modelData
                wsId: modelData
                icon: root.icons[modelData] ?? root.defaultIcon
            }
        }
    }
}
