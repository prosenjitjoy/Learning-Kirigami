import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.AbstractCard {
  id: kountdownCard

  required property int windowScreenSize

  required property string name
  required property string description
  required property var date

  contentItem: Item {
    implicitWidth: delegateLayout.implicitWidth
    implicitHeight: delegateLayout.implicitHeight

    GridLayout {
      id: delegateLayout

      anchors {
        left: parent.left
        top: parent.top
        right: parent.right
      }

      rowSpacing: Kirigami.Units.largeSpacing
      columnSpacing: Kirigami.Units.largeSpacing
      columns: kountdownCard.windowScreenSize

      Kirigami.Heading {
        level: 1
        text: KI18n.i18n("%1 days", Math.round((kountdownCard.date - Date.now()) / 86400000))
      }

      ColumnLayout {
        Kirigami.Heading {
          Layout.fillWidth: true
          level: 2
          text: kountdownCard.name
        }

        Kirigami.Separator {
          Layout.fillWidth: true
          visible: kountdownCard.description.length > 0
        }

        QQC2.Label {
          Layout.fillWidth: true
          wrapMode: Text.WordWrap
          text: kountdownCard.description
          visible: kountdownCard.description.length > 0
        }
      }

      QQC2.Button {
        Layout.alignment: Qt.AlignRight
        Layout.columnSpan: 2
        text: KI18n.i18n("Edit")
      }
    }
  }
}
