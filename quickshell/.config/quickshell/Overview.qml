import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import qs
import qs.services

// Workspace overview: a centered grid of every workspace with live window previews.
// Toggle: `quickshell ipc call overview toggle` (SUPER+W). Click a workspace to jump to it,
// Esc or click the backdrop to close.
Scope {
    id: root

    property bool open: false

    // same set the bar shows: persistent ids + any other existing workspace
    readonly property var persistent: [1, 2, 3, 8, 9]
    readonly property var ids: {
        const set = new Set(persistent)
        for (const ws of Hyprland.workspaces.values)
            if (ws.id > 0) set.add(ws.id)
        return Array.from(set).sort((a, b) => a - b)
    }

    readonly property int columns: Math.min(ids.length, 4)
    readonly property int tileWidth: 420
    readonly property int gap: 16

    function toggle() { open ? hide() : show() }
    function show() {
        Hyprland.refreshToplevels()
        Hyprland.refreshWorkspaces()
        open = true
    }
    function hide() { open = false }

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: win
            required property var modelData
            screen: modelData

            readonly property var hyprMonitor: Hyprland.monitorFor(modelData)
            // only show on the monitor that has focus
            visible: root.open && Hyprland.focusedMonitor === hyprMonitor

            WlrLayershell.namespace: "quickshell-overview"
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
            exclusionMode: ExclusionMode.Ignore
            anchors { top: true; bottom: true; left: true; right: true }
            color: "transparent"

            // tiles share the focused monitor's aspect ratio
            readonly property real aspect: hyprMonitor ? hyprMonitor.height / hyprMonitor.width : 9 / 16
            readonly property int tileHeight: Math.round(root.tileWidth * aspect)

            Rectangle {
                anchors.fill: parent
                color: Qt.alpha(Theme.bg, 0.55)

                MouseArea { anchors.fill: parent; onClicked: root.hide() }
            }

            Item {
                anchors.fill: parent
                focus: true
                Keys.onEscapePressed: root.hide()
            }

            Rectangle {
                anchors.centerIn: parent
                width: grid.width + root.gap * 2
                height: grid.height + root.gap * 2
                radius: Theme.popupRadius
                color: Qt.alpha(Theme.bg, 0.9)
                border.width: 1
                border.color: Theme.highlight

                MouseArea { anchors.fill: parent }   // swallow clicks between tiles

                Grid {
                    id: grid
                    anchors.centerIn: parent
                    columns: root.columns
                    spacing: root.gap

                    Repeater {
                        model: win.visible ? root.ids : []

                        delegate: Rectangle {
                            id: tile
                            required property int modelData
                            readonly property var ws: Hyprland.workspaces.values.find(w => w.id === modelData) ?? null
                            readonly property bool focused: Hyprland.focusedWorkspace?.id === modelData
                            readonly property var mon: ws?.monitor ?? win.hyprMonitor
                            // logical size of the workspace's monitor, letterboxed into the tile
                            readonly property real monW: mon ? mon.width / mon.scale : 1920
                            readonly property real monH: mon ? mon.height / mon.scale : 1080
                            readonly property real k: Math.min(width / monW, height / monH)

                            width: root.tileWidth
                            height: win.tileHeight
                            radius: 8
                            clip: true
                            color: hover.containsMouse ? Theme.overlay : Theme.surface
                            border.width: focused ? 2 : 1
                            border.color: focused ? Theme.rose : Theme.border

                            Item {
                                id: canvas
                                width: tile.monW * tile.k
                                height: tile.monH * tile.k
                                anchors.centerIn: parent

                                Repeater {
                                    model: tile.ws ? tile.ws.toplevels.values : []
                                    delegate: Item {
                                        required property var modelData
                                        readonly property var ipc: modelData.lastIpcObject
                                        visible: ipc?.at !== undefined && !(ipc?.hidden ?? false)
                                        x: ((ipc?.at?.[0] ?? 0) - (tile.mon?.x ?? 0)) * tile.k
                                        y: ((ipc?.at?.[1] ?? 0) - (tile.mon?.y ?? 0)) * tile.k
                                        width:  (ipc?.size?.[0] ?? 0) * tile.k
                                        height: (ipc?.size?.[1] ?? 0) * tile.k
                                        z: (ipc?.floating ?? false) ? 1 : 0

                                        Rectangle {
                                            anchors.fill: parent
                                            radius: 4
                                            color: Theme.overlay
                                            border.width: 1
                                            border.color: Theme.highlight
                                            clip: true

                                            ScreencopyView {
                                                anchors.fill: parent
                                                captureSource: modelData.wayland
                                                live: true
                                            }
                                        }
                                    }
                                }
                            }

                            Text {
                                anchors { left: parent.left; top: parent.top; margins: 6 }
                                text: tile.modelData
                                color: tile.focused ? Theme.rose : Theme.fg
                                font { family: Theme.font; pixelSize: Theme.fontSize; bold: true }
                                style: Text.Outline
                                styleColor: Theme.bg
                            }

                            MouseArea {
                                id: hover
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    Hypr.focusWorkspace(tile.modelData)
                                    root.hide()
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
