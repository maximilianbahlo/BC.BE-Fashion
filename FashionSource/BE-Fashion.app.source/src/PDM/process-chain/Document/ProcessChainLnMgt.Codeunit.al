
namespace BeTerna.PDM.ProcessChain.Document;
using Microsoft.Inventory.Item;
using Microsoft.CRM.Team;
using BeTerna.PDM.ProcessChain.Template;
using System.Utilities;
using Microsoft.Foundation.Calendar;
using BeTerna.PDM.ProcessChain.Interface;
using Microsoft.Purchases.Document;

/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5138657 "Process Chain Ln Mgt"
{
    Access = Public;
    Permissions =
        tabledata "Customized Calendar Change" = r,
        tabledata "Process Chain Hdr" = r,
        tabledata "Process Chain Hdr Tp As" = r,
        tabledata "Process Chain Ln" = rimd,
        tabledata "Process Chain Templ Ln" = r,
        tabledata "Purchase Header" = r,
        tabledata "Purchase Line" = r,
        tabledata "Team Salesperson" = r;

    var
        ProcessChainFacade: Codeunit "Process Chain Facade";

    /// <summary>
    /// [ProcessChain] Get the team code from the team salesperson table and set the values in the process chain line.
    /// </summary>
    /// <param name="ProcessChainlLn"></param>
    procedure ProcessChainLnkOnValidateResponsibility(var ProcessChainlLn: Record "Process Chain Ln")
    var
        TeamSalesperson: Record "Team Salesperson";
    begin
        if ProcessChainlLn.Responsibility = '' then
            ProcessChainlLn.Team := ''
        else begin
            TeamSalesperson.Reset();
            TeamSalesperson.SetCurrentKey("Salesperson Code");
            TeamSalesperson.SetRange("Salesperson Code", ProcessChainlLn.Responsibility);
            TeamSalesperson.SetRange("BET FN Process Chain Team", true);
            if TeamSalesperson.Find('-') and (TeamSalesperson.Next() = 0) then
                ProcessChainlLn.Team := TeamSalesperson."Team Code"
            else
                ProcessChainlLn.Team := '';
        end;
    end;

    /// <summary>
    /// [ProcessChain] Get the process chain templates for the process chain header.
    /// </summary>
    /// <param name="ProcessChainHdr"></param>
    /// <param name="ConfirmQuestion"></param>
    procedure GetProcessChainTemplateLinesForProcessChain(var ProcessChainHdr: Record "Process Chain Hdr"; ConfirmQuestion: Boolean)
    var
        ProcessChainTemplLn: Record "Process Chain Templ Ln";
        ProcessChainLn: Record "Process Chain Ln";
        ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As";
        ConfirmManagement: Codeunit "Confirm Management";
        NextLineNo: Integer;
        IsHandled: Boolean;
        ConfirmLbl: Label 'Get assigned Templatse to Process Chain. Continue?';
        CancelErr: Label 'User cancelled the operation.';

    begin
        if ConfirmQuestion then
            if not ConfirmManagement.GetResponseOrDefault(ConfirmLbl, true) then
                Error(CancelErr);

        DeleteProcessChainLines(ProcessChainHdr."No.", false);
        NextLineNo := 10000;
        ProcessChainHdrTpAs.Reset();
        ProcessChainHdrTpAs.SetRange("Document No.", ProcessChainHdr."No.");
        if ProcessChainHdrTpAs.FindSet() then
            repeat
                ProcessChainTemplLn.Reset();
                ProcessChainTemplLn.SetRange(Code, ProcessChainHdrTpAs."Template Code");
                if ProcessChainTemplLn.FindSet() then
                    repeat
                        ProcessChainLn.Reset();
                        ProcessChainLn.Init();
                        ProcessChainLn."Document No." := ProcessChainHdr."No.";
                        ProcessChainLn."Process Chain Tmpl Code" := ProcessChainTemplLn.Code;
                        ProcessChainLn."Line No." := NextLineNo;
                        NextLineNo += 10000;
                        ProcessChainLn.Sequence := ProcessChainHdrTpAs.Sequence;
                        ProcessChainLn."Source Type" := ProcessChainHdr."Source Type";
                        ProcessChainLn."Task Code" := ProcessChainTemplLn."Task Code";

                        ProcessChainLn."Task Description" := ProcessChainTemplLn."Task Description";
                        ProcessChainLn."Task Description 2" := ProcessChainTemplLn."Task Description 2";
                        ProcessChainLn.Responsibility := ProcessChainTemplLn.Responsibility;
                        ProcessChainLn."Duration" := ProcessChainTemplLn."Duration";
                        ProcessChainLn."Update Due Date Direction" := ProcessChainTemplLn."Update Due Date Direction";
                        ProcessChainLn."Receiver Type" := ProcessChainTemplLn."Receiver Type";
                        ProcessChainLn."Next Task Code" := ProcessChainTemplLn."Next Task Code";

                        OnAfterGetProcessChainTemplateLinesForProcessChain(ProcessChainLn, ProcessChainTemplLn, IsHandled);

                        ProcessChainLn.Insert();

                        ProcessChainFacade.SetItemNoForProcessChainLn(ProcessChainHdr, ProcessChainLn);

                        if (ProcessChainLn."Item No." <> '') or (ProcessChainLn.Receiver <> '') then
                            ProcessChainLn.Modify();
                    until ProcessChainTemplLn.Next() = 0;
            until ProcessChainHdrTpAs.Next() = 0;
    end;

    /// <summary>
    /// [ProcessChain] Calculate the dates for the process chain line.
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    /// <param name="CurrFieldNo"></param>
    /// <param name="CalledFieldNo"></param>
    /// <param name="UpdateFollowedLines"></param>
    procedure CalcDatesForProcessChainLine(var ProcessChainLn: Record "Process Chain Ln"; CurrFieldNo: Integer; CalledFieldNo: Integer; UpdateFollowedLines: Boolean)
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        ProcessChainDateMgt: Codeunit "Process Chain Date Mgt";
        SourceCalenderType: Enum "Calendar Source Type";
    begin

        case CalledFieldNo of
            ProcessChainLn.FieldNo("Start Date"):
                begin
                    if CurrFieldNo = ProcessChainLn.FieldNo("Start Date") then begin
                        ProcessChainLn.TestField(Status, ProcessChainLn.Status::Open);
                        ProcessChainLn.TestField("Confirmed Date", 0D);
                        ProcessChainLn."Manual Start Date" := (ProcessChainLn."Start Date" <> 0D);
                    end;

                    if (ProcessChainLn."Confirmed Date" = 0D) and (ProcessChainLn."Status" in [ProcessChainLn.Status::Open, ProcessChainLn.Status::Canceled]) then
                        if ProcessChainHdr.Get(ProcessChainLn."Document No.") then
                            ProcessChainLn."Due Date" := CalcDateFromBaseDate(
                                SourceCalenderType::"BET FN Process Chain Hdr",
                                ProcessChainHdr."No.",
                                ProcessChainLn."Start Date",
                                ProcessChainLn.Duration,
                                ProcessChainHdr."Date Calculation Direction"::Forward,
                                ProcessChainHdr."Base Calendar Code",
                                ProcessChainLn.Status);
                    if UpdateFollowedLines then
                        ProcessChainDateMgt.CalcDatesForFollowedProcessChainLine(ProcessChainLn);

                end;
            ProcessChainLn.FieldNo("Due Date"):
                begin
                    if CurrFieldNo = ProcessChainLn.FieldNo("Due Date") then begin
                        ProcessChainLn.TestField(Status, ProcessChainLn.Status::Open);
                        ProcessChainLn.TestField("Confirmed Date", 0D);
                        ProcessChainLn."Manual Due Date" := (ProcessChainLn."Due Date" <> 0D);
                    end;
                    if ProcessChainHdr.Get(ProcessChainLn."Document No.") then
                        ProcessChainLn."Start Date" := CalcDateFromBaseDate(
                            SourceCalenderType::"BET FN Process Chain Hdr",
                            ProcessChainHdr."No.",
                            ProcessChainLn."Due Date",
                            ProcessChainLn.Duration,
                            ProcessChainHdr."Date Calculation Direction"::Backward,
                            ProcessChainHdr."Base Calendar Code",
                            ProcessChainLn.Status);
                    if UpdateFollowedLines then
                        ProcessChainDateMgt.CalcDatesForFollowedProcessChainLine(ProcessChainLn);
                end;
            ProcessChainLn.FieldNo("Confirmed Date"):
                begin
                    if ProcessChainLn."Confirmed Date" <> 0D then begin
                        ConfirmedDateToDueDateForProcessChainLn(ProcessChainLn);
                        ProcessChainLn.Status := ProcessChainLn.Status::Finished
                    end else begin
                        ProcessChainLn.Status := ProcessChainLn.Status::Open;
                        ProcessChainLn.Validate("Start Date");
                    end;
                    if UpdateFollowedLines then
                        ProcessChainDateMgt.CalcDatesForFollowedProcessChainLine(ProcessChainLn);
                end;
        end;
    end;

    local procedure ConfirmedDateToDueDateForProcessChainLn(var ProcessChainLn: Record "Process Chain Ln"): Boolean
    begin
        case ProcessChainLn."Update Due Date Direction" of
            ProcessChainLn."Update Due Date Direction"::Allways:
                begin
                    ProcessChainLn."Due Date" := ProcessChainLn."Confirmed Date";
                    exit(true);
                end;
            ProcessChainLn."Update Due Date Direction"::OnlyifConfirmedDateislater:
                if (ProcessChainLn."Due Date" < ProcessChainLn."Confirmed Date") then begin
                    ProcessChainLn."Due Date" := ProcessChainLn."Confirmed Date";
                    exit(true);
                end;
            ProcessChainLn."Update Due Date Direction"::OnlyifConfirmedDateisearlier:
                if (ProcessChainLn."Due Date" > ProcessChainLn."Confirmed Date") then begin
                    ProcessChainLn."Due Date" := ProcessChainLn."Confirmed Date";
                    exit(true);
                end;
        end;
        exit(false);
    end;

    local procedure CalcDateFromBaseDate(
        SourceCalenderType: Enum "Calendar Source Type";
        SourceCode: Code[20];
        BaseDate: Date;
        Duration: DateFormula;
        Direction: Option "Forward","Backward";
        BaseCalenderCode: Code[10];
        LineStatus: Option "Open","Finished","Canceled"): Date
    var
        CustomCalendarChange: array[2] of Record "Customized Calendar Change";
        CalendarMgmt: Codeunit "Calendar Management";
        DateFormulaAsText: Text;
    begin
        if BaseDate = 0D then
            exit(BaseDate);
        if LineStatus in [LineStatus::Canceled] then
            Evaluate(Duration, '<0D>');

        DateFormulaAsText := Format(Duration);
        if DateFormulaAsText = '' then
            exit(BaseDate)
        else begin
            CustomCalendarChange[1].SetSource(SourceCalenderType, SourceCode, '', BaseCalenderCode);

            case Direction of
                Direction::Forward:
                    exit(CalendarMgmt.CalcDateBOC(Format(Duration), BaseDate, CustomCalendarChange, false));
                Direction::Backward:
                    exit(CalendarMgmt.CalcDateBOC2(Format(Duration), BaseDate, CustomCalendarChange, false));
            end;
        end;
    end;

    /// <summary>
    /// [ProcessChain] Process chain status changed.
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    /// <param name="CurrFieldNo"></param>
    /// <param name="UpdateFollowedLines"></param>
    procedure ProcessChainStatusChanged(var ProcessChainLn: Record "Process Chain Ln"; CurrFieldNo: Integer; UpdateFollowedLines: Boolean)
    var
        ProcessChainDateMgt: Codeunit "Process Chain Date Mgt";
    begin
        case ProcessChainLn.Status of
            ProcessChainLn.Status::Canceled:
                begin
                    if CurrFieldNo = ProcessChainLn.FieldNo(Status) then begin
                        ProcessChainLn."Confirmed Date" := 0D;
                        ProcessChainLn.Validate("Start Date");
                    end;
                    if UpdateFollowedLines then
                        ProcessChainDateMgt.CalcDatesForFollowedProcessChainLine(ProcessChainLn);
                end;
            ProcessChainLn.Status::Finished:
                begin
                    if CurrFieldNo = ProcessChainLn.FieldNo(Status) then begin
                        ProcessChainLn.TestField("Confirmed Date", 0D);
                        ProcessChainLn.Validate("Confirmed Date", WorkDate());
                        ProcessChainLn.Validate("Start Date");
                    end;
                    if UpdateFollowedLines then
                        ProcessChainDateMgt.CalcDatesForFollowedProcessChainLine(ProcessChainLn);
                end;
            ProcessChainLn.Status::Open:
                begin
                    if CurrFieldNo = ProcessChainLn.FieldNo(Status) then begin
                        if ProcessChainLn."Confirmed Date" <> 0D then
                            ProcessChainLn."Confirmed Date" := 0D;
                        ProcessChainLn.Validate("Start Date");
                    end;
                    if UpdateFollowedLines then
                        ProcessChainDateMgt.CalcDatesForFollowedProcessChainLine(ProcessChainLn);
                end;
        end;
    end;
    /// <summary>
    /// [ProcessChain] Open the process chain card from the process chain line.
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    procedure OpenProcessChainCardForProcessChainLn(ProcessChainLn: Record "Process Chain Ln")
    var
        ProcessChainHdr: Record "Process Chain Hdr";
    begin
        if not ProcessChainHdr.Get(ProcessChainLn."Document No.") then
            exit;
        Page.Run(Page::"Process Chain Hdr Card", ProcessChainHdr);
    end;

    /// <summary>
    /// [ProcessChain] Open the source document from the process chain line.
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    procedure OpenSourceDocumentForProcessChainLn(ProcessChainLn: Record "Process Chain Ln")
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        ProcessChainHdrMgt: Codeunit "Process Chain Hdr Mgt";
    begin
        if not ProcessChainHdr.Get(ProcessChainLn."Document No.") then
            exit;
        ProcessChainHdrMgt.OpenSourceDocumentForProcessChainHdr(ProcessChainHdr);
    end;

    procedure DeleteProcessChainLines(ProcessChainDocumentNo: Code[20]; ConfirmIfLinesExist: Boolean)
    var
        ProcessChainLn: Record "Process Chain Ln";
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmLbl: Label 'Delete all lines for the process chain. Continue?';
        CancelErr: Label 'User cancelled the operation.';
    begin
        if ProcessChainDocumentNo = '' then
            exit;

        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainDocumentNo);
        if ProcessChainLn.IsEmpty then
            exit;
        if ConfirmIfLinesExist then
            if not ConfirmManagement.GetResponseOrDefault(ConfirmLbl, true) then
                Error(CancelErr);
        ProcessChainLn.DeleteAll();
    end;

    #region Table Trigger
    /// <summary>
    /// [ProcessChain] OnValidateQuantityType trigger.
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    procedure OnValidateQuantityType(var ProcessChainLn: Record "Process Chain Ln")
    begin
        case ProcessChainLn."Quantity Type" of
            ProcessChainLn."Quantity Type"::"All Variants":
                ProcessChainLn."Variant Code" := '';
        /*
        ProcessChainLn."Quantity Type"::"One Variant":
            begin
            end;
        */
        end;
    end;

    /// <summary>
    /// [ProcessChain] OnInsertRecord trigger.
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    procedure OnInsertRecord(var ProcessChainLn: Record "Process Chain Ln")
    var
        ProcessChainHdr: Record "Process Chain Hdr";
    begin
        if ProcessChainHdr.Get(ProcessChainLn."Document No.") then
            ProcessChainLn."Source Type" := ProcessChainHdr."Source Type";
    end;
    #endregion Table Trigger

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetProcessChainTemplateLinesForProcessChain(var ProcessChainLn: Record "Process Chain Ln"; ProcessChainTemplLn: Record "Process Chain Templ Ln"; var IsHandled: Boolean)
    begin
    end;
}
