// This file manages the workspaces' widget (not the genuine workspaces).
// In this file I will refer to the genuine workspaces as 'Actual workspaces'
// and to the widget workspaces as.. 'widget's workspaces
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland

Item { // Root Object
  id: rootWorks

  property string fontx: "CaskaydiaMono Nerd Font" // Sets font. Change it if you wish to 
  property string fontj: "JetbrainsMono Nerd Font"
  implicitWidth: rowWorks.width // Makes the root Object take the width of all widget's workspaces

  RowLayout {
    id: rowWorks

    spacing: 8 // Space between widget's workspaces
    anchors {
      verticalCenter: parent.verticalCenter // Vertically centers widget's workspaces based on the root Object
      horizontalCenter: parent.horizontalCenter // Same as above but horizontally
    }

    // I mostly got this code of block from tony, btw's website [https://tonybtw.com/]
    Repeater { // Creates 10 'blocks' for the widget's workspaces
        model: 10

      Text { // Assign each actual workspace a wisual and index number
        property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
        property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
        text: index + 1
        color: isActive ? "#ff0000" : (ws ? "#7aa2f7" : "#444b6a") // Changes colors based on actual workspace state; current, unfocused & inactive #0db9d7
        font { family: fontj; pixelSize: 16; bold: true } // Changes text parameters

        MouseArea { // Goes to actual workspace on clicked (go to workspace 8 when 8 is clicked e.g.)
          anchors.fill: parent // Makes the clickable area fill each widget's workspace space
          onClicked: Hyprland.dispatch("workspace " + (index + 1))
        }
      }
    }
  }
}
