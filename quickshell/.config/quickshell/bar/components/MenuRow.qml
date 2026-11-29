import QtQuick
import QtQuick.Layouts
import qs

// A clickable row for popup menus: [icon] label ........ detail
Rectangle {
    id: row

    property string icon: ""
    property string label: ""
    property string detail: ""
    property color  tint: Theme.fg
    property bool   active: false     // e.g. connected network/device
    property bool   enabled: true

    signal clicked()

    implicitWidth: 300
    implicitHeight: 32
    radius: 8
    color: !enabled ? "transparent"
         : mouse.pressed ? Theme.highlight
         : mouse.containsMouse ? Theme.overlay
         : active ? Theme.surface : "transparent"
    opacity: enabled ? 1 : 0.5

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        spacing: 10

        Text {
            visible: row.icon !== ""
            text: row.icon
            color: row.active ? Theme.foam : row.tint
            font { family: Theme.font; pixelSize: Theme.fontSize + 1 }
        }
        Text {
            Layout.fillWidth: true
            text: row.label
            elide: Text.ElideRight
            color: row.active ? Theme.foam : row.tint
            font { family: Theme.font; pixelSize: Theme.fontSize; bold: row.active }
        }
        Text {
            visible: row.detail !== ""
            text: row.detail
            color: Theme.subtle
            font { family: Theme.font; pixelSize: Theme.fontSize - 1 }
        }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        enabled: row.enabled
        cursorShape: Qt.PointingHandCursor
        onClicked: row.clicked()
    }
}
