import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    objectName: "PracticeOnePage"
    allowedOrientations: Orientation.All

    Column {
        anchors.centerIn: parent
        spacing: 2
        Repeater {
            model: ListModel {
                ListElement {}
                ListElement {}
                ListElement {}
                ListElement {}
                ListElement {}
                ListElement {}
                ListElement {}
                ListElement {}
                ListElement {}
            }

            Rectangle {
             width: 400
             height: 128
             radius: 3
             color: getRandomColor()

             Text {
                 anchors.centerIn: parent
                 text: "Цвет фона: " + parent.color
                 color: "#0F0F0F"
             }

             function getRandomColor() {
                 var colors = ["#FF6B6B", "#4ECDC4", "#45B7D1", "#96CEB4", "#FFEAA7", "#DDA0DD", "#98D8C8", "#F7DC6F"];
                 return colors[Math.floor(Math.random() * colors.length)];
             }
            }
        }
    }
}
