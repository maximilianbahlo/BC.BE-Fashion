namespace BeTerna.Fashion.Commission.RateCalculation;

enum 5595094 CommissionCalculatorType implements ICommissionCalculator
{
    Extensible = true;
    Access = Public;
    Caption = 'Commission Calculator Type';

    DefaultImplementation = ICommissionCalculator = CommissionCalculatorDefault;
    UnknownValueImplementation = ICommissionCalculator = CommissionCalculatorDefault;

    value(0; "Default")
    {
        Caption = 'Default';
        Implementation = ICommissionCalculator = CommissionCalculatorDefault;
    }
}
