import QtQuick

// Joins child Pills into one segment: only the outer corners are rounded
// (waybar-style grouped modules). Just put Pills / modules inside it.
Row {
    id: group
    spacing: 0

    function relayout() {
        const pills = []
        for (const c of children)
            if (c.visible && c.roundLeft !== undefined) pills.push(c)
        pills.forEach((p, i) => {
            p.roundLeft  = i === 0
            p.roundRight = i === pills.length - 1
        })
    }

    onChildrenChanged: relayout()
    Component.onCompleted: relayout()
}
