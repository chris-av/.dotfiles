import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.SystemTray
import qs
import qs.bar.components
import qs.bar.popups

// Background apps (Discord, Slack, ...).
// Left: activate · Right: app menu · Middle: secondary action.
Rectangle {
    id: root

    property int iconSize: 18
    property int spacing: 10

    visible: SystemTray.items.values.length > 0
    implicitWidth: row.implicitWidth + Theme.pillPadding * 2
    implicitHeight: Theme.pillHeight
    radius: Theme.pillRadius
    color: Theme.surface

    Row {
        id: row
        anchors.centerIn: parent
        spacing: root.spacing

        Repeater {
            model: SystemTray.items
            delegate: Item {
                id: entry
                required property SystemTrayItem modelData
                width: root.iconSize
                height: root.iconSize

                IconImage {
                    anchors.fill: parent
                    source: entry.modelData.icon
                    asynchronous: true
                }

                BarPopup {
                    id: menu
                    anchorItem: entry
                    TrayMenu {
                        rootMenu: entry.modelData.menu
                        active: menu.visible
                        onDone: menu.open = false
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                    cursorShape: Qt.PointingHandCursor
                    onClicked: (ev) => {
                        const item = entry.modelData
                        if (ev.button === Qt.RightButton || (ev.button === Qt.LeftButton && item.onlyMenu)) {
                            if (item.hasMenu) menu.open = !menu.open
                        } else if (ev.button === Qt.LeftButton) {
                            item.activate()
                        } else {
                            item.secondaryActivate()
                        }
                    }
                    onWheel: (ev) => entry.modelData.scroll(ev.angleDelta.y, false)
                }
            }
        }
    }
}
