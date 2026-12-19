import QtQuick
import QtQuick.Layouts
// import QtQuick.Controls
import Quickshell

Item {

  property string fontx: "CaskaydiaMono Nerd Font"
  property string fontj: "JetbrainsMono Nerd Font"

  Text {
    id: textMenu
    anchors { centerIn: parent }
    text: "  "
    font { family: fontx; pixelSize: 18 }
  }

  MouseArea {
    anchors.fill: parent
    onClicked: menu.visible = !menu.visible
  }

  PopupWindow {
    id: menu
    implicitWidth: 200
    implicitHeight: 200
    visible: false
    grabFocus: true
    color: "transparent"

    anchor {
      item: rightBar
      edges: Edges.Bottom | Edges.Right // Is anchored to the [bottom right] of the 'button'
      gravity: Edges.Bottom | Edges.Left // Opens to the [bottom left] ?
      margins { top: 38 } // It seems that (top) margin.s only takes effect beginning at 30
      // adjustment: All
    }

    Rectangle {
      anchors { fill: parent }
      radius: 8
      color: "white"
    }
  }
}
