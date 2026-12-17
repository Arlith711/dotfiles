// This file manages the actual bar
import QtQml
import QtQuick
import Quickshell

PanelWindow { // Creates an invisible root bar for convenience purposes
  id: rootBar

  height: 30
  anchors { top: true; right: true; left: true }
  margins { top: 8; right: 8; left: 8 } // Pixels between the screen border and the bar.
  // If you increase the top margin, you should increase the height of the invisible bar above
  color: "transparent" // Obviously makes the bar transgender (they're everywhere, grr)

  Rectangle { // Creates a white rectangle for clock/date
    id: centerBar
    radius: 8 // Modifies the roundness of the corners
    implicitHeight: rootBar.height // Makes this clock/date rectangle height equal to the root bar
    implicitWidth: time.width + 24 // Makes the white rectangle take the width of the clock/date in the Time.qml file + 24 pixels
    color: "white"
    anchors { horizontalCenter: parent.horizontalCenter } // Horizontally centers this rectangle based on the root bar

    Time { // Invoke the Time.qml file. We use 'Time' as an Object because the clock/date file is name Time
      id: time // Gives the Time.qml file an id in this Bar.qml file so the Rectangle above takes the width of the clock/date
      anchors {
        verticalCenter: parent.verticalCenter // Vertically center the clock/date text based on the linked white rectangle 
        horizontalCenter: parent.horizontalCenter // Same but Horizontally
      }
    }
  }

  Rectangle { // Creates a white rectangle for the Logo
    id: leftBar
    radius: 8 // Roundness of the corners
    implicitHeight: rootBar.height; width: logo.width // Height = root bar height; Width = Logo width

    Logo { // Invokes Logo.qml file
      id: logo // id to be referenced 
      anchors { verticalCenter: parent.verticalCenter } // Vertically centers bla bla bla
    }
  }

  Rectangle { // Creates a white rectangle for workspaces widget
    id: notLeftBar
    radius: 8 // Roundess of corners
    implicitHeight: rootBar.height; width: works.width + 24 // Height = root bar height; width = workspaces width + 24 pixels
    color: "white"
    anchors {
      verticalCenter: parent.verticalCenter // Vertically centers workspaces based on root bar vertical center
      left: leftBar.right // Puts workspaces to the right of the Logo
      leftMargin: 8 // Margin of 8 pixels between workspaces and logo
    }

    Works { // Invoke Works.qml
      id: works

      anchors {
        verticalCenter: parent.verticalCenter // Vertically centers workspaces based on root bar's vertical center
        horizontalCenter: parent.horizontalCenter // Same but horizontaly. Don't ask me why some widgets need manual horizontal centering  ̄\_ (ツ)_/ ̄
      }
    }
  }
  Rectangle {
    id: rightBar
    radius: 8
    implicitHeight: rootBar.height
    implicitWidth: textMenu.width + 24
    color: "white"
    anchors {
      verticalCenter: parent.verticalCenter
      right: parent.right
    }
    // x: 1200

    Text { id: textMenu; anchors { centerIn: parent } text: "  " }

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
        adjustment: All
      }

      Rectangle {
        anchors { fill: parent }
        radius: 8
        color: "white"
      }
    }
  }
}
