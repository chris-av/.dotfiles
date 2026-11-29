pragma Singleton

import QtQuick
import Quickshell

// State shared by every bar instance (one per monitor).
Singleton {
    // Bar shows on startup; `quickshell ipc call topbar toggle` (SUPER+T) flips this.
    property bool visible: true
}
