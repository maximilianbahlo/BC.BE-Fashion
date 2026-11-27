namespace BeTerna.Fashion.Commission.Document;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Resolves the configured sales and purchase commission line manager implementations.
/// </summary>
codeunit 5595080 CommissionLineMgrResolver
{
    Access = Public;

    /// <summary>
    /// Gets the sales commission line manager implementation selected in Commission Setup.
    /// </summary>
    /// <returns>The configured sales commission line manager implementation.</returns>
    procedure GetSalesLineMgr(): Interface ICommissionLineMgr
    var
        CommissionSetup: Record CommissionSetup;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Impl: Interface ICommissionLineMgr;
    begin
        CommissionSetupCache.GetSetup(CommissionSetup);
        Impl := CommissionSetup."Sales Line Mgr Type";
        exit(Impl);
    end;

    /// <summary>
    /// Gets the purchase commission line manager implementation selected in Commission Setup.
    /// </summary>
    /// <returns>The configured purchase commission line manager implementation.</returns>
    procedure GetPurchaseLineMgr(): Interface ICommissionLineMgr
    var
        CommissionSetup: Record CommissionSetup;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Impl: Interface ICommissionLineMgr;
    begin
        CommissionSetupCache.GetSetup(CommissionSetup);
        Impl := CommissionSetup."Purchase Line Mgr Type";
        exit(Impl);
    end;
}
