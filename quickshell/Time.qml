import QtQuick
import Quickshell

Item {

  implicitWidth: rowTime.implicitWidth

  property string fontx: "CaskaydiaMono Nerd Font"
  property int fSize: 16

  SystemClock { id: clock }

  Row {
    id: rowTime
    spacing: 10

    anchors {
      verticalCenter: parent.verticalCenter
      // horizontalCenter: parent.horizontalCenter
    }

    Text { 
      id: date

      text: Qt.formatDateTime(clock.date, "dd/MM"); font.family: fontx; font.pixelSize: fSize
    }
    Text { 
      id: time

      text: Qt.formatDateTime(clock.date, "hh:mm"); font.family: fontx; font.pixelSize: fSize
    }
  }
}
