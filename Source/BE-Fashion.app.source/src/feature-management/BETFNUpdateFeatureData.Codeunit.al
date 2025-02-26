/// <summary>
/// [feature-management]
/// Codeunit that is executed by the task scheduler during the feature data update.
/// </summary>
codeunit 5079350 "BET FN Update Feature Data"
{
    TableNo = "BET FN Feature Data Update Sts";
    Access = Public;

    trigger OnRun()
    var
        BETFNFeatureMgtFacade: Codeunit "BET FN Feature Mgt Facade";
    begin
        BETFNFeatureMgtFacade.UpdateData(Rec);
    end;
}