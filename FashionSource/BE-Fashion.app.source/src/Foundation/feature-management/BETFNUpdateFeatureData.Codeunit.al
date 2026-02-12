/// <summary>
/// [feature-management]
/// Codeunit that is executed by the task scheduler during the feature data update.
/// </summary>
codeunit 5079350 "BET FN Update Feature Data"
{
    TableNo = "BET FN Feature Data Update Sts";
    Access = Public;

    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';

    trigger OnRun()
    var
        BETFNFeatureMgtFacade: Codeunit "BET FN Feature Mgt Facade";
    begin
        BETFNFeatureMgtFacade.UpdateData(Rec);
    end;
}