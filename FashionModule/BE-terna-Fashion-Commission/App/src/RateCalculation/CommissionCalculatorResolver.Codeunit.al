namespace BeTerna.Fashion.Commission.RateCalculation;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Resolves the configured commission calculator implementation.
/// </summary>
codeunit 5595079 CommissionCalculatorResolver
{
    Access = Public;

    /// <summary>
    /// Gets the commission calculator implementation selected in Commission Setup.
    /// </summary>
    /// <returns>The configured commission calculator implementation.</returns>
    procedure GetCalculator(): Interface ICommissionCalculator
    var
        CommissionSetup: Record CommissionSetup;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Impl: Interface ICommissionCalculator;
    begin
        CommissionSetupCache.GetSetup(CommissionSetup);
        Impl := CommissionSetup."Calculator Type";
        exit(Impl);
    end;
}
