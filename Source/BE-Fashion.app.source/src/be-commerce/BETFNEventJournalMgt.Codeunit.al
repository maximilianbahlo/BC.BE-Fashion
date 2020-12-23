/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407551 "BET FN Event Journal Mgt"
{
    // Fashion [be-commerce]
    // Verwaltung des HTTP Event Journal


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CreateHTTPRequestEventJnlEntry(var HTTPRequestEventJournal_PT: Record "BET FN Http Request Event Jnl"; HTTPSetup_PT: Record "BET FN Http Setup"; Command_P: Text[130]; Parameter_P: Text[1024])
    var
        HTTPRequestEventJournal_LT: Record "BET FN Http Request Event Jnl";
        HTTPRequestCommand_LT: Record "BET FN Http Request Command";
        DateTime_L: DateTime;
        NextCode_L: Code[20];
    begin
        Clear(HTTPRequestEventJournal_LT);
        HTTPRequestEventJournal_LT.LockTable();
        if HTTPRequestEventJournal_LT.FindLast() then
            NextCode_L := IncStr(HTTPRequestEventJournal_LT."Event No.")
        else
            NextCode_L := 'HREV0000000001';

        HTTPRequestEventJournal_PT.Init();
        HTTPRequestEventJournal_PT."Event No." := NextCode_L;
        HTTPRequestEventJournal_PT.Insert();

        DateTime_L := CurrentDateTime();

        HTTPRequestEventJournal_PT."Event Date" := DT2Date(DateTime_L);
        HTTPRequestEventJournal_PT."Event Time" := DT2Time(DateTime_L);

        HTTPRequestEventJournal_PT."HTTP-Request Password" := HTTPSetup_PT."HTTP-Request Password";
        HTTPRequestEventJournal_PT."HTTP-Request Url" := HTTPSetup_PT."HTTP-Request Url";
        HTTPRequestEventJournal_PT."HTTP-Request User" := HTTPSetup_PT."HTTP-Request User";
        HTTPRequestEventJournal_PT."HTTP-Request BasicAuth" := HTTPSetup_PT."HTTP-Request BasicAuth";

        if HTTPRequestCommand_LT.Get(Command_P) then
            HTTPRequestEventJournal_PT."HTTP-Request Command" := HTTPRequestCommand_LT."Request Command"
        else
            HTTPRequestEventJournal_PT."HTTP-Request Command" := Command_P;

        HTTPRequestEventJournal_PT.Request := Command_P;

        if StrLen(Parameter_P) > 250 then
            HTTPRequestEventJournal_PT.Parameter := CopyStr(Parameter_P, StrLen(Parameter_P) - 250 + 1)
        else
            HTTPRequestEventJournal_PT.Parameter := Parameter_P;
        HTTPRequestEventJournal_PT."Nos. Sent" := 0;
        HTTPRequestEventJournal_PT.Modify(true);

        HTTPRequestEventJournal_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure SetHTTPRequestSent(var HTTPRequestEventJournal_PT: Record "BET FN Http Request Event Jnl")
    begin
        HTTPRequestEventJournal_PT."Nos. Sent" := HTTPRequestEventJournal_PT."Nos. Sent" + 1;
        HTTPRequestEventJournal_PT.Modify(true);
    end;
}

