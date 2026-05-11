pragma ComponentBehavior: Bound
import QtQuick
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 600
  height: 600

  title: KI18n.i18nc("@title:window", "Kountdown")

  globalDrawer: Kirigami.GlobalDrawer {
    isMenu: true
    actions: [
      Kirigami.Action {
        text: KI18n.i18n("Quit")
        icon.name: "application-exit"
        shortcut: StandardKey.Quit

        onTriggered: Qt.quit()
      }
    ]
  }

  ListModel {
    id: kountdownModel
  }

  AddDialog {
    id: addDialog

    kountdownModel: kountdownModel
  }

  pageStack.initialPage: Kirigami.ScrollablePage {
    title: KI18n.i18nc("@title", "Kountdown")

    actions: [
      Kirigami.Action {
        id: addAction

        icon.name: "list-add"
        text: KI18n.i18nc("@action:button", "Add kountdown")

        onTriggered: addDialog.open()
      }
    ]

    Kirigami.CardsListView {
      id: cardsView

      model: kountdownModel
      delegate: KountdownDelegate {
        windowScreenSize: root.wideScreen ? 4 : 2
      }
    }
  }
}
