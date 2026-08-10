import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: root

    visible: true
    width: 420
    height: 680
    minimumWidth: 360
    minimumHeight: 600

    title: "Calculator"

    property bool enteringSecondNumber: false

    color: "#101114"

    Rectangle {
        anchors.fill: parent
        color: "#101114"

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 22
            spacing: 16

            // Header
            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 40

                Label {
                    text: "Calculator"
                    color: "#F5F5F5"
                    font.pixelSize: 22
                    font.bold: true
                }

                Item {
                    Layout.fillWidth: true
                }

                Label {
                    text: "Qt • C++"
                    color: "#777B84"
                    font.pixelSize: 13
                }
            }

            // Display
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 125

                radius: 18
                color: "#191B20"
                border.color: "#282B32"
                border.width: 1

                Text {
                    id: display

                    anchors.fill: parent
                    anchors.margins: 20

                    text: "0"

                    color: "#F5F5F5"
                    font.pixelSize: 42
                    font.bold: true

                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter

                    elide: Text.ElideLeft
                }
            }

            // Calculator buttons
            GridLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true

                columns: 4
                rows: 5

                columnSpacing: 10
                rowSpacing: 10

                // Row 1
                Button {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    text: "C"

                    font.pixelSize: 19
                    font.bold: true

                    background: Rectangle {
                        radius: 16
                        color: parent.pressed ? "#353840" : "#24272D"
                        border.color: "#34373F"
                    }

                    contentItem: Text {
                        text: parent.text
                        color: "#FF7676"
                        font: parent.font
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: {
                        display.text = "0"
                        calculator.clear()
                        root.enteringSecondNumber = false
                    }
                }

                Button {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    text: "⌫"

                    font.pixelSize: 22

                    background: Rectangle {
                        radius: 16
                        color: parent.pressed ? "#353840" : "#24272D"
                        border.color: "#34373F"
                    }

                    contentItem: Text {
                        text: parent.text
                        color: "#F5F5F5"
                        font: parent.font
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: {
                        if (root.enteringSecondNumber)
                            return

                        if (display.text.length > 1) {
                            display.text = display.text.slice(0, -1)
                        }
                        else {
                            display.text = "0"
                        }

                        calculator.setNumber(Number(display.text))
                    }
                }

                Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                }

                OperationButton {
                    operation: "/"
                    displayField: display
                    window: root
                }

                // Row 2
                NumberButton {
                    number: "7"
                    displayField: display
                    window: root
                }

                NumberButton {
                    number: "8"
                    displayField: display
                    window: root
                }

                NumberButton {
                    number: "9"
                    displayField: display
                    window: root
                }

                OperationButton {
                    operation: "*"
                    displayField: display
                    window: root
                }

                // Row 3
                NumberButton {
                    number: "4"
                    displayField: display
                    window: root
                }

                NumberButton {
                    number: "5"
                    displayField: display
                    window: root
                }

                NumberButton {
                    number: "6"
                    displayField: display
                    window: root
                }

                OperationButton {
                    operation: "-"
                    displayField: display
                    window: root
                }

                // Row 4
                NumberButton {
                    number: "1"
                    displayField: display
                    window: root
                }

                NumberButton {
                    number: "2"
                    displayField: display
                    window: root
                }

                NumberButton {
                    number: "3"
                    displayField: display
                    window: root
                }

                OperationButton {
                    operation: "+"
                    displayField: display
                    window: root
                }

                // Row 5
                NumberButton {
                    number: "0"
                    displayField: display
                    window: root
                }

                Button {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    text: "."

                    font.pixelSize: 22

                    background: Rectangle {
                        radius: 16
                        color: parent.pressed ? "#353840" : "#24272D"
                        border.color: "#34373F"
                    }

                    contentItem: Text {
                        text: parent.text
                        color: "#F5F5F5"
                        font: parent.font
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: {
                        if (root.enteringSecondNumber) {
                            display.text = "0."
                            root.enteringSecondNumber = false
                        }
                        else if (!display.text.includes(".")) {
                            display.text += "."
                        }

                        calculator.setNumber(Number(display.text))
                    }
                }

                Button {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    text: "="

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
                        var result = calculator.calculate()

                        display.text = String(result)
                        root.enteringSecondNumber = false
                    }
                }
            }

            Label {
                Layout.alignment: Qt.AlignHCenter

                text: "Built with Qt 6 • QML • C++"

                color: "#5F636B"
                font.pixelSize: 11
            }
        }
    }
}