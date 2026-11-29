import QtQuick
import Quickshell.Bluetooth
import qs
import qs.bar.components
import qs.bar.popups

//  on/off,  N when connected — click to manage devices.
Pill {
    id: root

    readonly property var adapter: Bluetooth.defaultAdapter
    readonly property var connected: (adapter?.devices.values ?? []).filter(d => d.connected)

    icon: Icons.bluetooth
    text: !adapter?.enabled ? "off" : connected.length > 0 ? connected.length : "on"
    tint: adapter?.enabled ? Theme.foam : Theme.muted
    tooltip: connected.map(d => d.name).join("\n")

    onClicked: (button) => { if (button === Qt.LeftButton) menu.open = !menu.open }

    BarPopup {
        id: menu
        anchorItem: root
        BluetoothMenu { adapter: root.adapter; active: menu.visible }
    }
}
