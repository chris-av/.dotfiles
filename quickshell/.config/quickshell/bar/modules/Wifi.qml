import QtQuick
import Quickshell.Networking
import qs
import qs.bar.components
import qs.bar.popups

//   NN%  — click to pick a network.
Pill {
    id: root

    readonly property var devices: Networking.devices.values
    readonly property var wifiDev:  devices.find(d => d.type === DeviceType.Wifi) ?? null
    readonly property var wiredDev: devices.find(d => d.type === DeviceType.Wired && d.connected) ?? null
    readonly property var network:  wifiDev?.networks.values.find(n => n.connected) ?? null
    readonly property int strength: Math.round((network?.signalStrength ?? 0) * 100)

    icon: network ? Icons.wifi : wiredDev ? Icons.ethernet : ""
    text: network ? " " + strength + "%"
        : wiredDev ? wiredDev.name
        : !Networking.wifiEnabled ? "Wi-Fi off " + Icons.warning
        : "Disconnected " + Icons.warning
    tint: Theme.gold
    tooltip: network ? network.name + " - " + wifiDev.name : ""

    onClicked: (button) => { if (button === Qt.LeftButton) menu.open = !menu.open }

    BarPopup {
        id: menu
        anchorItem: root
        WifiMenu { device: root.wifiDev; active: menu.visible }
    }
}
