pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// Screen backlight. Reads sysfs, writes through brightnessctl.
Singleton {
    id: root

    property string device: "intel_backlight"
    readonly property string base: "/sys/class/backlight/" + device

    readonly property int value: parseInt(cur.text()) || 0
    readonly property int max:   parseInt(maxFile.text()) || 1
    readonly property int percent: Math.round(value * 100 / max)

    // step in percent, e.g. +1 / -1
    function change(step) {
        Quickshell.execDetached(["brightnessctl", "-d", device, "set",
                                 Math.abs(step) + "%" + (step > 0 ? "+" : "-")])
    }

    FileView { id: maxFile; path: root.base + "/max_brightness" }
    FileView {
        id: cur
        path: root.base + "/brightness"
        watchChanges: true
        onFileChanged: reload()
    }
    // fallback for changes that don't raise inotify events (e.g. kernel/firmware keys)
    Timer { interval: 3000; running: true; repeat: true; onTriggered: cur.reload() }
}
