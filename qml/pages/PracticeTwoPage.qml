import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    objectName: "PracticeTwoPage"
    allowedOrientations: Orientation.All

    property int counter: 0

    ListModel {
        id: dataModel
    }

    Column {
        anchors.fill: parent
        spacing: 3

        ListView {
            width: parent.width
            height: parent.height - addButton.height - parent.spacing
            model: dataModel
            spacing: 3

            delegate: Rectangle {
                width: parent.width - 2 * Theme.paddingLarge
                height: 128
                radius: 3
                color: getRandomColor()
                anchors.horizontalCenter: parent.horizontalCenter

                Text {
                    anchors.centerIn: parent
                    text: model.text + model.number
                    color: "#0F0F0F"
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: dataModel.remove(model.index)
                }

                function getRandomColor() {
                    var colors = [
                        "#FF6B6B", "#4ECDC4", "#45B7D1", "#96CEB4",
                        "#FFEAA7", "#DDA0DD", "#98D8C8", "#F7DC6F",
                        "#A29BFE", "#FD79A8", "#FDCB6E", "#00B894"
                    ];
                    return colors[Math.floor(Math.random() * colors.length)];
                }
            }

            Label {
                anchors.centerIn: parent
                text: "Список пуст"
                visible: dataModel.count === 0
                color: "#FFFFFF"
            }
        }

        Button {
            id: addButton
            text: "Добавить"
            anchors.horizontalCenter: parent.horizontalCenter
            onClicked: {
                counter++
                dataModel.append({
                    text: "Номер: ",
                    number: counter
                })
            }
        }
    }
}
