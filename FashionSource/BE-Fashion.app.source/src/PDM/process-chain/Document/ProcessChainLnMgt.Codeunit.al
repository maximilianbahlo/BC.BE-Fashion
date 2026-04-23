
namespace BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Interface;
using BeTerna.PDM.ProcessChain.Setup;
using BeTerna.PDM.ProcessChain.Template;
using Microsoft.CRM.Team;
using Microsoft.Foundation.Calendar;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;
using System.Utilities;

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
        ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As";
        ConfirmManagement: Codeunit "Confirm Management";
        NextLineNo: Integer;
        ConfirmLbl: Label 'Get assigned templates for Process Chain. Continue?';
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
                CreateLinesFromTemplate(ProcessChainHdr, ProcessChainHdrTpAs, NextLineNo);
            until ProcessChainHdrTpAs.Next() = 0;
    end;

    /// <summary>
    /// [ProcessChain] Apply a single process chain template to the process chain header.
    /// This procedure adds lines from one template assignment without deleting existing lines.
    /// </summary>
    /// <param name="ProcessChainHdrTpAs">The template assignment record to apply.</param>
    procedure ApplySingleProcessChainTemplate(var ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As")
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        ProcessChainLn: Record "Process Chain Ln";
        NextLineNo: Integer;
    begin
        if not ProcessChainHdr.Get(ProcessChainHdrTpAs."Document No.") then
            exit;

        if ProcessChainHdrTpAs."Template Code" = '' then
            exit;

        // Get next available line number
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        if ProcessChainLn.FindLast() then
            NextLineNo := ProcessChainLn."Line No." + 10000
        else
            NextLineNo := 10000;

        CreateLinesFromTemplate(ProcessChainHdr, ProcessChainHdrTpAs, NextLineNo);
    end;

    /// <summary>
    /// [ProcessChain] Check if template code is already assigned to the process chain.
    /// </summary>
    /// <param name="ProcessChainHdrTpAs">The template assignment record to check.</param>
    procedure CheckDuplicateTemplateCode(var ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As")
    var
        ProcessChainHdrTpAsCheck: Record "Process Chain Hdr Tp As";
        DuplicateTemplateErr: Label 'Template Code %1 is already assigned to this Process Chain. Each template can only be assigned once.', Comment = '%1 = Template Code';
    begin
        if ProcessChainHdrTpAs."Template Code" = '' then
            exit;

        ProcessChainHdrTpAsCheck.Reset();
        ProcessChainHdrTpAsCheck.SetRange("Document No.", ProcessChainHdrTpAs."Document No.");
        ProcessChainHdrTpAsCheck.SetRange("Template Code", ProcessChainHdrTpAs."Template Code");
        ProcessChainHdrTpAsCheck.SetFilter("Line No.", '<>%1', ProcessChainHdrTpAs."Line No.");
        if not ProcessChainHdrTpAsCheck.IsEmpty() then
            Error(DuplicateTemplateErr, ProcessChainHdrTpAs."Template Code");
    end;

    /// <summary>
    /// [ProcessChain] Handle template code change on a process chain header template assignment.
    /// Checks if auto-apply is enabled and if changed via UI, then removes lines from old template and adds lines from new template.
    /// </summary>
    /// <param name="ProcessChainHdrTpAs">The current template assignment record.</param>
    /// <param name="xProcessChainHdrTpAs">The previous template assignment record (xRec).</param>
    /// <param name="CurrFieldNo">The field number that triggered the change (0 if programmatic).</param>
    procedure HandleTemplateCodeChange(var ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As"; xProcessChainHdrTpAs: Record "Process Chain Hdr Tp As"; CurrFieldNo: Integer)
    var
        ProcessChainSetup: Record "Process Chain Setup";
        OldTemplateAssignment: Record "Process Chain Hdr Tp As";
    begin
        // Nothing to do if template code hasn't changed
        if ProcessChainHdrTpAs."Template Code" = xProcessChainHdrTpAs."Template Code" then
            exit;

        // Only auto-apply/remove template when changed manually in UI and setup is enabled
        if CurrFieldNo = ProcessChainHdrTpAs.FieldNo("Template Code") then
            if ProcessChainSetup.Get() then
                if ProcessChainSetup."Auto Apply Template" then begin
                    // First: Remove lines from old template (if there was one)
                    if xProcessChainHdrTpAs."Template Code" <> '' then begin
                        OldTemplateAssignment := xProcessChainHdrTpAs;
                        RemoveLinesForTemplateAssignment(OldTemplateAssignment);
                    end;

                    // Then: Add lines from new template (if one is set)
                    if ProcessChainHdrTpAs."Template Code" <> '' then
                        ApplySingleProcessChainTemplate(ProcessChainHdrTpAs);
                end;

        // Update template description
        ProcessChainHdrTpAs.CalcFields("Template Description");
    end;

    /// <summary>
    /// [ProcessChain] Remove lines that were created from a specific template assignment.
    /// This procedure deletes all process chain lines that belong to a template code.
    /// Lines are identified by the template code only, as this is the primary link.
    /// Only lines with Status = Open can be deleted. If any line has a different status,
    /// deletion is prevented to avoid removing already processed tasks.
    /// </summary>
    /// <param name="ProcessChainHdrTpAs">The template assignment record to remove lines for.</param>
    procedure RemoveLinesForTemplateAssignment(var ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As")
    var
        ProcessChainLn: Record "Process Chain Ln";
        NonOpenLinesErr: Label 'Cannot delete template %1 because there are tasks that have been processed (Status <> Open).', Comment = '%1 = Template Code';
    begin
        if ProcessChainHdrTpAs."Template Code" = '' then
            exit;

        // Check if there are any lines with Status <> Open
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdrTpAs."Document No.");
        ProcessChainLn.SetRange("Process Chain Tmpl Code", ProcessChainHdrTpAs."Template Code");
        ProcessChainLn.SetFilter(Status, '<>%1', ProcessChainLn.Status::Open);
        if not ProcessChainLn.IsEmpty() then
            Error(NonOpenLinesErr, ProcessChainHdrTpAs."Template Code");

        // Delete all lines that were created from this template code
        // Note: Sequence is copied from template assignment to lines for sorting,
        // but the primary link is via the Process Chain Tmpl Code field
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdrTpAs."Document No.");
        ProcessChainLn.SetRange("Process Chain Tmpl Code", ProcessChainHdrTpAs."Template Code");
        ProcessChainLn.DeleteAll(true);
    end;

    local procedure CreateLinesFromTemplate(var ProcessChainHdr: Record "Process Chain Hdr"; var ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As"; var NextLineNo: Integer)
    var
        ProcessChainTemplLn: Record "Process Chain Templ Ln";
        ProcessChainLn: Record "Process Chain Ln";
        IsHandled: Boolean;
    begin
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
        if ProcessChainLn.IsEmpty() then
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

    #region Page Trigger
    /// <summary>
    /// [ProcessChain] Initialize a new Process Chain record from filter values.
    /// This is called from OnNewRecord trigger in Process Chain pages.
    /// Reads filters (Source Type, Source No., Source Subtype) and initializes
    /// the record with Description and Item No. based on the source.
    /// </summary>
    /// <param name="ProcessChainHdr">The Process Chain header record to initialize.</param>
    procedure InitializeProcessChainFromFilters(var ProcessChainHdr: Record "Process Chain Hdr")
    var
        ItemRec: Record "Item";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        SourceTypeFilter: Text;
        SourceSubtypeFilter: Text;
        SourceNoFilter: Text;
        SourceTypeInt: Integer;
        SourceSubtypeInt: Integer;
    begin
        // Get filters from record to initialize new record with correct source
        SourceTypeFilter := ProcessChainHdr.GetFilter("Source Type");
        SourceNoFilter := ProcessChainHdr.GetFilter("Source No.");
        SourceSubtypeFilter := ProcessChainHdr.GetFilter("Source Subtype");

        // Set Source Type
        if SourceTypeFilter <> '' then
            if Evaluate(SourceTypeInt, SourceTypeFilter) then
                ProcessChainHdr."Source Type" := SourceTypeInt;

        // Set Source No.
        if SourceNoFilter <> '' then
            ProcessChainHdr."Source No." := CopyStr(SourceNoFilter, 1, MaxStrLen(ProcessChainHdr."Source No."));

        // Set Source Subtype
        if SourceSubtypeFilter <> '' then
            if Evaluate(SourceSubtypeInt, SourceSubtypeFilter) then
                ProcessChainHdr."Source Subtype" := SourceSubtypeInt;

        // Set Source Line No. to 0 (header level)
        ProcessChainHdr."Source Line No." := 0;

        // Set Description and Item No. based on Source Type
        case ProcessChainHdr."Source Type" of
            Database::"Item":
                if ItemRec.Get(ProcessChainHdr."Source No.") then begin
                    ProcessChainHdr.Description := CopyStr(ItemRec.Description, 1, MaxStrLen(ProcessChainHdr.Description));
                    if ProcessChainFacade.IsSameProcessChainForItemAndPO() then
                        ProcessChainHdr."Item No." := ItemRec."No.";
                end;
            Database::"Purchase Header":
                begin
                    PurchaseHeader.SetRange("Document Type", ProcessChainHdr."Source Subtype");
                    PurchaseHeader.SetRange("No.", ProcessChainHdr."Source No.");
                    if PurchaseHeader.FindFirst() then begin
                        ProcessChainHdr.Description := CopyStr(PurchaseHeader."Buy-from Vendor Name", 1, MaxStrLen(ProcessChainHdr.Description));

                        // Set Item No. from first Purchase Line if enabled
                        if ProcessChainFacade.IsSameProcessChainForItemAndPO() then begin
                            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
                            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
                            PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
                            if PurchaseLine.FindFirst() then
                                ProcessChainHdr."Item No." := PurchaseLine."No.";
                        end;
                    end;
                end;
        end;
    end;
    #endregion Page Trigger

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetProcessChainTemplateLinesForProcessChain(var ProcessChainLn: Record "Process Chain Ln"; ProcessChainTemplLn: Record "Process Chain Templ Ln"; var IsHandled: Boolean)
    begin
    end;
}
