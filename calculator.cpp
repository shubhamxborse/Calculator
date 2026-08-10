#include "Calculator.h"

Calculator::Calculator(QObject *parent)
    : QObject{parent}
{
}

void Calculator::setNumber(double number)
{
    if (waitingForSecondNumber)
        secondNumber = number;
    else
        firstNumber = number;
}

void Calculator::setOperation(const QString &operation)
{
    currentOperation = operation;
    waitingForSecondNumber = true;
}

double Calculator::calculate()
{
    if (currentOperation == "+")
        return firstNumber + secondNumber;

    if (currentOperation == "-")
        return firstNumber - secondNumber;

    if (currentOperation == "*")
        return firstNumber * secondNumber;

    if (currentOperation == "/")
    {
        if (secondNumber == 0)
            return 0;

        return firstNumber / secondNumber;
    }

    return firstNumber;
}

void Calculator::clear()
{
    firstNumber = 0;
    secondNumber = 0;
    currentOperation = "";
    waitingForSecondNumber = false;
}