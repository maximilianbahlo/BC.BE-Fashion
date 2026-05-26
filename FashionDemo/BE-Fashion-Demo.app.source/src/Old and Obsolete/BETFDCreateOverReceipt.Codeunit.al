#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594484 "BET FD Create Over Receipt"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateOverReceiptCodes();
        SetOverReceiptForItemsAndVendors();
        CreatePurchaseOrdersWithOverReceipt();
    end;

    /// <summary>
    /// Create over receipt
    /// </summary>
    /// <param name="OverReceiptCode"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    /// <param name="Default"></param>
    /// <param name="OverReceiptTolerance"></param>
    /// <param name="RequiredApproval"></param>
    local procedure CreateOverReceipt(var OverReceiptCode: Record "Over-Receipt Code"; Code: Code[20]; Description: Text[100]; Default: Boolean; OverReceiptTolerance: Decimal; RequiredApproval: Boolean)
    begin
        OverReceiptCode.Init();
        OverReceiptCode.Code := Code;
        OverReceiptCode.Description := Description;
        OverReceiptCode.Validate(Default, Default);
        OverReceiptCode.Validate("Over-Receipt Tolerance %", OverReceiptTolerance);
        OverReceiptCode."Required Approval" := RequiredApproval;
        OverReceiptCode.Insert();
    end;

    /// <summary>
    /// Create over-receipt codes
    /// </summary>
    local procedure CreateOverReceiptCodes()
    var
        OverReceiptCode: Record "Over-Receipt Code";
    begin
        Clear(OverReceiptCode);
        CreateOverReceipt(OverReceiptCode, 'OVERRCPT', 'Over receipt up to 10% of quantity', true, 10, false);
    end;

    /// <summary>
    /// Sets Over-Receipt code for Item and Vendor
    /// </summary>
    /// <param name="ItemNo"></param>
    /// <param name="VendorNo"></param>
    local procedure SetOverReceiptForItemAndVendor(ItemNo: Code[20])
    var
        Item: Record Item;
        Vendor: Record Vendor;
    begin
        Item.Get(ItemNo);
        Item."Over-Receipt Code" := 'OVERRCPT';
        Item.Modify(true);

        Vendor.Get(Item."Vendor No.");
        Vendor."Over-Receipt Code" := 'OVERRCPT';
        Vendor.Modify(true);
    end;

    /// <summary>
    /// Sets Over-Receipt code for Items and Vendors
    /// </summary>
    local procedure SetOverReceiptForItemsAndVendors()
    begin
        SetOverReceiptForItemAndVendor('101-0053');
    end;

    /// <summary>
    /// Creates fashion purchase order with over receipt quantity
    /// </summary>
    /// <param name="LocationCode"></param>
    /// <param name="ItemNo"></param>
    local procedure CreatePurchaseOrderWithOverReceipt(var PurchaseHeader: Record "Purchase Header"; ItemNo: Code[20]; LocationCode: Code[10])
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNOrderType: Record "BET FN Order Type";
        PurchaseLine: Record "Purchase Line";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";
        RecordRef: RecordRef;
    begin
        //Header
        PurchaseHeader.SetHideValidationDialog(true);
        PurchaseHeader.Validate("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.Insert(true);
        Item.Get(ItemNo);
        PurchaseHeader.Validate("Buy-from Vendor No.", Item."Vendor No.");
        PurchaseHeader.Modify(true);
        BETFNOrderType.Reset();
        BETFNOrderType.SetRange(Type, BETFNOrderType.Type::Purchase);
        BETFNOrderType.SetRange("Check Availability", false);
        BETFNOrderType.FindFirst();
        PurchaseHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        PurchaseHeader.Validate("Location Code", LocationCode);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Vendor Shipment No.", '1234');
        PurchaseHeader.Validate("Vendor Invoice No.", '5678');
        PurchaseHeader.Modify();

        //Lines
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        if ItemVariant.FindFirst() then begin
            PurchaseLine.Init();
            PurchaseLine.Validate("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.Validate("Document No.", PurchaseHeader."No.");
            RecordRef.GetTable(PurchaseLine);
            PurchaseLine.Validate("Line No.", BETFDLibUtility.GetNewLineNo(RecordRef, PurchaseLine.FieldNo("Line No.")));
            PurchaseLine.Insert(true);
            PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
            PurchaseLine.Validate("No.", ItemNo);
            PurchaseLine.Validate(Quantity, 10);
            PurchaseLine.Modify(true);
            PurchaseLine.Validate("Variant Code", ItemVariant.Code);
            PurchaseLine.Validate("Direct Unit Cost", Item."Last Direct Cost");
            PurchaseLine.Validate("Unit Cost", Item."Unit Cost");
            PurchaseLine.Modify();
        end;

        ReleasePurchaseDocument.PerformManualRelease(PurchaseHeader);
        PurchaseLine.Validate("Qty. to Receive", 11);
        PurchaseLine.Modify();
    end;

    /// <summary>
    /// Creates fashion purchase order with over receipt quantity
    /// </summary>
    local procedure CreatePurchaseOrdersWithOverReceipt()
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        Clear(PurchaseHeader);
        CreatePurchaseOrderWithOverReceipt(PurchaseHeader, '101-0053', '101');
    end;
}