namespace BeTerna.Fashion.Commission.Posting;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Resolves the configured sales and purchase commission entry poster implementations.
/// </summary>
codeunit 5595081 CommEntryPosterResolver
{
    Access = Public;

    /// <summary>
    /// Gets the sales commission entry poster implementation selected in Commission Setup.
    /// </summary>
    /// <returns>The configured sales commission entry poster implementation.</returns>
    procedure GetSalesEntryPoster(): Interface ICommissionEntryPoster
    var
        CommissionSetup: Record CommissionSetup;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Impl: Interface ICommissionEntryPoster;
    begin
        CommissionSetupCache.GetSetup(CommissionSetup);
        Impl := CommissionSetup."Sales Entry Poster Type";
        exit(Impl);
    end;

    /// <summary>
    /// Gets the purchase commission entry poster implementation selected in Commission Setup.
    /// </summary>
    /// <returns>The configured purchase commission entry poster implementation.</returns>
    procedure GetPurchaseEntryPoster(): Interface ICommissionEntryPoster
    var
        CommissionSetup: Record CommissionSetup;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Impl: Interface ICommissionEntryPoster;
    begin
        CommissionSetupCache.GetSetup(CommissionSetup);
        Impl := CommissionSetup."Purchase Entry Poster Type";
        exit(Impl);
    end;
}
