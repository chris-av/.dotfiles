import QtQuick
import Quickshell
import Quickshell.Services.Pipewire
import qs
import qs.bar.components

// Speaker volume. Click: mute · scroll: ±step% · right click: pavucontrol.
Pill {
    id: root

    property int step: 5
    property string mixer: "pavucontrol"

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property real volume: sink?.audio?.volume ?? 0
    readonly property bool muted: sink?.audio?.muted ?? false
    readonly property int pct: Math.round(volume * 100)

    // icon by device type (waybar "format-icons"), else by volume level
    readonly property string deviceIcon: {
        const p = sink?.properties ?? {}
        const ff = p["device.form-factor"] ?? p["device.form_factor"] ?? ""
        const icon = p["device.icon-name"] ?? p["device.icon_name"] ?? ""
        const bus = p["device.bus"] ?? ""
        if (["headphone", "headset", "hands-free"].includes(ff) || /headphone|headset/.test(icon) || bus === "bluetooth")
            return Icons.headphone
        if (["phone", "portable"].includes(ff)) return Icons.phone
        if (ff === "car") return Icons.car
        return Icons.volume[Math.min(2, Math.floor(pct / 34))]
    }

    PwObjectTracker { objects: root.sink ? [root.sink] : [] }

    icon: muted ? Icons.volumeMuted : deviceIcon
    text: muted ? "Muted" : pct + "%"
    tint: Theme.foam

    onClicked: (button) => {
        if (button === Qt.LeftButton && sink?.audio) sink.audio.muted = !muted
        else if (button === Qt.RightButton) Quickshell.execDetached([mixer, "--tab=3"])
    }
    onScrolled: (steps) => {
        if (sink?.audio) sink.audio.volume = Math.max(0, Math.min(1, volume + steps * step / 100))
    }
}
