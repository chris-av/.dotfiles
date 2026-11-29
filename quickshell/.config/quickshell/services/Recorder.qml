pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// Is a screen recording running? Mirrors hypr/scripts/screen-record.sh,
// which records with wf-recorder.
Singleton {
    id: root

    property bool recording: false
    readonly property string script: Quickshell.env("HOME") + "/.config/hypr/scripts/screen-record.sh"

    function refresh() { check.running = true }
    function toggle()  { Quickshell.execDetached([script]) }

    Process {
        id: check
        command: ["pgrep", "-x", "wf-recorder"]
        onExited: (code) => root.recording = code === 0
    }

    Timer { interval: 2000; running: true; repeat: true; triggeredOnStart: true; onTriggered: root.refresh() }

    // `quickshell ipc call recorder refresh` for an instant update
    IpcHandler {
        target: "recorder"
        function refresh(): void { root.refresh() }
    }
}
