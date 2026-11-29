import QtQuick
import QtQuick.Layouts
import Quickshell.Networking
import qs
import qs.bar.components

// Network picker. Scans while open.
//   connected      -> click to show Disconnect / Forget
//   known or open  -> click to connect
//   new + secured  -> click, type password, Enter
ColumnLayout {
    id: root

    property var  device          // WifiDevice
    property bool active: false   // popup visible

    property string selected: ""  // network name whose actions / password row is expanded
    property string error: ""

    // scanning while the menu is open
    Binding { target: root.device; property: "scannerEnabled"; value: root.active; when: root.device !== null }
    onActiveChanged: if (!active) { selected = ""; error = "" }

    readonly property var networks: (device?.networks.values ?? [])
        .filter(n => n.name !== "")
        .sort((a, b) => (b.connected - a.connected) || (b.signalStrength - a.signalStrength))

    function signalIcon(s) { return Icons.wifiStrength[Math.min(3, Math.floor(s * 4))] }
    function secured(n) { return n.security !== WifiSecurityType.Open && n.security !== WifiSecurityType.Owe }

    spacing: 4
    width: 320

    MenuHeader {
        Layout.fillWidth: true
        title: "Wi-Fi"
        checked: Networking.wifiEnabled
        onToggled: Networking.wifiEnabled = !Networking.wifiEnabled
    }

    Text {
        visible: root.error !== ""
        Layout.fillWidth: true
        text: root.error
        color: Theme.love
        wrapMode: Text.Wrap
        font { family: Theme.font; pixelSize: Theme.fontSize - 1 }
    }

    Text {
        visible: Networking.wifiEnabled && root.networks.length === 0
        text: "Scanning…"
        color: Theme.subtle
        font { family: Theme.font; pixelSize: Theme.fontSize - 1 }
    }

    Repeater {
        model: Networking.wifiEnabled ? root.networks : []
        delegate: ColumnLayout {
            id: entry
            required property var modelData
            readonly property var net: modelData
            readonly property bool expanded: root.selected === net.name
            Layout.fillWidth: true
            spacing: 2

            Connections {
                target: entry.net
                function onConnectionFailed(reason) {
                    root.error = "Couldn't connect to " + entry.net.name + ": " + ConnectionFailReason.toString(reason)
                    if (reason === ConnectionFailReason.NoSecrets) root.selected = entry.net.name
                }
                function onConnectedChanged() { if (entry.net.connected) { root.selected = ""; root.error = "" } }
            }

            MenuRow {
                Layout.fillWidth: true
                icon: root.signalIcon(entry.net.signalStrength)
                label: entry.net.name
                active: entry.net.connected
                detail: entry.net.stateChanging ? "…"
                      : entry.net.connected ? Icons.check
                      : root.secured(entry.net) ? Icons.lock : ""
                onClicked: {
                    root.error = ""
                    if (entry.net.connected || (!entry.net.known && root.secured(entry.net)))
                        root.selected = entry.expanded ? "" : entry.net.name
                    else
                        entry.net.connect()
                }
            }

            // actions for the connected network
            RowLayout {
                visible: entry.expanded && entry.net.connected
                Layout.leftMargin: 34
                spacing: 6
                MenuRow { implicitWidth: 110; label: "Disconnect"; onClicked: { entry.net.disconnect(); root.selected = "" } }
                MenuRow { implicitWidth: 90; label: "Forget"; tint: Theme.love; onClicked: { entry.net.forget(); root.selected = "" } }
            }

            // password prompt for a new secured network
            Rectangle {
                visible: entry.expanded && !entry.net.connected
                Layout.fillWidth: true
                Layout.leftMargin: 34
                implicitHeight: 30
                radius: 8
                color: Theme.surface
                border.width: 1
                border.color: pwd.activeFocus ? Theme.foam : Theme.highlight

                TextInput {
                    id: pwd
                    anchors.fill: parent
                    anchors.margins: 8
                    verticalAlignment: TextInput.AlignVCenter
                    echoMode: TextInput.Password
                    color: Theme.fg
                    font { family: Theme.font; pixelSize: Theme.fontSize }
                    focus: parent.visible
                    onVisibleChanged: if (visible) { text = ""; forceActiveFocus() }
                    onAccepted: if (text !== "") entry.net.connectWithPsk(text)
                    Keys.onEscapePressed: root.selected = ""

                    Text {
                        visible: pwd.text === ""
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Password, then Enter"
                        color: Theme.muted
                        font: pwd.font
                    }
                }
            }
        }
    }
}
