#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594494 "BET FD Create OUT PRICAT"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateOUTPRICATs();
    end;

    var
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";

    /// <summary>
    /// Creates EDI document OUT PRICAT
    /// </summary>
    local procedure CreateOUTPRICATs()
    begin
        CreateOUTPRICAT('10200', '203-0048');
        CreateOUTPRICAT('11000', '141508');
    end;

    /// <summary>
    /// Creates OUT PRICAT
    /// </summary>
    /// <param name="CustomerNo"></param>
    /// <param name="ItemNo"></param>
    local procedure CreateOUTPRICAT(CustomerNo: Code[20]; ItemNo: Text[20])
    var
        Customer: Record Customer;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        SalesHeader: Record "Sales Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNOUTPRICATHeader: Record "BET FN OUT PRICAT Header";
        BETFNOUTPRICATLine: Record "BET FN OUT PRICAT Line";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
    begin
        Customer.Get(CustomerNo);

        BETFNEDIPartner.Get(Customer."BET FN EDI Partner Code");
        BETFNEDIPartner."Create OUT PRICAT" := true;
        BETFNEDIPartner.Modify();

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.FindFirst();

        CreateSalesQuote(SalesHeader, CustomerNo, ItemNo, '01', ItemVariant.Code);
        ReleaseSalesDocument.PerformManualRelease(SalesHeader);

        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT PRICAT");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Sales Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", SalesHeader."Document Type"::Quote.AsInteger());
        BETFNEDIExportHandler.SetRange("Source No.", SalesHeader."No.");
        BETFNEDIExportHandler.FindFirst();

        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        BETFNOUTPRICATHeader.Reset();
        BETFNOUTPRICATHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        BETFNOUTPRICATHeader.FindFirst();
        BETFNOUTPRICATLine.Get(BETFNOUTPRICATHeader."No.", 10000);
        BETFNOUTPRICATLine."Customer Item No." := BETFDLibUtility.GenerateRandomCode(BETFNOUTPRICATLine.FieldNo("Customer Item No."), Database::"BET FN OUT PRICAT Line");
        BETFNOUTPRICATLine.Modify();
    end;

    /// <summary>
    /// Creates fashion Sales Quote
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="CustomerCode"></param>
    /// <param name="ItemNo"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VariantCode"></param>
    local procedure CreateSalesQuote(var SalesHeader: Record "Sales Header"; CustomerCode: Code[20]; ItemNo: Code[20]; LocationCode: Code[10]; VariantCode: Code[10])
    var
        SalesLine: Record "Sales Line";
        BETFNOrderType: Record "BET FN Order Type";
        RecordRef: RecordRef;
    begin
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader."Document Type" := SalesHeader."Document Type"::Quote;
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", CustomerCode);
        SalesHeader.Modify(true);
        BETFNOrderType.Reset();
        BETFNOrderType.SetRange(Type, BETFNOrderType.Type::Sale);
        BETFNOrderType.SetRange("Check Availability", false);
        BETFNOrderType.FindLast();
        SalesHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        SalesHeader."BET FN Order Season" := '24/1';
        SalesHeader.Validate("Location Code", LocationCode);
        SalesHeader.Modify(true);

        SalesLine.Init();
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        RecordRef.GetTable(SalesLine);
        SalesLine."Line No." := BETFDLibUtility.GetNewLineNo(RecordRef, SalesLine.FieldNo("Line No."));
        SalesLine.Validate(Type, SalesLine.Type::Item);
        SalesLine.Validate("No.", ItemNo);
        SalesLine.Validate("Variant Code", VariantCode);
        SalesLine.Validate(Quantity, 10);
        SalesLine.Validate("BET FN Suggested Retail Price", SalesLine."Unit Price");
        SalesLine.Insert(true);
    end;
}