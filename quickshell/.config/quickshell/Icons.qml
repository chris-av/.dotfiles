pragma Singleton

import QtQuick
import Quickshell

// Nerd Font glyphs, copied from the old waybar config.
// Kept as codepoints so they survive editors / copy-paste.
Singleton {
    function g(cp) { return String.fromCodePoint(cp) }

    readonly property string clock:       g(0xf017)
    readonly property string calendar:    g(0xf073)
    readonly property string thermometer: g(0xf2c9)
    readonly property string plug:        g(0xf1e6)
    readonly property var    battery: [0xf007a, 0xf007a, 0xf007b, 0xf007c, 0xf007d, 0xf007e,
                                       0xf007f, 0xf0080, 0xf0081, 0xf0082, 0xf0079].map(g)

    readonly property string recorder:    g(0xf03d)

    readonly property string wifi:        g(0xf1eb)
    readonly property var    wifiStrength: [0xf091f, 0xf0922, 0xf0925, 0xf0928].map(g)
    readonly property string ethernet:    g(0xf0201)
    readonly property string warning:     g(0x26a0)
    readonly property string lock:        g(0xf023)
    readonly property string check:       g(0xf00c)
    readonly property string back:        g(0xf060)
    readonly property string chevronRight: g(0xf054)
    readonly property string bluetooth:   g(0xf294)

    readonly property var    brightness: [0xf00de, 0xf00df, 0xf00e0].map(g)

    readonly property var    volume:     [0xf026, 0xf027, 0xf028].map(g)
    readonly property string volumeMuted: g(0xf026)
    readonly property string headphone:   g(0xf025)
    readonly property string phone:       g(0xf095)
    readonly property string car:         g(0xf1b9)
    readonly property string mic:         g(0xf130)
    readonly property string micMuted:    g(0xf036d)

    // workspaces
    readonly property string wsTerminal:  g(0xf489)
    readonly property string wsCode:      g(0xf44f)
    readonly property string wsBrowser:   g(0xf268)
    readonly property string wsSpotify:   g(0xf1bc)
    readonly property string wsDiscord:   g(0xf1ff)
    readonly property string wsDefault:   g(0xf1b2)
}
