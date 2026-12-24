pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import Quickshell.Services.Notifications

// The desktop notification daemon (org.freedesktop.Notifications).
// Only one daemon can own that name; another one running must exit before this takes over.
Singleton {
    id: root

    readonly property var tracked: server.trackedNotifications   // oldest first
    readonly property int count: tracked.values.length

    // Go to the app behind a notification.
    function activate(n) {
        // invoking an action usually destroys the notification, so read everything first
        const names = [n.desktopEntry, n.appName]
        const action = n.actions.find(a => a.identifier === "default")
        const closesItself = action && !n.resident

        if (action) action.invoke()
        if (!closesItself) n.dismiss()
        Hypr.focusApp(names)
    }

    function dismissAll() {
        for (const n of [...tracked.values]) n.dismiss()
    }

    NotificationServer {
        id: server
        keepOnReload: true
        bodySupported: true
        bodyMarkupSupported: true
        imageSupported: true
        actionsSupported: true

        onNotification: (n) => {
            n.tracked = true
            Hyprland.refreshToplevels()   // fresh focus history for activate()
        }
    }

    // `quickshell ipc call notifs dismissAll`
    IpcHandler {
        target: "notifs"
        function dismissAll(): void { root.dismissAll() }
    }
}
