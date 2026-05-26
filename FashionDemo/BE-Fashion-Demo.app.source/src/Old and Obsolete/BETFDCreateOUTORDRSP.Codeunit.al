#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594498 "BET FD Create OUT ORDRSP"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateOUTORDRSPs();
    end;

    var
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";

    /// <summary>
    /// Creates EDI document OUT ORDRSP
    /// </summary>
    local procedure CreateOUTORDRSPs()
    begin
        CreateOUTORDRSP('10200', '203-0048');
        CreateOUTORDRSP('11000', '141508');
    end;

    /// <summary>
    /// Creates OUT ORDRSP
    /// </summary>
    /// <param name="CustomerNo"></param>
    /// <param name="ItemNo"></param>
    local procedure CreateOUTORDRSP(CustomerNo: Code[20]; ItemNo: Text[20])
    var
        Customer: Record Customer;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        SalesHeader: Record "Sales Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNOUTORDRSPHeader: Record "BET FN OUT ORDRSP Header";
        BETFNOUTORDRSPLine: Record "BET FN OUT ORDRSP Line";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
    begin
        Customer.Get(CustomerNo);

        BETFNEDIPartner.Get(Customer."BET FN EDI Partner Code");
        BETFNEDIPartner."Create OUT ORDRSP" := true;
        BETFNEDIPartner.Modify();

        if not BETFNEDIPartnerOrderType.Get(BETFNEDIPartner.Code, 1, 'SOFORT') then begin
            BETFNEDIPartnerOrderType.Init();
            BETFNEDIPartnerOrderType."EDI Partner Code" := BETFNEDIPartner.Code;
            BETFNEDIPartnerOrderType."Order Type" := BETFNEDIPartnerOrderType."Order Type"::Sale;
            BETFNEDIPartnerOrderType."Order Code" := 'SOFORT';
            BETFNEDIPartnerOrderType."Create OUT ORDRSP" := BETFNEDIPartnerOrderType."Create OUT ORDRSP"::"Sales Order Release";
            BETFNEDIPartnerOrderType.Insert();
        end;

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.FindFirst();

        CreateSalesOrder(SalesHeader, CustomerNo, ItemNo, ItemVariant.Code);
        ReleaseSalesDocument.PerformManualRelease(SalesHeader);

        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDRSP");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Sales Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", SalesHeader."Document Type"::Order.AsInteger());
        BETFNEDIExportHandler.SetRange("Source No.", SalesHeader."No.");
        BETFNEDIExportHandler.FindFirst();

        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        BETFNOUTORDRSPHeader.Reset();
        BETFNOUTORDRSPHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        BETFNOUTORDRSPHeader.FindFirst();
        BETFNOUTORDRSPLine.Get(BETFNOUTORDRSPHeader."No.", 10000);
        BETFNOUTORDRSPLine."Customer Order No." := BETFDLibUtility.GenerateRandomCode(BETFNOUTORDRSPLine.FieldNo("Customer Order No."), Database::"BET FN OUT ORDRSP Line");
        BETFNOUTORDRSPLine.Modify();
    end;

    /// <summary>
    /// Creates fashion Sales Order
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="CustomerCode"></param>
    /// <param name="ItemNo"></param>
    /// <param name="VariantCode"></param>
    local procedure CreateSalesOrder(var SalesHeader: Record "Sales Header"; CustomerCode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10])
    var
        SalesLine: Record "Sales Line";
        BETFNOrderType: Record "BET FN Order Type";
        RecordRef: RecordRef;
    begin
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", CustomerCode);
        SalesHeader.Modify(true);
        BETFNOrderType.Reset();
        BETFNOrderType.SetRange(Type, BETFNOrderType.Type::Sale);
        BETFNOrderType.SetRange("Check Availability", true);
        BETFNOrderType.FindLast();
        SalesHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        SalesHeader."BET FN Order Season" := '24/1';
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