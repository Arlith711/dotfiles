// This file creates a Logo item
import QtQuick // import necessary tools to use Types

Item { // Root Object
  id: logoRoot

  implicitWidth: logoText.width // The root Object takes the width of the logo

  Text { // Text/Logo displayed
    id: logoText
    text: " 󱄅  "
    font.pixelSize: 30

    anchors {
      verticalCenter: parent.verticalCenter // Centers Logo based on the Root Object vertical center
      // horizontalCenter: parent.horizontalCenter // Uncomment it if the Logo is shifted on the right/left (even tho it should not be needed)
    }
  }
}
