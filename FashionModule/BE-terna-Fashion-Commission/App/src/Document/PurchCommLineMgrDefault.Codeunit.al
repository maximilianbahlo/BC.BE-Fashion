namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Archive;
using Microsoft.Purchases.Document;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;
using BeTerna.Fashion.Commission.RateCalculation;

codeunit 5595102 PurchCommLineMgrDefault implements ICommissionLineMgr
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Agent" = r,
        tabledata "BET FN Agents Assigned" = r,
        tabledata DocumentCommissionLine = rimd,
        tabledata DocumentCommissionLnArch = rid,
        tabledata PostedDocCommissionLine = r,
        tabledata "Purchase Header" = r,
        tabledata "Purchase Header Archive" = r,
        tabledata "Purchase Line" = r,
        tabledata "Purchase Line Archive" = r;

    var
        AgentDoesNotExistErr: Label 'Agent %1 does not exist.', Comment = '%1 = Agent Code';

    #region Interface Implementation

    procedure CreateLines(var DocumentLine: RecordRef)
    var
        PurchaseLine: Record "Purchase Line";
    begin
        DocumentLine.SetTable(PurchaseLine);
        CreateLinesPurchase(PurchaseLine);
    end;

    procedure CreateLinesFromModify(var DocumentLine: RecordRef; RunTrigger: Boolean)
    var
        PurchaseLine: Record "Purchase Line";
    begin
        DocumentLine.SetTable(PurchaseLine);
        CreateLinesFromModifyPurchase(PurchaseLine);
    end;

    procedure RecalculateForHeader(var DocumentHeader: RecordRef)
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        DocumentHeader.SetTable(PurchaseHeader);
        RecalculateForHeaderPurchase(PurchaseHeader);
    end;

    procedure UpdateCommissionLines(var DocumentHeader: RecordRef; var TempDocumentHeader: RecordRef)
    begin
        // UpdateCommissionLines is a Sales-only operation.
    end;

    procedure UpdateOnFieldChange(ChangedFieldName: Text[100]; var DocumentLine: RecordRef)
    var
        PurchaseLine: Record "Purchase Line";
    begin
        DocumentLine.SetTable(PurchaseLine);
        UpdateOnFieldChangePurchase(ChangedFieldName, PurchaseLine);
    end;

    procedure DeleteForLine(var DocumentLine: RecordRef)
    var
        PurchaseLine: Record "Purchase Line";
    begin
        DocumentLine.SetTable(PurchaseLine);
        DeleteForLinePurchase(PurchaseLine);
    end;

    procedure ResetForHeader(var DocumentHeader: RecordRef)
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        DocumentHeader.SetTable(PurchaseHeader);
        ResetForHeaderPurchase(PurchaseHeader);
    end;

    procedure ArchiveForLine(var DocumentHeader: RecordRef; var DocumentLine: RecordRef; var DocumentHeaderArchive: RecordRef)
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeaderArchive: Record "Purchase Header Archive";
        PurchaseLine: Record "Purchase Line";
    begin
        DocumentLine.SetTable(PurchaseLine);
        DocumentHeader.SetTable(PurchaseHeader);
        DocumentHeaderArchive.SetTable(PurchaseHeaderArchive);
        ArchiveForLinePurchase(PurchaseHeader, PurchaseLine, PurchaseHeaderArchive);
    end;

    procedure DeleteArchivedForHeader(var DocumentHeaderArchive: RecordRef)
    var
        PurchaseHeaderArchive: Record "Purchase Header Archive";
    begin
        DocumentHeaderArchive.SetTable(PurchaseHeaderArchive);
        DeleteArchivedForHeaderPurchase(PurchaseHeaderArchive);
    end;

    procedure CopyFromOpenDoc(var FromDocumentLine: RecordRef; var ToDocumentLine: RecordRef)
    var
        FromPurchaseLine: Record "Purchase Line";
        ToPurchaseLine: Record "Purchase Line";
    begin
        FromDocumentLine.SetTable(FromPurchaseLine);
        ToDocumentLine.SetTable(ToPurchaseLine);
        CopyFromOpenDocPurchase(FromPurchaseLine, ToPurchaseLine);
    end;

    procedure CopyFromPostedDoc(FromDocNo: Code[20]; FromLineNo: Integer; var ToDocumentLine: RecordRef)
    var
        ToPurchaseLine: Record "Purchase Line";
    begin
        ToDocumentLine.SetTable(ToPurchaseLine);
        CopyFromPostedDocPurchase(FromDocNo, FromLineNo, ToPurchaseLine);
    end;

    procedure ChangeRate(var DocumentLine: RecordRef; NewCommission: Decimal): Boolean
    begin
        // ChangeRate is a Sales-only operation; Purchase lines do not support rate changes.
        exit(false);
    end;

    procedure SaveBufferForHeaderModify(var OldDocumentLine: RecordRef)
    var
        OldPurchaseLine: Record "Purchase Line";
    begin
        OldDocumentLine.SetTable(OldPurchaseLine);
        SaveBufferForHeaderModifyPurchase(OldPurchaseLine);
    end;

    procedure RewriteBufferForHeaderModify(var OldDocumentLine: RecordRef; var NewDocumentLine: RecordRef)
    var
        NewPurchaseLine: Record "Purchase Line";
        OldPurchaseLine: Record "Purchase Line";
    begin
        OldDocumentLine.SetTable(OldPurchaseLine);
        NewDocumentLine.SetTable(NewPurchaseLine);
        RewriteBufferForHeaderModifyPurchase(OldPurchaseLine, NewPurchaseLine);
    end;

    #endregion 

    #region Public Methods (not in interface, called by Event Handlers)

    procedure DeleteArchivedForLine(var PurchaseLineArchive: Record "Purchase Line Archive")
    begin
        DeleteArchivedForLinePurchase(PurchaseLineArchive);
    end;

    #endregion

    #region Purchase-specific implementations

    local procedure CreateLinesPurchase(PurchaseLine: Record "Purchase Line")
    var
        Agent: Record "BET FN Agent";
        AgentsAssigned: Record "BET FN Agents Assigned";
        DocumentCommissionLine: Record DocumentCommissionLine;
    begin
        DeleteForLinePurchase(PurchaseLine);

        if (PurchaseLine."BET FN Agent No" <> '') and (PurchaseLine.Type = PurchaseLine.Type::Item) then begin
            Agent.SetLoadFields(Code, "BETFN Commission Code", "BETFN Commission Rate");
            if not Agent.Get(PurchaseLine."BET FN Agent No") then
                Error(AgentDoesNotExistErr, PurchaseLine."BET FN Agent No");

            DocumentCommissionLine.Init();
            DocumentCommissionLine.Validate(Type, DocumentCommissionLine.Type::Purchase);
            DocumentCommissionLine.Validate("Source Document Type", PurchaseLine."Document Type");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
            DocumentCommissionLine."Source Document No." := PurchaseLine."Document No.";
#pragma warning restore PC0037
            DocumentCommissionLine.Validate("Source Document Line No.", PurchaseLine."Line No.");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted; OnValidate side effects not wanted here
            DocumentCommissionLine."Agent No." := Agent.Code;
            DocumentCommissionLine."Commission Code 20" := Agent."BETFN Commission Code";
            DocumentCommissionLine."Commission Rate" := Agent."BETFN Commission Rate";
            DocumentCommissionLine."Original Commission Code 20" := DocumentCommissionLine."Commission Code 20";
#pragma warning restore PC0037
            DocumentCommissionLine.Validate("Original Commission Rate", DocumentCommissionLine."Commission Rate");
            DocumentCommissionLine.Validate("Main Agent", true);
            DocumentCommissionLine.Insert(false);

            AgentsAssigned.Reset();
            AgentsAssigned.SetRange("Main Agent No.", Agent.Code);
            AgentsAssigned.SetLoadFields("BETFN Comm Code (Sub Agent)", "BETFN Comm Rate (Sub Agent)", "Sub Agent No.");
            if AgentsAssigned.FindSet() then
                repeat
                    DocumentCommissionLine.Init();
                    DocumentCommissionLine.Validate(Type, DocumentCommissionLine.Type::Purchase);
                    DocumentCommissionLine.Validate("Source Document Type", PurchaseLine."Document Type");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                    DocumentCommissionLine."Source Document No." := PurchaseLine."Document No.";
#pragma warning restore PC0037
                    DocumentCommissionLine.Validate("Source Document Line No.", PurchaseLine."Line No.");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted; OnValidate side effects not wanted here
                    DocumentCommissionLine."Agent No." := AgentsAssigned."Sub Agent No.";
                    DocumentCommissionLine."Commission Code 20" := AgentsAssigned."BETFN Comm Code (Sub Agent)";
                    DocumentCommissionLine."Commission Rate" := AgentsAssigned."BETFN Comm Rate (Sub Agent)";
                    DocumentCommissionLine."Original Commission Code 20" := DocumentCommissionLine."Commission Code 20";
#pragma warning restore PC0037
                    DocumentCommissionLine.Validate("Original Commission Rate", DocumentCommissionLine."Commission Rate");
                    DocumentCommissionLine.Validate("Main Agent", false);
                    DocumentCommissionLine.Insert(false);
                until AgentsAssigned.Next() = 0;
        end;
    end;

    local procedure CreateLinesFromModifyPurchase(var PurchaseLine: Record "Purchase Line")
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
    begin
        if PurchaseLine."Document Type" <> PurchaseLine."Document Type"::Order then
            exit;

        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", PurchaseLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", PurchaseLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", PurchaseLine."Line No.");
        if DocumentCommissionLine.IsEmpty() then
            CreateLinesPurchase(PurchaseLine);
    end;

    local procedure RecalculateForHeaderPurchase(var PurchaseHeader: Record "Purchase Header")
    var
        DocCommissionLine: Record DocumentCommissionLine;
        PurchaseLine: Record "Purchase Line";
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        DocAmt: Decimal;
        DocAmtinclVAT: Decimal;
    begin
        DocCommissionLine.Reset();
        DocCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocCommissionLine.SetRange(Type, DocCommissionLine.Type::Purchase);
        DocCommissionLine.SetRange("Source Document Type", PurchaseHeader."Document Type");
        DocCommissionLine.SetRange("Source Document No.", PurchaseHeader."No.");
        if DocCommissionLine.IsEmpty() then
            exit;

        CalculatePurchaseDocumentAmounts(PurchaseHeader, PurchaseLine, DocAmt, DocAmtinclVAT);
        RecalculatePurchaseCommissionLines(PurchaseHeader, PurchaseLine, DocCommissionLine, CommissionCalculatorResolver, DocAmt, DocAmtinclVAT);
    end;

    local procedure CalculatePurchaseDocumentAmounts(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var DocAmt: Decimal; var DocAmtinclVAT: Decimal)
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.CalcSums(Amount, "Amount Including VAT");
        if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Credit Memo" then begin
            DocAmt := -PurchaseLine.Amount;
            DocAmtinclVAT := -PurchaseLine."Amount Including VAT";
        end else begin
            DocAmt := PurchaseLine.Amount;
            DocAmtinclVAT := PurchaseLine."Amount Including VAT";
        end;
    end;

    local procedure RecalculatePurchaseCommissionLines(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var DocCommissionLine: Record DocumentCommissionLine; CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver; DocAmt: Decimal; DocAmtinclVAT: Decimal)
    begin
        if PurchaseLine.FindSet() then
            repeat
                DocCommissionLine.SetRange("Source Document Line No.", PurchaseLine."Line No.");
                if DocCommissionLine.FindSet(true) then
                    repeat
                        RecalculatePurchaseCommissionLine(PurchaseHeader, PurchaseLine, DocCommissionLine, CommissionCalculatorResolver, DocAmt, DocAmtinclVAT);
                    until DocCommissionLine.Next() = 0;
            until PurchaseLine.Next() = 0;
    end;

    local procedure RecalculatePurchaseCommissionLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var DocCommissionLine: Record DocumentCommissionLine; CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver; DocAmt: Decimal; DocAmtinclVAT: Decimal)
    begin
        SetPurchaseCommissionLineAmounts(PurchaseHeader, PurchaseLine, DocCommissionLine);

        DocCommissionLine.Validate("Discount Rate", PurchaseLine."Line Discount %");
        if (1 - DocCommissionLine."Discount Rate" / 100) <> 0 then begin
            DocCommissionLine.Validate("Discount Amount", (DocCommissionLine.Amount / (1 - DocCommissionLine."Discount Rate" / 100)) * (DocCommissionLine."Discount Rate" / 100));
            DocCommissionLine.Validate("Discount Amount Including VAT", (DocCommissionLine."Amount Including VAT" / (1 - DocCommissionLine."Discount Rate" / 100)) * (DocCommissionLine."Discount Rate" / 100));
        end else begin
            DocCommissionLine.Validate("Discount Amount", DocCommissionLine.Amount);
            DocCommissionLine.Validate("Discount Amount Including VAT", DocCommissionLine."Amount Including VAT");
        end;

#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
        DocCommissionLine."Currency Code" := PurchaseLine."Currency Code";
#pragma warning restore PC0037
        DocCommissionLine.Validate("Posting Date", PurchaseHeader."Posting Date");
        DocCommissionLine.Validate("Calculated Commission Rate", CommissionCalculatorResolver.GetCalculator().CalculateRateFromDocLine(DocCommissionLine, DocAmt, DocAmtinclVAT, PurchaseLine."Line Discount %"));
        DocCommissionLine.Validate("Commission Amount", (DocCommissionLine."Base Amount" / 100) * DocCommissionLine."Calculated Commission Rate");
        DocCommissionLine.Validate(Status, DocCommissionLine.Status::Released);
        DocCommissionLine.Modify(false);
    end;

    local procedure SetPurchaseCommissionLineAmounts(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var DocCommissionLine: Record DocumentCommissionLine)
    begin
        if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Credit Memo" then begin
            DocCommissionLine.Validate(Amount, -PurchaseLine.Amount);
            DocCommissionLine.Validate("Amount Including VAT", -PurchaseLine."Amount Including VAT");
        end else begin
            DocCommissionLine.Validate(Amount, PurchaseLine.Amount);
            DocCommissionLine.Validate("Amount Including VAT", PurchaseLine."Amount Including VAT");
        end;
    end;

    local procedure UpdateOnFieldChangePurchase(ChangedFieldName: Text[100]; PurchaseLine: Record "Purchase Line")
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
    begin
        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", PurchaseLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", PurchaseLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", PurchaseLine."Line No.");
        if DocumentCommissionLine.FindSet() then
            case ChangedFieldName of
                PurchaseLine.FieldCaption("BETFN Commission Code"):
                    repeat
                        DocumentCommissionLine.Validate("Commission Code 20", PurchaseLine."BETFN Commission Code");
                        DocumentCommissionLine.Modify(false);
                    until DocumentCommissionLine.Next() = 0;
            end;
    end;

    local procedure DeleteForLinePurchase(PurchaseLine: Record "Purchase Line")
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
    begin
        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", PurchaseLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", PurchaseLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", PurchaseLine."Line No.");
        if not DocumentCommissionLine.IsEmpty() then
            DocumentCommissionLine.DeleteAll(false);
    end;

    local procedure ResetForHeaderPurchase(var PurchaseHeader: Record "Purchase Header")
    var
        DocCommissionLine: Record DocumentCommissionLine;
    begin
        DocCommissionLine.Reset();
        DocCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocCommissionLine.SetRange(Type, DocCommissionLine.Type::Purchase);
        DocCommissionLine.SetRange("Source Document Type", PurchaseHeader."Document Type");
        DocCommissionLine.SetRange("Source Document No.", PurchaseHeader."No.");
        if not DocCommissionLine.IsEmpty() then
            ResetPurchaseCommissionLines(PurchaseHeader, DocCommissionLine);
    end;

    local procedure ResetPurchaseCommissionLines(PurchaseHeader: Record "Purchase Header"; var DocCommissionLine: Record DocumentCommissionLine)
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetLoadFields("Line No.");
        if PurchaseLine.FindSet(false) then
            repeat
                DocCommissionLine.SetRange("Source Document Line No.", PurchaseLine."Line No.");
                if DocCommissionLine.FindSet(true) then
                    repeat
                        ResetPurchaseCommissionLine(DocCommissionLine);
                    until DocCommissionLine.Next() = 0;
            until PurchaseLine.Next() = 0;
    end;

    local procedure ResetPurchaseCommissionLine(var DocCommissionLine: Record DocumentCommissionLine)
    begin
        DocCommissionLine.Validate(Amount, 0);
        DocCommissionLine.Validate("Amount Including VAT", 0);
        DocCommissionLine.Validate("Discount Amount", 0);
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
        DocCommissionLine."Currency Code" := '';
#pragma warning restore PC0037
        DocCommissionLine.Validate("Posting Date", 0D);
        DocCommissionLine.Validate("Calculated Commission Rate", 0);
        DocCommissionLine.Validate("Commission Amount", 0);
        DocCommissionLine.Validate("Base Amount", 0);
        DocCommissionLine.Validate(Status, DocCommissionLine.Status::Open);
        DocCommissionLine.Modify(false);
    end;

    local procedure CopyFromOpenDocPurchase(FromPurchaseLine: Record "Purchase Line"; ToPurchaseLine: Record "Purchase Line")
    var
        DocCommissionLine: Record DocumentCommissionLine;
        NEWDocCommissionLine: Record DocumentCommissionLine;
    begin
        DeleteForLinePurchase(ToPurchaseLine);

        DocCommissionLine.Reset();
        DocCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocCommissionLine.SetRange(Type, DocCommissionLine.Type::Purchase);
        DocCommissionLine.SetRange("Source Document Type", FromPurchaseLine."Document Type");
        DocCommissionLine.SetRange("Source Document No.", FromPurchaseLine."Document No.");
        DocCommissionLine.SetRange("Source Document Line No.", FromPurchaseLine."Line No.");
        if DocCommissionLine.FindSet() then
            repeat
                NEWDocCommissionLine.Init();
                NEWDocCommissionLine.TransferFields(DocCommissionLine);
                NEWDocCommissionLine.Validate("Source Document Type", ToPurchaseLine."Document Type");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                NEWDocCommissionLine."Source Document No." := ToPurchaseLine."Document No.";
#pragma warning restore PC0037
                NEWDocCommissionLine.Validate("Source Document Line No.", ToPurchaseLine."Line No.");
                NEWDocCommissionLine.Insert(false);
            until DocCommissionLine.Next() = 0;
    end;

    local procedure CopyFromPostedDocPurchase(FromDocNo: Code[20]; FromLineNo: Integer; ToPurchaseLine: Record "Purchase Line")
    var
        NEWDocCommissionLine: Record DocumentCommissionLine;
        PostedDocCommissionLine: Record PostedDocCommissionLine;
    begin
        DeleteForLinePurchase(ToPurchaseLine);

        PostedDocCommissionLine.Reset();
        PostedDocCommissionLine.SetCurrentKey("Posted Document No.", "Posted Document Line No.", "Agent No.", Type);
        PostedDocCommissionLine.SetRange(Type, PostedDocCommissionLine.Type::Purchase);
        PostedDocCommissionLine.SetRange("Posted Document No.", FromDocNo);
        PostedDocCommissionLine.SetRange("Posted Document Line No.", FromLineNo);
        if PostedDocCommissionLine.FindSet() then
            repeat
                NEWDocCommissionLine.Init();
                CopyPostedPurchaseCommissionLine(PostedDocCommissionLine, NEWDocCommissionLine);
                NEWDocCommissionLine.Validate("Source Document Type", ToPurchaseLine."Document Type");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                NEWDocCommissionLine."Source Document No." := ToPurchaseLine."Document No.";
#pragma warning restore PC0037
                NEWDocCommissionLine.Validate("Source Document Line No.", ToPurchaseLine."Line No.");
                NEWDocCommissionLine.Insert(false);
            until PostedDocCommissionLine.Next() = 0;
    end;

    local procedure CopyPostedPurchaseCommissionLine(PostedDocCommissionLine: Record PostedDocCommissionLine; var NewDocCommissionLine: Record DocumentCommissionLine)
    begin
        NewDocCommissionLine.Validate(Type, PostedDocCommissionLine.Type);
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
        NewDocCommissionLine."Agent No." := PostedDocCommissionLine."Agent No.";
#pragma warning restore PC0037
        NewDocCommissionLine.Validate("Main Agent", PostedDocCommissionLine."Main Agent");
#pragma warning disable PC0037 // OnValidate side effects not wanted here
        NewDocCommissionLine."Commission Code" := PostedDocCommissionLine."Commission Code";
        NewDocCommissionLine."Commission Rate" := PostedDocCommissionLine."Commission Rate";
#pragma warning restore PC0037
        NewDocCommissionLine.Validate("Manual Commission", PostedDocCommissionLine."Manual Commission");
        NewDocCommissionLine.Validate("Original Commission Rate", PostedDocCommissionLine."Original Commission Rate");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
        NewDocCommissionLine."Original Commission Code" := PostedDocCommissionLine."Original Commission Code";
#pragma warning restore PC0037
        NewDocCommissionLine.Validate("Commission From Posted Invoice", PostedDocCommissionLine."Commission From Posted Invoice");
#pragma warning disable PC0037 // OnValidate side effects not wanted here; copied value, TableRelation re-check not wanted
        NewDocCommissionLine."Commission Code 20" := PostedDocCommissionLine."Commission Code 20";
        NewDocCommissionLine."Original Commission Code 20" := PostedDocCommissionLine."Original Commission Code 20";
        NewDocCommissionLine."Changed by" := PostedDocCommissionLine."Changed by";
#pragma warning restore PC0037
        NewDocCommissionLine.Validate("Changing Date", PostedDocCommissionLine."Changing Date");
    end;

    local procedure SaveBufferForHeaderModifyPurchase(OldPurchaseLine: Record "Purchase Line")
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
        DocCommissionLineBuffer: Codeunit DocCommissionLineBuffer;
    begin
        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", OldPurchaseLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", OldPurchaseLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", OldPurchaseLine."Line No.");

        DocCommissionLineBuffer.SetDocComLinesToBuffer(DocumentCommissionLine);

        if not DocumentCommissionLine.IsEmpty() then
            DocumentCommissionLine.DeleteAll(false);
    end;

    local procedure RewriteBufferForHeaderModifyPurchase(OldPurchaseLine: Record "Purchase Line"; NewPurchaseLine: Record "Purchase Line")
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
        TempDocumentCommissionLineT: Record DocumentCommissionLine temporary;
        DocCommissionLineBuffer: Codeunit DocCommissionLineBuffer;
    begin
        DocCommissionLineBuffer.GetDocComLinesFromBuffer(TempDocumentCommissionLineT, OldPurchaseLine);
        TempDocumentCommissionLineT.Reset();
        if TempDocumentCommissionLineT.FindSet() then
            repeat
                if not DocumentCommissionLine.Get(
                    TempDocumentCommissionLineT.Type,
                    TempDocumentCommissionLineT."Source Document Type",
                    TempDocumentCommissionLineT."Source Document No.",
                    NewPurchaseLine."Line No.",
                    TempDocumentCommissionLineT."Agent No.")
                then begin
                    DocumentCommissionLine := TempDocumentCommissionLineT;
                    DocumentCommissionLine.Validate("Source Document Line No.", NewPurchaseLine."Line No.");
                    DocumentCommissionLine.Insert(false);
                end;
            until TempDocumentCommissionLineT.Next() = 0;
    end;

    local procedure ArchiveForLinePurchase(PurchHeader: Record "Purchase Header"; PurchLine: Record "Purchase Line"; PurchHeaderArchive: Record "Purchase Header Archive")
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
        DocCommissionLineArchiv: Record DocumentCommissionLnArch;
    begin
        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", PurchLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", PurchLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", PurchLine."Line No.");
        if DocumentCommissionLine.FindSet() then
            repeat
                DocCommissionLineArchiv.Init();
                DocCommissionLineArchiv.TransferFields(DocumentCommissionLine);
                DocCommissionLineArchiv.Validate("Version No.", PurchHeaderArchive."Version No.");
                DocCommissionLineArchiv.Validate("Doc. No. Occurrence", PurchHeader."Doc. No. Occurrence");
                DocCommissionLineArchiv.Insert(false);
            until DocumentCommissionLine.Next() = 0;
    end;

    local procedure DeleteArchivedForHeaderPurchase(var PurchaseHeaderArchive: Record "Purchase Header Archive")
    var
        DocCommissionLineArchiv: Record DocumentCommissionLnArch;
    begin
        DocCommissionLineArchiv.Reset();
        DocCommissionLineArchiv.SetRange(Type, DocCommissionLineArchiv.Type::Purchase);
        DocCommissionLineArchiv.SetRange("Source Document Type", PurchaseHeaderArchive."Document Type");
        DocCommissionLineArchiv.SetRange("Source Document No.", PurchaseHeaderArchive."No.");
        DocCommissionLineArchiv.SetRange("Version No.", PurchaseHeaderArchive."Version No.");
        DocCommissionLineArchiv.SetRange("Doc. No. Occurrence", PurchaseHeaderArchive."Doc. No. Occurrence");
        if not DocCommissionLineArchiv.IsEmpty() then
            DocCommissionLineArchiv.DeleteAll(false);
    end;

    local procedure DeleteArchivedForLinePurchase(var PurchaseLineArchive: Record "Purchase Line Archive")
    var
        DocCommissionLineArchiv: Record DocumentCommissionLnArch;
    begin
        DocCommissionLineArchiv.Reset();
        DocCommissionLineArchiv.SetRange("Source Document Type", PurchaseLineArchive."Document Type");
        DocCommissionLineArchiv.SetRange("Source Document No.", PurchaseLineArchive."Document No.");
        DocCommissionLineArchiv.SetRange("Source Document Line No.", PurchaseLineArchive."Line No.");
        DocCommissionLineArchiv.SetRange("Version No.", PurchaseLineArchive."Version No.");
        DocCommissionLineArchiv.SetRange("Doc. No. Occurrence", PurchaseLineArchive."Doc. No. Occurrence");
        if not DocCommissionLineArchiv.IsEmpty() then
            DocCommissionLineArchiv.DeleteAll(false);
    end;
    #endregion
}
