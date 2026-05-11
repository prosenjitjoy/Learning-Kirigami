import QtQuick
import org.kde.kirigami as Kirigami
import org.kde.kirigamiaddons.formcard as FormCard
import org.kde.ki18n

FormCard.FormCardPage {
  FormCard.FormHeader {
    title: KI18n.i18n("General")
  }

  FormCard.FormCard {
    FormCard.FormTextDelegate {
      text: KI18n.i18n("Current Color Scheme")
      description: KI18n.i18n("Breeze")
    }

    FormCard.FormComboBoxDelegate {
      id: combobox

      text: KI18n.i18n("Default Profile")
      description: KI18n.i18n("The profile to be loaded by default.")
      displayMode: FormCard.FormComboBoxDelegate.ComboBox
      currentIndex: 0
      editable: false
      model: ["Work", "Personal"]
    }

    FormCard.FormDelegateSeparator {
      above: combobox
      below: checkbox
    }

    FormCard.FormCheckDelegate {
      id: checkbox

      text: KI18n.i18n("Show Tray Icon")

      onToggled: {
        if (checkState) {
          print("A tray icon appears on your system")
        } else {
          print("The tray icon disappears!")
        }
      }
    }
  }

  FormCard.FormHeader {
    title: KI18n.i18n("Autosave")
  }

  FormCard.FormCard {
    FormCard.FormSwitchDelegate {
      id: autosave
      text: KI18n.i18n("Enabled")
    }

    FormCard.FormDelegateSeparator {
      above: autosave
      below: firstradio
      visible: autosave.checked
    }

    FormCard.FormRadioDelegate {
      id: firstradio

      text: KI18n.i18n("After every change")
      visible: autosave.checked
      checked: true
    }

    FormCard.FormRadioDelegate {
      text: KI18n.i18n("Every 10 minutes")
      visible: autosave.checked
    }

    FormCard.FormRadioDelegate {
      text: KI18n.i18n("Every 30 minutes")
      visible: autosave.checked
    }
  }

  FormCard.FormHeader {
    title: KI18n.i18n("Accounts")
  }

  FormCard.FormCard {
    FormCard.FormSectionText {
      text: KI18n.i18n("Online Account Settings")
    }

    FormCard.FormTextDelegate {
      id: lastAccount

      leading: Kirigami.Icon {
        source: "user"
      }
      text: KI18n.i18n("John Doe")
      description: KI18n.i18n("The Maintainer™️")
    }

    FormCard.FormDelegateSeparator {
      above: lastAccount
      below: addAccount
    }

    FormCard.FormButtonDelegate {
      id: addAccount

      icon.name: "list-add"
      text: KI18n.i18n("Add a new account")
      onClicked: print("Clicked")
    }
  }
}
