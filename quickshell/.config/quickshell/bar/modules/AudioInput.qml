import QtQuick
import Quickshell
import Quickshell.Services.Pipewire
import qs
import qs.bar.components

// Microphone volume. Click: mute · scroll: ±step% · right click: pavucontrol.
Pill {
    id: root

    property int step: 5
    property string mixer: "pavucontrol"

    readonly property var source: Pipewire.defaultAudioSource
    readonly property real volume: source?.audio?.volume ?? 0
    readonly property bool muted: source?.audio?.muted ?? false

    PwObjectTracker { objects: root.source ? [root.source] : [] }

    icon: muted ? Icons.micMuted : Icons.mic
    text: muted ? "Muted" : Math.round(volume * 100) + "%"
    tint: Theme.iris

    onClicked: (button) => {
        if (button === Qt.LeftButton && source?.audio) source.audio.muted = !muted
        else if (button === Qt.RightButton) Quickshell.execDetached([mixer, "--tab=4"])
    }
    onScrolled: (steps) => {
        if (source?.audio) source.audio.volume = Math.max(0, Math.min(1, volume + steps * step / 100))
    }
}
