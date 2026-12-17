import QtQuick
import Quickshell
import Quickshell.Services.UPower

Row {
  spacing: 6

  property var battery: UPower.devices[0]
  property int charge: battery ? battery.percent : -1
  property bool charging: battery ? battery.status === "charging" : false
  property bool pluggedIn: battery ? battery.status === "fully-charged" || battery.status === "charging" : false

  Text {
    id: text1
    text: {
      if (!battery) return "  "
      if (battery.status === "charging") return "  "
      if (battery.percent <= 10) return "  "
      if (battery.percent <= 35) return "  "
      if (battery.percent <= 65) return "  "
      if (battery.percent <= 85) return "  "
      return "  "
    }
    font.pixelSize: 14
    color: {
      if (!battery) return "#6c7086"
      if (battery.percent <= 10) return "#f38ba8"
      if (battery.percent <= 20) return "#fab387"
      return "#a6e3a1"
    }
  }

  Text {
    id: text2
    text: battery ? battery.percent + "%" : ""
    font.pixelSize: 13
    color: "#cdd6f4"
    visible: battery !== undefined
  }
}
