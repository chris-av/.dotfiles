import QtQuick
import qs
import qs.bar.components
import qs.services

// NN°C   — turns red at Temperature.criticalAt.
Pill {
    text: Temperature.celsius + "°C " + Icons.thermometer
    tint: Temperature.critical ? Theme.love : Theme.fg
    interactive: false
}
