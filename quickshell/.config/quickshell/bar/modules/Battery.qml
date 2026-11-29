import QtQuick
import Quickshell.Services.UPower
import qs
import qs.bar.components

// <icon> NN%   — click to toggle time remaining (waybar format-alt).
Pill {
    id: root

    property int warningAt: 30
    property int criticalAt: 20
    property bool showTime: false

    readonly property var dev: UPower.displayDevice
    readonly property int capacity: dev ? Math.round(dev.percentage <= 1 ? dev.percentage * 100 : dev.percentage) : 0
    readonly property bool charging: dev && dev.state === UPowerDeviceState.Charging
    readonly property bool plugged: !UPower.onBattery
    readonly property string levelIcon: Icons.battery[Math.min(10, Math.round(capacity / 10))]

    function fmtTime(sec) {
        if (!sec || sec <= 0) return "--"
        const h = Math.floor(sec / 3600), m = Math.floor((sec % 3600) / 60)
        return h + "h " + (m < 10 ? "0" : "") + m + "m"
    }

    visible: dev && dev.isPresent
    icon: showTime ? "" : ((charging || plugged) ? Icons.plug : levelIcon)
    text: showTime
        ? fmtTime(charging ? dev.timeToFull : dev.timeToEmpty) + " " + levelIcon
        : capacity + "%"
    tint: (!plugged && capacity <= criticalAt) ? Theme.love
        : (!plugged && capacity <= warningAt) ? Theme.gold
        : Theme.foam

    onClicked: (button) => { if (button === Qt.LeftButton) showTime = !showTime }
}
