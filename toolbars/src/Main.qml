import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 600
  height: 700
  title: KI18n.i18n("Kirigami Action toolbars")

  pageStack.initialPage: Kirigami.Page {
    ColumnLayout {
      anchors.left: parent.left
      anchors.right: parent.right

      QQC2.GroupBox {
        Layout.fillWidth: parent.width

        Kirigami.ActionToolBar {
          anchors.fill: parent

          actions: [
            Kirigami.Action {
              text: KI18n.i18n("Beep")
              icon.name: "notifications"
              onTriggered: root.showPassiveNotification("BEEP!")
            },
            Kirigami.Action {
              text: KI18n.i18n("Action Menu")
              icon.name: "overflow-menu"

              Kirigami.Action {
                text: KI18n.i18n("Deet")
                icon.name: "notifications"
                onTriggered: root.showPassiveNotification("DEET!")
              }

              Kirigami.Action {
                text: KI18n.i18n("Doot")
                icon.name: "notifications"
                onTriggered: root.showPassiveNotification("DOOT!")
              }
            },
            Kirigami.Action {
              icon.name: "search"
              displayComponent: Kirigami.SearchField {}
            }
          ]
        }
      }

      QQC2.GroupBox {
        Layout.fillWidth: parent.width

        Kirigami.ActionToolBar {
          anchors.fill: parent

          alignment: Qt.AlignCenter

          actions: [
            Kirigami.Action {
              text: KI18n.i18n("Beep")
              icon.name: "notifications"
              onTriggered: root.showPassiveNotification("BEEP!")
            }
          ]
        }
      }
    }
  }
}
