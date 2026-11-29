pragma Singleton

import QtQuick
import Quickshell

// Shared, fully opaque palette (Rosé Pine) + sizing for the bar.
// Change colors / sizes here and every bar module follows.
Singleton {
    // base surfaces
    readonly property color bg:       "#191724"   // bar background
    readonly property color surface:  "#26233a"   // pill background
    readonly property color overlay:  "#332f4a"   // pill hover / popup rows
    readonly property color highlight:"#403d52"   // pill pressed / borders
    readonly property color border:   "#2a273f"

    // text
    readonly property color fg:       "#e0def4"
    readonly property color subtle:   "#908caa"
    readonly property color muted:    "#6e6a86"

    // accents
    readonly property color love:     "#eb6f92"
    readonly property color gold:     "#f6c177"
    readonly property color rose:     "#ebbcba"
    readonly property color pine:     "#31748f"
    readonly property color foam:     "#9ccfd8"
    readonly property color iris:     "#c4a7e7"

    // fonts
    readonly property string font:    "JetBrainsMono Nerd Font"
    readonly property int fontSize:   13

    // bar geometry
    readonly property int barHeight:    40
    readonly property int barMargin:    8
    readonly property int barRadius:    12
    readonly property int pillHeight:   30
    readonly property int pillRadius:   10
    readonly property int pillPadding:  10
    readonly property int sectionGap:   8
}
