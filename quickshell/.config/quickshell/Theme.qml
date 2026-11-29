pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// Shared palette + sizing for all quickshell windows.
//
// Colors follow the desktop theme: select-wallpaper.sh copies the active kitty theme to
// ~/.config/kitty/tmp/current-theme.conf, which is watched here. Every color below is
// derived from that file's background / foreground / color0-15, so it updates live.
// If the file is missing, the Rosé Pine defaults are used.
Singleton {
    id: root

    readonly property string paletteFile: Quickshell.env("HOME") + "/.config/kitty/tmp/current-theme.conf"

    // ── raw palette (ANSI names mean the same thing in every theme) ──
    readonly property color bg:      c("background")
    readonly property color fg:      c("foreground")
    readonly property color red:     c("color1")
    readonly property color green:   c("color2")
    readonly property color yellow:  c("color3")
    readonly property color blue:    c("color4")
    readonly property color magenta: c("color5")
    readonly property color cyan:    c("color6")

    // ── derived, always opaque (blend fg into bg; works for light and dark themes) ──
    readonly property color surface:   Qt.tint(bg, Qt.alpha(fg, 0.065))  // pill background
    readonly property color overlay:   Qt.tint(bg, Qt.alpha(fg, 0.13))   // pill hover / popup rows
    readonly property color highlight: Qt.tint(bg, Qt.alpha(fg, 0.20))   // pill pressed / borders
    readonly property color border:    Qt.tint(bg, Qt.alpha(fg, 0.09))
    readonly property color subtle:    Qt.tint(fg, Qt.alpha(bg, 0.40))   // secondary text
    readonly property color muted:     Qt.tint(fg, Qt.alpha(bg, 0.57))   // dim text

    // ── role names used by the bar modules (match Rosé Pine's naming) ──
    readonly property color love: red
    readonly property color pine: green
    readonly property color gold: yellow
    readonly property color foam: blue
    readonly property color iris: magenta
    readonly property color rose: cyan

    // fonts
    readonly property string font:    "JetBrainsMono Nerd Font"
    readonly property int fontSize:   13

    // bar geometry
    readonly property int barHeight:    30
    readonly property int barMargin:    0
    readonly property int barRadius:    0
    readonly property int pillHeight:   barHeight
    readonly property int pillRadius:   0
    readonly property int popupRadius:  10
    readonly property int pillPadding:  10
    readonly property int sectionGap:   8

    // ── palette loading ──
    readonly property var defaults: ({   // Rosé Pine
        background: "#191724", foreground: "#e0def4",
        color1: "#eb6f92", color2: "#31748f", color3: "#f6c177",
        color4: "#9ccfd8", color5: "#c4a7e7", color6: "#ebbcba",
    })
    property var palette: ({})

    function c(key) { return palette[key] ?? defaults[key] }

    function parse(text) {
        const out = {}
        for (const line of text.split("\n")) {
            const m = line.trim().match(/^(background|foreground|selection_background|color\d+)\s+(#[0-9a-fA-F]{6})\b/)
            if (m) out[m[1]] = m[2]
        }
        return out
    }

    function reload() { file.reload() }

    FileView {
        id: file
        path: root.paletteFile
        watchChanges: true
        onFileChanged: reload()
        onLoaded: debounce.restart()
        onLoadFailed: root.palette = ({})
    }

    // the script rewrites the file in place; wait for it to settle and ignore partial reads
    Timer {
        id: debounce
        interval: 150
        onTriggered: {
            const p = root.parse(file.text())
            if (p.background && p.foreground) root.palette = p
        }
    }

    // `quickshell ipc call theme reload`
    IpcHandler {
        target: "theme"
        function reload(): void { root.reload() }
    }
}
