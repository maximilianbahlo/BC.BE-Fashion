namespace BeTerna.Fashion.Commission.Demo;

using BeTerna.Fashion.Commission.Setup;

permissionset 5595268 CommissionDemo
{
    Access = Internal;
    Assignable = true;
    Caption = 'Commission Demo', MaxLength = 30;

    Permissions =
        codeunit CommissionDemoImpl = X,
        codeunit CommissionDemoLabels = X,
        codeunit CommissionDemoNoSeries = X,
        codeunit CreateDemoCommission = X,
        codeunit AssignAgentCommission = X,
        tabledata "Commission" = RI,
        tabledata CommissionLine = RI,
        tabledata CommissionSetup = RIM,
        tabledata "BET FN Agent" = RM;
}
