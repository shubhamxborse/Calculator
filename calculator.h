#ifndef CALCULATOR_H
#define CALCULATOR_H

#include <QObject>
#include <QString>

class Calculator : public QObject
{
    Q_OBJECT

public:
    explicit Calculator(QObject *parent = nullptr);

    Q_INVOKABLE void setNumber(double number);
    Q_INVOKABLE void setOperation(const QString &operation);
    Q_INVOKABLE double calculate();
    Q_INVOKABLE void clear();

private:
    double firstNumber = 0;
    double secondNumber = 0;
    QString currentOperation;
    bool waitingForSecondNumber = false;
};

#endif // CALCULATOR_H