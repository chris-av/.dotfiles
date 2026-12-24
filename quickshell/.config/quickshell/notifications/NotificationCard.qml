import QtQuick
import Quickshell
import Quickshell.Services.Notifications
import qs
import qs.services

// One notification. Position and stacking are set by NotificationDeck.
// Left: go to the app · Right / middle: dismiss.
Rectangle {
    id: card

    required property var notif
    property bool expanded: false      // deck is fanned out: show action buttons
    property bool showContent: true    // false for cards peeking out behind the front one
    property int  timeout: 5000        // critical notifications never time out

    readonly property bool critical: notif?.urgency === NotificationUrgency.Critical
    readonly property color accent: critical ? Theme.red : Theme.blue
    readonly property int padding: 12
    readonly property var buttons: (notif?.actions ?? []).filter(a => a.identifier !== "default" && a.text)

    // 1 = off screen to the right, 0 = in place
    property real slide: 1
    property var  afterClose: null

    // slide out, then run fn
    function close(fn) {
        if (afterClose) return
        afterClose = fn
        slideIn.stop()
        slideOut.start()
    }

    // icon: theme name, absolute path or url. Remote urls are never loaded.
    function iconSource(icon) {
        if (!icon) return ""
        if (icon.startsWith("/")) return "file://" + icon
        if (/^(file|image):/.test(icon)) return icon
        if (icon.includes("://")) return ""
        return Quickshell.iconPath(icon, true)
    }

    // keep <b> <i> <u> <br>, drop links, show anything else as literal text
    function cleanBody(text) {
        return text.trim()
            .replace(/<\/?a\b[^>]*>/gi, "")
            .replace(/<(?!\/?(?:b|i|u|br)\s*\/?>)/gi, "&lt;")
            .replace(/\n/g, "<br>")
    }

    implicitHeight: content.implicitHeight + padding * 2
    radius: Theme.popupRadius
    color: !showContent ? Theme.overlay : mouse.containsMouse && expanded ? Theme.surface : Theme.bg
    Behavior on color { ColorAnimation { duration: 150 } }
    border.width: 1
    border.color: critical ? Theme.red : Theme.highlight
    clip: true

    Component.onCompleted: slideIn.start()

    NumberAnimation {
        id: slideIn
        target: card; property: "slide"; to: 0
        duration: 260; easing.type: Easing.OutCubic
    }
    NumberAnimation {
        id: slideOut
        target: card; property: "slide"; to: 1
        duration: 140; easing.type: Easing.InCubic
        onFinished: if (card.notif) card.afterClose(card.notif)
    }

    Timer {
        id: expiry
        interval: card.timeout
        running: !card.critical && !card.expanded && !card.afterClose
        onTriggered: card.close(n => n.expire())
    }

    // the app replaced this notification's text: give it a full timeout again
    Connections {
        target: card.notif
        function onSummaryChanged() { if (expiry.running) expiry.restart() }
        function onBodyChanged()    { if (expiry.running) expiry.restart() }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        cursorShape: Qt.PointingHandCursor
        onClicked: (ev) => card.close(ev.button === Qt.LeftButton
            ? n => Notifs.activate(n)
            : n => n.dismiss())
    }

    Row {
        id: content
        x: card.padding
        y: card.padding
        width: card.width - card.padding * 2
        spacing: 12
        opacity: card.showContent ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: 150 } }

        Image {
            id: icon
            width: 44
            height: 44
            visible: source.toString() !== "" && status !== Image.Error
            source: card.iconSource(card.notif?.image)
                 || card.iconSource(card.notif?.appIcon)
                 || card.iconSource(DesktopEntries.heuristicLookup(card.notif?.desktopEntry || card.notif?.appName || "")?.icon)
            sourceSize { width: 88; height: 88 }
            fillMode: Image.PreserveAspectFit
            asynchronous: true
        }

        Column {
            width: parent.width - (icon.visible ? icon.width + parent.spacing : 0)
            spacing: 3

            Text {
                width: parent.width
                visible: text !== ""
                text: card.notif?.appName ?? ""
                textFormat: Text.PlainText
                color: card.accent
                elide: Text.ElideRight
                font { family: Theme.font; pixelSize: Theme.fontSize - 2 }
            }
            Text {
                width: parent.width
                visible: text !== ""
                text: card.notif?.summary ?? ""
                textFormat: Text.PlainText
                color: Theme.fg
                wrapMode: Text.Wrap
                maximumLineCount: 2
                elide: Text.ElideRight
                font { family: Theme.font; pixelSize: Theme.fontSize; bold: true }
            }
            Text {
                width: parent.width
                visible: text !== ""
                text: card.cleanBody(card.notif?.body ?? "")
                textFormat: Text.StyledText
                color: Theme.subtle
                wrapMode: Text.Wrap
                maximumLineCount: 4
                elide: Text.ElideRight
                font { family: Theme.font; pixelSize: Theme.fontSize - 1 }
            }

            Flow {
                width: parent.width
                topPadding: 5
                spacing: 6
                visible: card.expanded && card.buttons.length > 0

                Repeater {
                    model: card.buttons
                    delegate: Rectangle {
                        id: button
                        required property var modelData
                        width: Math.min(label.implicitWidth + 20, parent.width)
                        height: 26
                        radius: 6
                        color: buttonMouse.containsMouse ? Theme.highlight : Theme.overlay

                        Text {
                            id: label
                            anchors.centerIn: parent
                            width: Math.min(implicitWidth, button.width - 12)
                            text: button.modelData?.text ?? ""
                            textFormat: Text.PlainText
                            elide: Text.ElideRight
                            color: Theme.fg
                            font { family: Theme.font; pixelSize: Theme.fontSize - 2 }
                        }
                        MouseArea {
                            id: buttonMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: button.modelData.invoke()
                        }
                    }
                }
            }
        }
    }
}
