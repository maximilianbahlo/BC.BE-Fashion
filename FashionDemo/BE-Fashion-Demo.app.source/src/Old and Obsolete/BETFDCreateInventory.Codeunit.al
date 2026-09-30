#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable LC0005
#pragma warning disable AA0247
#pragma warning disable FC0002
#pragma warning disable AA0139
codeunit 5594483 "BET FD Create Inventory"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateInventory();
    end;

    var
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";

    /// <summary>
    /// Creates inventory
    /// </summary>
    local procedure CreateInventory()
    begin
        CreateInventoryForItem('0015018');
        CreateInventoryForItem('0015019');
        CreateInventoryForItem('0051644');
        CreateInventoryForItem('101-0053');
        CreateInventoryForItem('101-0061');
        CreateInventoryForItem('101-0067');
        CreateInventoryForItem('101-0073');
        CreateInventoryForItem('102-0096');
        CreateInventoryForItem('102-0099');
        CreateInventoryForItem('103-0072');
        CreateInventoryForItem('103-0076');
        CreateInventoryForItem('104-0223');
        CreateInventoryForItem('104-0227');
        CreateInventoryForItem('107-0102');
        CreateInventoryForItem('108-0208');
        CreateInventoryForItem('109-0201');
        CreateInventoryForItem('110-0307');
        CreateInventoryForItem('110-0308');
        CreateInventoryForItem('111-0410');
        CreateInventoryForItem('111-0411');
    end;

    /// <summary>
    /// Creates inventory for Item
    /// </summary>
    /// <param name="ItemNo"></param>
    local procedure CreateInventoryForItem(ItemNo: Code[20])
    var
        ItemJournalLine: Record "Item Journal Line";
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
    begin
        if Location.FindSet() then
            repeat
                if Location.Code in ['101', '102', '103', '104', '105'] then begin
                    Clear(ItemJournalLine);
                    CreateSimpleInventory(ItemJournalLine, ItemNo, Location.Code);
                end
                else
                    if Location.Code = '01' then begin
                        Clear(PurchaseHeader);
                        CreateInventoryForFullWMSLocations(PurchaseHeader, ItemNo, Location.Code);
                    end;
            until Location.Next() = 0;
    end;

    /// <summary>
    /// Adds inventory for retail stores
    /// </summary>
    /// <param name="ItemJournalLine"></param>
    /// <param name="ItemNo"></param>
    /// <param name="LocationCode"></param>
    local procedure CreateSimpleInventory(var ItemJournalLine: Record "Item Journal Line"; ItemNo: Code[20]; LocationCode: Code[10])
    var
        Item: Record Item;
        BETFDDemoDataSetup: Record "BET FD Demo Data Setup";
        ItemVariant: Record "Item Variant";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        RecordRef: RecordRef;
        PostingDate: Date;
    begin
        BETFDDemoDataSetup.Get();
        PostingDate := BETFDDemoDataSetup."Working Date";
        ItemVariant.SetRange("Item No.", ItemNo);
        if ItemVariant.FindSet() then
            repeat
                ItemJournalLine.Init();
                ItemJournalLine."Journal Template Name" := 'ITEM';
                ItemJournalLine."Journal Batch Name" := 'DEFAULT';
                RecordRef.GetTable(ItemJournalLine);
                ItemJournalLine."Line No." := BETFDLibUtility.GetNewLineNo(RecordRef, ItemJournalLine.FieldNo("Line No."));
                ItemJournalLine.Validate("Posting Date", PostingDate);
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
                ItemJournalLine."Document No." := 'FN DEMO DATA';
                ItemJournalLine.Validate("Item No.", ItemNo);
                ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
                ItemJournalLine.Validate("Gen. Bus. Posting Group", 'FN DEMO');
                ItemJournalLine.Validate("Location Code", LocationCode);
                ItemJournalLine.Validate(Quantity, GetQuantityFromItemVariant(ItemVariant."BET FN Size"));
                Item.Get(ItemNo);
                ItemJournalLine.Validate("Unit Cost", Item."Unit Cost");
                ItemJournalLine.Insert(true);

                ItemJnlPostLine.Run(ItemJournalLine);
            until ItemVariant.Next() = 0;
    end;

    /// <summary>
    /// Adds inventory to central warehouses
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="ItemNo"></param>
    local procedure CreateInventoryForFullWMSLocations(var PurchaseHeader: Record "Purchase Header"; ItemNo: Code[20]; LocationCode: Code[10])
    var
        WarehouseEmployee: Record "Warehouse Employee";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        GetSourceDocInbound: Codeunit "Get Source Doc. Inbound";
    begin
        CreatePurchaseOrder(PurchaseHeader, ItemNo, LocationCode);
        CreateWarehouseEmployee(WarehouseEmployee, LocationCode, false);
        ReleasePurchaseDocument.PerformManualRelease(PurchaseHeader);
        GetSourceDocInbound.CreateFromPurchOrderHideDialog(PurchaseHeader);
        ReceiveWarehouseDocument(PurchaseHeader."No.");
        RegisterPutAway(PurchaseHeader."No.");
    end;

    /// <summary>
    /// Creates fashion purchase order
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="ItemNo"></param>
    local procedure CreatePurchaseOrder(var PurchaseHeader: Record "Purchase Header"; ItemNo: Code[20]; LocationCode: Code[10])
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNOrderType: Record "BET FN Order Type";
        PurchaseLine: Record "Purchase Line";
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
        PurchaseHeader."BET FN Order Season" := '24/1';
        PurchaseHeader.Modify();

        //Lines
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("BET FN Sequence");
        ItemVariant.SetRange("Item No.", ItemNo);
        if ItemVariant.FindSet() then
            repeat
                PurchaseLine.Init();
                PurchaseLine.Validate("Document Type", PurchaseHeader."Document Type");
                PurchaseLine.Validate("Document No.", PurchaseHeader."No.");
                RecordRef.GetTable(PurchaseLine);
                PurchaseLine.Validate("Line No.", BETFDLibUtility.GetNewLineNo(RecordRef, PurchaseLine.FieldNo("Line No.")));
                PurchaseLine.Insert(true);
                PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
                PurchaseLine.Validate("No.", ItemNo);
                PurchaseLine.Validate(Quantity, GetQuantityFromItemVariant(ItemVariant."BET FN Size"));
                PurchaseLine.Modify(true);
                PurchaseLine.Validate("Variant Code", ItemVariant.Code);
                PurchaseLine.Validate("Direct Unit Cost", Item."Last Direct Cost");
                PurchaseLine.Validate("Unit Cost", Item."Unit Cost");
                PurchaseLine.Modify();
            until ItemVariant.Next() = 0;
    end;

    /// <summary>
    /// Creates warehouse employee
    /// </summary>
    /// <param name="WarehouseEmployee"></param>
    /// <param name="LocationCode"></param>
    /// <param name="IsDefault"></param>
    local procedure CreateWarehouseEmployee(var WarehouseEmployee: Record "Warehouse Employee"; LocationCode: Code[10]; IsDefault: Boolean)
    begin
        Clear(WarehouseEmployee);
        if UserId() = '' then
            exit; // for native database
        if WarehouseEmployee.Get(UserId(), LocationCode) then
            exit;

        if IsDefault then begin
            WarehouseEmployee.SetRange("User ID", UserId());
            WarehouseEmployee.SetRange(Default, true);
            if WarehouseEmployee.FindFirst() then
                exit;
        end;

        WarehouseEmployee.Reset();
        WarehouseEmployee.Init();
        WarehouseEmployee.Validate("User ID", UserId());
        WarehouseEmployee.Validate("Location Code", LocationCode);
        WarehouseEmployee.Validate(Default, IsDefault);
        WarehouseEmployee.Insert(true);
    end;

    /// <summary>
    /// Receives warehouse document
    /// </summary>
    /// <param name="SourceNo"></param>
    local procedure ReceiveWarehouseDocument(SourceNo: Code[20])
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WhsePostReceipt: Codeunit "Whse.-Post Receipt";
    begin
        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.SetRange("BET FN Source No", SourceNo);
        WarehouseReceiptHeader.FindFirst();
        WarehouseReceiptHeader."Receiving No. Series" := 'LOG-EING+';
        WarehouseReceiptHeader.Modify();
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", SourceNo);
        WarehouseReceiptLine.FindFirst();
        WhsePostReceipt.SetSuppressCommit(true);
        WhsePostReceipt.Run(WarehouseReceiptLine);
    end;

    /// <summary>
    /// Register Put-Away
    /// </summary>
    /// <param name="SourceNo"></param>
    local procedure RegisterPutAway(SourceNo: Code[20])
    var
        WarehouseActivityHeader: record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WhseActivityRegister: Codeunit "Whse.-Activity-Register";
        WMSManagement: Codeunit "WMS Management";
    begin
        Clear(WarehouseActivityLine);
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Source Type", Database::"Purchase Line");
        WarehouseActivityLine.SetRange("Source Document", WarehouseActivityLine."Source Document"::"Purchase Order");
        WarehouseActivityLine.SetRange("Source No.", SourceNo);
        WarehouseActivityLine.FindFirst();

        Clear(WarehouseActivityHeader);
        WarehouseActivityHeader.Reset();
        WarehouseActivityHeader.SetRange(Type, WarehouseActivityHeader.Type::"Put-away");
        WarehouseActivityHeader.SetRange("No.", WarehouseActivityLine."No.");
        WarehouseActivityHeader.FindFirst();
        WarehouseActivityHeader."Registering No. Series" := 'LOG-EINL';
        WarehouseActivityHeader.Modify();

        WarehouseActivityLine.FindSet();
        repeat
            WarehouseActivityLine.Validate("Qty. to Handle", WarehouseActivityLine."Qty. to Handle" - 5);
            WarehouseActivityLine.Modify();
        until WarehouseActivityLine.Next() = 0;

        WarehouseActivityLine.FindSet();
        repeat
            WMSManagement.CheckBalanceQtyToHandle(WarehouseActivityLine);
            WhseActivityRegister.Run(WarehouseActivityLine);
        until WarehouseActivityLine.Next() = 0;
    end;

    /// <summary>
    /// Get Quantity From Item Variant
    /// </summary>
    /// <param name="Size"></param>
    /// <returns>Quantity</returns>
    local procedure GetQuantityFromItemVariant(Size: Code[10]): Decimal
    begin
        if Size in ['65', '34', '17', '3', '6', '120', '125', '130', '50', '52', '54', '56', '23', '24', '64', '66', '12,5', '13', 'W28', 'W38', 'XXS', 'XXXL'] then
            exit(20)
        else
            if Size in ['70', '75', '110', '115', '36', '44', '46', '48', '21', '22', '60', '62', '11,5', '12', 'W30', 'W36', 'XS', 'XXL'] then
                exit(30)
            else
                exit(40)
    end;
}