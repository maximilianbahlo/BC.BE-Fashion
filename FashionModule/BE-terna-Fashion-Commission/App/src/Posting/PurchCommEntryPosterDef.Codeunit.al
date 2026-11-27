namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Finance.Currency;
using Microsoft.Inventory.Ledger;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

codeunit 5595084 PurchCommEntryPosterDef implements ICommissionEntryPoster
{
    Access = Internal;
    Permissions =
        tabledata CommissionCalculationHeader = rm,
        tabledata CommissionCalculationLine = rm,
        tabledata CommissionEntry = rim,
        tabledata "Currency Exchange Rate" = r,
        tabledata DocumentCommissionLine = r,
        tabledata PostedDocCommissionLine = ri,
        tabledata "Purch. Cr. Memo Hdr." = r,
        tabledata "Purch. Cr. Memo Line" = r,
        tabledata "Purch. Inv. Header" = r,
        tabledata "Purch. Inv. Line" = r,
        tabledata "Purchase Header" = r,
        tabledata "Purchase Line" = r;

    procedure PostInvoice(PostedLine: RecordRef; PostedHeader: RecordRef; SourceLine: RecordRef)
    var
        PurchInvLine: Record "Purch. Inv. Line";
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchLine: Record "Purchase Line";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
    begin
        PostedLine.SetTable(PurchInvLine);
        PostedHeader.SetTable(PurchInvHeader);
        SourceLine.SetTable(PurchLine);

        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", PurchLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", PurchLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", PurchLine."Line No.");
        if DocumentCommissionLine.FindSet() then
            repeat
                CommissionEntry.Init();
                CommissionEntry.Validate("Entry No.", 0);
                CommissionEntry.Validate("Document Type", CommissionEntry."Document Type"::"Purchase Invoice");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Document No." := PurchInvLine."Document No.";
#pragma warning restore PC0037
                CommissionEntry.Validate("Document Line No.", PurchInvLine."Line No.");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Agent No." := DocumentCommissionLine."Agent No.";
                CommissionEntry."Currency Code (Document)" := PurchInvHeader."Currency Code";
#pragma warning restore PC0037
                CommissionEntry.Validate("Currency Factor (Document)", PurchInvHeader."Currency Factor");
                CommissionEntry.Validate("Source Document No.", PurchInvLine."Order No.");
                CommissionEntry.Validate("Source Order Date", PurchInvHeader."Order Date");
                CommissionEntry.Validate("Shipment Date", PurchInvLine."Expected Receipt Date");
                CommissionEntry.Validate("Posting Date", PurchInvLine."Posting Date");

                CommissionEntry.Validate(Amount, PurchInvLine.Amount);
                CommissionEntry.Validate("Amount (LCY)", PurchInvLine.Amount /
                    CurrencyExchangeRate.ExchangeRate(PurchInvLine."Posting Date", PurchInvHeader."Currency Code"));
                CommissionEntry.Validate("Amount Including VAT", PurchInvLine."Amount Including VAT");
                CommissionEntry.Validate("Amount Including VAT (LCY)", PurchInvLine."Amount Including VAT" /
                    CurrencyExchangeRate.ExchangeRate(PurchInvLine."Posting Date", PurchInvHeader."Currency Code"));

                CommissionEntry.Validate("Discount Rate", PurchInvLine."Line Discount %");
                if CommissionEntry."Discount Rate" <> 100 then begin
                    CommissionEntry.Validate("Discount Amount", (PurchInvLine.Amount / (1 - PurchInvLine."Line Discount %" / 100))
                        * (PurchInvLine."Line Discount %" / 100));
                    CommissionEntry.Validate("Discount Amount Including VAT", (PurchInvLine."Amount Including VAT" / (1 - PurchInvLine."Line Discount %" / 100))
                        * (PurchInvLine."Line Discount %" / 100));
                end else begin
                    CommissionEntry.Validate("Discount Amount", PurchInvLine."Line Discount Amount");
                    CommissionEntry.Validate("Discount Amount Including VAT", PurchInvLine."Line Discount Amount");
                end;
                CommissionEntry.Validate("Discount Amount (LCY)", CommissionEntry."Discount Amount"
                    / CurrencyExchangeRate.ExchangeRate(PurchInvLine."Posting Date", PurchInvHeader."Currency Code"));
                CommissionEntry.Validate("Disc. Amount Incl. VAT (LCY)", CommissionEntry."Discount Amount Including VAT"
                    / CurrencyExchangeRate.ExchangeRate(PurchInvLine."Posting Date", PurchInvHeader."Currency Code"));

                CommissionEntry.Validate(Quantity, PurchInvLine.Quantity);
                CommissionEntry.Validate("Commission Rate", DocumentCommissionLine."Commission Rate");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Commission Code" := DocumentCommissionLine."Commission Code 20";
#pragma warning restore PC0037
                CommissionEntry.Validate("Manual Commission", DocumentCommissionLine."Manual Commission");
                CommissionEntry.Validate("Original Commission Rate", DocumentCommissionLine."Original Commission Rate");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Original Commission Code 20" := DocumentCommissionLine."Original Commission Code 20";
                CommissionEntry."Item No." := PurchInvLine."No.";
                CommissionEntry."Variant Code" := PurchInvLine."Variant Code";
                CommissionEntry."Size Run" := PurchInvLine."BET FN Size Run";
                CommissionEntry.Size := PurchInvLine."BET FN Size";
                CommissionEntry.Colour := PurchInvLine."BET FN Colour";
                CommissionEntry."Order Season" := PurchInvLine."BET FN Order Season";
#pragma warning restore PC0037
                CommissionEntry.Insert(true);

                TransferDocCommToPstdDocComm(DocumentCommissionLine, PurchInvLine."Document No.", PurchInvLine."Line No.");
            until DocumentCommissionLine.Next() = 0;
    end;

    procedure PostCreditMemo(PostedLine: RecordRef; PostedHeader: RecordRef; SourceLine: RecordRef)
    var
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
        PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
        PurchLine: Record "Purchase Line";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
    begin
        PostedLine.SetTable(PurchCrMemoLine);
        PostedHeader.SetTable(PurchCrMemoHdr);
        SourceLine.SetTable(PurchLine);

        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", PurchLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", PurchLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", PurchLine."Line No.");
        if DocumentCommissionLine.FindSet() then
            repeat
                CommissionEntry.Init();
                CommissionEntry.Validate("Entry No.", 0);
                CommissionEntry.Validate("Document Type", CommissionEntry."Document Type"::"Purchase Credit Memo");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Document No." := PurchCrMemoLine."Document No.";
#pragma warning restore PC0037
                CommissionEntry.Validate("Document Line No.", PurchCrMemoLine."Line No.");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Agent No." := DocumentCommissionLine."Agent No.";
#pragma warning restore PC0037
                CommissionEntry.Validate("Source Document No.", PurchCrMemoLine."Order No.");
                CommissionEntry.Validate("Shipment Date", PurchCrMemoLine."Expected Receipt Date");
                CommissionEntry.Validate("Posting Date", PurchCrMemoLine."Posting Date");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Currency Code (Document)" := PurchCrMemoHdr."Currency Code";
#pragma warning restore PC0037
                CommissionEntry.Validate("Currency Factor (Document)", PurchCrMemoHdr."Currency Factor");

                CommissionEntry.Validate(Amount, -PurchCrMemoLine.Amount);
                CommissionEntry.Validate("Amount (LCY)", -PurchCrMemoLine.Amount /
                    CurrencyExchangeRate.ExchangeRate(PurchCrMemoLine."Posting Date", PurchCrMemoHdr."Currency Code"));
                CommissionEntry.Validate("Amount Including VAT", -PurchCrMemoLine."Amount Including VAT");
                CommissionEntry.Validate("Amount Including VAT (LCY)", -PurchCrMemoLine."Amount Including VAT" /
                    CurrencyExchangeRate.ExchangeRate(PurchCrMemoLine."Posting Date", PurchCrMemoHdr."Currency Code"));

                CommissionEntry.Validate("Discount Rate", PurchCrMemoLine."Line Discount %");
                if CommissionEntry."Discount Rate" <> 100 then begin
                    CommissionEntry.Validate("Discount Amount", -(PurchCrMemoLine.Amount / (1 - PurchCrMemoLine."Line Discount %" / 100))
                        * (PurchCrMemoLine."Line Discount %" / 100));
                    CommissionEntry.Validate("Discount Amount Including VAT", -(PurchCrMemoLine."Amount Including VAT" / (1 - PurchCrMemoLine."Line Discount %" / 100))
                        * (PurchCrMemoLine."Line Discount %" / 100));
                end else begin
                    CommissionEntry.Validate("Discount Amount", -PurchCrMemoLine."Line Discount Amount");
                    CommissionEntry.Validate("Discount Amount Including VAT", -PurchCrMemoLine."Line Discount Amount");
                end;
                CommissionEntry.Validate("Discount Amount (LCY)", CommissionEntry."Discount Amount"
                    / CurrencyExchangeRate.ExchangeRate(PurchCrMemoLine."Posting Date", PurchCrMemoHdr."Currency Code"));
                CommissionEntry.Validate("Disc. Amount Incl. VAT (LCY)", CommissionEntry."Discount Amount Including VAT"
                    / CurrencyExchangeRate.ExchangeRate(PurchCrMemoLine."Posting Date", PurchCrMemoHdr."Currency Code"));

                CommissionEntry.Validate(Quantity, PurchCrMemoLine.Quantity);
                CommissionEntry.Validate("Commission Rate", DocumentCommissionLine."Commission Rate");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Commission Code" := DocumentCommissionLine."Commission Code 20";
#pragma warning restore PC0037
                CommissionEntry.Validate("Manual Commission", DocumentCommissionLine."Manual Commission");
                CommissionEntry.Validate("Original Commission Rate", DocumentCommissionLine."Original Commission Rate");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                CommissionEntry."Original Commission Code 20" := DocumentCommissionLine."Original Commission Code 20";
                CommissionEntry."Item No." := PurchCrMemoLine."No.";
                CommissionEntry."Variant Code" := PurchCrMemoLine."Variant Code";
                CommissionEntry."Size Run" := PurchCrMemoLine."BET FN Size Run";
                CommissionEntry.Size := PurchCrMemoLine."BET FN Size";
                CommissionEntry.Colour := PurchCrMemoLine."BET FN Colour";
                CommissionEntry."Order Season" := PurchCrMemoLine."BET FN Order Season";
#pragma warning restore PC0037
                CommissionEntry.Insert(true);

                TransferDocCommToPstdDocComm(DocumentCommissionLine, PurchCrMemoLine."Document No.", PurchCrMemoLine."Line No.");
            until DocumentCommissionLine.Next() = 0;
    end;

    procedure MarkHeaderPosted(PostedHeader: RecordRef; SourceHeader: RecordRef)
    var
        PurchCrMemoHeader: Record "Purch. Cr. Memo Hdr.";
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchHeader: Record "Purchase Header";
    begin
        SourceHeader.SetTable(PurchHeader);
        if not PurchHeader."BET FN Created From Commission" then
            exit;

        case PostedHeader.Number() of
            Database::"Purch. Inv. Header":
                begin
                    PostedHeader.SetTable(PurchInvHeader);
                    MarkCommissionHeaderPosted(PurchHeader."No.", PurchInvHeader."No.", "Item Ledger Document Type"::"Purchase Invoice");
                end;
            Database::"Purch. Cr. Memo Hdr.":
                begin
                    PostedHeader.SetTable(PurchCrMemoHeader);
                    MarkCommissionHeaderPosted(PurchHeader."No.", PurchCrMemoHeader."No.", "Item Ledger Document Type"::"Purchase Credit Memo");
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