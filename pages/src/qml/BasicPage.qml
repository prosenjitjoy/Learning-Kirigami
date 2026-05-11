pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami

Kirigami.Page {
  id: page

  property Kirigami.ApplicationWindow mainWindow

  QQC2.Button {
    anchors.centerIn: parent
    text: "This pushes page1 from BasicPage\into the pageStack from Main.qml!"

    onClicked: {
      page.mainWindow.applicationWindow().pageStack.push(page1)
    }

    Component {
      id: page1

      Kirigami.Page {
        Column {
          anchors.centerIn: parent
          spacing: 10

          QQC2.Label {
            text: "page1 was pushed!"
          }

          QQC2.Button {
            text: "Pop!"
            onClicked: page.mainWindow.applicationWindow().pageStack.pop()
          }
        }
      }
    }
  }
}
