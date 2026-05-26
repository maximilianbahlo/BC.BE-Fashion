#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594489 "BET FD Create OUT ORDER"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateOUTORDERs();
    end;

    /// <summary>
    /// Creates EDI document OUT ORDER
    /// </summary>
    local procedure CreateOUTORDERs()
    begin
        CreateOUTORDER('70001', '203-0048');
        CreateOUTORDER('K00100', '141508');
    end;

    /// <summary>
    /// Creates OUT ORDER
    /// </summary>
    /// <param name="VendorNo"></param>
    /// <param name="ItemNo"></param>
    local procedure CreateOUTORDER(VendorNo: Code[20]; ItemNo: Text[20])
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        UnitofMeasure: Record "Unit of Measure";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
    begin
        Vendor.Get(VendorNo);

        BETFNEDIPartner.Get(Vendor."BET FN EDI Partner Code");
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        if not BETFNEDIPartnerOrderType.Get(BETFNEDIPartner.Code, 0, 'PREORDER') then begin
            BETFNEDIPartnerOrderType.Init();
            BETFNEDIPartnerOrderType."EDI Partner Code" := BETFNEDIPartner.Code;
            BETFNEDIPartnerOrderType."Order Type" := BETFNEDIPartnerOrderType."Order Type"::Purchase;
            BETFNEDIPartnerOrderType."Order Code" := 'PREORDER';
            BETFNEDIPartnerOrderType.CreateOUTORDERS := BETFNEDIPartnerOrderType.CreateOUTORDERS::"Purchase Order Release";
            BETFNEDIPartnerOrderType.Insert();
        end;

        UnitofMeasure.Get('STÜCK');
        UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
        UnitofMeasure.Modify(true);

        CreatePurchaseOrder(PurchaseHeader, ItemNo);
        ReleasePurchaseDocument.PerformManualRelease(PurchaseHeader);

        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDERS");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", PurchaseHeader."Document Type"::Order.AsInteger());
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        BETFNEDIExportHandler.FindFirst();

        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);
    end;

    /// <summary>
    /// Creates fashion purchase order
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="ItemNo"></param>
    local procedure CreatePurchaseOrder(var PurchaseHeader: Record "Purchase Header"; ItemNo: Code[20])
    var
        Item: Record Item;
        ItemReference: Record "Item Reference";
        BETFNOrderType: Record "BET FN Order Type";
        PurchaseLine: Record "Purchase Line";
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";
        RecordRef: RecordRef;
    begin
        PurchaseHeader.SetHideValidationDialog(true);
        PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
        PurchaseHeader.Insert(true);
        Item.Get(ItemNo);
        PurchaseHeader.Validate("Buy-from Vendor No.", Item."Vendor No.");
        PurchaseHeader.Modify(true);
        BETFNOrderType.Reset();
        BETFNOrderType.SetRange(Type, BETFNOrderType.Type::Purchase);
        BETFNOrderType.SetRange("Check Availability", false);
        BETFNOrderType.FindFirst();
        PurchaseHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        PurchaseHeader.Validate("Location Code", '01');
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Vendor Shipment No.", '1234');
        PurchaseHeader.Validate("Vendor Invoice No.", '5678');
        PurchaseHeader."BET FN Order Season" := '24/1';
        PurchaseHeader.Modify();

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Item No.", ItemNo);
        ItemReference.FindFirst();

        PurchaseLine.Init();
        PurchaseLine."Document Type" := PurchaseHeader."Document Type";
        PurchaseLine."Document No." := PurchaseHeader."No.";
        RecordRef.GetTable(PurchaseLine);
        PurchaseLine."Line No." := BETFDLibUtility.GetNewLineNo(RecordRef, PurchaseLine.FieldNo("Line No."));
        PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
        PurchaseLine.Validate("No.", ItemNo);
        PurchaseLine.Validate(Quantity, 5);
        PurchaseLine.Validate("BET FN GTIN Code", ItemReference."Reference No.");
        PurchaseLine.Validate("Direct Unit Cost", Item."Last Direct Cost");
        PurchaseLine.Validate("Unit Cost", Item."Unit Cost");
        PurchaseLine.Insert(true);
    end;
}