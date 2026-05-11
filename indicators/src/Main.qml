import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.ki18n

Kirigami.ApplicationWindow {
  id: root

  width: 600
  height: 700
  title: KI18n.i18n("Progress bars and indicators")

  pageStack.initialPage: Kirigami.Page {
    actions: [
      Kirigami.Action {
        text: KI18n.i18n("Toggle busy indicator")
        onTriggered: indicator.running = !indicator.running
      }
    ]

    ColumnLayout {
      anchors.left: parent.left
      anchors.right: parent.right

      QQC2.ProgressBar {
        Layout.fillWidth: true
        from: 0
        to: 100
        value: 50
        indeterminate: false
      }

      QQC2.ProgressBar {
        Layout.fillWidth: true
        from: 0
        to: 100
        indeterminate: true
      }

      Kirigami.Separator {
        Layout.fillWidth: true
      }

      QQC2.BusyIndicator {
        id: indicator

        Layout.alignment: Qt.AlignHCenter
      }
    }
  }
}
