pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland

// Thin wrapper over Hyprland dispatch. The Hyprland config is written in Lua,
// where `dispatch` takes a Lua expression (hl.dsp.*) rather than the classic syntax.
Singleton {
    function focusWorkspace(id) {
        if (Hyprland.usingLua)
            Hyprland.dispatch("hl.dsp.focus({ workspace = " + id + " })")
        else
            Hyprland.dispatch("workspace " + id)
    }
}
