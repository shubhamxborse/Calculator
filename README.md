# Calculator — Qt QML & C++

A desktop calculator application built using **Qt 6, QML, and C++**.

This project was created as a beginner-level project to learn how to build a graphical desktop application using QML and connect the user interface with C++ logic.

## Current Features

* Addition
* Subtraction
* Multiplication
* Division
* Decimal input
* Clear (`C`) button
* Modern dark user interface
* Reusable QML button components
* QML and C++ communication

## Tech Stack

| Technology        | Usage                 |
| ----------------- | --------------------- |
| C++               | Calculator logic      |
| Qt 6              | Application framework |
| QML               | User interface        |
| Qt Quick Controls | UI controls           |
| CMake             | Build system          |
| MinGW             | C++ compiler          |

## Project Structure

```text
Calculator/
│
├── CMakeLists.txt
├── main.cpp
├── calculator.h
├── calculator.cpp
│
├── Main.qml
├── NumberButton.qml
├── OperationButton.qml
│
├── importedcontent/
│   └── README.md
│
└── .gitignore
```

## Architecture

The project separates the user interface from the calculator logic.

```text
                 QML UI
                   │
                   │ User interaction
                   ▼
            C++ Calculator
                   │
                   │ Calculation
                   ▼
                Result
                   │
                   ▼
              QML Display
```

QML handles the graphical user interface, while C++ provides the calculator functionality.

## Qt Concepts Used

This project demonstrates:

* `QObject`
* `Q_OBJECT`
* `Q_INVOKABLE`
* `QQmlApplicationEngine`
* `QQmlContext`
* `setContextProperty()`
* Reusable QML components
* CMake-based Qt projects
* QML and C++ integration

## How to Run

### Requirements

* Qt 6
* Qt Creator
* MinGW or another supported C++ compiler
* CMake

### Run the Project

Clone the repository:

```bash
git clone https://github.com/shubhamxborse/Calculator.git
```

Open the project in **Qt Creator**.

Select a suitable Qt kit, configure the project, build it, and run the application.

## Example

```text
12 + 5 = 17

20 - 7 = 13

6 × 8 = 48

100 ÷ 4 = 25
```

## Planned Improvements

The project can be extended with:

* Backspace functionality
* Calculation history
* Keyboard input
* Percentage operation
* Positive/negative toggle
* Better division-by-zero handling
* Scientific calculator mode
* Additional UI themes

## Author

**Shubham Borse**

BE Computer Engineering

## License

This project is available for educational and portfolio purposes.
