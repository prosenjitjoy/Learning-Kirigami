import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 400
  height: 600
  title: KI18n.i18n("List views")

  pageStack.initialPage: Kirigami.Page {
    // ListModel {
    //   id: plasmaProductsModel

    //   ListElement {
    //     product: "Plasma Desktop"
    //     target: "desktop"
    //   }
    //   ListElement {
    //     product: "Plasma Mobile"
    //     target: "mobile"
    //   }
    //   ListElement {
    //     product: "Plasma Bigscreen"
    //     target: "TVs"
    //   }
    // }

    // Component {
    //   id: listDelegate

    //   QQC2.ItemDelegate {
    //     id: item

    //     required property string product
    //     required property string target
    //     required property int index

    //     width: ListView.view.width
    //     text: KI18n.i18n("%1 is KDE software developed for %2 stored at index %3 of this list", item.product, item.target, item.index)
    //   }
    // }

    // ListView {
    //   anchors.fill: parent

    //   model: plasmaProductsModel
    //   delegate: listDelegate
    // }

    // ListView {
    //   anchors.fill: parent

    //   model: ["Dolphin", "Discover", "KHelpCenter", "KCalc", "Ark"]

    //   delegate: QQC2.ItemDelegate {
    //     id: itemDelegate
    //     required property string modelData

    //     width: ListView.view.width
    //     text: itemDelegate.modelData

    //     contentItem: Kirigami.TitleSubtitle {
    //       title: itemDelegate.text
    //       subtitle: KI18n.i18n("This is an example.")
    //       font: itemDelegate.font
    //       selected: itemDelegate.highlighted || itemDelegate.down
    //     }
    //   }
    // }

    ListModel {
      id: listModel

      ListElement {
        appName: "Dolphin"
        iconName: "org.kde.dolphin"
      }
      ListElement {
        appName: "Discover"
        iconName: "plasmadiscover"
      }
      ListElement {
        appName: "KHelpCenter"
        iconName: "help-browser"
      }
      ListElement {
        appName: "KCalc"
        iconName: "kcalc"
      }
      ListElement {
        appName: "Ark"
        iconName: "ark"
      }
    }

    ListView {
      anchors.fill: parent

      model: listModel
      delegate: QQC2.CheckDelegate {
        id: checkDelegate

        required property string appName
        required property string iconName

        width: ListView.view.width
        text: checkDelegate.appName
        icon.name: checkDelegate.iconName

        contentItem: RowLayout {
          spacing: Kirigami.Units.smallSpacing

          Kirigami.IconTitleSubtitle {
            Layout.fillWidth: true

            icon: icon.fromControlsIcon(checkDelegate.icon)
            title: checkDelegate.text
            subtitle: KI18n.i18n("This is an example.")
            selected: checkDelegate.highlighted || checkDelegate.down
            font: checkDelegate.font
          }

          QQC2.Button {
            text: KI18n.i18n("Extra Action")
            icon.name: "document-open"
          }
        }
      }
    }
  }
}
