/// <summary>
/// [fn-core] [install]
/// This codeunit initializes BE-terna Fashion when the extensions is installed. 
/// Modules: [be-code] [be-warehouse] [commission] [component-providing] [file-transfer] [fn-core] 
///          [helper] [pdm] [quality-check] [shipping-agent-label] [storemanager] [item-request]
/// </summary>
codeunit 5079258 "BET FN Install"
{
    Subtype = Install;
    Access = Public;

    ObsoleteState = Pending;
    ObsoleteReason = 'Pending - Install CU should not be public. Logic moved to BET FN OnInstall CU';
    ObsoleteTag = '25.4';

    /// <summary>
    /// SetupReports.
    /// </summary>
    procedure SetupReports()
    var
    begin
        // moved to BET FN OnInstall CU
    end;
}
