import QtQuick
import qs
import qs.bar.components
import qs.services

// <icon> NN%   — scroll to adjust.
Pill {
    property int step: 1

    readonly property int pct: Brightness.percent
    icon: Icons.brightness[Math.min(Icons.brightness.length - 1, Math.floor(pct / (100 / Icons.brightness.length)))]
    text: pct + "%"
    tint: Theme.fg
    onScrolled: (steps) => Brightness.change(steps * step)
}
