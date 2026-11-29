pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// CPU package temperature from /sys/class/thermal.
Singleton {
    id: root

    // thermal zone type to read (see `cat /sys/class/thermal/thermal_zone*/type`)
    property string zoneType: "x86_pkg_temp"
    property int    interval: 5000
    property int    criticalAt: 80

    property string zonePath: ""
    readonly property int  celsius: Math.round(parseInt(file.text()) / 1000) || 0
    readonly property bool critical: celsius >= criticalAt

    Process {
        running: true
        command: ["sh", "-c", "for z in /sys/class/thermal/thermal_zone*; do [ \"$(cat $z/type)\" = \"$1\" ] && echo $z && exit; done; echo /sys/class/thermal/thermal_zone0", "sh", root.zoneType]
        stdout: StdioCollector { onStreamFinished: root.zonePath = text.trim() }
    }

    FileView {
        id: file
        path: root.zonePath ? root.zonePath + "/temp" : ""
    }

    Timer {
        interval: root.interval; running: root.zonePath !== ""; repeat: true
        onTriggered: file.reload()
    }
}
