import QtQuick
import QtQuick.Layouts
import Quickshell
import qs

// One bar segment: [icon text]. Every module is built from this.
//   tint        color of icon + text
//   roundLeft / roundRight   set automatically by PillGroup
//   tooltip     optional hover text
//   clicked(button) / scrolled(steps)   steps: +1 up, -1 down
Item {
    id: root

    property string icon: ""
    property string text: ""
    property color  tint: Theme.fg
    property bool   roundLeft:  true
    property bool   roundRight: true
    property bool   interactive: true
    property string tooltip: ""
    readonly property bool hovered: mouse.containsMouse

    default property alias content: extra.data   // extra items appended after the text

    signal clicked(int button)
    signal scrolled(int steps)

    implicitHeight: Theme.pillHeight
    implicitWidth:  row.implicitWidth + Theme.pillPadding * 2

    Rectangle {
        id: bg
        anchors.fill: parent
        topLeftRadius:     root.roundLeft  ? Theme.pillRadius : 0
        bottomLeftRadius:  root.roundLeft  ? Theme.pillRadius : 0
        topRightRadius:    root.roundRight ? Theme.pillRadius : 0
        bottomRightRadius: root.roundRight ? Theme.pillRadius : 0
        color: !root.interactive ? "transparent"
             : mouse.pressed      ? Theme.highlight
             : mouse.containsMouse ? Theme.overlay
             : "transparent"
        Behavior on color { ColorAnimation { duration: 150 } }
    }

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 6

        Text {
            visible: root.icon !== ""
            text: root.icon
            color: root.tint
            font { family: Theme.font; pixelSize: Theme.fontSize + 1; bold: true }
        }
        Text {
            visible: root.text !== ""
            text: root.text
            color: root.tint
            font { family: Theme.font; pixelSize: Theme.fontSize; bold: true }
        }
        RowLayout { id: extra; spacing: 6; visible: children.length > 0 }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        cursorShape: root.interactive ? Qt.PointingHandCursor : Qt.ArrowCursor

        property int wheelAccum: 0
        onClicked: (ev) => root.clicked(ev.button)
        onWheel: (ev) => {
            // accumulate so touchpads don't fire a step per pixel
            wheelAccum += ev.angleDelta.y
            while (Math.abs(wheelAccum) >= 120) {
                const step = wheelAccum > 0 ? 1 : -1
                root.scrolled(step)
                wheelAccum -= step * 120
            }
        }
    }

    // hover tooltip
    Timer { id: tipDelay; interval: 500; running: mouse.containsMouse && root.tooltip !== "" }
    BarPopup {
        anchorItem: root
        open: mouse.containsMouse && root.tooltip !== "" && !tipDelay.running
        grabFocus: false
        Text {
            text: root.tooltip
            color: Theme.fg
            font { family: Theme.font; pixelSize: Theme.fontSize - 1 }
        }
    }
}
