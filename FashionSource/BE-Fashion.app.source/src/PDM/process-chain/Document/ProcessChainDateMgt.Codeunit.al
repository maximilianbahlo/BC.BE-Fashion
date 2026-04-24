namespace BeTerna.PDM.ProcessChain.Document;
using System.Utilities;

/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5138672 "Process Chain Date Mgt"
{
    Access = Public;
    Permissions =
        tabledata "Process Chain Hdr" = r,
        tabledata "Process Chain Ln" = rm;

    #region Sequence and Date Calculation
    local procedure SetStatusFilterNotUpdateForProcessChainLn(var ProcessChainLn: Record "Process Chain Ln")
    var
        IsHandled: Boolean;
    begin

        OnBefoResetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn, IsHandled);

        if IsHandled then
            exit;
    end;

    /// <summary>
    /// [ProcessChain] Initial Dates for Process Chain
    /// </summary>
    /// <param name="ProcessChainHdr"></param>
    /// <param name="ConfirmQuestion"></param>
    procedure InitialDatesForProcessChain(var ProcessChainHdr: Record "Process Chain Hdr"; ConfirmQuestion: Boolean)
    var
        ProcessChainLn: Record "Process Chain Ln";
        ProcessChainLn2: Record "Process Chain Ln";
        ConfirmManagement: Codeunit "Confirm Management";
        AskQustionLbl: Label 'Calculate Sequence complete new for Process Chain %1. Continue?', Comment = '%1 = Process Chain No.';
        ChangeCalcDirectionLbl: Label 'Calculation Direction "Backward" is only for Initialisation.';
        MaxSeq: Integer;
    begin
        if ConfirmQuestion then
            if not ConfirmManagement.GetResponseOrDefault(StrSubstNo(AskQustionLbl, ProcessChainHdr."No.")) then
                exit;

        //Reset Values
        ResetAllDatesForProcessChain(ProcessChainHdr, false);

        // Calculate Sequence  (Forward) and (Backward)
        CalculateProcessChain(ProcessChainHdr);

        // Set Sequence (Actual)
        ProcessChainLn2.Reset();
        ProcessChainLn2.SetRange("Document No.", ProcessChainHdr."No.");
        ProcessChainLn2.ModifyAll("Sequence No. (Actual)", 0);
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn2);
        MaxSeq := ProcessChainLn2.Count();

        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn);

        case ProcessChainHdr."Date Calculation Direction" of
            ProcessChainHdr."Date Calculation Direction"::Forward:
                begin
                    ProcessChainLn.FindFirst();

                    SetProcessChainLnSequenceforward(ProcessChainHdr."Task Sequence", ProcessChainLn, MaxSeq, 1, false);
                end;
            ProcessChainHdr."Date Calculation Direction"::Backward:
                begin
                    ProcessChainLn.FindLast();
                    SetProcessChainLnSequenceback(ProcessChainHdr."Task Sequence", ProcessChainLn, MaxSeq, 1, false);
                end;
        end;

        // Calculation of Start- and Due Date
        CalcDatesForProcessChainLines(ProcessChainHdr);


        //If Calculation Direction = Backwards is this only for Initialisation. After it has to change to Forward and Calculate Sequence (Actual) again for manual changes of Dates in lines
        if ProcessChainHdr."Date Calculation Direction" = ProcessChainHdr."Date Calculation Direction"::Backward then begin
            ProcessChainHdr."Date Calculation Direction" := ProcessChainHdr."Date Calculation Direction"::Forward;

            // Change Calculation Direction to Forward because of further manual changes in lines ...

            // Calculate Sequence  (Forward) and (Backward)
            CalculateProcessChain(ProcessChainHdr);

            // Set Sequence (Actual)
            ProcessChainLn2.Reset();
            ProcessChainLn2.SetRange("Document No.", ProcessChainHdr."No.");
            ProcessChainLn2.ModifyAll("Sequence No. (Actual)", 0);
            SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn2);
            MaxSeq := ProcessChainLn2.Count();

            ProcessChainLn.Reset();
            ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
            SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn);

            case ProcessChainHdr."Date Calculation Direction" of
                ProcessChainHdr."Date Calculation Direction"::Forward:
                    begin
                        ProcessChainLn.FindFirst();

                        SetProcessChainLnSequenceforward(ProcessChainHdr."Task Sequence", ProcessChainLn, MaxSeq, 1, false);
                    end;
                ProcessChainHdr."Date Calculation Direction"::Backward:
                    begin
                        ProcessChainLn.FindLast();
                        SetProcessChainLnSequenceback(ProcessChainHdr."Task Sequence", ProcessChainLn, MaxSeq, 1, false);
                    end;
            end;
            if ConfirmQuestion then
                Message(ChangeCalcDirectionLbl);

            // ... Change Calculation Direction to Forward because of further manual changes in lines ...
        end;
    end;

    /// <summary>
    /// [ProcessChain] Reset all Dates for Process Chain
    /// </summary>
    /// <param name="ProcessChainHdr"></param>
    /// <param name="ConfirmQuestion"></param>
    procedure ResetAllDatesForProcessChain(ProcessChainHdr: Record "Process Chain Hdr"; ConfirmQuestion: Boolean)
    var
        ProcessChainLn: Record "Process Chain Ln";
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmLbl: Label 'Reset all Dates for Process Chain %1. Continue?', Comment = '%1 = Process Chain No.';
        UserAbortErr: Label 'Process aborted by user';

    begin
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        if ProcessChainLn.IsEmpty() then
            exit;
        if ConfirmQuestion then
            if not ConfirmManagement.GetResponseOrDefault(StrSubstNo(ConfirmLbl, ProcessChainHdr."No.")) then
                Error(UserAbortErr);

        ProcessChainLn.ModifyAll("Start Date", 0D);
        ProcessChainLn.ModifyAll("Manual Start Date", false);
        ProcessChainLn.ModifyAll("Due Date", 0D);
        ProcessChainLn.ModifyAll("Manual Due Date", false);
        ProcessChainLn.ModifyAll("Confirmed Date", 0D);
        ProcessChainLn.ModifyAll("Due Date", 0D);
        ProcessChainLn.ModifyAll(Status, ProcessChainLn.Status::Open);
    end;

    local procedure CalculateProcessChain(ProcessChainHdr: Record "Process Chain Hdr")
    var
    begin
        // Cody of Codeunit 99000772, Function Calculate
        if ProcessChainHdr."Task Sequence" = ProcessChainHdr."Task Sequence"::Serial then
            SetNextTasksForProcessChain(ProcessChainHdr);

        CalcPreviousTasksForProcessChain(ProcessChainHdr);
        CalcSequenceBackForProcessChain(ProcessChainHdr);
        CalcSequenceForwardForProcessChain(ProcessChainHdr);

        // ToDo: Missing Check Functions for Consistency
    end;

    local procedure SetNextTasksForProcessChain(ProcessChainHdr: Record "Process Chain Hdr")
    var
        ProcessChainLn: Record "Process Chain Ln";
        ProcessChainLn2: Record "Process Chain Ln";
    begin
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        ProcessChainLn.ModifyAll("Next Task Code", '');
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn);
        if ProcessChainLn.FindSet() then
            repeat
                ProcessChainLn2 := ProcessChainLn;
                ProcessChainLn2.SetRange("Document No.", ProcessChainHdr."No.");
                SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn2);
#pragma warning disable AA0181
                if ProcessChainLn2.Find('>') then begin
#pragma warning restore AA0181
                    ProcessChainLn."Next Task Code" := ProcessChainLn2."Task Code";
                    ProcessChainLn.Modify();
                end;
            until ProcessChainLn.Next() = 0;
    end;


    local procedure CalcPreviousTasksForProcessChain(ProcessChainHdr: Record "Process Chain Hdr")
    var
        ProcessChainLn: Record "Process Chain Ln";
        ProcessChainLn2: Record "Process Chain Ln";
    begin
        // Cody of Codeunit 99000772, Function CalcPrevioisOperations
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        ProcessChainLn.ModifyAll("Previous Task Code", '');
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn);
        if ProcessChainLn.Find('-') then
            repeat
                if ProcessChainLn."Next Task Code" <> '' then begin
                    ProcessChainLn2.Reset();
                    ProcessChainLn2.SetRange("Document No.", ProcessChainHdr."No.");
                    SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn2);
                    ProcessChainLn2.SetFilter("Task Code", ProcessChainLn."Next Task Code");
                    if ProcessChainLn2.FindSet() then
                        repeat
#pragma warning disable AA0139
                            if ProcessChainLn2."Previous Task Code" <> '' then
                                ProcessChainLn2."Previous Task Code" := ProcessChainLn2."Previous Task Code" + '|';
                            ProcessChainLn2."Previous Task Code" := ProcessChainLn2."Previous Task Code" + ProcessChainLn."Task Code";
                            ProcessChainLn2.Modify();
#pragma warning restore AA0139
                        until ProcessChainLn2.Next() = 0;
                end;
            until ProcessChainLn.Next() = 0
    end;

    local procedure CalcSequenceBackForProcessChain(ProcessChainHdr: Record "Process Chain Hdr")
    var
        ProcessChainLn: Record "Process Chain Ln";
    begin
        //Cody of Codeunit 99000772, Function CalcSequenceBack
#pragma warning disable AA0210
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn);
        ProcessChainLn.ModifyAll("Sequence No. (Backward)", 0);
        ProcessChainLn.SetFilter("Next Task Code", '%1', '');
        ProcessChainLn.Find('-');
        SetSequenceBackForProcessChainLine(ProcessChainLn)
#pragma warning restore AA0210
    end;

    local procedure SetSequenceBackForProcessChainLine(ProcessChainLn: Record "Process Chain Ln")
    var
        ProcessChainLn2: Record "Process Chain Ln";
    begin
        // Cody of Codeunit 99000772, Function SetRtngLineSequenceBack
        ProcessChainLn."Sequence No. (Backward)" := 1;

        ProcessChainLn2.Reset();
        ProcessChainLn2.SetRange("Document No.", ProcessChainLn."Document No.");
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn2);
        if ProcessChainLn."Next Task Code" <> '' then begin
            ProcessChainLn2.SetRange("Task Code", ProcessChainLn."Next Task Code");
            if ProcessChainLn2.Find('-') then
                repeat
                    if (ProcessChainLn2."Sequence No. (Backward)" + 1) > ProcessChainLn."Sequence No. (Backward)" then
                        ProcessChainLn."Sequence No. (Backward)" := ProcessChainLn2."Sequence No. (Backward)" + 1;
                until ProcessChainLn2.Next() = 0;
            ProcessChainLn.Modify();
        end;

        if ProcessChainLn."Previous Task Code" <> '' then begin
            ProcessChainLn2.SetFilter("Task Code", ProcessChainLn."Previous Task Code");
            if ProcessChainLn2.Find('-') then
                repeat
                    SetSequenceBackForProcessChainLine(ProcessChainLn2);
                until ProcessChainLn2.Next() = 0
        end;
    end;


    local procedure CalcSequenceForwardForProcessChain(ProcessChainHdr: Record "Process Chain Hdr")
    var
        ProcessChainLn: Record "Process Chain Ln";
    begin
        // Cody of Codeunit 99000772, Function CalcSequenceForward
#pragma warning disable AA0210
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        ProcessChainLn.ModifyAll("Sequence No. (Forward)", 0);
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn);

        ProcessChainLn.SetFilter("Previous Task Code", '%1', '');
        ProcessChainLn.FindFirst();
        SetSequenceForwardForProcessChainLine(ProcessChainLn)
#pragma warning restore AA0210
    end;

    local procedure SetSequenceForwardForProcessChainLine(ProcessChainLn: Record "Process Chain Ln")
    var
        ProcessChainLn2: Record "Process Chain Ln";
    begin
        // Cody of Codeunit 99000772, Function SetRtngLineSequenceForward
        ProcessChainLn."Sequence No. (Forward)" := 1;

        ProcessChainLn2.Reset();
        ProcessChainLn2.SetRange("Document No.", ProcessChainLn."Document No.");
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn2);
        if ProcessChainLn."Previous Task Code" <> '' then begin
            ProcessChainLn2.SetRange("Task Code", ProcessChainLn."Previous Task Code");
            if ProcessChainLn2.Find('-') then
                repeat
                    if (ProcessChainLn2."Sequence No. (Forward)" + 1) > ProcessChainLn."Sequence No. (Forward)" then
                        ProcessChainLn."Sequence No. (Forward)" := ProcessChainLn2."Sequence No. (Forward)" + 1;
                until ProcessChainLn2.Next() = 0;
            ProcessChainLn.Modify();
        end;

        if ProcessChainLn."Next Task Code" <> '' then begin
            ProcessChainLn2.SetFilter("Task Code", ProcessChainLn."Next Task Code");
            if ProcessChainLn2.Find('-') then
                repeat
                    SetSequenceBackForProcessChainLine(ProcessChainLn2);
                until ProcessChainLn2.Next() = 0
        end;
    end;

    local procedure SetProcessChainLnSequenceforward(TaskSequence: Option "Serial","Parallel"; ProcessChainLn: Record "Process Chain Ln"; MaxSequences: Integer; ActSequences: Integer; TotalCalculation: Boolean)
    var
        ProcessChainLn2: Record "Process Chain Ln";
        SequenceNo: Integer;
        NoOfMaxErr: Label 'Cannot calculate calculation chain, because sequence number %1 is higher than the maximum sequence number, %2.', Comment = '%1 = Sequence number, %2 = Maximum sequence number';
    begin

        if TaskSequence = TaskSequence::Parallel then begin
            if ActSequences > MaxSequences then
                Error(NoOfMaxErr, ActSequences, MaxSequences);

            if TotalCalculation then
                ProcessChainLn."Sequence No. (Forward)" := 1
            else
                ProcessChainLn."Sequence No. (Actual)" := 1;

            ProcessChainLn2.Reset();
            ProcessChainLn2.SetRange("Document No.", ProcessChainLn."Document No.");
            SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn2);

            if ProcessChainLn."Previous Task Code" <> '' then begin
                ProcessChainLn2.SetFilter("Task Code", ProcessChainLn."Previous Task Code");
                if ProcessChainLn2.Find('-') then
                    repeat
                        if TotalCalculation then begin
                            if (ProcessChainLn2."Sequence No. (Forward)" + 1) > ProcessChainLn."Sequence No. (Forward)" then
                                ProcessChainLn."Sequence No. (Forward)" := ProcessChainLn2."Sequence No. (Forward)" + 1;
                        end else
                            if (ProcessChainLn2."Sequence No. (Actual)" + 1) > ProcessChainLn."Sequence No. (Actual)" then
                                ProcessChainLn."Sequence No. (Actual)" :=
                                  ProcessChainLn2."Sequence No. (Actual)" + 1;
                    until ProcessChainLn2.Next() = 0;
            end;
            ProcessChainLn.Modify();

            if ProcessChainLn."Next Task Code" <> '' then begin
                ProcessChainLn2.SetFilter("Task Code", ProcessChainLn."Next Task Code");
                if ProcessChainLn2.Find('-') then
                    repeat
                        SetProcessChainLnSequenceforward(
                          TaskSequence,
                          ProcessChainLn2,
                          MaxSequences,
                          ActSequences + 1,
                          TotalCalculation);
                    until ProcessChainLn2.Next() = 0;
            end;
        end else begin
            SequenceNo := 1;
            ProcessChainLn2 := ProcessChainLn;
            ProcessChainLn2.SetRange("Document No.", ProcessChainLn."Document No.");
            SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn2);
#pragma warning disable AA0008
            if ProcessChainLn2.Find() then   // has to be Find and not Find('-')!
#pragma warning restore AA0008
                repeat
                    if TotalCalculation then
                        ProcessChainLn2."Sequence No. (Forward)" := SequenceNo
                    else
                        ProcessChainLn2."Sequence No. (Actual)" := SequenceNo;
                    ProcessChainLn2.Modify();
                    SequenceNo := SequenceNo + 1;
                until ProcessChainLn2.Next() = 0;
        end;
    end;

    local procedure SetProcessChainLnSequenceback(TaskSequence: Option "Serial","Parallel"; ProcessChainLn: Record "Process Chain Ln"; MaxSequences: Integer; ActSequences: Integer; TotalCalculation: Boolean)
    var
        ProcessChainLn2: Record "Process Chain Ln";
        SequenceNo: Integer;
        NoOfMaxErr: Label 'Cannot calculate calculation chain, because sequence number %1 is higher than the maximum sequence number, %2.', Comment = '%1 = Sequence number, %2 = Maximum sequence number';
    begin

        if TaskSequence = TaskSequence::Parallel then begin
            if (ActSequences - 1) > MaxSequences then
                Error(NoOfMaxErr, ActSequences, MaxSequences);

            if TotalCalculation then
                ProcessChainLn."Sequence No. (Backward)" := 1
            else
                ProcessChainLn."Sequence No. (Actual)" := 1;

            ProcessChainLn2.Reset();
            ProcessChainLn2.SetRange("Document No.", ProcessChainLn."Document No.");
            SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn2);

            if ProcessChainLn."Next Task Code" <> '' then begin
                ProcessChainLn2.SetFilter("Task Code", ProcessChainLn."Next Task Code");
                if ProcessChainLn2.Find('-') then
                    repeat
                        if TotalCalculation then begin
                            if (ProcessChainLn2."Sequence No. (Backward)" + 1) > ProcessChainLn."Sequence No. (Backward)" then
                                ProcessChainLn."Sequence No. (Backward)" := ProcessChainLn2."Sequence No. (Backward)" + 1;
                        end else
                            if (ProcessChainLn2."Sequence No. (Actual)" + 1) > ProcessChainLn."Sequence No. (Actual)" then
                                ProcessChainLn."Sequence No. (Actual)" :=
                                  ProcessChainLn2."Sequence No. (Actual)" + 1;
                    until ProcessChainLn2.Next() = 0;
            end;
            ProcessChainLn.Modify();

            if ProcessChainLn."Previous Task Code" <> '' then begin
                ProcessChainLn2.SetFilter("Task Code", ProcessChainLn."Previous Task Code");
                if ProcessChainLn2.Find('-') then
                    repeat
                        SetProcessChainLnSequenceback(
                          TaskSequence,
                          ProcessChainLn2,
                          MaxSequences,
                          ActSequences + 1,
                          TotalCalculation);
                    until ProcessChainLn2.Next() = 0;
            end;
        end else begin
            SequenceNo := 1;
            ProcessChainLn2 := ProcessChainLn;
            ProcessChainLn2.SetRange("Document No.", ProcessChainLn."Document No.");
            SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn2);
#pragma warning disable AA0008
            if ProcessChainLn2.Find() then  // has to be Find and not Find('-')!
#pragma warning restore AA0008
                repeat
                    if TotalCalculation then
                        ProcessChainLn2."Sequence No. (Backward)" := SequenceNo
                    else
                        ProcessChainLn2."Sequence No. (Actual)" := SequenceNo;
                    ProcessChainLn2.Modify();
                    SequenceNo := SequenceNo + 1;
                until ProcessChainLn2.Next(-1) = 0;
        end;
    end;

    local procedure CalcDatesForProcessChainLines(ProcessChainHdr: Record "Process Chain Hdr")
    var
        ProcessChainLn: Record "Process Chain Ln";
        EmptyProcessChainLn: Record "Process Chain Ln";
        MaxSequenceNo: Integer;
    begin
        ProcessChainLn.Reset();
        ProcessChainLn.SetCurrentKey("Document No.", "Sequence No. (Actual)");
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn);
        if not ProcessChainLn.FindLast() then
            exit;
        MaxSequenceNo := ProcessChainLn."Sequence No. (Actual)";

        ProcessChainHdr.TestField("Start/End Date for Calculation");
        case ProcessChainHdr."Date Calculation Direction" of
            ProcessChainHdr."Date Calculation Direction"::Forward:
                CalcDatesForProcessChainForward(ProcessChainHdr."No.", EmptyProcessChainLn, ProcessChainHdr."Start/End Date for Calculation", 1, MaxSequenceNo);
            ProcessChainHdr."Date Calculation Direction"::Backward:
                CalcDatesForProcessChainBack(ProcessChainHdr."No.", EmptyProcessChainLn, ProcessChainHdr."Start/End Date for Calculation", 1, MaxSequenceNo);
        end;
    end;

    /// <summary>
    /// /// [ProcessChain] Calculate Dates for Process Chain Line
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    procedure CalcDatesForFollowedProcessChainLine(var ProcessChainLn: Record "Process Chain Ln")
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        ProcessChainLn2: Record "Process Chain Ln";
        MaxSequenceNo: Integer;
    begin
        if ProcessChainLn."Sequence No. (Actual)" = 0 then
            exit;

        ProcessChainHdr.Get(ProcessChainLn."Document No.");

        ProcessChainLn2.Reset();
        ProcessChainLn2.SetCurrentKey("Document No.", "Sequence No. (Actual)");
        ProcessChainLn2.SetRange("Document No.", ProcessChainHdr."No.");
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn2);
        if not ProcessChainLn2.FindLast() then
            exit;
        MaxSequenceNo := ProcessChainLn2."Sequence No. (Actual)";
        if MaxSequenceNo = ProcessChainLn."Sequence No. (Actual)" then
            exit;

        case ProcessChainHdr."Date Calculation Direction" of
            ProcessChainHdr."Date Calculation Direction"::Forward:
                begin
                    ProcessChainLn.TestField("Start Date");
                    CalcDatesForProcessChainForward(ProcessChainHdr."No.", ProcessChainLn, ProcessChainLn."Start Date", ProcessChainLn."Sequence No. (Actual)", MaxSequenceNo);
                end;
            ProcessChainHdr."Date Calculation Direction"::Backward:
                begin
                    ProcessChainLn.TestField("Due Date");
                    CalcDatesForProcessChainBack(ProcessChainHdr."No.", ProcessChainLn, ProcessChainLn."Due Date", ProcessChainLn."Sequence No. (Actual)", MaxSequenceNo);
                end;
        end;
    end;

    local procedure CalcDatesForProcessChainForward(ProcessChainHdrNo: Code[20]; CalledFromProcessChainLn: Record "Process Chain Ln"; StartDate: Date; ActualSequenceNo: Integer; MaxSequenceNo: Integer)
    var
        ProcessChainLn: Record "Process Chain Ln";
        EmptyProcessChainLn: Record "Process Chain Ln";
        LatestDueDate: Date;
    begin
        LatestDueDate := 0D;
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdrNo);
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn);
        ProcessChainLn.SetRange("Sequence No. (Actual)", ActualSequenceNo);
        if ProcessChainLn.FindSet(true) then
            repeat
                if (CalledFromProcessChainLn."Line No." = 0) or (ProcessChainLn."Line No." <> CalledFromProcessChainLn."Line No.") then begin
                    if EmptyProcessChainLn.Status in [ProcessChainLn.Status::Open] then begin
                        ProcessChainLn.Validate("Start Date", StartDate);
                        ProcessChainLn.Modify();
                    end;
                end else
                    ProcessChainLn := CalledFromProcessChainLn;

                if (LatestDueDate = 0D) or (LatestDueDate < ProcessChainLn."Due Date") then
                    LatestDueDate := ProcessChainLn."Due Date";
            until ProcessChainLn.Next() = 0;

        if ActualSequenceNo < MaxSequenceNo then
            CalcDatesForProcessChainForward(ProcessChainHdrNo, EmptyProcessChainLn, LatestDueDate, ActualSequenceNo + 1, MaxSequenceNo);
    end;

    local procedure CalcDatesForProcessChainBack(ProcessChainHdrNo: Code[20]; CalledFromProcessChainLn: Record "Process Chain Ln"; DueDate: Date; ActualSequenceNo: Integer; MaxSequenceNo: Integer)
    var
        ProcessChainLn: Record "Process Chain Ln";
        EmptyProcessChainLn: Record "Process Chain Ln";
        EarliestStartDate: Date;
    begin
        EarliestStartDate := 0D;
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdrNo);
        SetStatusFilterNotUpdateForProcessChainLn(ProcessChainLn);
        ProcessChainLn.SetRange("Sequence No. (Actual)", ActualSequenceNo);
        if ProcessChainLn.FindSet(true) then
            repeat
                if (CalledFromProcessChainLn."Line No." = 0) or (ProcessChainLn."Line No." <> CalledFromProcessChainLn."Line No.") then
                    if EmptyProcessChainLn.Status in [ProcessChainLn.Status::Open] then begin
                        ProcessChainLn.Validate("Due Date", DueDate);
                        ProcessChainLn.Modify();
                    end;

                if (EarliestStartDate = 0D) or (EarliestStartDate > ProcessChainLn."Start Date") then
                    EarliestStartDate := ProcessChainLn."Start Date";
            until ProcessChainLn.Next() = 0;

        if ActualSequenceNo < MaxSequenceNo then
            CalcDatesForProcessChainBack(ProcessChainHdrNo, EmptyProcessChainLn, EarliestStartDate, ActualSequenceNo + 1, MaxSequenceNo);
    end;
    #endregion Sequence and Date Calculation

    #region Events
    [IntegrationEvent(false, false)]
    local procedure OnBefoResetStatusFilterNotUpdateForProcessChainLn(var ProcessChainLn: Record "Process Chain Ln"; var IsHandled: Boolean)
    begin
    end;
    #endregion Events
}
