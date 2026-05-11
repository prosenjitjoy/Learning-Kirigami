pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 600
  height: 600

  title: KI18n.i18n("Kirigami Actions")

  // pageStack.initialPage: Kirigami.Page {
  //   QQC2.Label {
  //     anchors.centerIn: parent
  //     text: KI18n.i18n("Hello World!")
  //   }

  //   actions: [
  //     Kirigami.Action {
  //       id: copyAction
  //       text: KI18n.i18n("Copy")
  //       icon.name: "edit-copy"
  //       shortcut: StandardKey.Copy

  //       onTriggered: {
  //         console.log("Copied")
  //       }
  //     },
  //     Kirigami.Action {
  //       text: "View"
  //       icon.name: "view-list-icons"

  //       Kirigami.Action {
  //         text: "action 1"
  //       }

  //       Kirigami.Action {
  //         text: "action 2"
  //       }

  //       Kirigami.Action {
  //         text: "action 3"
  //       }
  //     },
  //     Kirigami.Action {
  //       text: "Search"
  //       icon.name: "search"

  //       displayComponent: QQC2.TextField {}
  //       displayHint: Kirigami.DisplayHint.KeepVisible
  //     }
  //   ]
  // }

  globalDrawer: Kirigami.GlobalDrawer {
    title: "Demo"
    titleIcon: "applications-graphics"
    actions: [
      Kirigami.Action {
        text: "View"
        icon.name: "view-list-icons"

        Kirigami.Action {
          text: "View Action 1"
          onTriggered: root.showPassiveNotification("View Action 1 clicked")
        }
        Kirigami.Action {
          text: "View Action 2"
          onTriggered: root.showPassiveNotification("View Action 2 clicked")
        }
      },
      Kirigami.Action {
        text: "Action 1"
        onTriggered: root.showPassiveNotification("Action 1 clicked")
      },
      Kirigami.Action {
        text: "Action 2"
        onTriggered: root.showPassiveNotification("Action 2 clicked")
      }
    ]
  }

  contextDrawer: Kirigami.ContextDrawer {}

  header: Kirigami.ActionToolBar {
    actions: [
      Kirigami.Action {
        text: KI18n.i18n("View Action 1")
        onTriggered: root.showPassiveNotification("View Action 1 clicked")
      },
      Kirigami.Action {
        text: KI18n.i18n("View Action 2")
        onTriggered: root.showPassiveNotification("View Action 2 clicked")
      },
      Kirigami.Action {
        text: KI18n.i18n("Action 1")
        onTriggered: root.showPassiveNotification("Action 1 clicked")
      },
      Kirigami.Action {
        text: KI18n.i18n("Action 2")
        onTriggered: root.showPassiveNotification("Action 2 clicked")
      }
    ]
  }

  pageStack.initialPage: Kirigami.Page {
    title: "Demo"

    actions: [
      Kirigami.Action {
        icon.name: "go-home"
        onTriggered: root.showPassiveNotification("Main action triggered")
      },
      Kirigami.Action {
        icon.name: "go-previous"
        onTriggered: root.showPassiveNotification("Left action triggered")
      },
      Kirigami.Action {
        icon.name: "go-next"
        onTriggered: root.showPassiveNotification("Right action triggered")
      },
      Kirigami.Action {
        text: "Contextual Action 1"
        icon.name: "bookmarks"
        onTriggered: root.showPassiveNotification("Contextual action 1 clicked")
      },
      Kirigami.Action {
        text: "Contextual Action 2"
        icon.name: "folder"
        enabled: false
      }
    ]

    // Column {
    //   id: actionTextFields

    //   anchors.fill: parent
    //   spacing: 10

    //   Kirigami.ActionTextField {
    //     id: searchField

    //     leftActions: [
    //       Kirigami.Action {
    //         icon.name: "search"
    //         enabled: searchField.text != ""
    //       }
    //     ]

    //     rightActions: [
    //       Kirigami.Action {
    //         icon.name: "edit-clear"
    //         visible: searchField.text != ""
    //         onTriggered: {
    //           searchField.text = ""
    //           searchField.accepted()
    //         }
    //       }
    //     ]
    //   }

    //   Kirigami.SearchField {
    //     id: searchField1
    //     onAccepted: console.log("Search text is " + searchField1.text)
    //   }

    //   Kirigami.PasswordField {
    //     id: passwordField
    //     onAccepted: {
    //       // check if passwordField.text is valid
    //       console.log("Password text is " + passwordField.text)
    //     }
    //   }
    // }

    // ListModel {
    //   id: myModel

    //   ListElement {
    //     name: "Item 1"
    //   }
    //   ListElement {
    //     name: "Item 2"
    //   }
    //   ListElement {
    //     name: "Item 3"
    //   }
    //   ListElement {
    //     name: "Item 4"
    //   }
    //   ListElement {
    //     name: "Item 5"
    //   }
    //   ListElement {
    //     name: "Item 6"
    //   }
    // }

    // ListView {
    //   anchors.fill: parent

    //   model: myModel
    //   delegate: Kirigami.SwipeListItem {
    //     id: swipeListItems

    //     required property string name

    //     contentItem: QQC2.Label {
    //       text: swipeListItems.name
    //     }

    //     Kirigami.Separator {
    //       width: parent.width
    //     }

    //     actions: [
    //       Kirigami.Action {
    //         icon.name: "document-decrypt"
    //         onTriggered: print("Action 1 clicked")
    //       },
    //       Kirigami.Action {
    //         icon.name: "mail-reply-sender"
    //         onTriggered: {
    //           // do something
    //         }
    //       }
    //     ]
    //   }
    // }

    Kirigami.Card {
      width: 300

      actions: [
        Kirigami.Action {
          text: "Action1"
          icon.name: "add-placemark"
        },
        Kirigami.Action {
          text: "Action2"
          icon.name: "address-book-new"
        }
      ]

      banner {
        source: Qt.resolvedUrl("banner.png")
        title: "Title Alignment"
        titleAlignment: Qt.AlignLeft | Qt.AlignBottom
      }

      contentItem: QQC2.Label {
        wrapMode: Text.WordWrap
        text: "The title can be aligned to all corners or centered with a combination of Qt.Alignment flags. When there are too many actions, they go in an overflow menu."
      }
    }
  }
}
