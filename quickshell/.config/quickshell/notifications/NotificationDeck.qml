import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import qs
import qs.services

// Toast deck in the top right corner: the newest card in front, older ones peeking out
// below it. Hovering fans the deck out into a scrollable list and pauses the timeouts.
Scope {
    id: root

    readonly property int cardWidth: 360
    readonly property int margin: 10
    readonly property int gap: 8       // between fanned-out cards
    readonly property int peek: 8      // how far each older card sticks out
    readonly property int maxPeek: 2   // older cards visible while collapsed

    readonly property int count: Notifs.count

    // Open on the focused monitor and stay there until the deck is empty.
    function sync() {
        if (count === 0) {
            win.visible = false
        } else if (!win.visible) {
            const name = Hyprland.focusedMonitor?.name
            win.screen = Quickshell.screens.find(s => s.name === name) ?? Quickshell.screens[0]
            win.visible = true
        }
    }
    onCountChanged: sync()
    Component.onCompleted: sync()

    PanelWindow {
        id: win
        visible: false
        color: "transparent"

        WlrLayershell.namespace: "quickshell-notifications"
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
        exclusionMode: ExclusionMode.Normal   // sit below the bar, reserve nothing
        exclusiveZone: 0
        anchors { top: true; bottom: true; right: true }
        implicitWidth: root.cardWidth + root.margin * 2

        // the window is full height; only the deck itself takes input
        mask: Region { item: deck }

        Flickable {
            id: deck

            readonly property bool expanded: hover.hovered
            property int revision: 0   // bumped when cards come and go

            // natural height of every card, and its offset when fanned out; index = depth, 0 = newest
            readonly property var heights: {
                revision
                const out = []
                for (let i = cards.count - 1; i >= 0; i--)
                    out.push(cards.itemAt(i)?.implicitHeight ?? 0)
                return out
            }
            readonly property var offsets: {
                let y = 0
                return heights.map(h => { const at = y; y += h + root.gap; return at })
            }
            readonly property real frontHeight: heights[0] ?? 0

            x: root.margin
            y: root.margin
            width: root.cardWidth
            height: Math.min(contentHeight, win.height - root.margin * 2)
            contentWidth: width
            contentHeight: expanded
                ? heights.reduce((sum, h) => sum + h + root.gap, -root.gap)
                : frontHeight + Math.min(Math.max(cards.count - 1, 0), root.maxPeek) * root.peek
            interactive: expanded && contentHeight > height
            boundsBehavior: Flickable.StopAtBounds
            onExpandedChanged: if (!expanded) contentY = 0

            HoverHandler { id: hover; enabled: win.visible }

            Repeater {
                id: cards
                model: Notifs.tracked
                onItemAdded: deck.revision++
                onItemRemoved: deck.revision++

                delegate: NotificationCard {
                    id: card
                    required property var modelData
                    required property int index
                    readonly property int depth: cards.count - 1 - index

                    notif: modelData
                    expanded: deck.expanded
                    showContent: expanded || depth === 0

                    width: root.cardWidth
                    height: expanded ? implicitHeight : deck.frontHeight
                    x: slide * (root.cardWidth + root.margin)
                    y: expanded ? (deck.offsets[depth] ?? 0) : Math.min(depth, root.maxPeek) * root.peek
                    z: -depth
                    scale: expanded ? 1 : 1 - Math.min(depth, root.maxPeek) * 0.05
                    transformOrigin: Item.Bottom
                    opacity: expanded || depth <= root.maxPeek ? 1 : 0

                    Behavior on y       { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
                    Behavior on height  { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
                    Behavior on scale   { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
                    Behavior on opacity { NumberAnimation { duration: 180 } }
                }
            }
        }
    }
}
