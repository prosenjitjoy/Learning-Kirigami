import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 400
  height: 400

  title: KI18n.i18n("Kirigami Heading")

  pageStack.initialPage: Kirigami.Page {
    Kirigami.AbstractCard {
      anchors.fill: parent
      // contentItem: ColumnLayout {
      //   anchors.fill: parent

      //   Kirigami.Heading {
      //     text: KI18n.i18n("Heading level 1)"
      //     level: 1
      //   }
      //   Kirigami.Heading {
      //     text: KI18n.i18n("Heading level 2)"
      //     level: 2
      //   }
      //   Kirigami.Heading {
      //     text: KI18n.i18n("Heading level 3)"
      //     level: 3
      //   }
      //   Kirigami.Heading {
      //     text: KI18n.i18n("Heading level 4)"
      //     level: 4
      //   }
      //   Kirigami.Heading {
      //     text: KI18n.i18n("Heading level 5)"
      //     level: 5
      //   }
      // }

      // contentItem: ColumnLayout {
      //   Kirigami.Heading {
      //     Layout.fillWidth: true
      //     horizontalAlignment: Text.AlignHCenter
      //     text: KI18n.i18n("Welcome to my application")
      //     wrapMode: Text.Wrap
      //   }
      //   QQC2.Label {
      //     Layout.fillWidth: true
      //     horizontalAlignment: Text.AlignHCenter
      //     text: KI18n.i18n("The quick brown fox jumps over the lazy dog. The quick brown fox jumps over the lazy dog.")
      //     wrapMode: Text.Wrap
      //   }
      // }

      // contentItem: ColumnLayout {
      //   Kirigami.Heading {
      //     Layout.fillWidth: true
      //     Layout.fillHeight: true
      //     verticalAlignment: Text.AlignTop
      //     text: KI18n.i18n("Welcome to my application")
      //     wrapMode: Text.Wrap
      //   }
      //   QQC2.Label {
      //     Layout.fillWidth: true
      //     Layout.fillHeight: true
      //     verticalAlignment: Text.AlignBottom
      //     text: KI18n.i18n("The quick brown fox jumps over the lazy dog. The quick brown fox jumps over the lazy dog.")
      //     wrapMode: Text.Wrap
      //   }
      // }

      contentItem: QQC2.Label {
        text: `
        <p><strong>List of fruits to purchase</strong></p>
        <ul>
          <li>Apple</li>
          <li>Cherry</li>
          <li>Orange</li>
          <li><del>Banana</del></li>
        </ul>
        <p>Kris already got some bananas yesterday.</p>
        `
      }
    }
  }
}
