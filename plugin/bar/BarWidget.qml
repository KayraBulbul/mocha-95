import QtQuick
import Quickshell
import qs.Commons as Commons
import qs.Ui

// Takes no room on the bar. While the theme's shell.toml sets
// `[controls] bar-cells = 1`, it paints a solid fill, a square outline around
// every widget, and a highlight on the inner edge, all parented to the bar strip.
BarWidget {
  id: root
  moduleName: "aura.mocha95"

  readonly property bool on: Commons.Style.styleNum("bar-cells", 0) > 0 || setting("force", false) === true
  // Every property these two functions read is a binding dependency, so the
  // cells follow widgets as they move, resize, come and go, without polling.
  readonly property Item strip: on ? findStrip() : null
  readonly property var cells: strip ? findCells(strip, 0, 0, 0) : []
  readonly property bool shown: cells.length > 0
  readonly property string edge: bar ? bar.position : ""

  // The bar strip is this widget's ancestor directly under the window's content.
  function findStrip() {
    var top = root.QsWindow.contentItem
    var item = root.parent
    while (item && item.parent !== top) item = item.parent
    return top ? item : null
  }

  // Where each widget slot (the items with a widgetKey) starts and ends along
  // the bar. Slots are not searched, so the tray's drawer stays one cell.
  function findCells(item, x, y, depth) {
    var found = []
    for (var i = 0; i < item.children.length; i++) {
      var child = item.children[i]
      // Our own layers first: reading their visible here would be a binding loop.
      if (child === fill || child === lines || !child.visible || child.opacity === 0) continue
      var cx = x + child.x, cy = y + child.y
      if ("widgetKey" in child) {
        if (child.width > 0 && child.height > 0) found.push(vertical
          ? { start: Math.round(cy), end: Math.round(cy + child.height) }
          : { start: Math.round(cx), end: Math.round(cx + child.width) })
      } else if (depth < 8) {
        found = found.concat(findCells(child, cx, cy, depth + 1))
      }
    }
    return found
  }

  // The bar keeps a margin at each end, which would leave a gap outside the
  // first and last cell. While the cells are drawn, the lists at the two ends
  // give it up, so the cells run from one screen edge to the other with their
  // widgets still centered in them. Turning off puts the bar's margins back.
  readonly property Item firstList: strip ? findList(strip, "left", 0) : null
  readonly property Item lastList: strip ? findList(strip, "right", 0) : null

  function findList(item, region, depth) {
    for (var i = 0; i < item.children.length; i++) {
      var child = item.children[i]
      if (child.region === region && "keys" in child) return child
      var found = depth < 8 ? findList(child, region, depth + 1) : null
      if (found) return found
    }
    return null
  }

  component NoMargin: Binding {
    value: 0
    when: root.on
    restoreMode: Binding.RestoreBindingOrValue
  }

  NoMargin { target: root.firstList ? root.firstList.anchors : null; property: root.vertical ? "topMargin" : "leftMargin" }
  NoMargin { target: root.lastList ? root.lastList.anchors : null; property: root.vertical ? "bottomMargin" : "rightMargin" }

  Rectangle {
    id: fill
    parent: root.strip || root
    // A clear bar takes its text color from the wallpaper, so it stays clear.
    visible: root.shown && !(root.bar && root.bar.transparent)
    anchors.fill: parent
    z: -1
    color: root.bar ? root.bar.background : Commons.Color.bar.background
  }

  Item {
    id: lines
    parent: root.strip || root
    visible: root.shown
    anchors.fill: parent
    z: 1

    Repeater {
      model: root.cells.length

      // One pixel longer than its widget, so neighbours share a line, but
      // never past the end of the bar, where the last cell's line would be lost.
      Rectangle {
        required property int index
        readonly property var cell: root.cells[index] || { start: 0, end: 0 }
        readonly property int length: Math.min(cell.end + 1, root.vertical ? lines.height : lines.width) - cell.start
        x: root.vertical ? 0 : cell.start
        y: root.vertical ? cell.start : 0
        width: root.vertical ? lines.width : length
        height: root.vertical ? length : lines.height
        color: "transparent"
        border.width: 1
        border.color: Commons.Color.muted
      }
    }

    Rectangle {
      x: root.edge === "left" ? parent.width - 1 : 0
      y: root.edge === "top" ? parent.height - 1 : 0
      width: root.vertical ? 1 : parent.width
      height: root.vertical ? parent.height : 1
      color: Commons.Color.accent
    }
  }
}
