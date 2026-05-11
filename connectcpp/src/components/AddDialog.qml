pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.Dialog {
  id: addDialog

  required property ListModel kountdownModel

  title: KI18n.i18nc("@title:window", "Add kountdown")
  standardButtons: Kirigami.Dialog.Ok | Kirigami.Dialog.Cancel
  padding: Kirigami.Units.largeSpacing
  preferredWidth: Kirigami.Units.gridUnit * 20

  Kirigami.FormLayout {
    QQC2.TextField {
      id: nameField

      Kirigami.FormData.label: KI18n.i18nc("@label:textbox", "Name*:")

      onAccepted: descriptionField.forceActiveFocus()
    }

    QQC2.TextField {
      id: descriptionField

      Kirigami.FormData.label: KI18n.i18nc("@label:textbox", "Description:")
      placeholderText: KI18n.i18n("Optional")

      onAccepted: dateField.forceActiveFocus()
    }

    QQC2.TextField {
      id: dateField

      Kirigami.FormData.label: KI18n.i18nc("@label:textbox", "ISO Data*:")
      // D means a required number between 1-9
      // 9 means a required number between 0-9
      inputMask: "D999-99-99"

      onAccepted: addDialog.accepted()
    }

    QQC2.Label {
      text: "* = required fields"
    }
  }

  Component.onCompleted: {
    const button = standardButton(Kirigami.Dialog.Ok)
    button.enabled = Qt.binding(function () {
      return requiredFieldsFilled()
    })
  }

  onAccepted: {
    if (!addDialog.requiredFieldsFilled()) {
      return
    }

    appendDataToModel()
    clearFieldsAndClose()
  }

  function requiredFieldsFilled() {
    return (nameField.text != "" && dateField.acceptableInput)
  }

  function appendDataToModel() {
    addDialog.kountdownModel.append({
      name: nameField.text,
      description: descriptionField.text,
      date: new Date(dateField.text)
    })
  }

  function clearFieldsAndClose() {
    nameField.text = ""
    descriptionField.text = ""
    dateField.text = ""
    addDialog.close()
  }
}
