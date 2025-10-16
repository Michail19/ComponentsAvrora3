import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    objectName: "mainPage"
    allowedOrientations: Orientation.All

    PageHeader {
        objectName: "pageHeader"
        title: qsTr("Models")
        extraContent.children: [
            IconButton {
                objectName: "aboutButton"
                icon.source: "image://theme/icon-m-about"
                anchors.verticalCenter: parent.verticalCenter

                onClicked: pageStack.push(Qt.resolvedUrl("AboutPage.qml"))
            }
        ]
    }

    Column {
        anchors.centerIn: parent
        spacing: 5

        Repeater {
            model: ListModel {
                ListElement {
                    name: "Practice 1"
                    pageUrl: "PracticeOnePage.qml"
                }
                ListElement {
                    name: "Practice 2"
                    pageUrl: "PracticeTwoPage.qml"
                }
                ListElement {
                    name: "Practice 3"
                    pageUrl: "PracticeThreePage.qml"
                }
            }

            Rectangle {
                width: 240
                height: 64
                radius: 3
                color: mouseArea.containsMouse ? "#e0e0e0" : "white"

                Text {
                    text: name
                    anchors.centerIn: parent
                }

                MouseArea {
                    id: mouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        console.log("Navigating to:", pageUrl)
                        pageStack.push(Qt.resolvedUrl(pageUrl))
                    }
                }
            }
        }
    }
}
