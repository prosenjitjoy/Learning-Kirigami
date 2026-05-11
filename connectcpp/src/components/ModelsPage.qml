pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n
import org.kde.tutorial.components

Kirigami.ScrollablePage {
  title: KI18n.i18n("C++ models in QML")

  actions: [
    Kirigami.Action {
      icon.name: "list-add"
      text: KI18n.i18n("Add New Species")
      onTriggered: addPrompt.open()
    }
  ]

  Model {
    id: customModel
  }

  ColumnLayout {
    anchors.left: parent.left
    anchors.right: parent.right

    Repeater {
      model: customModel
      delegate: Kirigami.AbstractCard {
        id: cardDelegate

        required property string species
        required property string characters
        required property int index

        Layout.fillHeight: true

        header: Kirigami.Heading {
          text: cardDelegate.species
          level: 2
        }

        contentItem: Item {
          implicitWidth: delegateLayout.implicitWidth
          implicitHeight: delegateLayout.implicitHeight

          ColumnLayout {
            id: delegateLayout

            QQC2.Label {
              text: cardDelegate.characters
            }

            RowLayout {
              Layout.fillWidth: true

              QQC2.Button {
                text: KI18n.i18n("Edit")

                onClicked: {
                  editPrompt.text = cardDelegate.characters
                  editPrompt.characters = cardDelegate.characters
                  editPrompt.index = cardDelegate.index
                  editPrompt.open()
                }
              }

              QQC2.Button {
                text: KI18n.i18n("Delete")

                onClicked: customModel.deleteSpecies(cardDelegate.species, cardDelegate.index)
              }
            }
          }
        }
      }
    }
  }

  Kirigami.PromptDialog {
    id: editPrompt

    property string characters
    property int index
    property alias text: editPromptText.text

    title: KI18n.i18n("Edit Characters")
    standardButtons: Kirigami.Dialog.Ok | Kirigami.Dialog.Cancel

    onAccepted: {
      editPrompt.characters = editPromptText.text
      var index = customModel.index(editPrompt.index, 0)
      customModel.setData(index, editPrompt.characters)
      editPrompt.close()
    }

    QQC2.TextField {
      id: editPromptText
      onAccepted: editPrompt.accept()
    }
  }

  Kirigami.PromptDialog {
    id: addPrompt

    property int index

    title: KI18n.i18n("Add New Species")
    standardButtons: Kirigami.Dialog.Ok

    onAccepted: {
      customModel.addSpecies(addPromptText.text)
      addPromptText.text = ""
      addPrompt.close()
    }

    QQC2.TextField {
      id: addPromptText
      Layout.fillWidth: true
      onAccepted: addPrompt.accept()
    }
  }
}
