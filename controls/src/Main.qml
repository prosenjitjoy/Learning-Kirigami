import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 600
  height: 700
  title: KI18n.i18n("Controls and interactive elements")

  // pageStack.initialPage: Kirigami.Page {
  //   ColumnLayout {
  //     anchors.fill: parent

  //     QQC2.Button {
  //       id: myButton

  //       Layout.alignment: Qt.AlignCenter
  //       text: KI18n.i18n("Hide inline drawer")
  //       checkable: true
  //       checked: true
  //       onCheckedChanged: myDrawer.visible = myButton.checked
  //     }

  //     Kirigami.OverlayDrawer {
  //       id: myDrawer

  //       edge: Qt.BottomEdge
  //       modal: false

  //       contentItem: QQC2.Label {
  //         text: KI18n.i18n("Peekaboo!")
  //       }
  //     }
  //   }
  // }

  // header: QQC2.ToolBar {
  //   RowLayout {
  //     anchors.fill: parent

  //     QQC2.ToolButton {
  //       icon.name: "application-menu"
  //       onClicked: root.showPassiveNotification("Kirigami Pages and Actions are better!")
  //     }

  //     QQC2.Label {
  //       text: KI18n.i18n("Global ToolBar")
  //       horizontalAlignment: Qt.AlignHCenter
  //       verticalAlignment: Qt.AlignVCenter
  //       Layout.fillWidth: true
  //     }

  //     QQC2.ToolButton {
  //       text: KI18n.i18n("Beep!")
  //       onClicked: root.showPassiveNotification("ToolButton boop!")
  //     }
  //   }
  // }

  pageStack.initialPage: Kirigami.Page {
    ColumnLayout {
      anchors.fill: parent

      // checkboxs
      QQC2.CheckBox {
        Layout.alignment: Qt.AlignHCenter
        text: KI18n.i18n("This checkbox is checked!")
        checked: true
      }

      QQC2.CheckBox {
        Layout.alignment: Qt.AlignHCenter
        text: KI18n.i18n("This checkbox is not checked!")
        checked: false
      }

      // radio buttons
      QQC2.RadioButton {
        Layout.alignment: Qt.AlignCenter
        text: KI18n.i18n("Tick")
        checked: true
      }

      QQC2.RadioButton {
        Layout.alignment: Qt.AlignCenter
        text: KI18n.i18n("Tock")
        checked: false
      }

      // switch
      QQC2.Switch {
        Layout.alignment: Qt.AlignCenter
        text: KI18n.i18n("Switchy")
        checked: true
      }

      QQC2.Switch {
        Layout.alignment: Qt.AlignCenter
        text: KI18n.i18n("Swootchy")
        checked: false
      }

      // sliders
      QQC2.Slider {
        id: normalSlider

        Layout.alignment: Qt.AlignHCenter
        Layout.fillHeight: true
        orientation: Qt.Vertical
        from: 0
        to: 100
        value: 60
      }

      QQC2.Label {
        Layout.alignment: Qt.AlignHCenter
        text: Math.round(normalSlider.value)
      }

      RowLayout {
        spacing: 20

        QQC2.Label {
          Layout.preferredWidth: 20
          text: Math.round(tickmarkedSlider.value)
        }

        QQC2.Slider {
          id: tickmarkedSlider

          Layout.alignment: Qt.AlignHCenter
          Layout.fillWidth: true
          orientation: Qt.Horizontal
          from: 0
          to: 100
          value: 60
          stepSize: 5
          snapMode: QQC2.Slider.SnapAlways
        }
      }

      // range sliders
      QQC2.RangeSlider {
        id: rangeSlider

        Layout.alignment: Qt.AlignHCenter
        from: 0
        to: 10
        first.value: 2
        second.value: 8
        stepSize: 1
        snapMode: QQC2.Slider.SnapAlways
      }

      QQC2.Label {
        Layout.alignment: Qt.AlignHCenter
        text: KI18n.i18n("The slider's first value is: %1", Math.round(rangeSlider.first.value))
      }

      QQC2.Label {
        Layout.alignment: Qt.AlignHCenter
        text: KI18n.i18n("The slider's second value is: %1", Math.round(rangeSlider.second.value))
      }

      QQC2.Label {
        Layout.alignment: Qt.AlignHCenter
        font.bold: true
        text: KI18n.i18n("Is the selected range between 2 and 8?")
      }

      QQC2.Button {
        Layout.alignment: Qt.AlignHCenter
        icon.name: rangeSlider.first.value >= 2 && rangeSlider.second.value <= 8 ? "emblem-checked" : "emblem-error"
      }
    }
  }
}
