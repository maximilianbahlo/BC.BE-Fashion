#pragma warning disable AL0432
codeunit 5079361 "BET FN Feature Data Update Def" implements "BET FN Feature Data Update"
{
    Access = Public;

    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';

    procedure IsDataUpdateRequired(): Boolean;
    begin

    end;

    procedure ReviewData();
    begin

    end;

    procedure UpdateData(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts");
    begin

    end;

    procedure AfterUpdate(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts");
    begin

    end;

    procedure GetTaskDescription() TaskDescription: Text;
    begin

    end;
#pragma warning restore AL0432
}