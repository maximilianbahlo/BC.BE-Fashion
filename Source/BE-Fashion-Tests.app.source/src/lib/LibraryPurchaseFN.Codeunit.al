codeunit 92006 "Library - Purchase FN"
{
    Subtype = Normal;

    trigger OnRun()
    begin
    end;

    var
        LibraryRandom_GC: Codeunit "Library - Random";
        LibraryUtility_GC: Codeunit "Library - Utility";
        LibraryInventoryFN_GC: Codeunit "Library - Inventory FN";
        LibraryPurchase_GC: Codeunit "Library - Purchase";

    procedure CreatePurchaseOrder_FN(var PurchaseHeader_PT: Record "Purchase Header"; LocationCode_P: Code[10]; VendorNo_P: Code[20])
    var
        LibraryPurchase_LC: Codeunit "Library - Purchase";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        LibraryRandom_LC: Codeunit "Library - Random";
        OrderType_LT: Record "Order Type";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        PurchaseLine_LT: Record "Purchase Line";
        Counter_L: Integer;
    begin
        // beterna SKe 23.05.2019
        // Fashion Purchase Order
        IF VendorNo_P = '' THEN
            VendorNo_P := LibraryPurchase_LC.CreateVendorNo;
        LibraryPurchase_LC.CreatePurchHeader(PurchaseHeader_PT, PurchaseHeader_PT."Document Type"::Order, VendorNo_P);
        OrderType_LT.RESET;
        OrderType_LT.SETRANGE(Type, OrderType_LT.Type::Purchase);
        OrderType_LT.SETRANGE("Check Availability", FALSE);
        IF NOT OrderType_LT.FINDFIRST THEN BEGIN
            CreateOrderType_FN(OrderType_LT, TRUE);
        END;
        PurchaseHeader_PT."Order Type (variable)" := OrderType_LT.Code;
        PurchaseHeader_PT.VALIDATE("Location Code", LocationCode_P);
        PurchaseHeader_PT.VALIDATE("Expected Receipt Date", WORKDATE);
        PurchaseHeader_PT.VALIDATE("Vendor Shipment No.", LibraryUtility_GC.GenerateRandomCode(PurchaseHeader_PT.FIELDNO("Vendor Shipment No."), DATABASE::"Purchase Header"));
        PurchaseHeader_PT.VALIDATE("Vendor Invoice No.", LibraryUtility_GC.GenerateRandomCode(PurchaseHeader_PT.FIELDNO("Vendor Invoice No."), DATABASE::"Purchase Header"));
        PurchaseHeader_PT.MODIFY;

        LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);

        FOR Counter_L := 1 TO 1 + LibraryRandom_LC.RandInt(8) DO BEGIN
            CreatePurchaseLine_FN(PurchaseLine_LT, PurchaseHeader_PT, PurchaseLine_LT.Type::Item, Item_LT."No.", ItemVariant_LT.Code, LibraryRandom_LC.RandInt(100), 0);
        END;
    end;

    procedure CreatePurchaseReturnOrder_FN(var PurchaseHeader_PT: Record "Purchase Header"; LocationCode_P: Code[10]; VendorNo_P: Code[20])
    var
        LibraryPurchase_LC: Codeunit "Library - Purchase";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        LibraryRandom_LC: Codeunit "Library - Random";
        LibraryERM_LC: Codeunit "Library - ERM";
        OrderType_LT: Record "Order Type";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        PurchaseLine_LT: Record "Purchase Line";
        ReturnReason_LT: Record "Return Reason";
        Counter_L: Integer;
    begin
        // beterna SKe 23.05.2019
        // Fashion purchase return order
        IF VendorNo_P = '' THEN
            VendorNo_P := LibraryPurchase_LC.CreateVendorNo;
        LibraryPurchase_LC.CreatePurchHeader(PurchaseHeader_PT, PurchaseHeader_PT."Document Type"::"Return Order", VendorNo_P);

        PurchaseHeader_PT.VALIDATE("Location Code", LocationCode_P);
        PurchaseHeader_PT.VALIDATE("Expected Receipt Date", WORKDATE);
        PurchaseHeader_PT.MODIFY;

        LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
        LibraryERM_LC.CreateReturnReasonCode(ReturnReason_LT);

        FOR Counter_L := 1 TO 1 + LibraryRandom_LC.RandInt(8) DO BEGIN
            CreatePurchaseLine_FN(PurchaseLine_LT, PurchaseHeader_PT, PurchaseLine_LT.Type::Item, Item_LT."No.", ItemVariant_LT.Code, LibraryRandom_LC.RandInt(100), 0);
            PurchaseLine_LT.Validate("Return Reason Code", ReturnReason_LT.Code);
            PurchaseLine_LT.Modify();
        END;
    end;

    procedure CreatePurchaseLine_FN(var PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header"; Type: Option; No: Code[20]; VariantCode: Code[10]; Quantity: Decimal; UnitCost_P: Decimal)
    var
        LibraryPurchase_LC: Codeunit "Library - Purchase";
    begin
        // beterna SKe 23.05.2019
        // Fashion Purchase Order Line
        LibraryPurchase_LC.CreatePurchaseLine(PurchaseLine, PurchaseHeader, Type, No, Quantity);
        PurchaseLine.VALIDATE("Variant Code", VariantCode);
        PurchaseLine.VALIDATE("Direct Unit Cost", LibraryRandom_GC.RandDecInRange(1, 50, 2));
        IF UnitCost_P <> 0 THEN
            PurchaseLine.VALIDATE("Unit Cost", UnitCost_P);
        PurchaseLine.MODIFY;
    end;

    [Scope('Internal')]
    procedure CreateOrderType_FN(var OrderType_PT: Record "Order Type"; UpdateFashionSetup_P: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 05.07.2019
        // Auftragsart erstellen
        OrderType_PT.INIT;
        OrderType_PT.Code := LibraryUtility_GC.GenerateRandomCode(OrderType_PT.FIELDNO(Code), DATABASE::"Order Type");
        OrderType_PT.Type := OrderType_PT.Type::Purchase;
        OrderType_PT.INSERT;

        // FN Setup aktualisieren
        IF UpdateFashionSetup_P THEN BEGIN
            FashionSetup_LT.GET;
            FashionSetup_LT."Purch. Preorder Order Type" := OrderType_PT.Code;
            FashionSetup_LT."Purch. Reorder Order Type" := OrderType_PT.Code;
            FashionSetup_LT.MODIFY;
        END;
    end;

    procedure CreatePurchaseOrderWithAdvTextItemLine_FN(var PurchaseHeader_PT: Record "Purchase Header"; LocationCode_P: Code[10]; VendorNo_P: Code[20])
    var
        LibraryPurchase_LC: Codeunit "Library - Purchase";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        LibraryRandom_LC: Codeunit "Library - Random";
        OrderType_LT: Record "Order Type";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        PurchaseLine_LT: Record "Purchase Line";
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
        AdvancedTextMgtLine_LT: Record "Advanced Text Mgt. Line";
        Counter_L: Integer;
        Quantity_L: Decimal;
    begin
        // beterna SKe 23.09.2019
        // Create fashion purchase order with a single item purchase order  line. Item has Adv. Text Mgt lines (textbausteine).
        CreatePurchaseOrder_FN(PurchaseHeader_PT, LocationCode_P, VendorNo_P);

        // delete existing sales line and create new ones for items with adv texts
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.DELETEALL;

        FOR Counter_L := 1 TO 1 DO BEGIN
            LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
            LibraryInventoryFN_GC.CreateAdvTextMgtForItem(Item_LT, AdvancedTextMgtHeader_LT, AdvancedTextMgtLine_LT);
            Quantity_L := 1;
            CreatePurchaseLine_FN(PurchaseLine_LT, PurchaseHeader_PT, PurchaseLine_LT.Type::Item, Item_LT."No.", ItemVariant_LT.Code, Quantity_L, 0);
        END;
    end;

    [Scope('Internal')]
    procedure InvoicePostedPurchaseOrder_FN(var InvoicePurchaseHeader_PT: Record "Purchase Header"; PostedPurchaseHeader_PT: Record "Purchase Header")
    var
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchGetReceipt_LC: Codeunit "Purch.-Get Receipt";
    begin
        // beterna SKe 23.09.2019
        // Invoice received purchase order
        LibraryPurchase_GC.CreatePurchHeader(
          InvoicePurchaseHeader_PT, InvoicePurchaseHeader_PT."Document Type"::Invoice, PostedPurchaseHeader_PT."Buy-from Vendor No.");
        InvoicePurchaseHeader_PT.VALIDATE("Vendor Invoice No.", PostedPurchaseHeader_PT."Buy-from Vendor No.");
        InvoicePurchaseHeader_PT.MODIFY(TRUE);

        PurchGetReceipt_LC.SetPurchHeader(InvoicePurchaseHeader_PT);
        WITH PurchRcptHeader_LT DO BEGIN
            SETRANGE("Order No.", PostedPurchaseHeader_PT."No.");
            FINDSET;
            REPEAT
                PurchRcptLine_LT.SETRANGE("Document No.", "No.");
                PurchGetReceipt_LC.CreateInvLines(PurchRcptLine_LT);
            UNTIL NEXT = 0;
        END;
    end;

    [Scope('Internal')]
    procedure InvoicePostedPurchaseReturnOrder_FN(var CrMemoPurchaseHeader_PT: Record "Purchase Header"; PostedPurchaseHeader_PT: Record "Purchase Header")
    var
        PurchGetReturnShipments_LC: Codeunit "Purch.-Get Return Shipments";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        ReturnShipmentLine_LT: Record "Return Shipment Line";
    begin
        // beterna SKe 01.10.2019
        // Invoice shipped purchase return order
        LibraryPurchase_GC.CreatePurchHeader(
          CrMemoPurchaseHeader_PT, CrMemoPurchaseHeader_PT."Document Type"::"Credit Memo", PostedPurchaseHeader_PT."Buy-from Vendor No.");
        CrMemoPurchaseHeader_PT.VALIDATE("Vendor Cr. Memo No.", PostedPurchaseHeader_PT."Buy-from Vendor No.");
        CrMemoPurchaseHeader_PT.MODIFY(TRUE);

        PurchGetReturnShipments_LC.SetPurchHeader(CrMemoPurchaseHeader_PT);
        WITH ReturnShipmentHeader_LT DO BEGIN
            SETRANGE("Return Order No.", PostedPurchaseHeader_PT."No.");
            FINDSET;
            REPEAT
                ReturnShipmentLine_LT.SETRANGE("Document No.", "No.");
                PurchGetReturnShipments_LC.CreateInvLines(ReturnShipmentLine_LT);
            UNTIL NEXT = 0;
        END;
    end;
}

