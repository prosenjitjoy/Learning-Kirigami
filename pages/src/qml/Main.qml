pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami

Kirigami.ApplicationWindow {
  id: root

  width: 700
  height: 300
  title: "Kirigami Pages"

  // Kirigami.PageRow {
  //   id: mainRow

  //   anchors.fill: parent
  //   globalToolBar.style: Kirigami.ApplicationHeaderStyle.Auto

  //   initialPage: Kirigami.Page {
  //     id: firstPage

  //     Rectangle {
  //       anchors.fill: parent
  //       color: "lightblue"

  //       QQC2.Button {
  //         anchors.centerIn: parent
  //         text: "Push!"
  //         onClicked: mainRow.push(secondPage)
  //       }
  //     }
  //   }

  //   Component {
  //     id: secondPage

  //     Kirigami.Page {
  //       Rectangle {
  //         anchors.fill: parent
  //         color: "lightgreen"

  //         QQC2.Button {
  //           anchors.centerIn: parent
  //           text: "Pop!"
  //           onClicked: mainRow.pop()
  //         }
  //       }
  //     }
  //   }
  // }

  // pageStack.initialPage: Kirigami.Page {
  //   id: firstPage

  //   Rectangle {
  //     anchors.fill: parent
  //     color: "lightblue"

  //     QQC2.Button {
  //       anchors.centerIn: parent
  //       text: "Push!"
  //       onClicked: root.pageStack.push(secondPage)
  //     }
  //   }
  // }

  // Component {
  //   id: secondPage

  //   Kirigami.Page {
  //     Rectangle {
  //       anchors.fill: parent
  //       color: "lightgreen"

  //       QQC2.Button {
  //         anchors.centerIn: parent
  //         text: "Pop!"
  //         onClicked: root.pageStack.pop()
  //       }
  //     }
  //   }
  // }

  pageStack.initialPage: BasicPage {
    mainWindow: root
  }

  // ListModel {
  //   id: listModel
  // }

  // Kirigami.ScrollablePage {
  //   ListView {
  //     id: listView

  //     Kirigami.PlaceholderMessage {
  //       anchors.centerIn: parent
  //       width: parent.width - (Kirigami.Units.largeSpacing * 4)
  //       visible: listView.count == 0
  //       text: i18n("No date found")
  //       helpfulAction: Kirigami.Action {
  //         text: i18n("Load data")
  //         // more code
  //       }
  //     }
  //   }

  //   titleDelegate: Kirigami.SearchField {
  //     Layout.topMargin: Kirigami.Units.smallSpacing
  //     Layout.bottomMargin: Kirigami.Units.smallSpacing
  //     Layout.fillWidth: true
  //     Layout.fillHeight: true
  //     onTextChanged: mySortFilterModel.filterText = text // c++ model
  //     KeyNavigation.tab: listView
  //   }
  // }
}
