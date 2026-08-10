import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Button {
    property string number
    property Text displayField
    property ApplicationWindow window

    text: number

    font.pixelSize: 20
    font.bold: true

    Layout.fillWidth: true
    Layout.fillHeight: true

    background: Rectangle {
        radius: 16

        color: parent.pressed ? "#353840" : "#24272D"

        border.color: "#34373F"
        border.width: 1
    }

    contentItem: Text {
        text: parent.text
        color: "#F5F5F5"

        font: parent.font

        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    onClicked: {
        if (window.enteringSecondNumber) {
            displayField.text = number
            window.enteringSecondNumber = false
        }
        else if (displayField.text === "0") {
            displayField.text = number
        }
        else {
            displayField.text += number
        }

        calculator.setNumber(Number(displayField.text))
    }
}