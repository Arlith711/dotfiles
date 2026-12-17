import QtQuick

Item {
  id: logoRoot

  implicitWidth: logoText.width

  Text {
    id: logoText
    text: " 󱄅  "
    font.pixelSize: 30

    anchors {
      verticalCenter: parent.verticalCenter
      // horizontalCenter: parent.horizontalCenter
    }
  }
}
