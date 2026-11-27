namespace BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Session cache for Commission Setup. The module resolvers read their implementation selectors from this cache.
/// </summary>
codeunit 5595078 CommissionSetupCache
{
    Access = Public;
    SingleInstance = true;

    Permissions = tabledata CommissionSetup = r;

    var
        CachedCommissionSetup: Record CommissionSetup;
        SetupLoaded: Boolean;

    /// <summary>
    /// Gets the cached Commission Setup record and loads it on first use.
    /// </summary>
    /// <param name="CommissionSetup">Returns the cached setup; it is initialized when no setup record exists.</param>
    procedure GetSetup(var CommissionSetup: Record CommissionSetup)
    begin
        if not SetupLoaded then begin
            if not CachedCommissionSetup.Get() then
                CachedCommissionSetup.Init();
            SetupLoaded := true;
        end;
        CommissionSetup := CachedCommissionSetup;
    end;

    /// <summary>
    /// Clears the cached setup record. Call this after changing Commission Setup in a test
    /// or when setup changes must be reflected immediately.
    /// </summary>
    procedure InvalidateCache()
    begin
        SetupLoaded := false;
        Clear(CachedCommissionSetup);
    end;
}
