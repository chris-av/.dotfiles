import QtQuick
import qs
import qs.bar.components
import qs.services

//  On-air (red) /  Off-air — click to start/stop via screen-record.sh.
Pill {
    icon: Icons.recorder
    text: Recorder.recording ? "On-air" : "Off-air"
    tint: Recorder.recording ? Theme.love : Theme.fg
    onClicked: (button) => { if (button === Qt.LeftButton) Recorder.toggle() }
}
