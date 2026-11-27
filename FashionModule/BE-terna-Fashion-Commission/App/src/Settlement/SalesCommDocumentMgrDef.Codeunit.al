namespace BeTerna.Fashion.Commission.Settlement;

using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Ledger;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using Microsoft.Utilities;
using System.Utilities;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Ledger;

codeunit 5595133 SalesCommDocumentMgrDef implements ICommissionDocumentMgr
{
    Access = Internal;

    Permissions =
        tabledata "BET FN Agent" = r,
        tabledata CommissionCalculationHeader = rimd,
        tabledata CommissionCalculationLine = rimd,
        tabledata CommissionEntry = rm,
        tabledata CommissionSetup = r,
        tabledata "Sales Header" = im,
        tabledata "Sales Invoice Header" = rm,
        tabledata "Sales Line" = rim;

    var
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        PostedDocumentNotSupportedErr: Label 'Setting commission blocking is not supported for posted document %1.', Comment = '%1: Table Caption';

    procedure CreateDocument(var CommCalculationHeader: RecordRef)
    var
        Agent: Record "BET FN Agent";
        CommissionCalculationHeader: Record CommissionCalculationHeader;
        CommissionLine: Record CommissionCalculationLine;
        CommissionSetup: Record CommissionSetup;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        DialogManagement: Codeunit "BET FN Dialog Mgt";
        NoSeries: Codeunit "No. Series";
        ReleaseSalesDoc: Codeunit "Release Sales Document";
        SetupSubscriber: Codeunit CommHelpersSetupSubscriber;
        CommissionSettlementMgt: Codeunit CommissionSettlementMgt;
        SalesCreditMemo: Page "Sales Credit Memo";
        SalesInvoice: Page "Sales Invoice";
        NextNo: Integer;
        CommissionFromTxt: Label 'Commission from ';
        CreateSalesCrMemoLinesTxt: Label 'Create Sales Credit Memo Lines ...';
        CreateSalesInvoice: Boolean;
    begin
        CommCalculationHeader.SetTable(CommissionCalculationHeader);
        CommissionSettlementMgt.ValidateHeader(CommissionCalculationHeader);

        SetupSubscriber.GetCommissionSetup(CommissionSetup);
        CommissionSetup.TestField("Account Document Nos.");

        if not Agent.Get(CommissionCalculationHeader."Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Agent.TableCaption(), CommissionCalculationHeader."Agent No.");
        Agent.TestField("Accounting Type", Agent."Accounting Type"::"Sales Credit Memo");

        CommissionLine.Reset();
        CommissionLine.SetCurrentKey("Document No.", Indentation);
        CommissionLine.SetRange("Document No.", CommissionCalculationHeader."No.");
        CommissionLine.SetRange(Indentation, 0);
        CommissionLine.CalcSums("Commission (Agent)");
        if CommissionLine."Commission (Agent)" <= 0 then
            CreateSalesInvoice := true;

        CommissionLine.FindSet(true);

        Clear(DialogManagement);
        DialogManagement.OpenDialog(CommissionLine.Count(), CreateSalesCrMemoLinesTxt);

        CreateSalesHeader(SalesHeader, CommissionSetup, Agent, CommissionCalculationHeader, NoSeries, CreateSalesInvoice);

        NextNo := 10000;
        repeat
            CreateSalesLineAndUpdateCommissionLine(SalesLine, CommissionLine, SalesHeader, Agent, NextNo, CommissionFromTxt, CreateSalesInvoice);

            NextNo := NextNo + 10000;
            DialogManagement.UpdateDialog(0);
        until CommissionLine.Next() = 0;

        UpdateSalesCommissionCalculationHeader(CommissionCalculationHeader, SalesHeader, CreateSalesInvoice);

        Clear(ReleaseSalesDoc);
        ReleaseSalesDoc.PerformManualRelease(SalesHeader);
        DialogManagement.CloseDialog();

        OpenSalesCommissionDocument(SalesHeader, SalesCreditMemo, SalesInvoice, CreateSalesInvoice);
    end;

    local procedure CreateSalesHeader(var SalesHeader: Record "Sales Header"; CommissionSetup: Record CommissionSetup; Agent: Record "BET FN Agent"; CommCalculationHeader: Record CommissionCalculationHeader; NoSeries: Codeunit "No. Series"; CreateSalesInvoice: Boolean)
    begin
        SalesHeader.Init();
#pragma warning disable PC0037 // field owned by another app, keep its validation out
        SalesHeader."No." := '';
#pragma warning restore PC0037
        if NoSeries.AreRelated(CommissionSetup."Account Document Nos.", '') then
#pragma warning disable PC0037 // field owned by another app, keep its validation out
            SalesHeader."No. Series" := ''
#pragma warning restore PC0037
        else
#pragma warning disable PC0037 // field owned by another app, keep its validation out
            SalesHeader."No. Series" := CommissionSetup."Account Document Nos.";
        SalesHeader."No." := NoSeries.GetNextNo(SalesHeader."No. Series", WorkDate());
#pragma warning restore PC0037
        if CreateSalesInvoice then
            SalesHeader.Validate("Document Type", SalesHeader."Document Type"::Invoice)
        else
            SalesHeader.Validate("Document Type", SalesHeader."Document Type"::"Credit Memo");
        SalesHeader.Insert(true);

#pragma warning disable PC0037 // field owned by another app, keep its validation out
        SalesHeader."Posting No. Series" := CommissionSetup."Account Document Nos.";
#pragma warning restore PC0037
        SalesHeader.Validate("Posting Date", WorkDate());
        SalesHeader.Validate("Sell-to Customer No.", Agent."Assigned No.");
        SalesHeader.Validate("Shipment Date", WorkDate());
        SalesHeader.Validate("Currency Code", CommCalculationHeader."Currency Code (Agent)");
#pragma warning disable PC0037 // field owned by another app, keep its validation out
        SalesHeader."BET FN Created From Commission" := true;
#pragma warning restore PC0037
        SalesHeader.Modify(false);
    end;

    local procedure CreateSalesLineAndUpdateCommissionLine(var SalesLine: Record "Sales Line"; var CommissionLine: Record CommissionCalculationLine; SalesHeader: Record "Sales Header"; Agent: Record "BET FN Agent"; NextNo: Integer; CommissionFromTxt: Text; CreateSalesInvoice: Boolean)
    begin
        SalesLine.Init();
        SalesLine.Validate("Document Type", SalesHeader."Document Type");
        SalesLine.Validate("Document No.", SalesHeader."No.");
#pragma warning disable PC0037 // field owned by another app, keep its validation out
        SalesLine."Line No." := NextNo;
#pragma warning restore PC0037
        SalesLine.Insert(true);

        SalesLine.Validate(Type, SalesLine.Type::"G/L Account");
        SalesLine.Validate("No.", Agent."G/L Account Commission");
        SalesLine.Validate(Quantity, 1);
        if CreateSalesInvoice then
            SalesLine.Validate("Unit Price", CommissionLine."Commission (Agent)" * -1)
        else
            SalesLine.Validate("Unit Price", CommissionLine."Commission (Agent)");
#pragma warning disable PC0037 // field owned by another app, keep its validation out
        SalesLine.Description := Format(CommissionFromTxt + ' - ' + CommissionLine."Bill-to Customer No." + ' - ' + CommissionLine."Source Document No.");
#pragma warning restore PC0037
        SalesLine.Modify(false);

        if CreateSalesInvoice then
            CommissionLine.Validate("Applies to Document Type", CommissionLine."Applies to Document Type"::"Sales Invoice")
        else
            CommissionLine.Validate("Applies to Document Type", CommissionLine."Applies to Document Type"::"Sales Credit Memo");
        CommissionLine.Validate("Applies to Document No.", SalesHeader."No.");
        CommissionLine.Validate("Applies to Document Line No.", NextNo);
        CommissionLine.Modify(false);
    end;

    local procedure UpdateSalesCommissionCalculationHeader(var CommCalculationHeader: Record CommissionCalculationHeader; SalesHeader: Record "Sales Header"; CreateSalesInvoice: Boolean)
    begin
        if CreateSalesInvoice then
            CommCalculationHeader.Validate("Applies to Document Type", CommCalculationHeader."Applies to Document Type"::"Sales Invoice")
        else
            CommCalculationHeader.Validate("Applies to Document Type", CommCalculationHeader."Applies to Document Type"::"Sales Credit Memo");
#pragma warning disable PC0037 // OnValidate side effects not wanted here
        CommCalculationHeader."Applies to Document No." := SalesHeader."No.";
        CommCalculationHeader.Status := CommCalculationHeader.Status::"in Invoice/Credit Memo";
#pragma warning restore PC0037
        CommCalculationHeader.Modify(false);
    end;

    local procedure OpenSalesCommissionDocument(SalesHeader: Record "Sales Header"; var SalesCreditMemo: Page "Sales Credit Memo"; var SalesInvoice: Page "Sales Invoice"; CreateSalesInvoice: Boolean)
    begin
        if CreateSalesInvoice then begin
            Clear(SalesInvoice);
            SalesInvoice.SetRecord(SalesHeader);
            SalesInvoice.Run();
        end else begin
            Clear(SalesCreditMemo);
            SalesCreditMemo.SetRecord(SalesHeader);
            SalesCreditMemo.Run();
        end;
    end;

    procedure ReopenAfterDocumentReset(DocumentHeader: RecordRef)
    var
        SalesHeader: Record "Sales Header";
    begin
        DocumentHeader.SetTable(SalesHeader);
        ReopenCommissionHeader("Item Ledger Document Type"::"Sales Credit Memo", SalesHeader."No.");
    end;

    local procedure ReopenCommissionHeader(AppliedToDocType: Enum "Item Ledger Document Type"; DocNo: Code[20])
    var
        CommissionHeader: Record CommissionCalculationHeader;
    begin
        CommissionHeader.Reset();
        CommissionHeader.SetCurrentKey("Applies to Document No.", "Applies to Document Type");
        CommissionHeader.SetRange("Applies to Document Type", AppliedToDocType);
        CommissionHeader.SetRange("Applies to Document No.", DocNo);
        CommissionHeader.SetRange(Status, CommissionHeader.Status::"in Invoice/Credit Memo");
        CommissionHeader.ReadIsolation(CommissionHeader.ReadIsolation::UpdLock);

        if CommissionHeader.FindFirst() then begin
#pragma warning disable PC0037 // OnValidate side effects not wanted here
            CommissionHeader.Status := CommissionHeader.Status::closed;
#pragma warning restore PC0037
            CommissionHeader.Validate("Applies to Document Type", CommissionHeader."Applies to Document Type"::" ");
            CommissionHeader.Validate("Applies to Document No.", '');
            CommissionHeader.Modify(false);
        end;
    end;

    procedure SetDocumentCommissionBlocked(var PostedDocumentHeader: RecordRef; CommissionBlocked: Boolean)
    var
        CommissionEntry: Record CommissionEntry;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        ConfirmManagement: Codeunit "Confirm Management";
        BlockInvoiceForCommissionQst: Label 'Do You really want to block invoice "%1" for commission?', Comment = '%1';
        ReleaseInvoiceForCommissionQst: Label 'Do You really want to release invoice "%1" for commission?', Comment = '%1';
    begin
        if PostedDocumentHeader.Number() <> Database::"Sales Invoice Header" then
            Error(PostedDocumentNotSupportedErr, PostedDocumentHeader.Caption());

        PostedDocumentHeader.SetTable(SalesInvoiceHeader);

        CommissionEntry.SetCurrentKey("Document No.", "Document Type", "Document Line No.");
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Sales Invoice");
        CommissionEntry.SetRange("Document No.", SalesInvoiceHeader."No.");

        if CommissionBlocked then begin
            if not ConfirmManagement.GetResponse(StrSubstNo(BlockInvoiceForCommissionQst, SalesInvoiceHeader."No."), false) then
                exit;

            BlockCommissionEntries(CommissionEntry, SalesInvoiceHeader."No.");
        end else begin
            if not ConfirmManagement.GetResponse(StrSubstNo(ReleaseInvoiceForCommissionQst, SalesInvoiceHeader."No."), false) then
                exit;

            if not CommissionEntry.IsEmpty() then
                CommissionEntry.ModifyAll("Document Comm. Blocked", false, false);
        end;

#pragma warning disable PC0037 // field owned by another app, keep its validation out
        SalesInvoiceHeader."BET FN No Commission" := CommissionBlocked;
#pragma warning restore PC0037
        SalesInvoiceHeader.Modify(false);
    end;

    local procedure BlockCommissionEntries(var CommissionEntry: Record CommissionEntry; InvoiceNo: Code[20])
    var
        InvoiceAlreadyCapturedErr: Label 'The invoice "%1" is already captured in calculation document "%2".', Comment = '%1 %2';
    begin
        if CommissionEntry.IsEmpty() then
            exit;

        CommissionEntry.SetRange("Commission captured", true);
        if CommissionEntry.FindFirst() then
            Error(InvoiceAlreadyCapturedErr, InvoiceNo, CommissionEntry."Commission Calculation No.");
        CommissionEntry.SetRange("Commission captured");

        CommissionEntry.ModifyAll("Document Comm. Blocked", true, false);
    end;

    procedure CreatePerAgent(var Agent: Record "BET FN Agent")
    var
        CommissionSettlementMgt: Codeunit CommissionSettlementMgt;
    begin
        CommissionSettlementMgt.CreatePerAgent(Agent);
    end;

    procedure Recalculate(CommCalculationHeader: Record CommissionCalculationHeader)
    var
        CommissionSettlementMgt: Codeunit CommissionSettlementMgt;
    begin
        CommissionSettlementMgt.Recalculate(CommCalculationHeader);
    end;

    procedure TestPayments(var CommissionHeader: Record CommissionCalculationHeader)
    var
        CommissionSettlementMgt: Codeunit CommissionSettlementMgt;
    begin
        CommissionSettlementMgt.TestPayments(CommissionHeader);
    end;

    procedure DeleteUnpaidLines(var CommissionCalculationHeader: Record CommissionCalculationHeader)
    var
        CommissionSettlementMgt: Codeunit CommissionSettlementMgt;
    begin
        CommissionSettlementMgt.DeleteUnpaidLines(CommissionCalculationHeader);
    end;

    procedure CreateManualLine(DocumentCommissionLine: Record DocumentCommissionLine)
    var
        CommissionSettlementMgt: Codeunit CommissionSettlementMgt;
    begin
        CommissionSettlementMgt.CreateManualLine(DocumentCommissionLine);
    end;

    procedure OpenSourceDoc(CommissionCalculationLine: Record CommissionCalculationLine)
    var
        CommissionSettlementMgt: Codeunit CommissionSettlementMgt;
    begin
        CommissionSettlementMgt.OpenSourceDoc(CommissionCalculationLine);
    end;
}