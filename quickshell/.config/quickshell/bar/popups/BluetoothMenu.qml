import QtQuick
import QtQuick.Layouts
import Quickshell.Bluetooth
import qs
import qs.bar.components

// Bluetooth manager: power, paired devices (click = connect/disconnect),
// and "Scan" to find and pair new ones.
ColumnLayout {
    id: root

    property var  adapter        // BluetoothAdapter
    property bool active: false  // popup visible

    readonly property var devices: (adapter?.devices.values ?? [])
    readonly property var paired: devices.filter(d => d.paired || d.bonded)
        .sort((a, b) => (b.connected - a.connected) || a.name.localeCompare(b.name))
    readonly property var others: devices.filter(d => !d.paired && !d.bonded && d.deviceName !== "")

    onActiveChanged: if (!active && adapter?.discovering) adapter.discovering = false

    function status(d) {
        if (d.pairing) return "pairing…"
        switch (d.state) {
        case BluetoothDeviceState.Connecting:    return "connecting…"
        case BluetoothDeviceState.Disconnecting: return "disconnecting…"
        case BluetoothDeviceState.Connected:
            return d.batteryAvailable ? Math.round(d.battery * 100) + "%" : Icons.check
        }
        return ""
    }

    spacing: 4
    width: 320

    MenuHeader {
        Layout.fillWidth: true
        title: "Bluetooth"
        checked: root.adapter?.enabled ?? false
        onToggled: if (root.adapter) root.adapter.enabled = !root.adapter.enabled
        extraLabel: root.adapter?.enabled ? (root.adapter.discovering ? "Scanning" : "Scan") : ""
        extraActive: root.adapter?.discovering ?? false
        onExtraClicked: root.adapter.discovering = !root.adapter.discovering
    }

    Text {
        visible: !root.adapter
        text: "No Bluetooth adapter"
        color: Theme.subtle
        font { family: Theme.font; pixelSize: Theme.fontSize - 1 }
    }

    Repeater {
        model: root.adapter?.enabled ? root.paired : []
        delegate: MenuRow {
            required property var modelData
            Layout.fillWidth: true
            icon: Icons.bluetooth
            label: modelData.name
            active: modelData.connected
            detail: root.status(modelData)
            onClicked: modelData.connected ? modelData.disconnect() : modelData.connect()
        }
    }

    Text {
        visible: (root.adapter?.discovering ?? false) && root.others.length > 0
        Layout.topMargin: 6
        text: "Available"
        color: Theme.subtle
        font { family: Theme.font; pixelSize: Theme.fontSize - 1; bold: true }
    }

    Repeater {
        model: root.adapter?.discovering ? root.others : []
        delegate: MenuRow {
            id: other
            required property var modelData
            Layout.fillWidth: true
            icon: Icons.bluetooth
            label: modelData.name
            detail: root.status(modelData)
            onClicked: { modelData.trusted = true; modelData.pair() }
            // connect as soon as pairing succeeds
            Connections {
                target: other.modelData
                function onPairedChanged() { if (other.modelData.paired) other.modelData.connect() }
            }
        }
    }
}
