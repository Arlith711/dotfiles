import QtQuick
import Quickshell

PanelWindow {
  id: rootBar

  height: 30
  anchors { top: true; right: true; left: true }
  margins { top: 8; right: 8; left: 8 }
  color: "transparent"

  Rectangle { // Date and Time
    id: centerBar
    radius: 8
    implicitHeight: rootBar.height; implicitWidth: time.width + 24
    color: "white"
    anchors { horizontalCenter: parent.horizontalCenter }

    Time {
      id: time
      anchors {
        verticalCenter: parent.verticalCenter
        horizontalCenter: parent.horizontalCenter
      }
    }
  }

  Rectangle {
    id: leftBar
    radius: 8
    implicitHeight: rootBar.height; width: logo.width
    // anchors { verticalCenter: parent.verticalCenter }

    Logo {
      id: logo
      anchors { verticalCenter: parent.verticalCenter }
    }
  }
  Rectangle {
    id: notLeftBar
    radius: 8
    implicitHeight: rootBar.height; width: works.width + 24
    color: "white"
    anchors {
      verticalCenter: parent.verticalCenter
      left: leftBar.right
      leftMargin: 8
    }

    Works {
      id: works

      anchors {
        verticalCenter: parent.verticalCenter
        horizontalCenter: parent.horizontalCenter
      }
    }
  }
}
