import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Button {
    property string operation
    property Text displayField
    property ApplicationWindow window

    Layout.fillWidth: true
    Layout.fillHeight: true

    text: operation === "*" ? "×" :
          operation === "/" ? "÷" :
          operation

    font.pixelSize: 22
    font.bold: true

    background: Rectangle {
        radius: 16

        color: parent.pressed ? "#7C5CFF" : "#6C4FF6"
    }

    contentItem: Text {
        text: parent.text
        color: "white"

        font: parent.font

        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    onClicked: {
        calculator.setNumber(Number(displayField.text))
        calculator.setOperation(operation)

        window.enteringSecondNumber = true
    }
}