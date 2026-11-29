import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import qs
import qs.bar.components

// Themed menu for a tray app (the app's own entries, e.g. "Quit Discord").
// Submenus open in place with a "Back" row.
ColumnLayout {
    id: root

    property var  rootMenu            // SystemTrayItem.menu
    property bool active: false       // popup visible
    signal done()                     // an entry was triggered -> close popup

    property var stack: []            // submenu entries we navigated into
    readonly property var current: stack.length > 0 ? stack[stack.length - 1] : rootMenu

    onActiveChanged: if (!active) stack = []

    spacing: 2
    width: 240

    QsMenuOpener { id: opener; menu: root.current }

    MenuRow {
        visible: root.stack.length > 0
        Layout.fillWidth: true
        icon: Icons.back
        label: "Back"
        tint: Theme.subtle
        onClicked: root.stack = root.stack.slice(0, -1)
    }

    Repeater {
        model: opener.children
        delegate: Item {
            id: entry
            required property var modelData
            Layout.fillWidth: true
            implicitHeight: modelData.isSeparator ? 9 : row.implicitHeight

            Rectangle {
                visible: entry.modelData.isSeparator
                anchors.centerIn: parent
                width: parent.width - 16
                height: 1
                color: Theme.highlight
            }

            MenuRow {
                id: row
                visible: !entry.modelData.isSeparator
                width: parent.width
                enabled: entry.modelData.enabled
                label: entry.modelData.text.replace(/_([^_])/g, "$1")   // strip mnemonic underscores
                icon: entry.modelData.checkState === Qt.Checked ? Icons.check : ""
                detail: entry.modelData.hasChildren ? Icons.chevronRight : ""
                onClicked: {
                    if (entry.modelData.hasChildren) {
                        root.stack = root.stack.concat([entry.modelData])
                    } else {
                        entry.modelData.triggered()
                        root.done()
                    }
                }
            }
        }
    }
}
