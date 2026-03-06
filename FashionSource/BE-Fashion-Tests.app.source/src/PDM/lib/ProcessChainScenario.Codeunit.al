namespace BeTerna.Fashion.Test.Pdm;

using BeTerna.PDM.ProcessChain.Task;
using Microsoft.CRM.Team;
using BeTerna.PDM.ProcessChain.Template;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Setup;
using BeTerna.PDM.ProcessChain.Interface;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;

codeunit 92107 ProcessChainScenario
{
    Access = Public;

    var
        LibraryUtility: Codeunit "Library - Utility";
        ProcessChainNotCreatedErr: Label 'Process chain was not created for purchase document %1.', Comment = '%1 = Purchase document no.';


    procedure InsetSetupTables()
    var
        ProcessChainSetup: Record "Process Chain Setup";
    begin
        if not ProcessChainSetup.Get() then begin
            ProcessChainSetup.Init();
            ProcessChainSetup.Insert();
        end;
    end;

    local procedure CreateProcessChainResponibilityPerson(var SalespersonPurchaser: Record "Salesperson/Purchaser"): Code[20]
    Var
        LibrarySales: Codeunit "Library - Sales";
    begin
        LibrarySales.CreateSalesperson(SalespersonPurchaser);
        SalespersonPurchaser."BET FN Process Chain Person" := true;
        SalespersonPurchaser.Modify();

        exit(SalespersonPurchaser.Code);
    end;

    local procedure CreateProcessChainTask(var ProcessChainTask: Record "Process Chain Task"): Code[10]
    var
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        DurationInteger: Integer;
    begin
        ProcessChainTask.Init();
        ProcessChainTask.Validate(Code, LibraryUtility.GenerateRandomCode(ProcessChainTask.FieldNo(Code), DATABASE::"Process Chain Task"));
        ProcessChainTask.Validate(Description, ProcessChainTask.Code);
        ProcessChainTask.Responsibility := CreateProcessChainResponibilityPerson(SalespersonPurchaser);
        DurationInteger := Random(50);
        if DurationInteger = 0 then
            DurationInteger := 1;
#pragma warning disable AA0217
        Evaluate(ProcessChainTask.Duration, StrSubstNo('<%1D>', DurationInteger));
#pragma warning restore AA0217
        ProcessChainTask.Insert(true);
        exit(ProcessChainTask.Code);
    end;


    local procedure CreateProcessChainTemplate(var ProcessChainTemplHdr: Record "Process Chain Templ Hdr"): Code[10]
    var
        ProcessChainTemplLn: Record "Process Chain Templ Ln";
        NextLineNo: Integer;
        NoOfLines: Integer;
        i: Integer;
    begin
        CreateProcessChainTaskTemplateHeader(ProcessChainTemplHdr);
        NoOfLines := 20;
        NextLineNo := 0;
        for i := 1 to NoOfLines do
            CreateProcessChainTemplateLine(ProcessChainTemplHdr.code, NextLineNo, ProcessChainTemplLn);

        exit(ProcessChainTemplHdr.Code);
    end;

    local procedure CreateProcessChainTaskTemplateHeader(var ProcessChainTemplHdr: Record "Process Chain Templ Hdr"): Code[10]
    begin
        ProcessChainTemplHdr.Init();
        ProcessChainTemplHdr.Validate(code, LibraryUtility.GenerateRandomCode(ProcessChainTemplHdr.FieldNo(code), DATABASE::"Process Chain Templ Hdr"));
        ProcessChainTemplHdr.Validate(Description, ProcessChainTemplHdr.Code);
        ProcessChainTemplHdr.Insert(true);

        exit(ProcessChainTemplHdr.Code);
    end;

    local procedure CreateProcessChainTemplateLine(ProcessChainTemplateHdrCode: code[10]; var NextLineNo: Integer; var ProcessChainTemplLn: Record "Process Chain Templ Ln")
    var
        ProcessChainTask: Record "Process Chain Task";
        TempProcessChainTemplLn: Record "Process Chain Templ Ln";  //!! temporary;
    begin
        ProcessChainTemplLn.Init();
        ProcessChainTemplLn.Code := ProcessChainTemplateHdrCode;
        NextLineNo += 10000;
        ProcessChainTemplLn."Line No." := NextLineNo;
        ProcessChainTemplLn.Validate("Task Code", CreateProcessChainTask(ProcessChainTask));

        //!!TempProcessChainTemplLn.Copy(ProcessChainTemplLn, true);
        TempProcessChainTemplLn.Reset();
        TempProcessChainTemplLn.SetRange(Code, ProcessChainTemplateHdrCode);
        TempProcessChainTemplLn.SetFilter("Line No.", '<%1', ProcessChainTemplLn."Line No.");
        if TempProcessChainTemplLn.FindLast() then
            ProcessChainTemplLn.Validate("Next Task Code", TempProcessChainTemplLn."Task Code");

        ProcessChainTemplLn.insert();
    end;


    local procedure CreateProcessChainDocumentTemplAssigned(ProcessChainHdr: Code[20]; var NextLineNo: Integer; var ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As")
    var
        ProcessChainTemplHdr: Record "Process Chain Templ Hdr";
    begin
        ProcessChainHdrTpAs.Init();
        ProcessChainHdrTpAs."Document No." := ProcessChainHdr;
        NextLineNo += 10000;
        ProcessChainHdrTpAs."Line No." := NextLineNo;
        ProcessChainHdrTpAs.Validate("Template Code", CreateProcessChainTemplate(ProcessChainTemplHdr));
        ProcessChainHdrTpAs.Sequence := ProcessChainHdrTpAs."Line No." / 10000;
        ProcessChainHdrTpAs.Insert();
    end;

    local procedure CreateProcessChainDocumentForItem(Item: Record Item; var ProcessChainHdr: Record "Process Chain Hdr"): Code[20]
    var
        ProcessChainSetup: Record "Process Chain Setup";
        ProcessChainFacade: Codeunit "Process Chain Facade";

    begin
        LibraryUtility.UpdateSetupNoSeriesCode(DATABASE::"Process Chain Setup", ProcessChainSetup.FieldNo("Process Chain Document Nos"));
        ProcessChainFacade.CreateProcessChain(Item, false, false, false);

        ProcessChainHdr.Reset();
        ProcessChainHdr.SetCurrentKey("Source No.", "Source Subtype", "Source Line No.", "Source Type");
        ProcessChainHdr.SetRange("Source Type", Database::Item);
        ProcessChainHdr.SetRange("Source No.", Item."No.");
        ProcessChainHdr.SetRange("Source Subtype", 0);
        ProcessChainHdr.SetRange("Source Line No.", 0);
        ProcessChainHdr.FindFirst();
        exit(ProcessChainHdr."No.");
    end;

    local procedure CreateProcessChainDocumentForItemWithTemplate(Item: Record Item; var ProcessChainHdr: Record "Process Chain Hdr"): Code[20]
    var
        ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As";
        ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";
        NoOfTemplatesAssigned: Integer;
        i: Integer;
        NextLineNo: Integer;
    begin
        CreateProcessChainDocumentForItem(Item, ProcessChainHdr);
        NoOfTemplatesAssigned := 2;
        NextLineNo := 0;

        for i := 1 to NoOfTemplatesAssigned do begin
            CreateProcessChainDocumentTemplAssigned(ProcessChainHdr."No.", NextLineNo, ProcessChainHdrTpAs);
            ProcessChainLnMgt.GetProcessChainTemplateLinesForProcessChain(ProcessChainHdr, false);
        end;
        exit(ProcessChainHdr."No.");
    end;

    procedure CreateProcessChainDocumentForItemWithTemplateAndDateCalculationForward(Item: Record Item; var ProcessChainHdr: Record "Process Chain Hdr"): Code[20]
    var
        ProcessChainDateMgt: Codeunit "Process Chain Date Mgt";
    begin
        CreateProcessChainDocumentForItemWithTemplate(Item, ProcessChainHdr);

        ProcessChainHdr.Validate("Date Calculation Direction", ProcessChainHdr."Date Calculation Direction"::Forward);
        ProcessChainHdr."Start/End Date for Calculation" := WorkDate();
        ProcessChainHdr.Modify();

        ProcessChainDateMgt.InitialDatesForProcessChain(ProcessChainHdr, false);
        exit(ProcessChainHdr."No.");
    end;

    procedure CreateProcessChainDocumentForItemWithTemplateAndDateCalculationBackward(Item: Record Item; var ProcessChainHdr: Record "Process Chain Hdr"): Code[20]
    var
        ProcessChainDateMgt: Codeunit "Process Chain Date Mgt";
    begin
        CreateProcessChainDocumentForItemWithTemplate(Item, ProcessChainHdr);

        ProcessChainHdr.Validate("Date Calculation Direction", ProcessChainHdr."Date Calculation Direction"::Backward);
        ProcessChainHdr."Start/End Date for Calculation" := WorkDate();
        ProcessChainHdr.Modify();

        ProcessChainDateMgt.InitialDatesForProcessChain(ProcessChainHdr, false);
        exit(ProcessChainHdr."No.");
    end;


    local procedure CreateProcessChainDocumentForPurchaseOrder(PurchaseHeader: Record "Purchase Header"; var ProcessChainHdr: Record "Process Chain Hdr"): Code[20]
    var
        ProcessChainSetup: Record "Process Chain Setup";
        ProcessChainFacade: Codeunit "Process Chain Facade";

    begin
        LibraryUtility.UpdateSetupNoSeriesCode(DATABASE::"Process Chain Setup", ProcessChainSetup.FieldNo("Process Chain Document Nos"));
        ProcessChainFacade.CreateProcessChain(PurchaseHeader, false, true, false);

        ProcessChainHdr.Reset();
        ProcessChainHdr.SetCurrentKey("Source No.", "Source Subtype", "Source Line No.", "Source Type");
        ProcessChainHdr.SetRange("Source Type", Database::"Purchase Header");
        ProcessChainHdr.SetRange("Source No.", PurchaseHeader."No.");
        ProcessChainHdr.SetRange("Source Subtype", PurchaseHeader."Document Type".AsInteger());
        ProcessChainHdr.SetRange("Source Line No.", 0);
        if not ProcessChainHdr.FindFirst() then
            Error(ProcessChainNotCreatedErr, PurchaseHeader."No.");

        exit(ProcessChainHdr."No.");
    end;

    local procedure CreateProcessChainDocumentForPurchaseOrderWithTemplate(PurchaseHeader: Record "Purchase Header"; var ProcessChainHdr: Record "Process Chain Hdr"): Code[20]
    var
        ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As";
        ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";
        NoOfTemplatesAssigned: Integer;
        i: Integer;
        NextLineNo: Integer;
    begin
        CreateProcessChainDocumentForPurchaseOrder(PurchaseHeader, ProcessChainHdr);
        NoOfTemplatesAssigned := 2;
        NextLineNo := 0;

        for i := 1 to NoOfTemplatesAssigned do begin
            CreateProcessChainDocumentTemplAssigned(ProcessChainHdr."No.", NextLineNo, ProcessChainHdrTpAs);
            ProcessChainLnMgt.GetProcessChainTemplateLinesForProcessChain(ProcessChainHdr, false);
        end;
        exit(ProcessChainHdr."No.");
    end;

    procedure CreateProcessChainDocumentForPurchaseOrderWithTemplateAndDateCalculationForward(PurchaseHeader: Record "Purchase Header"; var ProcessChainHdr: Record "Process Chain Hdr"): Code[20]
    var
        ProcessChainDateMgt: Codeunit "Process Chain Date Mgt";
    begin
        CreateProcessChainDocumentForPurchaseOrderWithTemplate(PurchaseHeader, ProcessChainHdr);

        ProcessChainHdr.Validate("Date Calculation Direction", ProcessChainHdr."Date Calculation Direction"::Forward);
        ProcessChainHdr."Start/End Date for Calculation" := WorkDate();
        ProcessChainHdr.Modify();

        ProcessChainDateMgt.InitialDatesForProcessChain(ProcessChainHdr, false);
        exit(ProcessChainHdr."No.");
    end;

    procedure CreateProcessChainDocumentForPurchaseOrderWithTemplateAndDateCalculationBackward(PurchaseHeader: Record "Purchase Header"; var ProcessChainHdr: Record "Process Chain Hdr"): Code[20]
    var
        ProcessChainDateMgt: Codeunit "Process Chain Date Mgt";
    begin
        CreateProcessChainDocumentForPurchaseOrderWithTemplate(PurchaseHeader, ProcessChainHdr);

        ProcessChainHdr.Validate("Date Calculation Direction", ProcessChainHdr."Date Calculation Direction"::Backward);
        ProcessChainHdr."Start/End Date for Calculation" := WorkDate();
        ProcessChainHdr.Modify();

        ProcessChainDateMgt.InitialDatesForProcessChain(ProcessChainHdr, false);
        exit(ProcessChainHdr."No.");
    end;





}


