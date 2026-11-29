import QtQuick
import Quickshell
import qs

// Opaque popup anchored below a bar item.
//   anchorItem  the item to hang under (usually the Pill)
//   open        bind or set to show/hide
//   grabFocus   true for menus: takes keyboard focus, closes on outside click
// Put the popup content directly inside; it sizes itself to the content.
PopupWindow {
    id: popup

    property Item anchorItem
    property bool open: false
    property int  padding: 10
    default property alias content: body.data

    grabFocus: true
    visible: open
    color: "transparent"

    anchor.item: anchorItem
    anchor.edges: Edges.Bottom
    anchor.gravity: Edges.Bottom
    anchor.margins.top: 6
    anchor.adjustment: PopupAdjustment.All

    implicitWidth:  body.childrenRect.width  + padding * 2
    implicitHeight: body.childrenRect.height + padding * 2

    // grabFocus popups are dismissed by the compositor on outside click
    // (only assign when needed so bound `open` expressions, e.g. tooltips, keep their binding)
    onVisibleChanged: if (!visible && open) open = false

    Rectangle {
        anchors.fill: parent
        color: Theme.bg
        radius: Theme.popupRadius
        border.width: 1
        border.color: Theme.highlight

        Item {
            id: body
            x: popup.padding
            y: popup.padding
            width: childrenRect.width
            height: childrenRect.height
        }
    }
}
