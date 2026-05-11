pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 600
  height: 600
  title: KI18n.i18n("Kirigami Dialog")

  pageStack.initialPage: Kirigami.Page {
    id: page

    // actions: Kirigami.Action {
    //   icon.name: "list-add"
    //   text: KI18n.i18n("Show dialog")

    //   onTriggered: dialog.open()
    // }

    // Kirigami.Dialog {
    //   id: dialog

    //   title: KI18n.i18n("A simple dialog")
    //   padding: Kirigami.Units.largeSpacing
    //   showCloseButton: false
    //   standardButtons: Kirigami.Dialog.NoButton
    //   flatFooterButtons: false

    //   QQC2.Label {
    //     text: KI18n.i18n("A generic, easy to make dialog!")
    //   }

    //   customFooterActions: Kirigami.Action {
    //     text: KI18n.i18n("Copy")
    //     icon.name: "clipboard"
    //   }
    // }

    // actions: Kirigami.Action {
    //   icon.name: "list-add"
    //   text: scrollableDialog.title
    //   onTriggered: scrollableDialog.open()
    // }

    // Kirigami.Dialog {
    //   id: scrollableDialog

    //   width: 300
    //   height: 400
    //   title: KI18n.i18n("Select Number")

    //   ListView {
    //     id: listView

    //     implicitWidth: Kirigami.Units.gridUnit * 16
    //     implicitHeight: Kirigami.Units.gridUnit * 16

    //     model: 30
    //     delegate: QQC2.RadioDelegate {
    //       id: radioDelegate

    //       required property int modelData

    //       topPadding: Kirigami.Units.smallSpacing * 2
    //       bottomPadding: Kirigami.Units.smallSpacing * 2
    //       implicitWidth: listView.width
    //       text: radioDelegate.modelData
    //     }
    //   }
    // }

    // actions: Kirigami.Action {
    //   icon.name: "list-add"
    //   text: promptDialog.title
    //   onTriggered: promptDialog.open()
    // }

    // Kirigami.PromptDialog {
    //   id: promptDialog

    //   title: KI18n.i18n("Delete file")
    //   subtitle: KI18n.i18n("Are you sure you'd like to delete this file?")

    //   standardButtons: Kirigami.Dialog.Ok | Kirigami.Dialog.Cancel
    //   onAccepted: console.info("File deleted")
    // }

    // actions: Kirigami.Action {
    //   icon.name: "list-add"
    //   text: textPromptDialog.title
    //   onTriggered: textPromptDialog.open()
    // }

    // Kirigami.PromptDialog {
    //   id: textPromptDialog

    //   title: KI18n.i18n("New Folder")
    //   standardButtons: Kirigami.Dialog.NoButton

    //   ColumnLayout {
    //     QQC2.TextField {
    //       id: textField

    //       Layout.fillWidth: true
    //       placeholderText: KI18n.i18n("Folder name...")
    //     }
    //   }

    //   customFooterActions: [
    //     Kirigami.Action {
    //       text: KI18n.i18n("Create Folder")
    //       icon.name: "dialog-ok"
    //       onTriggered: {
    //         root.showPassiveNotification("Created")
    //         textPromptDialog.close()
    //         textField.text = ""
    //       }
    //     },
    //     Kirigami.Action {
    //       text: KI18n.i18n("Cancel")
    //       icon.name: "dialog-cancel"
    //       onTriggered: {
    //         textPromptDialog.close()
    //       }
    //     }
    //   ]
    // }

    actions: Kirigami.Action {
      icon.name: "list-add"
      text: menuDialog.title
      onTriggered: menuDialog.open()
    }

    Kirigami.MenuDialog {
      id: menuDialog

      title: KI18n.i18n("Track options")
      showCloseButton: false

      actions: [
        Kirigami.Action {
          icon.name: "media-playback-start"
          text: KI18n.i18n("Play")
          tooltip: KI18n.i18n("Start playback of the selected track")
        },
        Kirigami.Action {
          enabled: false
          icon.name: "document-open-folder"
          text: KI18n.i18n("Show in folder")
          tooltip: KI18n.i18n("Show the file for this song in the file manager")
        },
        Kirigami.Action {
          icon.name: "documentinfo"
          text: KI18n.i18n("View details")
          tooltip: KI18n.i18n("Show track metadata")
        },
        Kirigami.Action {
          icon.name: "list-add"
          text: KI18n.i18n("Play next")
          tooltip: KI18n.i18n("Add the track to the queue, right after the current track")
        },
        Kirigami.Action {
          icon.name: "list-add"
          text: KI18n.i18n("Add to queue")
          tooltip: KI18n.i18n("Enqueue current track")
        }
      ]
    }
  }
}
