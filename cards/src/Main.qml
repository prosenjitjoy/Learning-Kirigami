import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 600
  height: 700
  title: KI18n.i18n("Kirigami Cards")

  pageStack.initialPage: Kirigami.ScrollablePage {
    // Kirigami.AbstractCard {
    //   width: parent.width

    //   header: Kirigami.Heading {
    //     text: KI18n.i18n("AbstractCard")
    //     level: 2
    //   }

    //   contentItem: QQC2.Label {
    //     wrapMode: Text.WordWrap
    //     text: KI18n.i18n("An AbstractCard is the simplest form of card. It's just a rectangle with a shadow, which can contain any Item in it. It can also have items assigned to the Header or Footer properties. In this case a Kirigami.Heading is its header and a Label with WordWrap is the contentItem.")
    //   }
    // }

    //   Kirigami.CardsLayout {
    //     Kirigami.Card {
    //       width: 300

    //       actions: [
    //         Kirigami.Action {
    //           text: KI18n.i18n("Action1")
    //           icon.name: "add-placemark"
    //         },
    //         Kirigami.Action {
    //           text: KI18n.i18n("Action2")
    //           icon.name: "address-book-new"
    //         }
    //       ]

    //       banner {
    //         source: Qt.resolvedUrl("banner.png")
    //         title: KI18n.i18n("Title Alignment")
    //         titleAlignment: Qt.AlignLeft | Qt.AlignBottom
    //       }

    //       contentItem: QQC2.Label {
    //         wrapMode: Text.WordWrap
    //         text: KI18n.i18n("The title can be aligned to all corners or centered with a combination of Qt.Alignment flags. When there are too many actions, they go in an overflow menu.")
    //       }
    //     }

    //     Kirigami.Card {
    //       width: 300

    //       actions: [
    //         Kirigami.Action {
    //           text: KI18n.i18n("Action1")
    //           icon.name: "add-placemark"
    //         },
    //         Kirigami.Action {
    //           text: KI18n.i18n("Action2")
    //           icon.name: "address-book-new"
    //         }
    //       ]

    //       banner {
    //         source: Qt.resolvedUrl("banner.png")
    //         title: KI18n.i18n("Title Alignment")
    //         titleAlignment: Qt.AlignLeft | Qt.AlignBottom
    //       }

    //       contentItem: QQC2.Label {
    //         wrapMode: Text.WordWrap
    //         text: KI18n.i18n("The title can be aligned to all corners or centered with a combination of Qt.Alignment flags. When there are too many actions, they go in an overflow menu.")
    //       }
    //     }

    //     Kirigami.Card {
    //       width: 300

    //       actions: [
    //         Kirigami.Action {
    //           text: KI18n.i18n("Action1")
    //           icon.name: "add-placemark"
    //         },
    //         Kirigami.Action {
    //           text: KI18n.i18n("Action2")
    //           icon.name: "address-book-new"
    //         }
    //       ]

    //       banner {
    //         source: Qt.resolvedUrl("banner.png")
    //         title: KI18n.i18n("Title Alignment")
    //         titleAlignment: Qt.AlignLeft | Qt.AlignBottom
    //       }

    //       contentItem: QQC2.Label {
    //         wrapMode: Text.WordWrap
    //         text: KI18n.i18n("The title can be aligned to all corners or centered with a combination of Qt.Alignment flags. When there are too many actions, they go in an overflow menu.")
    //       }
    //     }
    //   }

    // ColumnLayout {
    //   Kirigami.CardsLayout {
    //     Kirigami.Card {
    //       actions: [
    //         Kirigami.Action {
    //           text: KI18n.i18n("Action1")
    //           icon.name: "add-placemark"
    //         },
    //         Kirigami.Action {
    //           text: KI18n.i18n("Action2")
    //           icon.name: "address-book-new"
    //         }
    //       ]

    //       banner {
    //         title: KI18n.i18n("Title only")
    //         titleIcon: "applications-graphics"
    //         titleAlignment: Qt.AlignLeft | Qt.AlignTop
    //       }

    //       contentItem: QQC2.Label {
    //         wrapMode: Text.WordWrap
    //         text: KI18n.i18n("The Banner can contain only the title and/or an icon, even if there is no banner image.")
    //       }
    //     }

    //     Kirigami.Card {
    //       banner {
    //         source: Qt.resolvedUrl("banner.png")
    //         title: KI18n.i18n("Title Alignment")
    //         titleAlignment: Qt.AlignLeft | Qt.AlignBottom
    //       }

    //       contentItem: QQC2.Label {
    //         wrapMode: Text.WordWrap
    //         text: KI18n.i18n("The title can be aligned to all corners or centered with a combination of Qt.Alignment flags. When there are too many actions, they go in an overflow menu.")
    //       }

    //       footer: RowLayout {
    //         QQC2.Label {
    //           text: KI18n.i18n("Custom footer")
    //         }
    //         QQC2.Button {
    //           text: KI18n.i18n("Ok")
    //           Layout.alignment: Qt.AlignRight
    //         }
    //       }
    //     }
    //   }
    // }

    Kirigami.CardsListView {
      id: view

      model: 100
      delegate: Kirigami.AbstractCard {
        id: delegateItem

        required property int modelData

        contentItem: Item {
          implicitWidth: delegateLayout.implicitWidth
          implicitHeight: delegateLayout.implicitHeight

          GridLayout {
            id: delegateLayout

            anchors.left: parent.left
            anchors.top: parent.top
            anchors.right: parent.right

            rowSpacing: Kirigami.Units.largeSpacing
            columnSpacing: Kirigami.Units.largeSpacing
            columns: delegateLayout.width > Kirigami.Units.gridUnit * 20 ? 4 : 2

            Kirigami.Icon {
              source: "applications-graphics"
              Layout.fillHeight: true
              Layout.maximumHeight: Kirigami.Units.iconSizes.huge
              Layout.preferredWidth: delegateLayout.height
            }

            ColumnLayout {
              Kirigami.Heading {
                level: 2
                text: KI18n.i18n("Product ") + delegateItem.modelData
              }

              Kirigami.Separator {
                Layout.fillWidth: true
              }

              QQC2.Label {
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
                text: KI18n.i18n("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam id risus id augue euismod accumsan.")
              }
            }

            QQC2.Button {
              Layout.alignment: Qt.AlignRight
              Layout.columnSpan: 2
              text: KI18n.i18n("Install")
            }
          }
        }
      }
    }
  }
}
