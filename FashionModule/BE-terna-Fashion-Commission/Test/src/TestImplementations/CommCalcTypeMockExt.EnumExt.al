namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.RateCalculation;

/// <summary>
/// Registers mock and contract implementations for commission calculator tests.
/// </summary>
enumextension 91036 "Comm Calc Type Mock Ext" extends CommissionCalculatorType
{
    value(100; "Test Mock")
    {
        Caption = 'Test Mock';
        Implementation = ICommissionCalculator = "Commission Calculator Mock";
    }
    value(101; "Test Contract")
    {
        Caption = 'Test Contract';
        Implementation = ICommissionCalculator = "Commission Contract Calculator";
    }
    value(102; "Test Fixed Rate Fault")
    {
        Caption = 'Test Fixed Rate Fault';
        Implementation = ICommissionCalculator = "Commission Contract Calculator";
    }
}
