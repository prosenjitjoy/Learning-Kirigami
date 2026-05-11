import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.ki18n
import org.kde.kirigamiaddons.formcard as FormCard

Kirigami.ApplicationWindow {
  id: root

  width: 600
  height: 700
  title: KI18n.i18n("FormCard About pages")

  Component {
    id: aboutkde
    FormCard.AboutKDE {}
  }

  Component {
    id: aboutPage
    FormCard.AboutPage {}
  }

  MyAboutPage {
    id: myAboutPage
  }

  Component {
    id: settingsPage
    SettingsPage {}
  }

  pageStack.initialPage: Kirigami.ScrollablePage {
    ColumnLayout {
      FormCard.FormCard {
        FormCard.FormButtonDelegate {
          id: aboutKDEButton
          icon.name: "kde"
          text: KI18n.i18n("About KDE Page")
          onClicked: root.pageStack.layers.push(aboutkde)
        }

        FormCard.FormButtonDelegate {
          id: aboutPageButton
          icon.name: "applications-utilities"
          text: KI18n.i18n("About Addons KAboutData Example")
          onClicked: root.pageStack.layers.push(aboutPage)
        }

        FormCard.FormButtonDelegate {
          id: aboutPageButton1
          icon.name: "applications-utilities"
          text: KI18n.i18n("About Addons JSON Example")
          onClicked: root.pageStack.layers.push(myAboutPage)
        }

        FormCard.FormButtonDelegate {
          id: settingsButton
          icon.name: "settings-configure"
          text: KI18n.i18n("About Settings Page")
          onClicked: root.pageStack.layers.push(settingsPage)
        }
      }
    }
  }
}
