pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 500
  height: 700
  title: KI18n.i18n("Kirigami Chips")

  ListModel {
    id: chipsModel

    ListElement {
      name: "Chip 1"
    }
    ListElement {
      name: "Chip 2"
    }
    ListElement {
      name: "Chip 3"
    }
  }

  pageStack.initialPage: Kirigami.Page {
    title: KI18n.i18n("Chips")

    // Kirigami.FormLayout {
    //   anchors.fill: parent

    //   Repeater {
    //     Layout.fillWidth: true
    //     model: chipsModel
    //     delegate: Kirigami.Chip {
    //       id: chip

    //       required property string name
    //       text: chip.name
    //     }
    //   }
    // }

    Kirigami.OverlaySheet {
      id: editChipPrompt

      property var chip
      property var index

      header: Kirigami.Heading {
        text: KI18n.i18n("Edit Chip")
      }

      QQC2.TextField {
        id: editTextField
      }

      footer: QQC2.DialogButtonBox {
        standardButtons: QQC2.DialogButtonBox.Ok | QQC2.DialogButtonBox.Cancel

        onAccepted: {
          editChipPrompt.chip.name = editTextField.text
          chipsModel.setProperty(editChipPrompt.index, "name", editTextField.text)
          editChipPrompt.close()
        }

        onRejected: {
          editChipPrompt.close()
        }
      }
    }

    Kirigami.FormLayout {
      anchors.fill: parent

      QQC2.TextField {
        id: insertTextField

        Kirigami.FormData.label: "Item:"
        onAccepted: chipsModel.append({
          name: insertTextField.text
        })
      }

      ColumnLayout {
        Layout.alignment: Qt.AlignHCenter

        Repeater {
          model: chipsModel
          delegate: Kirigami.Chip {
            id: chip

            required property string name
            required property int index

            text: chip.name

            onClicked: {
              editTextField.text = chip.name
              editChipPrompt.chip = chip
              editChipPrompt.index = chip.index
              editChipPrompt.open()
            }

            onRemoved: chipsModel.remove(chip.index)
          }
        }
      }
    }
  }
}
