namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Finance.Currency;
using Microsoft.Inventory.Ledger;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Ledger;

codeunit 5595092 SalesCommEntryPosterDef implements ICommissionEntryPoster
{
    Access = Internal;
    Permissions =
        tabledata CommissionCalculationHeader = rm,
        tabledata CommissionCalculationLine = rm,
        tabledata CommissionEntry = rim,
        tabledata CommissionSetup = r,
        tabledata "Currency Exchange Rate" = r,
        tabledata DocumentCommissionLine = r,
        tabledata PostedDocCommissionLine = ri,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Cr.Memo Line" = r,
        tabledata "Sales Header" = r,
        tabledata "Sales Invoice Header" = r,
        tabledata "Sales Invoice Line" = r,
        tabledata "Sales Line" = r;

    var
        LegacyEventProvider: Codeunit CommLegacyEventProvider;

    procedure PostInvoice(PostedLine: RecordRef; PostedHeader: RecordRef; SourceLine: RecordRef)
    var
        SalesInvLine: Record "Sales Invoice Line";
        SalesInvHeader: Record "Sales Invoice Header";
        SalesLine: Record "Sales Line";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
    begin
        PostedLine.SetTable(SalesInvLine);
        PostedHeader.SetTable(SalesInvHeader);
        SourceLine.SetTable(SalesLine);

        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Source Document Type", SalesLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", SalesLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", SalesLine."Line No.");
        if DocumentCommissionLine.FindSet() then
            repeat
                CommissionEntry.Init();
                CommissionEntry.Validate("Entry No.", 0);
                CommissionEntry.Validate("Document Type", CommissionEntry."Document Type"::"Sales Invoice");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Document No." := SalesInvLine."Document No.";
#pragma warning restore PC0037
                CommissionEntry.Validate("Document Line No.", SalesInvLine."Line No.");
                CommissionEntry.Validate("Sell-To Customer No.", SalesInvLine."Sell-to Customer No.");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Bill-to Customer No." := SalesInvLine."Bill-to Customer No.";
                CommissionEntry."Agent No." := DocumentCommissionLine."Agent No.";
                CommissionEntry."Currency Code (Document)" := SalesInvLine."BET FN Currency Code";
#pragma warning restore PC0037
                CommissionEntry.Validate("Currency Factor (Document)", SalesInvHeader."Currency Factor");
                CommissionEntry.Validate("Source Document No.", SalesInvLine."Order No.");
                CommissionEntry.Validate("Source Order Date", SalesInvLine."BET FN Order Date");
                CommissionEntry.Validate("Shipment Date", SalesInvLine."Shipment Date");
                CommissionEntry.Validate("Posting Date", SalesInvLine."Posting Date");
                CommissionEntry.Validate("Document Date", SalesInvHeader."Document Date");

                CommissionEntry.Validate(Amount, SalesInvLine.Amount);
                CommissionEntry.Validate("Amount (LCY)", SalesInvLine.Amount /
                    CurrencyExchangeRate.ExchangeRate(SalesInvLine."Posting Date", SalesInvLine."BET FN Currency Code"));
                CommissionEntry.Validate("Amount Including VAT", SalesInvLine."Amount Including VAT");
                CommissionEntry.Validate("Amount Including VAT (LCY)", SalesInvLine."Amount Including VAT" /
                    CurrencyExchangeRate.ExchangeRate(SalesInvLine."Posting Date", SalesInvLine."BET FN Currency Code"));

                CommissionEntry.Validate("Discount Rate", SalesInvLine."Line Discount %");
                if SalesInvLine."Line Discount %" <> 100 then begin
                    CommissionEntry.Validate("Discount Amount", (SalesInvLine.Amount / (1 - SalesInvLine."Line Discount %" / 100))
                        * (SalesInvLine."Line Discount %" / 100));
                    CommissionEntry.Validate("Discount Amount Including VAT", (SalesInvLine."Amount Including VAT" / (1 - SalesInvLine."Line Discount %" / 100))
                        * (SalesInvLine."Line Discount %" / 100));
                end else begin
                    CommissionEntry.Validate("Discount Amount", SalesInvLine."Line Discount Amount");
                    CommissionEntry.Validate("Discount Amount Including VAT", SalesInvLine."Line Discount Amount");
                end;
                CommissionEntry.Validate("Discount Amount (LCY)", CommissionEntry."Discount Amount"
                    / CurrencyExchangeRate.ExchangeRate(SalesInvLine."Posting Date", SalesInvLine."BET FN Currency Code"));
                CommissionEntry.Validate("Disc. Amount Incl. VAT (LCY)", CommissionEntry."Discount Amount Including VAT"
                    / CurrencyExchangeRate.ExchangeRate(SalesInvLine."Posting Date", SalesInvLine."BET FN Currency Code"));

                CommissionEntry.Validate(Quantity, SalesInvLine.Quantity);
                CommissionEntry.Validate("Commission Rate", DocumentCommissionLine."Commission Rate");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Commission Code" := DocumentCommissionLine."Commission Code 20";
#pragma warning restore PC0037
                CommissionEntry.Validate("Manual Commission", DocumentCommissionLine."Manual Commission");
                CommissionEntry.Validate("Original Commission Rate", DocumentCommissionLine."Original Commission Rate");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Original Commission Code 20" := DocumentCommissionLine."Original Commission Code 20";
                CommissionEntry."Item No." := SalesInvLine."No.";
                CommissionEntry."Variant Code" := SalesInvLine."Variant Code";
                CommissionEntry."Size Run" := SalesInvLine."BET FN Size Run";
                CommissionEntry.Size := SalesInvLine."BET FN Size";
                CommissionEntry.Colour := SalesInvLine."BET FN Colour";
                CommissionEntry."Order Season" := SalesInvLine."BET FN Order Season";
#pragma warning restore PC0037

#pragma warning disable AL0432
                if IsLegacyMode() then
                    LegacyEventProvider.Raise_OnBeforeInsertCommissionEntry_CreateCommEntrySalesInv(CommissionEntry, DocumentCommissionLine, SalesInvLine, SalesInvHeader, SalesLine);
#pragma warning restore AL0432
                CommissionEntry.Insert(true);

                TransferDocCommToPstdDocComm(DocumentCommissionLine, SalesInvLine."Document No.", SalesInvLine."Line No.");
            until DocumentCommissionLine.Next() = 0;
    end;

    procedure PostCreditMemo(PostedLine: RecordRef; PostedHeader: RecordRef; SourceLine: RecordRef)
    var
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesLine: Record "Sales Line";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
    begin
        PostedLine.SetTable(SalesCrMemoLine);
        PostedHeader.SetTable(SalesCrMemoHeader);
        SourceLine.SetTable(SalesLine);

        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Source Document Type", SalesLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", SalesLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", SalesLine."Line No.");
        if DocumentCommissionLine.FindSet() then
            repeat
                CommissionEntry.Init();
                CommissionEntry.Validate("Entry No.", 0);
                CommissionEntry.Validate("Document Type", CommissionEntry."Document Type"::"Sales Credit Memo");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Document No." := SalesCrMemoLine."Document No.";
#pragma warning restore PC0037
                CommissionEntry.Validate("Document Line No.", SalesCrMemoLine."Line No.");
                CommissionEntry.Validate("Sell-To Customer No.", SalesCrMemoLine."Sell-to Customer No.");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Bill-to Customer No." := SalesCrMemoLine."Bill-to Customer No.";
                CommissionEntry."Agent No." := DocumentCommissionLine."Agent No.";
#pragma warning restore PC0037
                CommissionEntry.Validate("Source Document No.", SalesCrMemoLine."Order No.");
                CommissionEntry.Validate("Source Order Date", SalesCrMemoLine."BET FN Order Date");
                CommissionEntry.Validate("Shipment Date", SalesCrMemoLine."Shipment Date");
                CommissionEntry.Validate("Posting Date", SalesCrMemoLine."Posting Date");
                CommissionEntry.Validate("Document Date", SalesCrMemoHeader."Document Date");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Currency Code (Document)" := SalesCrMemoLine."BET FN Currency Code";
#pragma warning restore PC0037
                CommissionEntry.Validate("Currency Factor (Document)", SalesCrMemoHeader."Currency Factor");

                CommissionEntry.Validate(Amount, -SalesCrMemoLine.Amount);
                CommissionEntry.Validate("Amount (LCY)", -SalesCrMemoLine.Amount /
                    CurrencyExchangeRate.ExchangeRate(SalesCrMemoLine."Posting Date", SalesCrMemoLine."BET FN Currency Code"));
                CommissionEntry.Validate("Amount Including VAT", -SalesCrMemoLine."Amount Including VAT");
                CommissionEntry.Validate("Amount Including VAT (LCY)", -SalesCrMemoLine."Amount Including VAT" /
                    CurrencyExchangeRate.ExchangeRate(SalesCrMemoLine."Posting Date", SalesCrMemoLine."BET FN Currency Code"));

                CommissionEntry.Validate("Discount Rate", SalesCrMemoLine."Line Discount %");
                if CommissionEntry."Discount Rate" <> 100 then begin
                    CommissionEntry.Validate("Discount Amount", -(SalesCrMemoLine.Amount / (1 - SalesCrMemoLine."Line Discount %" / 100))
                        * (SalesCrMemoLine."Line Discount %" / 100));
                    CommissionEntry.Validate("Discount Amount Including VAT", -(SalesCrMemoLine."Amount Including VAT" / (1 - SalesCrMemoLine."Line Discount %" / 100))
                        * (SalesCrMemoLine."Line Discount %" / 100));
                end else begin
                    CommissionEntry.Validate("Discount Amount", -SalesCrMemoLine."Line Discount Amount");
                    CommissionEntry.Validate("Discount Amount Including VAT", -SalesCrMemoLine."Line Discount Amount");
                end;
                CommissionEntry.Validate("Discount Amount (LCY)", CommissionEntry."Discount Amount"
                    / CurrencyExchangeRate.ExchangeRate(SalesCrMemoLine."Posting Date", SalesCrMemoLine."BET FN Currency Code"));
                CommissionEntry.Validate("Disc. Amount Incl. VAT (LCY)", CommissionEntry."Discount Amount Including VAT"
                    / CurrencyExchangeRate.ExchangeRate(SalesCrMemoLine."Posting Date", SalesCrMemoLine."BET FN Currency Code"));

                CommissionEntry.Validate(Quantity, SalesCrMemoLine.Quantity);
                CommissionEntry.Validate("Commission Rate", DocumentCommissionLine."Commission Rate");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Commission Code" := DocumentCommissionLine."Commission Code 20";
#pragma warning restore PC0037
                CommissionEntry.Validate("Manual Commission", DocumentCommissionLine."Manual Commission");
                CommissionEntry.Validate("Original Commission Rate", DocumentCommissionLine."Original Commission Rate");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Original Commission Code 20" := DocumentCommissionLine."Original Commission Code 20";
                CommissionEntry."Item No." := SalesCrMemoLine."No.";
                CommissionEntry."Variant Code" := SalesCrMemoLine."Variant Code";
                CommissionEntry."Size Run" := SalesCrMemoLine."BET FN Size Run";
                CommissionEntry.Size := SalesCrMemoLine."BET FN Size";
                CommissionEntry.Colour := SalesCrMemoLine."BET FN Colour";
                CommissionEntry."Order Season" := SalesCrMemoLine."BET FN Order Season";
#pragma warning restore PC0037

#pragma warning disable AL0432
                if IsLegacyMode() then
                    LegacyEventProvider.Raise_OnBeforeInsertCommissionEntry_CreateCommEntrySalesCrMemo(CommissionEntry, DocumentCommissionLine, SalesCrMemoLine, SalesCrMemoHeader, SalesLine);
#pragma warning restore AL0432
                CommissionEntry.Insert(true);

                TransferDocCommToPstdDocComm(DocumentCommissionLine, SalesCrMemoLine."Document No.", SalesCrMemoLine."Line No.");
            until DocumentCommissionLine.Next() = 0;
    end;

    procedure MarkHeaderPosted(PostedHeader: RecordRef; SourceHeader: RecordRef)
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvHeader: Record "Sales Invoice Header";
        SalesHeader: Record "Sales Header";
    begin
        SourceHeader.SetTable(SalesHeader);
        if not SalesHeader."BET FN Created From Commission" then
            exit;

        case PostedHeader.Number() of
            Database::"Sales Invoice Header":
                begin
                    PostedHeader.SetTable(SalesInvHeader);
                    MarkCommissionHeaderPosted(SalesHeader."No.", SalesInvHeader."No.", "Item Ledger Document Type"::"Sales Invoice");
                end;
            Database::"Sales Cr.Memo Header":
                begin
                    PostedHeader.SetTable(SalesCrMemoHeader);
                    MarkCommissionHeaderPosted(SalesHeader."No.", SalesCrMemoHeader."No.", "Item Ledger Document Type"::"Sales Credit Memo");
                end;
        end;
    end;

    local procedure MarkCommissionHeaderPosted(SourceDocumentNo: Code[20]; PostedDocumentNo: Code[20]; AppliedToDocumentType: Enum "Item Ledger Document Type")
    var
        CommissionHeader: Record CommissionCalculationHeader;
        CommissionLine: Record CommissionCalculationLine;
        CommissionEntry: Record CommissionEntry;
    begin
        CommissionHeader.Reset();
        CommissionHeader.SetCurrentKey("Applies to Document No.", "Applies to Document Type");
        CommissionHeader.SetRange("Applies to Document Type", AppliedToDocumentType);
        CommissionHeader.SetRange("Applies to Document No.", SourceDocumentNo);
        if not CommissionHeader.FindFirst() then
            exit;

#pragma warning disable PC0037 // OnValidate side effects not wanted here
        CommissionHeader.Status := CommissionHeader.Status::posted;
        CommissionHeader."Applies to Document No." := PostedDocumentNo;
#pragma warning restore PC0037
        CommissionHeader.Modify(false);

        CommissionLine.Reset();
        CommissionLine.SetRange("Document No.", CommissionHeader."No.");
        if CommissionLine.FindSet(true) then
            repeat
                if CommissionLine.Indentation = 0 then begin
                    CommissionLine.Validate("Applies to Document No.", PostedDocumentNo);
                    CommissionLine.Modify(false);
                end else
                    if CommissionEntry.Get(CommissionLine."Commission Entry No.") then begin
                        CommissionEntry.Validate("Commission posted", true);
                        CommissionEntry.Modify(false);
                    end;
            until CommissionLine.Next() = 0;
    end;

    local procedure IsLegacyMode(): Boolean
    var
        CommissionSetup: Record CommissionSetup;
    begin
        CommissionSetup.SetLoadFields("Line Mgr Ext. Mode");
        if not CommissionSetup.Get() then
            exit(true);
        exit(CommissionSetup."Line Mgr Ext. Mode" = CommissionSetup."Line Mgr Ext. Mode"::LegacyEvents);
    end;

    local procedure TransferDocCommToPstdDocComm(DocumentCommissionLine: Record DocumentCommissionLine; DocNo: Code[20]; LineNo: Integer)
    var
        PostedDocCommissionLine: Record PostedDocCommissionLine;
    begin
        PostedDocCommissionLine.Init();
#pragma warning disable PC0020, PC0021
        PostedDocCommissionLine.TransferFields(DocumentCommissionLine);
#pragma warning restore PC0020, PC0021
        PostedDocCommissionLine.Validate("Posted Document No.", DocNo);
        PostedDocCommissionLine.Validate("Posted Document Line No.", LineNo);
        PostedDocCommissionLine.Insert(false);
    end;
}