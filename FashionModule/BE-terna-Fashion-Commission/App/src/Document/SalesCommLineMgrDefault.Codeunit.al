namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Archive;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Ledger;

codeunit 5595103 SalesCommLineMgrDefault implements ICommissionLineMgr
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Agent" = r,
        tabledata "BET FN Agents Assigned" = r,
        tabledata Commission = r,
        tabledata CommissionSetup = r,
        tabledata DocumentCommissionLine = rimd,
        tabledata DocumentCommissionLnArch = rid,
        tabledata PostedDocCommissionLine = r,
        tabledata "Sales Header" = r,
        tabledata "Sales Header Archive" = r,
        tabledata "Sales Line" = r,
        tabledata "Sales Line Archive" = r;

    var
        LegacyEventProvider: Codeunit CommLegacyEventProvider;
        AgentDoesNotExistErr: Label 'Agent %1 does not exist.', Comment = '%1 = Agent Code';
        SalesHeaderDoesNotExistErr: Label 'Sales Header %1 %2 does not exist.', Comment = '%1 = Document Type, %2 = Document No.';

    #region Interface Implementation

    procedure CreateLines(var DocumentLine: RecordRef)
    var
        SalesLine: Record "Sales Line";
    begin
        DocumentLine.SetTable(SalesLine);
        CreateLinesSales(SalesLine);
    end;

    procedure CreateLinesFromModify(var DocumentLine: RecordRef; RunTrigger: Boolean)
    var
        SalesLine: Record "Sales Line";
    begin
        DocumentLine.SetTable(SalesLine);
        CreateLinesFromModifySales(SalesLine, RunTrigger);
    end;

    procedure RecalculateForHeader(var DocumentHeader: RecordRef)
    var
        SalesHeader: Record "Sales Header";
    begin
        DocumentHeader.SetTable(SalesHeader);
        RecalculateForHeaderSales(SalesHeader);
    end;

    procedure UpdateCommissionLines(var DocumentHeader: RecordRef; var TempDocumentHeader: RecordRef)
    var
        SalesHeader: Record "Sales Header";
        TempSalesHeader: Record "Sales Header" temporary;
    begin
        DocumentHeader.SetTable(SalesHeader);
        TempDocumentHeader.SetTable(TempSalesHeader);
        UpdateCommissionLinesSales(SalesHeader, TempSalesHeader);
        TempDocumentHeader.GetTable(TempSalesHeader);
    end;

    procedure UpdateOnFieldChange(ChangedFieldName: Text[100]; var DocumentLine: RecordRef)
    var
        SalesLine: Record "Sales Line";
    begin
        DocumentLine.SetTable(SalesLine);
        UpdateOnFieldChangeSales(ChangedFieldName, SalesLine);
    end;

    procedure DeleteForLine(var DocumentLine: RecordRef)
    var
        SalesLine: Record "Sales Line";
    begin
        DocumentLine.SetTable(SalesLine);
        DeleteForLineSales(SalesLine);
    end;

    procedure ResetForHeader(var DocumentHeader: RecordRef)
    var
        SalesHeader: Record "Sales Header";
    begin
        DocumentHeader.SetTable(SalesHeader);
        ResetForHeaderSales(SalesHeader);
    end;

    procedure ArchiveForLine(var DocumentHeader: RecordRef; var DocumentLine: RecordRef; var DocumentHeaderArchive: RecordRef)
    var
        SalesHeader: Record "Sales Header";
        SalesHeaderArchive: Record "Sales Header Archive";
        SalesLine: Record "Sales Line";
    begin
        DocumentLine.SetTable(SalesLine);
        DocumentHeader.SetTable(SalesHeader);
        DocumentHeaderArchive.SetTable(SalesHeaderArchive);
        ArchiveForLineSales(SalesHeader, SalesLine, SalesHeaderArchive);
    end;

    procedure DeleteArchivedForHeader(var DocumentHeaderArchive: RecordRef)
    var
        SalesHeaderArchive: Record "Sales Header Archive";
    begin
        DocumentHeaderArchive.SetTable(SalesHeaderArchive);
        DeleteArchivedForHeaderSales(SalesHeaderArchive);
    end;

    procedure CopyFromOpenDoc(var FromDocumentLine: RecordRef; var ToDocumentLine: RecordRef)
    var
        FromSalesLine: Record "Sales Line";
        ToSalesLine: Record "Sales Line";
    begin
        FromDocumentLine.SetTable(FromSalesLine);
        ToDocumentLine.SetTable(ToSalesLine);
        CopyFromOpenDocSales(FromSalesLine, ToSalesLine);
    end;

    procedure CopyFromPostedDoc(FromDocNo: Code[20]; FromLineNo: Integer; var ToDocumentLine: RecordRef)
    var
        ToSalesLine: Record "Sales Line";
    begin
        ToDocumentLine.SetTable(ToSalesLine);
        CopyFromPostedDocSales(FromDocNo, FromLineNo, ToSalesLine);
    end;

    procedure ChangeRate(var DocumentLine: RecordRef; NewCommission: Decimal): Boolean
    var
        SalesLine: Record "Sales Line";
    begin
        DocumentLine.SetTable(SalesLine);
        exit(ChangeRateSales(SalesLine, NewCommission));
    end;

    procedure SaveBufferForHeaderModify(var OldDocumentLine: RecordRef)
    var
        OldSalesLine: Record "Sales Line";
    begin
        OldDocumentLine.SetTable(OldSalesLine);
        SaveBufferForHeaderModifySales(OldSalesLine);
    end;

    procedure RewriteBufferForHeaderModify(var OldDocumentLine: RecordRef; var NewDocumentLine: RecordRef)
    var
        NewSalesLine: Record "Sales Line";
        OldSalesLine: Record "Sales Line";
    begin
        OldDocumentLine.SetTable(OldSalesLine);
        NewDocumentLine.SetTable(NewSalesLine);
        RewriteBufferForHeaderModifySales(OldSalesLine, NewSalesLine);
    end;

    #endregion

    #region Public Methods (not in interface, called by Event Handlers)

    procedure DeleteArchivedForLine(var SalesLineArchive: Record "Sales Line Archive")
    begin
        DeleteArchivedForLineSales(SalesLineArchive);
    end;

    #endregion

    #region Sales-specific implementations

    local procedure IsLegacyMode(): Boolean
    var
        CommissionSetup: Record CommissionSetup;
    begin
        CommissionSetup.SetLoadFields("Line Mgr Ext. Mode");
        if not CommissionSetup.Get() then
            exit(true); // default to legacy if no setup
        exit(CommissionSetup."Line Mgr Ext. Mode" = CommissionSetup."Line Mgr Ext. Mode"::LegacyEvents);
    end;

    local procedure CreateLinesSales(var SalesLine: Record "Sales Line")
    var
        Agent: Record "BET FN Agent";
        DocumentCommissionLine: Record DocumentCommissionLine;
        IsHandled: Boolean;
    begin
        IsHandled := false;
#pragma warning disable AL0432
        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnBeforeCreateSalesCommissionLinesForLine(SalesLine, IsHandled);
#pragma warning restore AL0432
        if IsHandled then
            exit;

        DeleteForLineSales(SalesLine);

        if (SalesLine."BET FN Agent No" <> '') and (SalesLine.Type = SalesLine.Type::Item) and (SalesLine."Line No." <> 0) then begin
            if not Agent.Get(SalesLine."BET FN Agent No") then
                Error(AgentDoesNotExistErr, SalesLine."BET FN Agent No");

            CreateMainSalesCommissionLine(DocumentCommissionLine, SalesLine, Agent);
            CreateSubAgentSalesCommissionLines(DocumentCommissionLine, SalesLine, Agent);
        end;
    end;

    local procedure CreateLinesFromModifySales(var SalesLine: Record "Sales Line"; RunTrigger: Boolean)
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
        IsHandled: Boolean;
    begin
        IsHandled := false;
#pragma warning disable AL0432
        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnBeforeCreateSalesCommissionLinesFromModify(SalesLine, RunTrigger, IsHandled);
#pragma warning restore AL0432
        if IsHandled then
            exit;

        if SalesLine."Document Type" <> SalesLine."Document Type"::Order then
            exit;

        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Source Document Type", SalesLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", SalesLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", SalesLine."Line No.");
        if DocumentCommissionLine.IsEmpty() then
            CreateLinesSales(SalesLine);
    end;

    local procedure RecalculateForHeaderSales(SalesHeader: Record "Sales Header")
    var
        DocCommissionLine: Record DocumentCommissionLine;
        SalesLine: Record "Sales Line";
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        DocAmt: Decimal;
        DocAmtinclVAT: Decimal;
    begin
        DocCommissionLine.Reset();
        DocCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocCommissionLine.SetRange(Type, DocCommissionLine.Type::Sale);
        DocCommissionLine.SetRange("Source Document Type", SalesHeader."Document Type");
        DocCommissionLine.SetRange("Source Document No.", SalesHeader."No.");
        if DocCommissionLine.IsEmpty() then
            exit;

        CheckCommissionDateTypes(DocCommissionLine, SalesHeader."Document Type");
        CalculateSalesDocumentAmounts(SalesHeader, SalesLine, DocAmt, DocAmtinclVAT);
        RecalculateSalesCommissionLines(SalesHeader, SalesLine, DocCommissionLine, CommissionCalculatorResolver, DocAmt, DocAmtinclVAT);
    end;

    local procedure CheckCommissionDateTypes(DocCommissionLine: Record DocumentCommissionLine; SourceDocumentType: Enum "Sales Document Type")
    var
        Commission: Record Commission;
    begin
        if SourceDocumentType <> SourceDocumentType::"Credit Memo" then
            exit;

        DocCommissionLine.SetFilter("Commission Code 20", '<>%1', '');
        DocCommissionLine.SetLoadFields("Commission Code 20");
        Commission.SetLoadFields("Validity Date Type");
        if DocCommissionLine.FindSet() then
            repeat
                if Commission.Get(DocCommissionLine."Commission Code 20") then
                    Commission.CheckSalesDocumentDateType(SourceDocumentType);
            until DocCommissionLine.Next() = 0;
    end;

    local procedure UpdateCommissionLinesSales(var SalesHeader: Record "Sales Header"; var TempSalesHeader: Record "Sales Header" temporary)
    var
        SalesLine: Record "Sales Line";
        UpdateLines: Boolean;
    begin
        UpdateLines := true;

        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnBeforeUpdateLines(SalesHeader, SalesLine, UpdateLines);
        if not UpdateLines then
            exit;

        if UpdateLines then
            UpdateLines := SalesCommissionLinesMayBeUpdated(SalesHeader, SalesLine);

        if UpdateLines then
            RecreateSalesCommissionLines(SalesHeader, SalesLine);

        if UpdateLines then
            BufferSalesHeaderWithoutCommissionLines(SalesHeader, TempSalesHeader);
    end;

    local procedure UpdateOnFieldChangeSales(ChangedFieldName: Text[100]; SalesLine: Record "Sales Line")
    begin
        case ChangedFieldName of
            SalesLine.FieldName("BETFN Commission Code"):
                UpdateSalesCommissionCode(SalesLine);
            SalesLine.FieldName("BET FN Agent No"):
                CreateLinesSales(SalesLine);
            else
#pragma warning disable AL0432
                if IsLegacyMode() then
                    LegacyEventProvider.Raise_OnCaseChangedFieldNameElse_UpdateSalesCommLines(ChangedFieldName, SalesLine);
#pragma warning restore AL0432
        end;
    end;

    local procedure DeleteForLineSales(SalesLine: Record "Sales Line")
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
    begin
        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Source Document Type", SalesLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", SalesLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", SalesLine."Line No.");
        if not DocumentCommissionLine.IsEmpty() then
            DocumentCommissionLine.DeleteAll(false);
    end;

    local procedure ResetForHeaderSales(var SalesHeader: Record "Sales Header")
    var
        DocCommissionLine: Record DocumentCommissionLine;
    begin
        DocCommissionLine.Reset();
        DocCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocCommissionLine.SetRange(Type, DocCommissionLine.Type::Sale);
        DocCommissionLine.SetRange("Source Document Type", SalesHeader."Document Type");
        DocCommissionLine.SetRange("Source Document No.", SalesHeader."No.");
        if not DocCommissionLine.IsEmpty() then
            ResetSalesCommissionLines(SalesHeader, DocCommissionLine);
    end;

    local procedure ResetSalesCommissionLines(SalesHeader: Record "Sales Header"; var DocCommissionLine: Record DocumentCommissionLine)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetLoadFields("Line No.");
        if SalesLine.FindSet() then
            repeat
                DocCommissionLine.SetRange("Source Document Line No.", SalesLine."Line No.");
                if DocCommissionLine.FindSet(true) then
                    repeat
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
                    until DocCommissionLine.Next() = 0;
            until SalesLine.Next() = 0;
    end;

    local procedure ArchiveForLineSales(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; SalesHeaderArchive: Record "Sales Header Archive")
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
        DocCommissionLineArchiv: Record DocumentCommissionLnArch;
    begin
        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Source Document Type", SalesLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", SalesLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", SalesLine."Line No.");
        if DocumentCommissionLine.FindSet() then
            repeat
                DocCommissionLineArchiv.Init();
#pragma warning disable PC0020
                DocCommissionLineArchiv.TransferFields(DocumentCommissionLine);
#pragma warning restore PC0020
                DocCommissionLineArchiv.Validate("Version No.", SalesHeaderArchive."Version No.");
                DocCommissionLineArchiv.Validate("Doc. No. Occurrence", SalesHeader."Doc. No. Occurrence");
                DocCommissionLineArchiv.Insert(false);
            until DocumentCommissionLine.Next() = 0;
    end;

    local procedure DeleteArchivedForHeaderSales(var SalesHeaderArchive: Record "Sales Header Archive")
    var
        DocCommissionLineArchiv: Record DocumentCommissionLnArch;
    begin
        DocCommissionLineArchiv.Reset();
        DocCommissionLineArchiv.SetRange(Type, DocCommissionLineArchiv.Type::Sale);
        DocCommissionLineArchiv.SetRange("Source Document Type", SalesHeaderArchive."Document Type");
        DocCommissionLineArchiv.SetRange("Source Document No.", SalesHeaderArchive."No.");
        DocCommissionLineArchiv.SetRange("Version No.", SalesHeaderArchive."Version No.");
        DocCommissionLineArchiv.SetRange("Doc. No. Occurrence", SalesHeaderArchive."Doc. No. Occurrence");
        if not DocCommissionLineArchiv.IsEmpty() then
            DocCommissionLineArchiv.DeleteAll(false);
    end;

    local procedure DeleteArchivedForLineSales(var SalesLineArchive: Record "Sales Line Archive")
    var
        DocCommissionLineArchiv: Record DocumentCommissionLnArch;
    begin
        DocCommissionLineArchiv.Reset();
        DocCommissionLineArchiv.SetRange("Source Document Type", SalesLineArchive."Document Type");
        DocCommissionLineArchiv.SetRange("Source Document No.", SalesLineArchive."Document No.");
        DocCommissionLineArchiv.SetRange("Source Document Line No.", SalesLineArchive."Line No.");
        DocCommissionLineArchiv.SetRange("Version No.", SalesLineArchive."Version No.");
        DocCommissionLineArchiv.SetRange("Doc. No. Occurrence", SalesLineArchive."Doc. No. Occurrence");
        if not DocCommissionLineArchiv.IsEmpty() then
            DocCommissionLineArchiv.DeleteAll(false);
    end;

    local procedure CopyFromOpenDocSales(FromSalesLine: Record "Sales Line"; ToSalesLine: Record "Sales Line")
    var
        DocCommissionLine: Record DocumentCommissionLine;
        NEWDocCommissionLine: Record DocumentCommissionLine;
    begin
        DeleteForLineSales(ToSalesLine);

        DocCommissionLine.Reset();
        DocCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocCommissionLine.SetRange(Type, DocCommissionLine.Type::Sale);
        DocCommissionLine.SetRange("Source Document Type", FromSalesLine."Document Type");
        DocCommissionLine.SetRange("Source Document No.", FromSalesLine."Document No.");
        DocCommissionLine.SetRange("Source Document Line No.", FromSalesLine."Line No.");
        if DocCommissionLine.FindSet() then
            repeat
                NEWDocCommissionLine.Init();
                NEWDocCommissionLine.TransferFields(DocCommissionLine);
                NEWDocCommissionLine.Validate("Source Document Type", ToSalesLine."Document Type");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                NEWDocCommissionLine."Source Document No." := ToSalesLine."Document No.";
#pragma warning restore PC0037
                NEWDocCommissionLine.Validate("Source Document Line No.", ToSalesLine."Line No.");
                NEWDocCommissionLine.Insert(false);
            until DocCommissionLine.Next() = 0;
    end;

    local procedure CopyFromPostedDocSales(FromDocNo: Code[20]; FromLineNo: Integer; ToSalesLine: Record "Sales Line")
    var
        NEWDocCommissionLine: Record DocumentCommissionLine;
        PostedDocCommissionLine: Record PostedDocCommissionLine;
    begin
        DeleteForLineSales(ToSalesLine);

        PostedDocCommissionLine.Reset();
        PostedDocCommissionLine.SetCurrentKey("Posted Document No.", "Posted Document Line No.", "Agent No.", Type);
        PostedDocCommissionLine.SetRange(Type, PostedDocCommissionLine.Type::Sale);
        PostedDocCommissionLine.SetRange("Posted Document No.", FromDocNo);
        PostedDocCommissionLine.SetRange("Posted Document Line No.", FromLineNo);
        if PostedDocCommissionLine.FindSet() then
            repeat
                NEWDocCommissionLine.Init();
#pragma warning disable PC0020, PC0021
                NEWDocCommissionLine.TransferFields(PostedDocCommissionLine);
#pragma warning restore PC0020, PC0021
                NEWDocCommissionLine.Validate("Source Document Type", ToSalesLine."Document Type");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                NEWDocCommissionLine."Source Document No." := ToSalesLine."Document No.";
#pragma warning restore PC0037
                NEWDocCommissionLine.Validate("Source Document Line No.", ToSalesLine."Line No.");
                NEWDocCommissionLine.Insert(false);
            until PostedDocCommissionLine.Next() = 0;
    end;

    local procedure ChangeRateSales(SalesLine: Record "Sales Line"; NewCommission: Decimal): Boolean
    var
        DocCommissionLine: Record DocumentCommissionLine;
        SalesHeader: Record "Sales Header";
        Changed: Boolean;
    begin
        if (SalesLine."Shipment No." <> '') or (SalesLine."Return Receipt No." <> '') then
            exit(false);

        SalesHeader.SetLoadFields(Status);
        if not SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.") then
            Error(SalesHeaderDoesNotExistErr, SalesLine."Document Type", SalesLine."Document No.");
        SalesHeader.TestField(Status, SalesHeader.Status::Open);

        DocCommissionLine.SetRange(Type, DocCommissionLine.Type::Sale);
        DocCommissionLine.SetRange("Source Document Type", SalesLine."Document Type");
        DocCommissionLine.SetRange("Source Document No.", SalesLine."Document No.");
        DocCommissionLine.SetRange("Source Document Line No.", SalesLine."Line No.");
        DocCommissionLine.SetRange("Manual Commission", false);
        DocCommissionLine.SetRange("Manually Created Line", false);
        if DocCommissionLine.IsEmpty() then
            exit(false);

        DocCommissionLine.FindSet(true);
        repeat
            if NewCommission <> DocCommissionLine."Commission Rate" then begin
                DocCommissionLine.Validate("Commission Rate", NewCommission);
                DocCommissionLine.Modify(false);
                Changed := true;
            end;
        until DocCommissionLine.Next() = 0;
        exit(Changed);
    end;

    local procedure GetFromPostedInvoice(var DocCommissionLine: Record DocumentCommissionLine; SalesLine: Record "Sales Line")
    var
        PostedDocCommissionLine: Record PostedDocCommissionLine;
    begin
        if SalesLine."Document Type" <> SalesLine."Document Type"::"Return Order" then
            exit;

        if SalesLine."BET FN Price From Sales Inv No" = '' then
            exit;

        PostedDocCommissionLine.Reset();
        PostedDocCommissionLine.SetCurrentKey("Posted Document No.", "Posted Document Line No.", "Agent No.", Type);
        PostedDocCommissionLine.SetRange(Type, PostedDocCommissionLine.Type::Sale);
        PostedDocCommissionLine.SetRange("Posted Document No.", SalesLine."BET FN Price From Sales Inv No");
        PostedDocCommissionLine.SetRange("Posted Document Line No.", SalesLine."BET FN Pr Frm Sales Inv Ln No");
        PostedDocCommissionLine.SetRange("Agent No.", DocCommissionLine."Agent No.");
        PostedDocCommissionLine.SetLoadFields("Commission Rate", "Commission Code 20", Type);
        if PostedDocCommissionLine.FindFirst() then begin
#pragma warning disable PC0037 // OnValidate side effects not wanted here
            DocCommissionLine."Commission Rate" := PostedDocCommissionLine."Commission Rate";
            DocCommissionLine."Commission Code 20" := PostedDocCommissionLine."Commission Code 20";
#pragma warning restore PC0037
            DocCommissionLine.Validate("Commission From Posted Invoice", true);
        end;
    end;

    local procedure SaveBufferForHeaderModifySales(OldSalesLine: Record "Sales Line")
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
        DocCommissionLineBuffer: Codeunit DocCommissionLineBuffer;
    begin
        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Source Document Type", OldSalesLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", OldSalesLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", OldSalesLine."Line No.");

        DocCommissionLineBuffer.SetDocComLinesToBuffer(DocumentCommissionLine);

        if not DocumentCommissionLine.IsEmpty() then
            DocumentCommissionLine.DeleteAll(false);
    end;

    local procedure RewriteBufferForHeaderModifySales(OldSalesLine: Record "Sales Line"; NewSalesLine: Record "Sales Line")
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
        TempDocumentCommissionLineT: Record DocumentCommissionLine temporary;
        DocCommissionLineBuffer: Codeunit DocCommissionLineBuffer;
    begin
        DocCommissionLineBuffer.GetDocComLinesFromBuffer(TempDocumentCommissionLineT, OldSalesLine);
        TempDocumentCommissionLineT.Reset();
        if TempDocumentCommissionLineT.FindSet() then
            repeat
                RewriteBufferedSalesCommissionLine(DocumentCommissionLine, TempDocumentCommissionLineT, OldSalesLine, NewSalesLine);
            until TempDocumentCommissionLineT.Next() = 0;
    end;


    local procedure CreateMainSalesCommissionLine(var DocumentCommissionLine: Record DocumentCommissionLine; SalesLine: Record "Sales Line"; Agent: Record "BET FN Agent")
    begin
        DocumentCommissionLine.Init();
        DocumentCommissionLine.Validate(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.Validate("Source Document Type", SalesLine."Document Type");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
        DocumentCommissionLine."Source Document No." := SalesLine."Document No.";
#pragma warning restore PC0037
        DocumentCommissionLine.Validate("Source Document Line No.", SalesLine."Line No.");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted; OnValidate side effects not wanted here
        DocumentCommissionLine."Agent No." := Agent.Code;
        DocumentCommissionLine."Commission Code 20" := Agent."BETFN Commission Code";
        DocumentCommissionLine."Commission Rate" := Agent."BETFN Commission Rate";
        DocumentCommissionLine."Original Commission Code 20" := DocumentCommissionLine."Commission Code 20";
#pragma warning restore PC0037
        DocumentCommissionLine.Validate("Original Commission Rate", DocumentCommissionLine."Commission Rate");
        DocumentCommissionLine.Validate("Main Agent", true);

        GetFromPostedInvoice(DocumentCommissionLine, SalesLine);

#pragma warning disable AL0432
        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnBeforeDocumentCommissionLineInsert_CreateSalesCommLines(DocumentCommissionLine, SalesLine, Agent);
#pragma warning restore AL0432
        DocumentCommissionLine.Insert(false);
    end;

    local procedure CreateSubAgentSalesCommissionLines(var DocumentCommissionLine: Record DocumentCommissionLine; SalesLine: Record "Sales Line"; Agent: Record "BET FN Agent")
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
    begin
        AgentsAssigned.Reset();
        AgentsAssigned.SetRange("Main Agent No.", Agent.Code);
        AgentsAssigned.SetLoadFields("BETFN Comm Code (Sub Agent)", "BETFN Comm Rate (Sub Agent)", "Sub Agent No.");
        if AgentsAssigned.FindSet() then
            repeat
                DocumentCommissionLine.Init();
                DocumentCommissionLine.Validate(Type, DocumentCommissionLine.Type::Sale);
                DocumentCommissionLine.Validate("Source Document Type", SalesLine."Document Type");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                DocumentCommissionLine."Source Document No." := SalesLine."Document No.";
#pragma warning restore PC0037
                DocumentCommissionLine.Validate("Source Document Line No.", SalesLine."Line No.");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted; OnValidate side effects not wanted here
                DocumentCommissionLine."Agent No." := AgentsAssigned."Sub Agent No.";
                DocumentCommissionLine."Commission Code 20" := AgentsAssigned."BETFN Comm Code (Sub Agent)";
                DocumentCommissionLine."Commission Rate" := AgentsAssigned."BETFN Comm Rate (Sub Agent)";
                DocumentCommissionLine."Original Commission Code 20" := DocumentCommissionLine."Commission Code 20";
#pragma warning restore PC0037
                DocumentCommissionLine.Validate("Original Commission Rate", DocumentCommissionLine."Commission Rate");
                DocumentCommissionLine.Validate("Main Agent", false);

                GetFromPostedInvoice(DocumentCommissionLine, SalesLine);

                DocumentCommissionLine.Insert(false);
            until AgentsAssigned.Next() = 0;
    end;

    local procedure CalculateSalesDocumentAmounts(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var DocAmt: Decimal; var DocAmtinclVAT: Decimal)
    begin
        DocAmt := 0;
        DocAmtinclVAT := 0;

        SalesLine.Reset();
        SalesLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.CalcSums(Amount, "Amount Including VAT");
        if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then begin
            DocAmt := -SalesLine.Amount;
            DocAmtinclVAT := -SalesLine."Amount Including VAT";
        end else begin
            DocAmt := SalesLine.Amount;
            DocAmtinclVAT := SalesLine."Amount Including VAT";
        end;
    end;

    local procedure RecalculateSalesCommissionLines(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var DocCommissionLine: Record DocumentCommissionLine; CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver; DocAmt: Decimal; DocAmtinclVAT: Decimal)
    begin
        if SalesLine.FindSet() then
            repeat
                DocCommissionLine.SetRange("Source Document Line No.", SalesLine."Line No.");
                if DocCommissionLine.FindSet(true) then
                    repeat
                        UpdateSalesCommissionLineAmounts(SalesHeader, SalesLine, DocCommissionLine);
                        RecalculateSalesCommissionLine(SalesHeader, SalesLine, DocCommissionLine, CommissionCalculatorResolver, DocAmt, DocAmtinclVAT);
                    until DocCommissionLine.Next() = 0;
            until SalesLine.Next() = 0;
    end;

    local procedure UpdateSalesCommissionLineAmounts(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var DocCommissionLine: Record DocumentCommissionLine)
    begin
        if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then begin
            DocCommissionLine.Validate(Amount, -SalesLine.Amount);
            DocCommissionLine.Validate("Amount Including VAT", -SalesLine."Amount Including VAT");
        end else begin
            DocCommissionLine.Validate(Amount, SalesLine.Amount);
            DocCommissionLine.Validate("Amount Including VAT", SalesLine."Amount Including VAT");
        end;
    end;

    local procedure RecalculateSalesCommissionLine(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var DocCommissionLine: Record DocumentCommissionLine; CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver; DocAmt: Decimal; DocAmtinclVAT: Decimal)
    begin
        DocCommissionLine.Validate("Discount Rate", SalesLine."Line Discount %");
        if (1 - DocCommissionLine."Discount Rate" / 100) <> 0 then begin
            DocCommissionLine.Validate("Discount Amount", (DocCommissionLine.Amount / (1 - DocCommissionLine."Discount Rate" / 100)) * (DocCommissionLine."Discount Rate" / 100));
            DocCommissionLine.Validate("Discount Amount Including VAT", (DocCommissionLine."Amount Including VAT" / (1 - DocCommissionLine."Discount Rate" / 100)) * (DocCommissionLine."Discount Rate" / 100));
        end else begin
            DocCommissionLine.Validate("Discount Amount", DocCommissionLine.Amount);
            DocCommissionLine.Validate("Discount Amount Including VAT", DocCommissionLine."Amount Including VAT");
        end;
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
        DocCommissionLine."Currency Code" := SalesLine."Currency Code";
#pragma warning restore PC0037
        DocCommissionLine.Validate("Posting Date", SalesHeader."Posting Date");

        DocCommissionLine.Validate("Calculated Commission Rate", CommissionCalculatorResolver.GetCalculator().CalculateRateFromDocLine(DocCommissionLine, DocAmt, DocAmtinclVAT, SalesLine."Line Discount %"));
#pragma warning disable AL0432
        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnAfterCalculateCommission_CalcSalesCommLines(DocCommissionLine, SalesHeader, SalesLine);
#pragma warning restore AL0432
        DocCommissionLine.Validate("Commission Amount", (DocCommissionLine."Base Amount" / 100) * DocCommissionLine."Calculated Commission Rate");
        DocCommissionLine.Validate(Status, DocCommissionLine.Status::Released);
        DocCommissionLine.Modify(false);
    end;

    local procedure SalesCommissionLinesMayBeUpdated(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"): Boolean
    begin
        SalesLine.Reset();
        SalesLine.SetCurrentKey("Qty. Shipped (Base)");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetFilter("Qty. Shipped (Base)", '>0');
        exit(SalesLine.IsEmpty());
    end;

    local procedure RecreateSalesCommissionLines(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        DocumentLine: RecordRef;
    begin
        SalesLine.Reset();
        SalesLine.SetCurrentKey("Document Type", "Document No.", Type, "No.", "System-Created Entry");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnBeforeCreateSalesCommissionLines(SalesHeader, SalesLine);
        if SalesLine.FindSet() then
            repeat
                DocumentLine.GetTable(SalesLine);
                CommissionLineMgrResolver.GetSalesLineMgr().CreateLines(DocumentLine);
            until SalesLine.Next() = 0;
    end;

    local procedure BufferSalesHeaderWithoutCommissionLines(SalesHeader: Record "Sales Header"; var TempSalesHeader: Record "Sales Header" temporary)
    var
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
    begin
        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange(Type, BETFNDocumentCommissionLn.Type::Sale);
        BETFNDocumentCommissionLn.SetRange("Source Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Source Document No.", SalesHeader."No.");
        if BETFNDocumentCommissionLn.IsEmpty() then begin
            TempSalesHeader.Init();
            TempSalesHeader.TransferFields(SalesHeader);
            TempSalesHeader.Insert(false);
        end;
    end;

    local procedure UpdateSalesCommissionCode(SalesLine: Record "Sales Line")
    var
        DocumentCommissionLine: Record DocumentCommissionLine;
    begin
        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Source Document No.", "Source Document Line No.", "Agent No.", Type, "Source Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Source Document Type", SalesLine."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", SalesLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", SalesLine."Line No.");
        if DocumentCommissionLine.FindSet(true) then
            repeat
                DocumentCommissionLine.Validate("Commission Code 20", SalesLine."BETFN Commission Code");
                DocumentCommissionLine.Modify(false);
            until DocumentCommissionLine.Next() = 0;
    end;

    local procedure RewriteBufferedSalesCommissionLine(var DocumentCommissionLine: Record DocumentCommissionLine; var TempDocumentCommissionLineT: Record DocumentCommissionLine temporary; OldSalesLine: Record "Sales Line"; NewSalesLine: Record "Sales Line")
    var
        IsHandled: Boolean;
    begin
        if not DocumentCommissionLine.Get(TempDocumentCommissionLineT.Type,
                                             TempDocumentCommissionLineT."Source Document Type",
                                             TempDocumentCommissionLineT."Source Document No.",
                                             NewSalesLine."Line No.",
                                             TempDocumentCommissionLineT."Agent No.") then begin
            IsHandled := false;
#pragma warning disable AL0432
            if IsLegacyMode() then
                LegacyEventProvider.Raise_OnBufferDocCommLineWasNotThere(TempDocumentCommissionLineT, OldSalesLine, NewSalesLine, IsHandled);
#pragma warning restore AL0432
            if not IsHandled then begin
                DocumentCommissionLine := TempDocumentCommissionLineT;
                DocumentCommissionLine.Validate("Source Document Line No.", NewSalesLine."Line No.");
                DocumentCommissionLine.Insert(false);
            end;
        end else
#pragma warning disable AL0432
            if IsLegacyMode() then
                LegacyEventProvider.Raise_OnBufferDocCommLineIsAlreadyThere(DocumentCommissionLine, TempDocumentCommissionLineT, OldSalesLine, NewSalesLine);
#pragma warning restore AL0432
    end;
    #endregion
}
