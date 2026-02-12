/// <summary>
/// [feature-management]
/// Error handler codeunit used by the task scheduler during feature data update.
/// </summary>
codeunit 5079348 "BET FN Feature Data EH"
{
    TableNo = "BET FN Feature Data Update Sts";
    Access = Public;

    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';

    trigger OnRun()
    var
        BETFNFeatureMgtImpl: Codeunit "BET FN Feature Mgt Impl.";
    begin
        BETFNFeatureMgtImpl.HandleUpdateError(Rec);
        OnLogError(Rec);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLogError(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    begin
    end;
}