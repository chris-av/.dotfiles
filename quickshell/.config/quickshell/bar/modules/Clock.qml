import QtQuick
import Quickshell
import qs
import qs.bar.components
import qs.bar.popups

//  hh:mm AP   ddd, yyyy-MM-dd   — hover for a calendar.
Pill {
    id: root

    property string timeFormat: "hh:mm AP"
    property string dateFormat: "ddd, yyyy-MM-dd"

    SystemClock { id: clock; precision: SystemClock.Minutes }

    icon: Icons.clock
    text: Qt.formatDateTime(clock.date, timeFormat) + "  " + Icons.calendar + " "
        + Qt.formatDateTime(clock.date, dateFormat)
    tint: Theme.gold
    interactive: false

    Timer { id: hoverDelay; interval: 400; running: root.hovered }
    BarPopup {
        anchorItem: root
        grabFocus: false
        open: root.hovered && !hoverDelay.running
        CalendarPopup { date: clock.date }
    }
}
