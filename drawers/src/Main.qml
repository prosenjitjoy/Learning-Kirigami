import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 400
  height: 600
  title: KI18n.i18n("Kirigami Drawers")

  globalDrawer: Kirigami.GlobalDrawer {
    title: "Global Drawer"
    titleIcon: "applications-graphics"

    isMenu: true

    header: Kirigami.SearchField {
      id: searchField
    }

    actions: [
      Kirigami.Action {
        text: KI18n.i18n("Kirigami Action 1")
        icon.name: "user-home"
        onTriggered: root.showPassiveNotification("Action 1 clicked")
      },
      Kirigami.Action {
        text: KI18n.i18n("Kirigami Action 2")
        icon.name: "settings-configure"
        onTriggered: root.showPassiveNotification("Action 2 clicked")
      },
      Kirigami.Action {
        text: KI18n.i18n("Quit")
        icon.name: "application-exit"
        shortcut: StandardKey.Quit
        onTriggered: Qt.quit()
      }
    ]
  }

  contextDrawer: Kirigami.ContextDrawer {}

  // pageStack.initialPage: [emptyPage, contextDrawerPage]

  // Kirigami.Page {
  //   id: emptyPage

  //   title: KI18n.i18n("Empty page")
  // }

  // Kirigami.Page {
  //   id: contextDrawerPage

  //   title: KI18n.i18n("Context Drawer page")

  //   actions: [
  //     Kirigami.Action {
  //       icon.name: "media-record"
  //     },
  //     Kirigami.Action {
  //       icon.name: "arrow-left"
  //     },
  //     Kirigami.Action {
  //       icon.name: "arrow-right"
  //     },
  //     Kirigami.Action {
  //       text: KI18n.i18n("Contextual Action 1")
  //       icon.name: "media-playback-start"
  //     },
  //     Kirigami.Action {
  //       text: KI18n.i18n("Contextual Action 2")
  //       icon.name: "media-playback-stop"
  //     }
  //   ]
  // }

  pageStack.initialPage: Kirigami.Page {
    title: KI18n.i18n("OverlayDrawer at the bottom")

    actions: [
      Kirigami.Action {
        text: KI18n.i18n("Open bottomDrawer")
        onTriggered: bottomDrawer.open()
      }
    ]

    Kirigami.OverlayDrawer {
      id: bottomDrawer

      edge: Qt.BottomEdge
      // set modal to false to make this drawer inline
      modal: true

      contentItem: RowLayout {
        QQC2.Label {
          Layout.fillWidth: true
          text: KI18n.i18n("Say hello to my little drawer")
        }
        QQC2.Button {
          text: KI18n.i18n("Close")
          onClicked: bottomDrawer.close()
        }
      }
    }
  }
}
