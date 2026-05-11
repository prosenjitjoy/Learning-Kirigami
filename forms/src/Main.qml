import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 500
  height: 700
  title: KI18n.i18n("Kirigami Form layouts")

  pageStack.initialPage: Kirigami.ScrollablePage {
    Kirigami.FormLayout {
      anchors.fill: parent
      // wideMode: false

      QQC2.TextField {
        Kirigami.FormData.label: KI18n.i18n("TextField 1:")
      }

      QQC2.TextField {
        Kirigami.FormData.label: KI18n.i18n("TextField 2:")
      }

      QQC2.TextField {
        Kirigami.FormData.label: KI18n.i18n("TextField 3:")
      }

      Kirigami.Separator {
        Kirigami.FormData.isSection: true
        Kirigami.FormData.label: KI18n.i18n("New Section!")
      }

      ColumnLayout {
        Kirigami.FormData.label: "Radio buttons"

        QQC2.RadioButton {
          text: KI18n.i18n("Radio 1")
          checked: true
        }

        QQC2.RadioButton {
          text: KI18n.i18n("Radio 2")
        }

        QQC2.RadioButton {
          text: KI18n.i18n("Radio 3")
        }
      }

      Item {
        Kirigami.FormData.isSection: true
        Kirigami.FormData.label: KI18n.i18n("Another Section! (lineless though)")
      }

      QQC2.TextField {
        Kirigami.FormData.label: KI18n.i18n("TextField 4:")
      }

      QQC2.TextField {
        Kirigami.FormData.label: KI18n.i18n("TextField 5:")
      }

      QQC2.TextField {
        Kirigami.FormData.label: KI18n.i18n("TextField 6:")
      }

      Kirigami.Heading {
        Kirigami.FormData.isSection: true
        Kirigami.FormData.label: KI18n.i18n("Aligning your labels")
      }

      ColumnLayout {
        Kirigami.FormData.label: KI18n.i18n("This is a label:")
        Kirigami.FormData.labelAlignment: Qt.AlignTop

        QQC2.Label {
          Layout.preferredWidth: 300
          text: KI18n.i18n("This is some rather long text that should elide to multiple lines to show how the label gets aligned.")
          wrapMode: Text.WordWrap
          elide: Text.ElideLeft
        }
      }
    }
  }
}
