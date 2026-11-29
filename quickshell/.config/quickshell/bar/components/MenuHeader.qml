import QtQuick
import QtQuick.Layouts
import qs

// Popup title with an optional on/off switch on the right.
RowLayout {
    id: header

    property string title: ""
    property bool   showToggle: true
    property bool   checked: false
    property string extraLabel: ""     // optional secondary action, e.g. "Scan"
    property bool   extraActive: false

    signal toggled()
    signal extraClicked()

    implicitWidth: 300
    spacing: 8

    Text {
        Layout.fillWidth: true
        text: header.title
        color: Theme.fg
        font { family: Theme.font; pixelSize: Theme.fontSize + 1; bold: true }
    }

    Rectangle {
        visible: header.extraLabel !== ""
        implicitWidth: extraText.implicitWidth + 16
        implicitHeight: 22
        radius: 11
        color: header.extraActive ? Theme.pine : (extraMouse.containsMouse ? Theme.overlay : Theme.surface)
        Text {
            id: extraText
            anchors.centerIn: parent
            text: header.extraLabel
            color: Theme.fg
            font { family: Theme.font; pixelSize: Theme.fontSize - 2; bold: true }
        }
        MouseArea { id: extraMouse; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: header.extraClicked() }
    }

    // switch
    Rectangle {
        visible: header.showToggle
        implicitWidth: 38
        implicitHeight: 22
        radius: 11
        color: header.checked ? Theme.foam : Theme.highlight
        Behavior on color { ColorAnimation { duration: 150 } }
        Rectangle {
            width: 16; height: 16; radius: 8
            y: 3
            x: header.checked ? parent.width - width - 3 : 3
            color: Theme.bg
            Behavior on x { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
        }
        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: header.toggled() }
    }
}
