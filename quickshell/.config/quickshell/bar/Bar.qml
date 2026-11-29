import QtQuick
import Quickshell
import Quickshell.Wayland
import qs
import qs.bar.components
import qs.bar.modules

// The top bar, one per monitor.
// Layout lives HERE: add / remove / reorder modules in the three sections below.
// Wrap modules in a PillGroup to join them into one segment.
Scope {
    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: bar
            required property var modelData
            screen: modelData

            visible: BarState.visible
            WlrLayershell.namespace: "quickshell-topbar"
            WlrLayershell.layer: WlrLayer.Top
            anchors { top: true; left: true; right: true }
            implicitHeight: Theme.barHeight
            color: "transparent"

            Rectangle {
                anchors.fill: parent
                radius: Theme.barRadius
                color: Qt.alpha(Theme.bg, 0.85)

                // ── left ──
                Row {
                    anchors { left: parent.left; leftMargin: 0; verticalCenter: parent.verticalCenter }
                    spacing: Theme.sectionGap

                    Clock {}
                    PillGroup {
                        Temperature {}
                        Battery {}
                    }
                }

                // ── center ──
                Workspaces {
                    anchors.centerIn: parent
                }

                // ── right ──
                Row {
                    anchors { right: parent.right; rightMargin: 0; verticalCenter: parent.verticalCenter }
                    spacing: Theme.sectionGap

                    Recorder {}
                    PillGroup {
                        Wifi {}
                        Bluetooth {}
                    }
                    PillGroup {
                        Brightness {}
                        AudioOutput {}
                        AudioInput {}
                    }
                    Tray {}
                }
            }
        }
    }
}
