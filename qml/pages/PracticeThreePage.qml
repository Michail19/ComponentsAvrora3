import QtQuick 2.0
import Sailfish.Silica 1.0
import QtQuick.XmlListModel 2.0

Page {
    objectName: "PracticeThreePage"
    allowedOrientations: Orientation.All

    XmlListModel {
        id: xmlListModel
        source: "http://www.cbr.ru/scripts/XML_daily.asp"
        query: "/ValCurs/Valute"
        XmlRole { name: "name"; query: "Name/string()" }
        XmlRole { name: "value"; query: "Value/string()" }
        XmlRole { name: "charCode"; query: "CharCode/string()" }
    }

    ListView {
        anchors.fill: parent
        model: xmlListModel
        delegate: Column {
            Text {
                text: charCode + " - " + name + ": " + value
                color: "#FFFFFF"
            }
        }
    }
}
