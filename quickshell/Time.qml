// This file manages the clock/date
import QtQuick
import Quickshell

Item { // Root Object

  implicitWidth: rowTime.implicitWidth // Makes the root object take the width of the clock/date

  property string fontx: "CaskaydiaMono Nerd Font" // Sets font as 'fontx' (don't as why fontx idk). Change it if you wish to
  property string fontj: "JetbrainsMono Nerd Font"
  property string fonto: "OverpassMono Nerd Font"
  property int fSize: 16 // Sets font size as 'fSize'

  SystemClock { id: clock } // Don't really understand what is does but it's mandatory (I think)

  Row { // Create 2 'blocks' for clock & date
    id: rowTime
    spacing: 10 // Space between guess what ? clock & date

    anchors {
      verticalCenter: parent.verticalCenter // Vertically centers the clock/date based on the root Object
      // horizontalCenter: parent.horizontalCenter // Uncomment it if the clock/date is shifted on the right/left (even tho it should not be needed)
    }

    Text { 
      id: date
      // Creates clock (below)
      text: Qt.formatDateTime(clock.date, "dd/MM")
      font {
        family: fontj
        pixelSize: fSize
        bold: true
      }
    }
    Text { 
      id: time
      // Creates date (abo-TRICKED YOU it's below)
      text: Qt.formatDateTime(clock.date, "hh:mm")
      font {
        family: fontj
        pixelSize: fSize
        bold: true
      }
    }
  }
}
