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

    // Focus the most recently used window of an app.
    //   names  desktop entry ids / app names, best guess first
    // Returns false when no window matches.
    function focusApp(names) {
        const wanted = []
        for (const name of names) {
            if (!name) continue
            const entry = DesktopEntries.heuristicLookup(name)
            wanted.push(name, name.replace(/\s+/g, "-"), entry?.startupClass, entry?.id)
        }
        const ids = wanted.filter(w => w).map(w => w.toLowerCase().replace(/\.desktop$/, ""))
        const tail = s => s.split(".").pop()   // org.mozilla.firefox -> firefox

        const windows = Hyprland.toplevels.values.filter(t => t.wayland).map(t => ({
            toplevel: t.wayland,
            order: t.lastIpcObject?.focusHistoryID ?? 9999,
            classes: [t.lastIpcObject?.class, t.lastIpcObject?.initialClass, t.wayland.appId]
                .filter(c => c).map(c => c.toLowerCase()),
        })).sort((a, b) => a.order - b.order)

        for (const same of [(c, id) => c === id, (c, id) => tail(c) === tail(id)]) {
            for (const id of ids) {
                const hit = windows.find(w => w.classes.some(c => same(c, id)))
                if (hit) { hit.toplevel.activate(); return true }
            }
        }
        return false
    }
}
