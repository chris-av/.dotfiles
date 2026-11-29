import QtQuick
import QtQuick.Layouts
import qs

// Month calendar (replaces waybar's clock tooltip). Today is highlighted.
ColumnLayout {
    id: root

    property date date: new Date()
    property int  firstDayOfWeek: 0   // 0 = Sunday, 1 = Monday

    readonly property int year:  date.getFullYear()
    readonly property int month: date.getMonth()
    readonly property int today: date.getDate()

    // 42 cells (6 weeks); each { day, inMonth }
    readonly property var cells: {
        const first = new Date(year, month, 1)
        const offset = (first.getDay() - firstDayOfWeek + 7) % 7
        const out = []
        for (let i = 0; i < 42; i++) {
            const d = new Date(year, month, 1 - offset + i)
            out.push({ day: d.getDate(), inMonth: d.getMonth() === month })
        }
        return out
    }

    spacing: 6

    Text {
        Layout.alignment: Qt.AlignHCenter
        text: Qt.formatDate(root.date, "yyyy MMMM")
        color: Theme.gold
        font { family: Theme.font; pixelSize: Theme.fontSize + 2; bold: true }
    }

    Grid {
        columns: 7
        spacing: 2

        Repeater {
            model: 7
            delegate: Text {
                required property int index
                width: 30
                horizontalAlignment: Text.AlignHCenter
                text: ["Su", "Mo", "Tu", "We", "Th", "Fr", "Sa"][(index + root.firstDayOfWeek) % 7]
                color: Theme.subtle
                font { family: Theme.font; pixelSize: Theme.fontSize - 1; bold: true }
            }
        }

        Repeater {
            model: root.cells
            delegate: Rectangle {
                required property var modelData
                readonly property bool isToday: modelData.inMonth && modelData.day === root.today
                width: 30
                height: 24
                radius: 6
                color: isToday ? Theme.rose : "transparent"
                Text {
                    anchors.centerIn: parent
                    text: parent.modelData.day
                    color: parent.isToday ? Theme.bg : parent.modelData.inMonth ? Theme.fg : Theme.muted
                    font { family: Theme.font; pixelSize: Theme.fontSize - 1; bold: parent.isToday }
                }
            }
        }
    }
}
