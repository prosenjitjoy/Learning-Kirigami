import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 800
  height: 600

  title: KI18n.i18n("Kirigami Colors")

  pageStack.initialPage: Kirigami.Page {
    // Rectangle {
    //   anchors.centerIn: parent
    //   implicitHeight: 100
    //   implicitWidth: 200
    //   color: Kirigami.Theme.highlightColor
    // }

    // Rectangle {
    //   anchors.fill: parent
    //   border.width: 5

    //   color: Kirigami.Theme.backgroundColor

    //   QQC2.Label {
    //     text: KI18n.i18n("Rectangle that uses default background color\nfrom the Theme.Window color set")
    //     padding: 100
    //   }

    //   Rectangle {
    //     anchors.bottom: parent.bottom
    //     border.width: 5
    //     width: parent.width
    //     height: Math.round(parent.height / 2)

    //     Kirigami.Theme.colorSet: Kirigami.Theme.View
    //     Kirigami.Theme.inherit: false

    //     color: Kirigami.Theme.backgroundColor

    //     QQC2.Label {
    //       text: KI18n.i18n("Rectangle that does not inherit the default background color\nand uses the Theme.View color set")
    //       padding: 50
    //     }

    //     Rectangle {
    //       anchors.bottom: parent.bottom
    //       anchors.left: parent.left
    //       border.width: 5
    //       width: Math.round(parent.width / 2)
    //       height: Math.round(parent.height / 2)

    //       color: Kirigami.Theme.backgroundColor

    //       QQC2.Label {
    //         text: KI18n.i18n("Rectangle that inherit the Theme.View color set")
    //         anchors.centerIn: parent
    //       }
    //     }

    //     Rectangle {
    //       anchors.bottom: parent.bottom
    //       anchors.right: parent.right
    //       border.width: 5
    //       width: Math.round(parent.width / 2)
    //       height: Math.round(parent.height / 2)

    //       Kirigami.Theme.colorSet: Kirigami.Theme.Complementary
    //       Kirigami.Theme.inherit: false

    //       color: Kirigami.Theme.backgroundColor

    //       QQC2.Label {
    //         text: KI18n.i18n("Rectangle that does not inherit the Theme.View\nand uses Theme.Complementary instead")
    //         anchors.centerIn: parent
    //       }
    //     }
    //   }
    // }

    Rectangle {
      anchors.fill: parent

      Kirigami.Theme.inherit: false
      Kirigami.Theme.colorSet: Kirigami.Theme.Window
      Kirigami.Theme.backgroundColor: "#b9d795"
      Kirigami.Theme.textColor: "#465c2b"
      Kirigami.Theme.highlightColor: "#89e51c"

      color: Kirigami.Theme.backgroundColor

      Rectangle {
        anchors.centerIn: parent
        width: Math.round(parent.width / 2)
        height: Math.round(parent.height / 2)
        color: Kirigami.Theme.textColor
      }
    }
  }
}
