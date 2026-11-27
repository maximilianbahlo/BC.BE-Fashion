namespace BeTerna.Fashion.Commission.Settlement;

using BeTerna.Fashion.Commission;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Ledger;
using Microsoft.Purchases.Document;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Ledger;

codeunit 5595134 PurchCommDocumentMgrDef implements ICommissionDocumentMgr
{
    Access = Internal;

    Permissions =
        tabledata "BET FN Agent" = r,
        tabledata CommissionCalculationHeader = rimd,
        tabledata CommissionCalculationLine = rimd,
        tabledata CommissionSetup = r,
        tabledata "Purchase Header" = im,
        tabledata "Purchase Line" = rim;

    var
        LegacyEventProvider: Codeunit CommLegacyEventProvider;
        RecordNotFoundErr: Label '%1 %2 not found.', Comment = '%1: TableCaption, %2: Primary Key';
        SetDocumentCommissionBlockedNotSupportedErr: Label 'Setting document commission blocking is not supported for Purchase documents.';

    local procedure IsLegacyMode(): Boolean
    var
        CommissionSetup: Record CommissionSetup;
    begin
        CommissionSetup.SetLoadFields("Line Mgr Ext. Mode");
        if not CommissionSetup.Get() then
            exit(true);
        exit(CommissionSetup."Line Mgr Ext. Mode" = CommissionSetup."Line Mgr Ext. Mode"::LegacyEvents);
    end;

    procedure CreateDocument(var CommCalculationHeader: RecordRef)
    var
        Agent: Record "BET FN Agent";
        CommissionCalculationHeader: Record CommissionCalculationHeader;
        CommissionLine: Record CommissionCalculationLine;
        CommissionSetup: Record CommissionSetup;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        DialogManagement: Codeunit "BET FN Dialog Mgt";
        NoSeries: Codeunit "No. Series";
        ReleasePurchDoc: Codeunit "Release Purchase Document";
        CommissionSettlementMgt: Codeunit CommissionSettlementMgt;
        FashionPurchaseInvoice: Page "Purchase Invoice";
        PurchaseCreditMemo: Page "Purchase Credit Memo";
        NextNo: Integer;
        CommissionFromTxt: Label 'Commission from ';
        CreatePurchaseLinesTxt: Label 'Create Purchase Lines ...';
        CreateCreditMemo: Boolean;
    begin
        CommCalculationHeader.SetTable(CommissionCalculationHeader);
        CommissionSettlementMgt.ValidateHeader(CommissionCalculationHeader);

        if not Agent.Get(CommissionCalculationHeader."Agent No.") then
            Error(RecordNotFoundErr, Agent.TableCaption(), CommissionCalculationHeader."Agent No.");
        Agent.TestField("Accounting Type", Agent."Accounting Type"::"Purchase Invoice");

        if not CommissionSetup.Get() then
            Error(RecordNotFoundErr, CommissionSetup.TableCaption(), '');
        CommissionSetup.TestField("Account Document Nos.");

        CommissionLine.Reset();
        CommissionLine.SetCurrentKey("Document No.", Indentation);
        CommissionLine.SetRange("Document No.", CommissionCalculationHeader."No.");
        CommissionLine.SetRange(Indentation, 0);

#pragma warning disable AL0432
        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnBeforeCommissionLineCalcSums_CreatePurchInvFromComDoc(CommissionLine, CommissionCalculationHeader);
#pragma warning restore AL0432
        CommissionLine.CalcSums("Commission (Agent)");
        if CommissionLine."Commission (Agent)" <= 0 then
            CreateCreditMemo := true;

        CommissionLine.FindSet(true);

        Clear(DialogManagement);
        DialogManagement.OpenDialog(CommissionLine.Count(), CreatePurchaseLinesTxt);

        CreatePurchaseHeader(PurchaseHeader, CommissionSetup, Agent, CommissionCalculationHeader, NoSeries, CreateCreditMemo);

        NextNo := 10000;
        repeat
            CreatePurchaseLineAndUpdateCommissionLine(PurchaseLine, CommissionLine, PurchaseHeader, Agent, NextNo, CommissionFromTxt, CreateCreditMemo);

            NextNo := NextNo + 10000;
            DialogManagement.UpdateDialog(0);
        until CommissionLine.Next() = 0;

        UpdatePurchaseCommissionCalculationHeaderAndRelease(CommissionCalculationHeader, PurchaseHeader, ReleasePurchDoc, CreateCreditMemo);

        DialogManagement.CloseDialog();

        OpenPurchaseCommissionDocument(PurchaseHeader, FashionPurchaseInvoice, PurchaseCreditMemo, CreateCreditMemo);
    end;

    local procedure CreatePurchaseHeader(var PurchaseHeader: Record "Purchase Header"; CommissionSetup: Record CommissionSetup; Agent: Record "BET FN Agent"; var CommCalculationHeader: Record CommissionCalculationHeader; NoSeries: Codeunit "No. Series"; CreateCreditMemo: Boolean)
    begin
        PurchaseHeader.Init();
#pragma warning disable PC0037 // field owned by another app, keep its validation out
        PurchaseHeader."No." := '';
#pragma warning restore PC0037
        if NoSeries.AreRelated(CommissionSetup."Account Document Nos.", '') then
#pragma warning disable PC0037 // field owned by another app, keep its validation out
            PurchaseHeader."No. Series" := ''
#pragma warning restore PC0037
        else
#pragma warning disable PC0037 // field owned by another app, keep its validation out
            PurchaseHeader."No. Series" := CommissionSetup."Account Document Nos.";
        PurchaseHeader."No." := NoSeries.GetNextNo(PurchaseHeader."No. Series", WorkDate());
#pragma warning restore PC0037
        if CreateCreditMemo then
            PurchaseHeader.Validate("Document Type", PurchaseHeader."Document Type"::"Credit Memo")
        else
            PurchaseHeader.Validate("Document Type", PurchaseHeader."Document Type"::Invoice);
        PurchaseHeader.Insert(true);

#pragma warning disable PC0037 // field owned by another app, keep its validation out
        PurchaseHeader."Posting No. Series" := CommissionSetup."Account Document Nos.";
#pragma warning restore PC0037
        PurchaseHeader.Validate("Posting Date", WorkDate());
        PurchaseHeader.Validate("Buy-from Vendor No.", Agent."Assigned No.");
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Currency Code", CommCalculationHeader."Currency Code (Agent)");
#pragma warning disable PC0037 // field owned by another app, keep its validation out
        PurchaseHeader."BET FN Created From Commission" := true;
#pragma warning restore PC0037

#pragma warning disable AL0432
        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnBeforeModifyPurchasHeader_CreatePurchInvFromComDoc(PurchaseHeader, CommCalculationHeader);
#pragma warning restore AL0432
        PurchaseHeader.Modify(false);
    end;

    local procedure CreatePurchaseLineAndUpdateCommissionLine(var PurchaseLine: Record "Purchase Line"; var CommissionLine: Record CommissionCalculationLine; PurchaseHeader: Record "Purchase Header"; Agent: Record "BET FN Agent"; NextNo: Integer; CommissionFromTxt: Text; CreateCreditMemo: Boolean)
    begin
        PurchaseLine.Init();
        PurchaseLine.Validate("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.Validate("Document No.", PurchaseHeader."No.");
#pragma warning disable PC0037 // field owned by another app, keep its validation out
        PurchaseLine."Line No." := NextNo;
#pragma warning restore PC0037
        PurchaseLine.Insert(true);

        PurchaseLine.Validate(Type, PurchaseLine.Type::"G/L Account");
        PurchaseLine.Validate("No.", Agent."G/L Account Commission");
        PurchaseLine.Validate(Quantity, 1);
        if CreateCreditMemo then
            PurchaseLine.Validate("Direct Unit Cost", CommissionLine."Commission (Agent)" * -1)
        else
            PurchaseLine.Validate("Direct Unit Cost", CommissionLine."Commission (Agent)");
#pragma warning disable PC0037 // field owned by another app, keep its validation out
        PurchaseLine.Description := Format(CommissionFromTxt + ' - ' + CommissionLine."Bill-to Customer No." + ' - ' + CommissionLine."Source Document No.");
#pragma warning restore PC0037

#pragma warning disable AL0432
        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnBeforeModifyPurchaseLn_CreatePurchInvFromComDoc(PurchaseLine, CommissionLine);
#pragma warning restore AL0432
        PurchaseLine.Modify(false);

        if CreateCreditMemo then
            CommissionLine.Validate("Applies to Document Type", CommissionLine."Applies to Document Type"::"Purchase Credit Memo")
        else
            CommissionLine.Validate("Applies to Document Type", CommissionLine."Applies to Document Type"::"Purchase Invoice");
        CommissionLine.Validate("Applies to Document No.", PurchaseHeader."No.");
        CommissionLine.Validate("Applies to Document Line No.", NextNo);
        CommissionLine.Modify(false);
    end;

    local procedure UpdatePurchaseCommissionCalculationHeaderAndRelease(var CommCalculationHeader: Record CommissionCalculationHeader; var PurchaseHeader: Record "Purchase Header"; ReleasePurchDoc: Codeunit "Release Purchase Document"; CreateCreditMemo: Boolean)
    var
        IsHandled: Boolean;
    begin
        if CreateCreditMemo then
            CommCalculationHeader.Validate("Applies to Document Type", CommCalculationHeader."Applies to Document Type"::"Purchase Credit Memo")
        else
            CommCalculationHeader.Validate("Applies to Document Type", CommCalculationHeader."Applies to Document Type"::"Purchase Invoice");
#pragma warning disable PC0037 // OnValidate side effects not wanted here
        CommCalculationHeader."Applies to Document No." := PurchaseHeader."No.";
        CommCalculationHeader.Status := CommCalculationHeader.Status::"in Invoice/Credit Memo";
#pragma warning restore PC0037
        CommCalculationHeader.Modify(false);

        IsHandled := false;
#pragma warning disable AL0432
        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnBeforeReleasePurchInvoice_CreatePurchInvFromComDoc(CommCalculationHeader, PurchaseHeader, IsHandled);
#pragma warning restore AL0432
        if not IsHandled then begin
            Clear(ReleasePurchDoc);
            ReleasePurchDoc.PerformManualRelease(PurchaseHeader);
        end;
    end;

    local procedure OpenPurchaseCommissionDocument(PurchaseHeader: Record "Purchase Header"; var FashionPurchaseInvoice: Page "Purchase Invoice"; var PurchaseCreditMemo: Page "Purchase Credit Memo"; CreateCreditMemo: Boolean)
    begin
        if CreateCreditMemo then begin
            Clear(PurchaseCreditMemo);
            PurchaseCreditMemo.SetRecord(PurchaseHeader);
            PurchaseCreditMemo.Run();
        end else begin
            Clear(FashionPurchaseInvoice);
            FashionPurchaseInvoice.SetRecord(PurchaseHeader);
            FashionPurchaseInvoice.Run();
        end;
    end;

    procedure ReopenAfterDocumentReset(DocumentHeader: RecordRef)
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        DocumentHeader.SetTable(PurchaseHeader);
        if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Invoice then
            ReopenCommissionHeader("Item Ledger Document Type"::"Purchase Invoice", PurchaseHeader."No.");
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
    begin
        Error(SetDocumentCommissionBlockedNotSupportedErr);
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