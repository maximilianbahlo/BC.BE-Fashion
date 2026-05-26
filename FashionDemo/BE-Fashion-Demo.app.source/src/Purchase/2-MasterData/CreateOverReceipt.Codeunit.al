namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.Vendor;
using Microsoft.Warehouse.Document;

codeunit 5240891 "Create Over Receipt"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Order Type" = R,
        tabledata Item = rm,
        tabledata "Item Variant" = R,
        tabledata "Over-Receipt Code" = ri,
        tabledata "Purchase Header" = rim,
        tabledata "Purchase Line" = rim,
        tabledata Vendor = rm;

    var
        OverReceiptCodeGlobal: Record "Over-Receipt Code";
        ItemGlobal: Record Item;
        VendorGlobal: Record Vendor;
        PurchaseHeaderGlobal: Record "Purchase Header";
        ItemVariantGlobal: Record "Item Variant";
        BETFNOrderTypeGlobal: Record "BET FN Order Type";
        PurchaseLine: Record "Purchase Line";

        ReleasePurchaseDocumentGlobal: Codeunit "Release Purchase Document";
        LibraryUtility: Codeunit "Library - Utility";
        ItemModule: Codeunit "Create Fashion Item";
        PurchaseGenLabels: Codeunit "Purchase General Labels";
        LocationModule: Codeunit "Create Fashion Location";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        RecordRef: RecordRef;

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateOverReceiptCodeUpTo10PercOfQuantity();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        SetOverReceiptForItemSkirtSapporoCrestAndVendorFashionFocusGroup();
        CreatePurchaseOrderForItemSkirtSapporoCrestWithOverReceiptInLeipzig();
    end;


    procedure CreateOverReceiptCodeUpTo10PercOfQuantity(): Code[20]
    begin
        Clear(OverReceiptCodeGlobal);
        CreateOverReceipt(OverReceiptCodeGlobal, PurchaseGenLabels.GetOverReceiptCode10Tok(), PurchaseGenLabels.GetOverReceiptDescLbl(), true, 10, false);
        exit(OverReceiptCodeGlobal.Code);
    end;

    procedure SetOverReceiptForItemSkirtSapporoCrestAndVendorFashionFocusGroup()
    begin
        SetOverReceiptForItemAndVendor(ItemModule.CreateItemSkirtSapporoCrest());
    end;

    procedure CreatePurchaseOrderForItemSkirtSapporoCrestWithOverReceiptInLeipzig(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(PurchaseHeaderGlobal);
        CreatePurchaseOrderWithOverReceipt(PurchaseHeaderGlobal, ItemModule.CreateItemSkirtSapporoCrest(), LocationModule.CreateLocationLeipzig());

        ResultList.Add(PurchaseHeaderGlobal."Buy-from Vendor No."); //PK1
        ResultList.Add(PurchaseHeaderGlobal."No."); //PK2
        exit(ResultList);
    end;


    local procedure CreateOverReceipt(var OverReceiptCode: Record "Over-Receipt Code"; Code: Code[20]; Description: Text[100]; Default: Boolean; OverReceiptTolerance: Decimal; RequiredApproval: Boolean)
    begin
        if OverReceiptCode.Get(Code) then
            exit;
        OverReceiptCode.Init();
        OverReceiptCode.Validate(Code, Code);
        OverReceiptCode.Validate(Description, Description);
        OverReceiptCode.Validate(Default, Default);
        OverReceiptCode.Validate("Over-Receipt Tolerance %", OverReceiptTolerance);
        OverReceiptCode.Validate("Required Approval", RequiredApproval);
        OverReceiptCode.Insert(false);
    end;

    local procedure SetOverReceiptForItemAndVendor(ItemNo: Code[20])

    begin
        if not ItemGlobal.Get(ItemNo) then
            exit;
        ItemGlobal.Validate("Over-Receipt Code", CreateOverReceiptCodeUpTo10PercOfQuantity());
        ItemGlobal.Modify(true);

        if not VendorGlobal.Get(ItemGlobal."Vendor No.") then
            exit;
        VendorGlobal.Validate("Over-Receipt Code", CreateOverReceiptCodeUpTo10PercOfQuantity());
        VendorGlobal.Modify(true);
    end;

    local procedure CreatePurchaseOrderWithOverReceipt(var PurchaseHeader: Record "Purchase Header"; ItemNo: Code[20]; LocationCode: Code[10])
    var
        VendorNo: Code[20];
        VariantCode: Code[10];
    begin
        if not ItemGlobal.Get(ItemNo) then
            exit;
        VendorNo := ItemGlobal."Vendor No.";
        ItemVariantGlobal.Reset();
        ItemVariantGlobal.SetRange("Item No.", ItemNo);
        if ItemVariantGlobal.FindFirst() then
            VariantCode := ItemVariantGlobal.Code;

        if ExistsOverReceiptScenario(VendorNo, ItemNo, VariantCode, LocationCode) then
            exit;

        //Header
        PurchaseHeader.Init();
        PurchaseHeader.SetHideValidationDialog(true);
        PurchaseHeader.Validate("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.Insert(true);
        PurchaseHeader.Validate("Buy-from Vendor No.", ItemGlobal."Vendor No.");
        PurchaseHeader.Modify(true);
        BETFNOrderTypeGlobal.Reset();
        BETFNOrderTypeGlobal.SetRange(Type, BETFNOrderTypeGlobal.Type::Purchase);
        BETFNOrderTypeGlobal.SetRange("Check Availability", false);
        if not BETFNOrderTypeGlobal.FindFirst() then
            exit;
        PurchaseHeader."BET FN Order Type Variable" := BETFNOrderTypeGlobal.Code;
        PurchaseHeader.Validate("Location Code", LocationCode);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Vendor Shipment No.", LabelMgmt.GetVendorShipmentNo1234Tok());
        PurchaseHeader.Validate("Vendor Invoice No.", LabelMgmt.GetVendorInvoiceNo5678Tok());
        PurchaseHeader.Modify(false);

        //Lines
        ItemVariantGlobal.Reset();
        ItemVariantGlobal.SetRange("Item No.", ItemNo);
        if ItemVariantGlobal.FindFirst() then begin
            PurchaseLine.Init();
            // Ensure line references the Order header
            PurchaseLine.Validate("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.Validate("Document No.", PurchaseHeader."No.");
            RecordRef.GetTable(PurchaseLine);
            PurchaseLine.Validate("Line No.", LibraryUtility.GetNewLineNo(RecordRef, PurchaseLine.FieldNo("Line No.")));
            PurchaseLine.Insert(true);
            PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
            PurchaseLine.Validate("No.", ItemNo);
            PurchaseLine.Validate(Quantity, 10);
            PurchaseLine.Modify(true);
            PurchaseLine.Validate("Variant Code", ItemVariantGlobal.Code);
            PurchaseLine.Validate("Direct Unit Cost", ItemGlobal."Last Direct Cost");
            PurchaseLine.Validate("Unit Cost", ItemGlobal."Unit Cost");
            PurchaseLine.Modify(false);
        end;

        // Release order and set Qty. to Receive on the purchase line (demo flow)
        ReleasePurchaseDocumentGlobal.PerformManualRelease(PurchaseHeader);
        PurchaseLine.Validate("Qty. to Receive", 11);
        PurchaseLine.Modify(false);
    end;

    local procedure ExistsOverReceiptScenario(VendorNo: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]): Boolean
    var
        PurchaseHeader: Record "Purchase Header";
        ScenarioPurchaseLine: Record "Purchase Line";
    begin
        PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.SetRange("Buy-from Vendor No.", VendorNo);
        PurchaseHeader.SetRange("Location Code", LocationCode);
        PurchaseHeader.SetRange("Vendor Shipment No.", LabelMgmt.GetVendorShipmentNo1234Tok());
        PurchaseHeader.SetRange("Vendor Invoice No.", LabelMgmt.GetVendorInvoiceNo5678Tok());
        PurchaseHeader.SetLoadFields("No.");
        if not PurchaseHeader.FindSet() then
            exit(false);

        repeat
            ScenarioPurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
            ScenarioPurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            ScenarioPurchaseLine.SetRange(Type, ScenarioPurchaseLine.Type::Item);
            ScenarioPurchaseLine.SetRange("No.", ItemNo);
            if VariantCode <> '' then
                ScenarioPurchaseLine.SetRange("Variant Code", VariantCode);
            if not ScenarioPurchaseLine.IsEmpty() then
                exit(true);
            ScenarioPurchaseLine.Reset();
        until PurchaseHeader.Next() = 0;

        exit(false);
    end;
}
