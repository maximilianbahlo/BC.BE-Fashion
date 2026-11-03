/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
codeunit 5232710 "BET FN Order Proposal Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Order Proposal Header" = rm,
        tabledata "BET FN Order Proposal Line" = rmid,
        tabledata "BET FN Providing Setup" = r,
        tabledata "Item" = r,
        tabledata "Item Variant" = r,
        tabledata "Purchase Header" = rim,
        tabledata "Purchase Line" = rmi;

    var
        AllItemsInSalesOrdersLbl: Label 'All Items in Sales Orders';
        CalculateOrderProposalLbl: Label 'Calculate order proposal...\Item:   #1######################\Quantity: #2######################', Comment = '%1 %2';
        CreateOrdersLbl: Label 'Create Orders...\#1###############################', Comment = '%1';
        CreateReplenishmentDocumentsQst: Label 'Do you want to create the replenishment documents for the order proposal %1?', Comment = '%1';
        InventoryLbl: Label 'Inventory';
        NoRowsSelectedForOrderProposalErr: Label 'No rows were selected for order proposal %1 to create replenishment documents.', Comment = '%1';
        OrderProposalHasNoLinesErr: Label 'The order proposal by %1 has no lines.', Comment = '%1';
        OutstandingQtyAdviceLbl: Label 'Outstanding Qty. Advice';
        OutstandingQtyProductionOrderLbl: Label 'Outstanding Qty. Production Order';
        OutstandingQtyPurchOrderLbl: Label 'Outstanding Qty. Purch.-Order';
        SalesOrderQuantityLbl: Label 'Sales Order Quantity';

    procedure CreateReplenishmentDoc(var OrderProposalHeader_PT: Record "BET FN Order Proposal Header")
    var
        OrderProposalLine_LT: Record "BET FN Order Proposal Line";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
    begin
        OnBeforeCreateReplenishmentDoc(OrderProposalHeader_PT, IsHandled);
        if IsHandled then
            exit;

        OrderProposalHeader_PT.TestField(OrderProposalHeader_PT."No.");
        OrderProposalHeader_PT.TestField(OrderProposalHeader_PT."Replenishment Date");
        if not ConfirmManagement.GetResponse(StrSubstNo(CreateReplenishmentDocumentsQst, OrderProposalHeader_PT."No."), true) then
            Error('');
        if not (OrderProposalHeader_PT.Status in [OrderProposalHeader_PT.Status::Open, OrderProposalHeader_PT.Status::Ordered]) then
            OrderProposalHeader_PT.TestField(OrderProposalHeader_PT.Status, OrderProposalHeader_PT.Status::Open);
        OrderProposalLine_LT.SetRange("Order Proposal No.", OrderProposalHeader_PT."No.");
        if OrderProposalLine_LT.IsEmpty() then
            Error(OrderProposalHasNoLinesErr, OrderProposalHeader_PT."No.");
        OrderProposalLine_LT.SetCurrentKey("Create Replenishment", "Replenishment Created");
        OrderProposalLine_LT.SetRange("Create Replenishment", true);
        OrderProposalLine_LT.SetRange("Replenishment Created", false);
        if OrderProposalLine_LT.IsEmpty() then
            Error(NoRowsSelectedForOrderProposalErr, OrderProposalHeader_PT."No.");
        CreatePurchOrders(OrderProposalHeader_PT);
        if OrderProposalHeader_PT.Status <> OrderProposalHeader_PT.Status::Ordered then begin
            OrderProposalHeader_PT.Status := OrderProposalHeader_PT.Status::Ordered;
            OrderProposalHeader_PT.Modify();
        end;

    end;

    procedure CreatePurchOrders(OrderProposalHeader_PT: Record "BET FN Order Proposal Header")
    var
        OrderProposalLine2_LT: Record "BET FN Order Proposal Line";
        OrderProposalLine_LT: Record "BET FN Order Proposal Line";
        PurchHeader_LT: Record "Purchase Header";
        Window_L: Dialog;
        i: Integer;
        LineNo_L: Integer;
    begin
        if GuiAllowed() then
            Window_L.Open(CreateOrdersLbl);
        Clear(PurchHeader_LT);
        OrderProposalLine_LT.SetCurrentKey(OrderProposalLine_LT."Vendor No.", OrderProposalLine_LT."Create Replenishment", OrderProposalLine_LT."Replenishment Created");
        OrderProposalLine_LT.SetRange(OrderProposalLine_LT."Order Proposal No.", OrderProposalHeader_PT."No.");
        OrderProposalLine_LT.SetRange(OrderProposalLine_LT."Create Replenishment", true);
        OrderProposalLine_LT.SetRange(OrderProposalLine_LT."Replenishment Created", false);
        if OrderProposalLine_LT.FindSet() then
            repeat
                if not OrderProposalLine_LT.Sum then begin
                    OrderProposalLine_LT.TestField(OrderProposalLine_LT."Vendor No.");
                    if GuiAllowed() then
                        if PurchHeader_LT."Buy-from Vendor No." <> OrderProposalLine_LT."Vendor No." then
                            Window_L.Update(1, OrderProposalLine_LT."Vendor No." + ' ' + OrderProposalLine_LT."Vendor Name");
                    GetPurchOrderHeader(OrderProposalLine_LT, PurchHeader_LT, LineNo_L, OrderProposalHeader_PT."Replenishment Date");
                    CreatePurchOrderLine(OrderProposalLine_LT, PurchHeader_LT, LineNo_L);
                    OrderProposalLine2_LT := OrderProposalLine_LT;
                    OrderProposalLine2_LT."Replenishment Created" := true;
                    OrderProposalLine2_LT."Replenishment No." := PurchHeader_LT."No.";
                    OrderProposalLine2_LT.Modify();
                    i += 1;
                    if (i mod 10) = 0 then
                        Commit(); // persist the current changes before processing the next record
                end;
            until OrderProposalLine_LT.Next() = 0;

        if GuiAllowed() then
            Window_L.Close();
    end;

    procedure GetPurchOrderHeader(OrderProposalLine_PT: Record "BET FN Order Proposal Line"; var PurchHeader_PT: Record "Purchase Header"; var LineNo_P: Integer; ReplenDate_P: Date)
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        PurchaseLine_LT: Record "Purchase Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        SkipCheckVendorNo: Boolean;
    begin
        SkipCheckVendorNo := false;
        OnBeforeCheckVendorNo(OrderProposalLine_PT, PurchHeader_PT, SkipCheckVendorNo);
        if not SkipCheckVendorNo then
            if PurchHeader_PT."Buy-from Vendor No." = OrderProposalLine_PT."Vendor No." then
                exit;
        PurchHeader_PT.SetCurrentKey("Buy-from Vendor No.", "BET FN Order Proposal No");
        PurchHeader_PT.SetRange("Buy-from Vendor No.", OrderProposalLine_PT."Vendor No.");
        PurchHeader_PT.SetRange("BET FN Order Proposal No", OrderProposalLine_PT."Order Proposal No.");
        PurchHeader_PT.SetRange(Status, PurchHeader_PT.Status::Open);
        PurchHeader_PT.SetRange("Location Code", OrderProposalLine_PT."Location Code");
        if OrderProposalLine_PT."Component Line" then begin
            ProvidingSetup_LT.Get();
            if ProvidingSetup_LT."Purch. Component Order Type" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", ProvidingSetup_LT.FieldNo("Purch. Component Order Type"));

            PurchHeader_PT.SetRange("BET FN Order Type Variable", ProvidingSetup_LT."Purch. Component Order Type");
        end;

        OnBeforeFindPurchaseHeader(PurchHeader_PT, OrderProposalLine_PT);

        if not PurchHeader_PT.FindFirst() then begin
            CreatePurchOrderHeader(OrderProposalLine_PT, PurchHeader_PT, ReplenDate_P);
            LineNo_P := 0;
        end else begin
            PurchaseLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchaseLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
            if PurchaseLine_LT.FindLast() then
                LineNo_P := PurchaseLine_LT."Line No."
            else
                LineNo_P := 0;
        end;
    end;

    procedure CreatePurchOrderHeader(OrderProposalLine_PT: Record "BET FN Order Proposal Line"; var PurchHeader_PT: Record "Purchase Header"; ReplenDate_P: Date)
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        Clear(PurchHeader_PT);
        PurchHeader_PT.Init();
        PurchHeader_PT."Document Type" := PurchHeader_PT."Document Type"::Order;
        PurchHeader_PT."No." := '';
        PurchHeader_PT.Insert(true);
        PurchHeader_PT.Validate("Expected Receipt Date", ReplenDate_P);
        PurchHeader_PT.Validate("Buy-from Vendor No.", OrderProposalLine_PT."Vendor No.");
        PurchHeader_PT."BET FN Order Proposal No" := OrderProposalLine_PT."Order Proposal No.";
        PurchHeader_PT.Validate("Location Code", OrderProposalLine_PT."Location Code");
        if OrderProposalLine_PT."Component Line" then begin
            ProvidingSetup_LT.Get();
            if ProvidingSetup_LT."Purch. Component Order Type" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", ProvidingSetup_LT.FieldNo("Purch. Component Order Type"));

            PurchHeader_PT.Validate("BET FN Order Type Variable", ProvidingSetup_LT."Purch. Component Order Type");
        end;
        OnBeforeModifyPurchaseHeader(PurchHeader_PT, OrderProposalLine_PT);
        PurchHeader_PT.Modify(true);
    end;

    procedure CreatePurchOrderLine(OrderProposalLine_PT: Record "BET FN Order Proposal Line"; PurchHeader_PT: Record "Purchase Header"; var LineNo_P: Integer)
    var
        PurchaseLine_LT: Record "Purchase Line";
    begin
        LineNo_P += 10000;
        PurchaseLine_LT.Init();
        PurchaseLine_LT."Document Type" := PurchHeader_PT."Document Type";
        PurchaseLine_LT."Document No." := PurchHeader_PT."No.";
        PurchaseLine_LT."Line No." := LineNo_P;
        PurchaseLine_LT."Buy-from Vendor No." := OrderProposalLine_PT."Vendor No.";
        PurchaseLine_LT.Insert(true);
        PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.Validate("No.", OrderProposalLine_PT."Item No.");
        PurchaseLine_LT.Validate("Variant Code", OrderProposalLine_PT."Variant Code");
        PurchaseLine_LT.Validate("Location Code", OrderProposalLine_PT."Location Code");
        PurchaseLine_LT.Validate(Quantity, OrderProposalLine_PT."Replenishment Qty.");
        OnBeforeModifyPurchaseLine(PurchaseLine_LT, PurchHeader_PT, OrderProposalLine_PT);
        PurchaseLine_LT.Modify(true);
    end;

    procedure CreateOrderProposal(var OrderProposalHeader_PT: Record "BET FN Order Proposal Header")
    var
        OrderProposalLine_LT: Record "BET FN Order Proposal Line";
        TempOrderProposalLine_LTT: Record "BET FN Order Proposal Line" temporary;
        TempSumItem_LTT: Record Item temporary;
        IsHandled: Boolean;
        Window_L: Dialog;
        i: Integer;
        LineNo_L: Integer;
        SumLineNo_L: Integer;
    begin
        OnBeforeCreateOrderProposal(OrderProposalHeader_PT, IsHandled);
        if IsHandled then
            exit;

        IsHandled := false;
        OnBeforeTestFields(OrderProposalHeader_PT, IsHandled);
        if not IsHandled then begin
            OrderProposalHeader_PT.TestField(OrderProposalHeader_PT."No.");
            OrderProposalHeader_PT.TestField(OrderProposalHeader_PT."Sales Orders until Ship.-Date");
            OrderProposalHeader_PT.TestField(OrderProposalHeader_PT."Purch.-Orders until Rcpt.-Date");
        end;

        OrderProposalLine_LT.SetRange("Order Proposal No.", OrderProposalHeader_PT."No.");
        if OrderProposalLine_LT.IsEmpty() then
            OrderProposalHeader_PT.Status := OrderProposalHeader_PT.Status::New;
        OrderProposalHeader_PT.TestField(OrderProposalHeader_PT.Status, OrderProposalHeader_PT.Status::New);

        if GuiAllowed() then begin
            Window_L.Open(CalculateOrderProposalLbl);
            Window_L.Update(1, AllItemsInSalesOrdersLbl);
            Window_L.Update(2, SalesOrderQuantityLbl + ', ' + InventoryLbl);
        end;

        IsHandled := false;
        OnBeforeBuildBuffer(OrderProposalHeader_PT, TempOrderProposalLine_LTT, IsHandled);
        if not IsHandled then
            BuildBuffer(OrderProposalHeader_PT, TempOrderProposalLine_LTT);

        Window_L.Update(2, OutstandingQtyPurchOrderLbl + ', ' + OutstandingQtyProductionOrderLbl + ', ' + OutstandingQtyAdviceLbl);
        TempOrderProposalLine_LTT.SetCurrentKey("Item No.", Colour, "Size Run", "Size Sequence", "Location Code");

        OnBeforeFindTempOrderProposalLine(OrderProposalHeader_PT, TempOrderProposalLine_LTT);

        if TempOrderProposalLine_LTT.FindSet() then
            repeat
                if GuiAllowed() then begin
                    i += 1;
                    if (i mod 50) = 0 then
                        Window_L.Update(1, TempOrderProposalLine_LTT."Item No." + ' ' +
                                          TempOrderProposalLine_LTT.Colour + ' ' +
                                          TempOrderProposalLine_LTT.Size);
                end;
                TempOrderProposalLine_LTT."Outs. Qty. Purch. Order (Base)" := GetPurchOrderQty(TempOrderProposalLine_LTT, OrderProposalHeader_PT."Purch.-Orders until Rcpt.-Date");
                TempOrderProposalLine_LTT."Outs. Qty. Advice (Base)" := GetAdviceQty(TempOrderProposalLine_LTT, OrderProposalHeader_PT."Purch.-Orders until Rcpt.-Date");
                TempOrderProposalLine_LTT."Outs. Qty. To Provide (Base)" := GetPurchCompQty(TempOrderProposalLine_LTT, OrderProposalHeader_PT."Purch.-Comp. until Provi.-Date");

                IsHandled := false;
                OnBeforeCalcBalance(TempOrderProposalLine_LTT, OrderProposalHeader_PT, IsHandled);
                if not IsHandled then begin
                    TempOrderProposalLine_LTT."Balance (Base)" := TempOrderProposalLine_LTT."Outs. Qty. Sales Order (Base)"
                                                     - TempOrderProposalLine_LTT."Outs. Qty. Purch. Order (Base)"
                                                     - TempOrderProposalLine_LTT."Outs. Qty. Advice (Base)";
                    if TempOrderProposalLine_LTT."Inventory Quantity" > 0 then
                        TempOrderProposalLine_LTT."Balance (Base)" -= TempOrderProposalLine_LTT."Inventory Quantity";
                    if TempOrderProposalLine_LTT."Outs. Qty. To Provide (Base)" > 0 then
                        TempOrderProposalLine_LTT."Balance (Base)" += TempOrderProposalLine_LTT."Outs. Qty. To Provide (Base)";
                    //Addieren!
                    if TempOrderProposalLine_LTT."Balance (Base)" < 0 then
                        TempOrderProposalLine_LTT."Balance (Base)" := 0;
                    TempOrderProposalLine_LTT.TestField("Qty. per Unit of Measure");
                    TempOrderProposalLine_LTT.Balance := Round(TempOrderProposalLine_LTT."Balance (Base)" / TempOrderProposalLine_LTT."Qty. per Unit of Measure", 0.00001);
                end;

                OnAfterCalcBalance(TempOrderProposalLine_LTT);      // e.g. optional surcharge and rounding
                if (TempOrderProposalLine_LTT."Inventory Quantity" <> 0) or
                   (TempOrderProposalLine_LTT."Outs. Qty. Sales Order (Base)" <> 0) or
                   (TempOrderProposalLine_LTT."Outs. Qty. Purch. Order (Base)" <> 0) or
                   (TempOrderProposalLine_LTT."Outs. Qty. To Provide (Base)" <> 0) or
                   (TempOrderProposalLine_LTT."Outs. Qty. Advice (Base)" <> 0)
                then begin
                    if OrderProposalHeader_PT."Build Sum Lines" then
                        SumLineNo_L := WriteSumLine(TempOrderProposalLine_LTT, TempSumItem_LTT, LineNo_L);
                    LineNo_L += 10000;
                    OrderProposalLine_LT.Init();
                    OrderProposalLine_LT.TransferFields(TempOrderProposalLine_LTT);
                    OrderProposalLine_LT."Order Proposal No." := OrderProposalHeader_PT."No.";
                    OrderProposalLine_LT."Line No." := LineNo_L;
                    if OrderProposalHeader_PT."Build Sum Lines" then begin
                        OrderProposalLine_LT.Indention := 1;
                        OrderProposalLine_LT."Sum Line No." := SumLineNo_L;
                    end;
                    if OrderProposalLine_LT.Balance > 0 then begin
                        OrderProposalLine_LT."Replenishment Qty." := OrderProposalLine_LT.Balance;
                        // if OrderProposalLine_LT."Balance (Base)" > 0 then begin
                        //   OrderProposalLine_LT."Replenishment Qty." := OrderProposalLine_LT."Balance (Base)";
                        if OrderProposalLine_LT."Vendor No." <> '' then
                            OrderProposalLine_LT."Create Replenishment" := true;
                    end;

                    OnBeforeInsertOrderProposalLine2(OrderProposalHeader_PT, OrderProposalLine_LT, TempOrderProposalLine_LTT);

#pragma warning disable AL0432
                    OnBeforeInsertOrderProposalLine(OrderProposalHeader_PT, OrderProposalLine_LT, TempOrderProposalLine_LTT);
#pragma warning restore AL0432

                    OrderProposalLine_LT.Insert();

                    OnAfterInsertOrderProposalLine(OrderProposalHeader_PT, OrderProposalLine_LT);
                end;
            until TempOrderProposalLine_LTT.Next() = 0;

        OnAfterCreateOrderProposal(OrderProposalHeader_PT);

        OrderProposalHeader_PT.Status := OrderProposalHeader_PT.Status::Open;
        OrderProposalHeader_PT.Modify(true);

        if GuiAllowed() then
            Window_L.Close();
    end;

    procedure WriteSumLine(OrderProposalLine_PT: Record "BET FN Order Proposal Line"; var SumItem_PTT: Record Item temporary; var LineNo_P: Integer) Return: Decimal
    var
        OrderProposalLine_LT: Record "BET FN Order Proposal Line";
    begin
        SumItem_PTT.Reset();
        SumItem_PTT.SetRange("No.", OrderProposalLine_PT."Item No.");
        if SumItem_PTT.IsEmpty() then begin
            LineNo_P += 10000;

            OrderProposalLine_LT.Init();
            OrderProposalLine_LT."Order Proposal No." := OrderProposalLine_PT."Order Proposal No.";
            OrderProposalLine_LT."Line No." := LineNo_P;
            OrderProposalLine_LT."Vendor No." := OrderProposalLine_PT."Vendor No.";
            OrderProposalLine_LT."Vendor Name" := OrderProposalLine_PT."Vendor Name";
            OrderProposalLine_LT."Item No." := OrderProposalLine_PT."Item No.";
            OrderProposalLine_LT."Item No. 2" := OrderProposalLine_PT."Item No. 2";
            OrderProposalLine_LT."Purch. Unit of Measure" := OrderProposalLine_PT."Purch. Unit of Measure";
            OrderProposalLine_LT."Qty. per Unit of Measure" := OrderProposalLine_PT."Qty. per Unit of Measure";
            OrderProposalLine_LT.Description := OrderProposalLine_PT.Description;
            OrderProposalLine_LT."Description 2" := OrderProposalLine_PT."Description 2";
            OrderProposalLine_LT."Item Category Code" := OrderProposalLine_PT."Item Category Code";
            OrderProposalLine_LT.Sum := true;
            OrderProposalLine_LT."Component Line" := OrderProposalLine_PT."Component Line";
            OrderProposalLine_LT."Inventory Quantity" := OrderProposalLine_PT."Inventory Quantity";
            OrderProposalLine_LT."Outs. Qty. Sales Order (Base)" := OrderProposalLine_PT."Outs. Qty. Sales Order (Base)";
            OrderProposalLine_LT."Outs. Qty. Purch. Order (Base)" := OrderProposalLine_PT."Outs. Qty. Purch. Order (Base)";
            OrderProposalLine_LT."Outs. Qty. Advice (Base)" := OrderProposalLine_PT."Outs. Qty. Advice (Base)";
            OrderProposalLine_LT."Outs. Qty. To Provide (Base)" := OrderProposalLine_PT."Outs. Qty. To Provide (Base)";
            OrderProposalLine_LT."Balance (Base)" := OrderProposalLine_PT."Balance (Base)";
            OrderProposalLine_LT.Balance := OrderProposalLine_PT.Balance;
            if OrderProposalLine_PT.Balance > 0 then
                OrderProposalLine_LT."Replenishment Qty." := OrderProposalLine_PT.Balance;

            OnWriteSumLineBeforeInsertOrderPropLine(OrderProposalLine_PT, OrderProposalLine_LT);
            OrderProposalLine_LT.Insert();

            SumItem_PTT.Init();
            SumItem_PTT."No." := OrderProposalLine_PT."Item No.";
            SumItem_PTT."Maximum Inventory" := LineNo_P;
            SumItem_PTT.Insert();

            Return := LineNo_P;
        end else begin
            SumItem_PTT.FindFirst();
            Return := SumItem_PTT."Maximum Inventory"; // Zeilennr. der Summenzeile
            OrderProposalLine_LT.Get(OrderProposalLine_PT."Order Proposal No.", SumItem_PTT."Maximum Inventory");
            OrderProposalLine_LT."Inventory Quantity" += OrderProposalLine_PT."Inventory Quantity";
            OrderProposalLine_LT."Outs. Qty. Sales Order (Base)" += OrderProposalLine_PT."Outs. Qty. Sales Order (Base)";
            OrderProposalLine_LT."Outs. Qty. Purch. Order (Base)" += OrderProposalLine_PT."Outs. Qty. Purch. Order (Base)";
            OrderProposalLine_LT."Outs. Qty. Advice (Base)" += OrderProposalLine_PT."Outs. Qty. Advice (Base)";
            OrderProposalLine_LT."Outs. Qty. To Provide (Base)" += OrderProposalLine_PT."Outs. Qty. To Provide (Base)";
            OrderProposalLine_LT."Balance (Base)" += OrderProposalLine_PT."Balance (Base)";
            OrderProposalLine_LT.Balance += OrderProposalLine_PT.Balance;
            if OrderProposalLine_PT.Balance > 0 then
                OrderProposalLine_LT."Replenishment Qty." += OrderProposalLine_PT.Balance;
            OrderProposalLine_LT.Modify();
        end;
    end;

    procedure BuildBuffer(OrderProposalHeader_PT: Record "BET FN Order Proposal Header"; var OrderProposalLine_PTT: Record "BET FN Order Proposal Line" temporary)
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        UnitofMeasureManagement_LC: Codeunit "Unit of Measure Management";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        InventoryPerLocation_LQ: Query "BET FN Inventory Per Location";
        BETFNPurchCompOrdPrps: Query "BET FN Purch Comp Ord Prps";
        SalesLineOrdProp_LQ: Query "BET FN Sales Line Ord Prpsl";
        LineNo_L: Integer;
    begin
        if OrderProposalHeader_PT."Type of Calculation" in [OrderProposalHeader_PT."Type of Calculation"::Model, OrderProposalHeader_PT."Type of Calculation"::"Model and Component"] then begin
            if OrderProposalHeader_PT."Sales Orders until Ship.-Date" <> 0D then
                SalesLineOrdProp_LQ.SetFilter(ShipmenDateFilter, '..%1', OrderProposalHeader_PT."Sales Orders until Ship.-Date");
            if OrderProposalHeader_PT."Location Filter" <> '' then
                SalesLineOrdProp_LQ.SetFilter(LocationFilter, OrderProposalHeader_PT."Location Filter");
            if OrderProposalHeader_PT."Order Season Filter" <> '' then
                SalesLineOrdProp_LQ.SetFilter(OrderSaesonFilter, OrderProposalHeader_PT."Order Season Filter");
            if OrderProposalHeader_PT."Item Category Filter" <> '' then
                SalesLineOrdProp_LQ.SetFilter(ItemCategoryFilter, OrderProposalHeader_PT."Item Category Filter");
            if OrderProposalHeader_PT."Item No. Filter" <> '' then
                SalesLineOrdProp_LQ.SetFilter(NoFilter, OrderProposalHeader_PT."Item No. Filter");
            if OrderProposalHeader_PT."Item No. 2 Filter" <> '' then
                SalesLineOrdProp_LQ.SetFilter(No2Filter, OrderProposalHeader_PT."Item No. 2 Filter");
            if OrderProposalHeader_PT."Vendor Filter" <> '' then
                SalesLineOrdProp_LQ.SetFilter(VendorNoFilter, OrderProposalHeader_PT."Vendor Filter");

            OnBuildBufferFilterSalesLine(OrderProposalHeader_PT, SalesLineOrdProp_LQ);

            SalesLineOrdProp_LQ.Open();
            while SalesLineOrdProp_LQ.Read() do begin
                Item_LT.Get(SalesLineOrdProp_LQ.No);
                Item_LT.TestField("Purch. Unit of Measure");
                LineNo_L += 10000;
                OrderProposalLine_PTT.Init();
                OrderProposalLine_PTT."Order Proposal No." := OrderProposalHeader_PT."No.";
                OrderProposalLine_PTT."Line No." := LineNo_L;
                OrderProposalLine_PTT."Location Code" := SalesLineOrdProp_LQ.Location_Code;
                OrderProposalLine_PTT."Item No." := SalesLineOrdProp_LQ.No;
                OrderProposalLine_PTT."Variant Code" := SalesLineOrdProp_LQ.Variant_Code;
                OrderProposalLine_PTT.Description := SalesLineOrdProp_LQ.Description;
                OrderProposalLine_PTT."Description 2" := SalesLineOrdProp_LQ.Description_2;
                OrderProposalLine_PTT."Item No. 2" := SalesLineOrdProp_LQ.No_2;
                OrderProposalLine_PTT."Size Run" := SalesLineOrdProp_LQ.Size_Run;
                OrderProposalLine_PTT."Size Sequence" := SalesLineOrdProp_LQ.Size_Sequence;
                OrderProposalLine_PTT.Size := SalesLineOrdProp_LQ.Size;
                OrderProposalLine_PTT.Colour := SalesLineOrdProp_LQ.Colour;
                OrderProposalLine_PTT."Colour Description" := SalesLineOrdProp_LQ.Colour_Description;
                OrderProposalLine_PTT."Vendor No." := SalesLineOrdProp_LQ.Vendor_No;
                OrderProposalLine_PTT."Vendor Name" := SalesLineOrdProp_LQ.VendorName;
                OrderProposalLine_PTT."Item Category Code" := SalesLineOrdProp_LQ.Item_Category_Code;
                OrderProposalLine_PTT."Purch. Unit of Measure" := Item_LT."Purch. Unit of Measure";
                OrderProposalLine_PTT."Qty. per Unit of Measure" := UnitofMeasureManagement_LC.GetQtyPerUnitOfMeasure(Item_LT, OrderProposalLine_PTT."Purch. Unit of Measure");
                OrderProposalLine_PTT."Outs. Qty. Sales Order (Base)" := SalesLineOrdProp_LQ.SumOutstandingQuantitySales;
                Item_LT.Get(OrderProposalLine_PTT."Item No.");
                OrderProposalLine_PTT."Component Line" := false;
                Clear(InventoryPerLocation_LQ);
                InventoryPerLocation_LQ.SetRange(ItemNo, OrderProposalLine_PTT."Item No.");
                InventoryPerLocation_LQ.SetRange(VariantCode, OrderProposalLine_PTT."Variant Code");
                InventoryPerLocation_LQ.SetRange(LocationCode, OrderProposalLine_PTT."Location Code");
                InventoryPerLocation_LQ.SetRange(Type, Item_LT.Type::Inventory);
                InventoryPerLocation_LQ.Open();
                if InventoryPerLocation_LQ.Read() then
                    OrderProposalLine_PTT."Inventory Quantity" := InventoryPerLocation_LQ.InventoryQty_Sum;

                OnBuildBufferBeforeInsertModel(OrderProposalHeader_PT, OrderProposalLine_PTT);

                OrderProposalLine_PTT.Insert();
            end;
            SalesLineOrdProp_LQ.Close();
        end;
        if OrderProposalHeader_PT."Type of Calculation" in [OrderProposalHeader_PT."Type of Calculation"::Component, OrderProposalHeader_PT."Type of Calculation"::"Model and Component"] then begin
            OrderProposalHeader_PT.TestField("Purch.-Comp. until Provi.-Date");

            ProvidingSetup_LT.Get();
            if ProvidingSetup_LT."Prod. Component Location Code" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", ProvidingSetup_LT.FieldNo("Prod. Component Location Code"));

            Clear(BETFNPurchCompOrdPrps);
            BETFNPurchCompOrdPrps.SetFilter(Component_Location_Code, ProvidingSetup_LT."Prod. Component Location Code");
            if OrderProposalHeader_PT."Item Category Filter" <> '' then
                BETFNPurchCompOrdPrps.SetFilter(ItemCategoryFilter, OrderProposalHeader_PT."Item Category Filter");
            if OrderProposalHeader_PT."Item No. Filter" <> '' then
                BETFNPurchCompOrdPrps.SetFilter(ItemNo, OrderProposalHeader_PT."Item No. Filter");
            if OrderProposalHeader_PT."Item No. 2 Filter" <> '' then
                BETFNPurchCompOrdPrps.SetFilter(ItemNo2, OrderProposalHeader_PT."Item No. 2 Filter");
            if OrderProposalHeader_PT."Vendor Filter" <> '' then
                BETFNPurchCompOrdPrps.SetFilter(Component_Buy_from_Vendor_No_, OrderProposalHeader_PT."Vendor Filter");

            BETFNPurchCompOrdPrps.SetRange(Providing_Date, 0D, OrderProposalHeader_PT."Purch.-Comp. until Provi.-Date");

            OnBuildBufferFilterComponentLine(OrderProposalHeader_PT, BETFNPurchCompOrdPrps);

            BETFNPurchCompOrdPrps.Open();
            while BETFNPurchCompOrdPrps.Read() do
                if BETFNPurchCompOrdPrps.Outstanding_Quantity__Base_ > 0 then begin
                    OrderProposalLine_PTT.Reset();
                    OrderProposalLine_PTT.SetRange("Order Proposal No.", OrderProposalHeader_PT."No.");
                    OrderProposalLine_PTT.SetRange("Item No.", BETFNPurchCompOrdPrps.ItemNo);
                    OrderProposalLine_PTT.SetRange("Variant Code", BETFNPurchCompOrdPrps.VariantCode);
                    OrderProposalLine_PTT.SetRange("Location Code", ProvidingSetup_LT."Prod. Component Location Code");
                    if OrderProposalLine_PTT.IsEmpty() then begin
                        Item_LT.Get(BETFNPurchCompOrdPrps.ItemNo);
                        ItemVariant_LT.Get(BETFNPurchCompOrdPrps.ItemNo, BETFNPurchCompOrdPrps.VariantCode);
                        OrderProposalLine_PTT.Reset();

                        LineNo_L += 10000;
                        OrderProposalLine_PTT.Init();
                        OrderProposalLine_PTT."Order Proposal No." := OrderProposalHeader_PT."No.";
                        OrderProposalLine_PTT."Line No." := LineNo_L;
                        OrderProposalLine_PTT."Location Code" := ProvidingSetup_LT."Prod. Component Location Code";
                        OrderProposalLine_PTT."Item No." := ItemVariant_LT."Item No.";
                        OrderProposalLine_PTT."Variant Code" := ItemVariant_LT.Code;
                        OrderProposalLine_PTT.Description := Item_LT.Description;
                        OrderProposalLine_PTT."Description 2" := Item_LT."Description 2";
                        OrderProposalLine_PTT."Item No. 2" := Item_LT."No. 2";
                        OrderProposalLine_PTT."Size Run" := ItemVariant_LT."BET FN Size Run";
                        OrderProposalLine_PTT."Size Sequence" := ItemVariant_LT."BET FN Sequence Size";
                        OrderProposalLine_PTT.Size := ItemVariant_LT."BET FN Size";
                        OrderProposalLine_PTT.Colour := ItemVariant_LT."BET FN Colour";
                        ItemVariant_LT.CalcFields("BET FN Colour Description");
                        OrderProposalLine_PTT."Colour Description" := ItemVariant_LT."BET FN Colour Description";
                        OrderProposalLine_PTT."Vendor No." := Item_LT."Vendor No.";
                        Item_LT.CalcFields("BET FN Vendor Name");
                        OrderProposalLine_PTT."Vendor Name" := Item_LT."BET FN Vendor Name";
                        OrderProposalLine_PTT."Item Category Code" := Item_LT."Item Category Code";
                        OrderProposalLine_PTT."Purch. Unit of Measure" := Item_LT."Purch. Unit of Measure";
                        OrderProposalLine_PTT."Qty. per Unit of Measure" := UnitofMeasureManagement_LC.GetQtyPerUnitOfMeasure(Item_LT, OrderProposalLine_PTT."Purch. Unit of Measure");
                        OrderProposalLine_PTT."Outs. Qty. Sales Order (Base)" := 0;
                        OrderProposalLine_PTT."Component Line" := true;

                        Clear(InventoryPerLocation_LQ);
                        // statt:
                        // InventoryPerLocation_LQ.SetRange(ItemNo_Filter,OrderProposalLine_PTT."Item No.");
                        // InventoryPerLocation_LQ.SetRange(Variant_Filter,OrderProposalLine_PTT."Variant Code");
                        // InventoryPerLocation_LQ.SetRange(Location_Filter,OrderProposalLine_PTT."Location Code");
                        InventoryPerLocation_LQ.SetRange(ItemNo, OrderProposalLine_PTT."Item No.");
                        InventoryPerLocation_LQ.SetRange(VariantCode, OrderProposalLine_PTT."Variant Code");
                        InventoryPerLocation_LQ.SetRange(LocationCode, OrderProposalLine_PTT."Location Code");
                        InventoryPerLocation_LQ.SetRange(Type, Item_LT.Type::Inventory);
                        InventoryPerLocation_LQ.Open();
                        if InventoryPerLocation_LQ.Read() then
                            OrderProposalLine_PTT."Inventory Quantity" := InventoryPerLocation_LQ.InventoryQty_Sum;

                        OnBuildBufferBeforeInsertComponent(OrderProposalHeader_PT, OrderProposalLine_PTT);

                        OrderProposalLine_PTT.Insert();
                    end;
                end;
        end;
    end;

    procedure GetPurchOrderQty(OrderProposalLine_PT: Record "BET FN Order Proposal Line"; ToDate_P: Date): Decimal
    var
        PurchaseLine_LT: Record "Purchase Line";
        IsHandled: Boolean;
        PurchOrderQty: Decimal;
    begin
        OnBeforeGetPurchOrderQty(OrderProposalLine_PT, ToDate_P, PurchOrderQty, IsHandled);
        if IsHandled then
            exit(PurchOrderQty);

        SetFilter39(PurchaseLine_LT, OrderProposalLine_PT, ToDate_P);
        PurchaseLine_LT.CalcSums("Outstanding Qty. (Base)");
        exit(PurchaseLine_LT."Outstanding Qty. (Base)");
    end;

    procedure GetAdviceQty(OrderProposalLine_PT: Record "BET FN Order Proposal Line"; ToDate_P: Date): Decimal
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        IsHandled: Boolean;
        AdviceQty: Decimal;
    begin
        OnBeforeGetAdviceQty(OrderProposalLine_PT, ToDate_P, AdviceQty, IsHandled);
        if IsHandled then
            exit(AdviceQty);

        SetFilter5079407(AdviceLine_LT, OrderProposalLine_PT, ToDate_P);
        AdviceLine_LT.CalcSums("Outstanding Quantity (Base)");
        exit(AdviceLine_LT."Outstanding Quantity (Base)");
    end;

    procedure GetPurchCompQty(OrderProposalLine_PT: Record "BET FN Order Proposal Line"; ToDate_P: Date): Decimal
    var
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        IsHandled: Boolean;
        PurchCompQty: Decimal;
    begin
        OnBeforeGetPurchCompQty(OrderProposalLine_PT, ToDate_P, PurchCompQty, IsHandled);
        if IsHandled then
            exit(PurchCompQty);
        PurchaseComponentLine_LT.Reset();
        PurchaseComponentLine_LT.SetCurrentKey("Item No.", "Variant Code", "Providing Date");
        PurchaseComponentLine_LT.SetRange("Document Type", PurchaseComponentLine_LT."Document Type"::Order);
        PurchaseComponentLine_LT.SetRange("Item No.", OrderProposalLine_PT."Item No.");
        PurchaseComponentLine_LT.SetRange("Variant Code", OrderProposalLine_PT."Variant Code");
        PurchaseComponentLine_LT.SetRange("Component Location Code", OrderProposalLine_PT."Location Code");
        PurchaseComponentLine_LT.SetRange("Providing Date", 0D, ToDate_P);
        PurchaseComponentLine_LT.SetRange("In Providing Document", false);
        PurchaseComponentLine_LT.CalcSums("Outstanding Quantity (Base)");
        exit(PurchaseComponentLine_LT."Outstanding Quantity (Base)");
    end;

    procedure SetFilter37(var SalesLine_PT: Record "Sales Line"; OrderProposalLine_PT: Record "BET FN Order Proposal Line"; ToDate_P: Date)
    begin
        SalesLine_PT.Reset();
        SalesLine_PT.SetCurrentKey("No.", "Variant Code", "Location Code", "Shipment Date", Type);
        SalesLine_PT.SetRange("Document Type", SalesLine_PT."Document Type"::Order);
        SalesLine_PT.SetRange(Type, SalesLine_PT.Type::Item);
        SalesLine_PT.SetRange("No.", OrderProposalLine_PT."Item No.");
        SalesLine_PT.SetRange("Variant Code", OrderProposalLine_PT."Variant Code");
        SalesLine_PT.SetRange("Location Code", OrderProposalLine_PT."Location Code");
        SalesLine_PT.SetRange("Shipment Date", 0D, ToDate_P);
        OnAfterSetFilter37(SalesLine_PT, OrderProposalLine_PT, ToDate_P);
    end;

    procedure SetFilter39(var PurchaseLine_PT: Record "Purchase Line"; OrderProposalLine_PT: Record "BET FN Order Proposal Line"; ToDate_P: Date)
    begin
        PurchaseLine_PT.Reset();
        PurchaseLine_PT.SetCurrentKey("No.", "Variant Code", "Location Code", "Expected Receipt Date", "Document Type", Type, "BET FN Colour", "BET FN Size", "BET FN Size Run");
        PurchaseLine_PT.SetRange("Document Type", PurchaseLine_PT."Document Type"::Order);
        PurchaseLine_PT.SetRange(Type, PurchaseLine_PT.Type::Item);
        PurchaseLine_PT.SetRange("No.", OrderProposalLine_PT."Item No.");
        PurchaseLine_PT.SetRange("Variant Code", OrderProposalLine_PT."Variant Code");
        PurchaseLine_PT.SetRange("Location Code", OrderProposalLine_PT."Location Code");
        PurchaseLine_PT.SetRange("Expected Receipt Date", 0D, ToDate_P);
        OnAfterSetFilter39(PurchaseLine_PT, OrderProposalLine_PT, ToDate_P);
    end;

    procedure SetFilter5079407(var AdviceLine_PT: Record "BET FN Advice Line"; OrderProposalLine_PT: Record "BET FN Order Proposal Line"; ToDate_P: Date)
    begin
        AdviceLine_PT.Reset();
        AdviceLine_PT.SetCurrentKey("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);
        AdviceLine_PT.SetRange("Item No.", OrderProposalLine_PT."Item No.");
        AdviceLine_PT.SetRange(Colour, OrderProposalLine_PT.Colour);
        AdviceLine_PT.SetRange("Size Run", OrderProposalLine_PT."Size Run");
        AdviceLine_PT.SetRange(Size, OrderProposalLine_PT.Size);
        AdviceLine_PT.SetRange("Location Code", OrderProposalLine_PT."Location Code");
        AdviceLine_PT.SetRange("Expected Receipt Date", 0D, ToDate_P);
        OnAfterSetFilter5079407(AdviceLine_PT, OrderProposalLine_PT, ToDate_P);
    end;

    procedure ShowOrders(OrderProposalHeader_PT: Record "BET FN Order Proposal Header")
    var
        PurchHeader_LT: Record "Purchase Header";
        PurchaseOrderList: Page "Purchase Order List";
    begin
        PurchHeader_LT.SetCurrentKey("BET FN Order Proposal No");
        PurchHeader_LT.SetRange("BET FN Order Proposal No", OrderProposalHeader_PT."No.");
        PurchaseOrderList.SetTableView(PurchHeader_LT);
        PurchaseOrderList.RunModal();
    end;

    procedure ShowSalesOrderLines(OrderProposalLine_PT: Record "BET FN Order Proposal Line")
    var
        OrderProposalHeader_LT: Record "BET FN Order Proposal Header";
        SalesLine_LT: Record "Sales Line";
        SalesOrders_LF: Page "Sales Orders";
    begin
        OrderProposalHeader_LT.Get(OrderProposalLine_PT."Order Proposal No.");
        SetFilter37(SalesLine_LT, OrderProposalLine_PT, OrderProposalHeader_LT."Sales Orders until Ship.-Date");
        SalesLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        if OrderProposalHeader_LT."Order Season Filter" <> '' then
            SalesLine_LT.SetFilter("BET FN Order Season", OrderProposalHeader_LT."Order Season Filter");
        SalesOrders_LF.SetTableView(SalesLine_LT);
        SalesOrders_LF.RunModal();
    end;

    procedure ShowPurchOrderLines(OrderProposalLine_PT: Record "BET FN Order Proposal Line")
    var
        OrderProposalHeader_LT: Record "BET FN Order Proposal Header";
        PurchLine_LT: Record "Purchase Line";
        PurchaseOrders_LF: Page "Purchase Orders";
    begin
        OrderProposalHeader_LT.Get(OrderProposalLine_PT."Order Proposal No.");
        SetFilter39(PurchLine_LT, OrderProposalLine_PT, OrderProposalHeader_LT."Purch.-Orders until Rcpt.-Date");
        PurchLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        Clear(PurchaseOrders_LF);
        PurchaseOrders_LF.SetTableView(PurchLine_LT);
        PurchaseOrders_LF.RunModal();
    end;

    procedure ShowAdviceLines(OrderProposalLine_PT: Record "BET FN Order Proposal Line")
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        OrderProposalHeader_LT: Record "BET FN Order Proposal Header";
        AdviceLine_LF: Page "BET FN Advice Lines";
    begin
        OrderProposalHeader_LT.Get(OrderProposalLine_PT."Order Proposal No.");
        SetFilter5079407(AdviceLine_LT, OrderProposalLine_PT, OrderProposalHeader_LT."Purch.-Orders until Rcpt.-Date");
        AdviceLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        Clear(AdviceLine_LF);
        AdviceLine_LF.SetTableView(AdviceLine_LT);
        AdviceLine_LF.RunModal();
    end;

    procedure DeleteLines(var OrderProposalLine_PT: Record "BET FN Order Proposal Line")
    var
        OrderProposalLine_LT: Record "BET FN Order Proposal Line";
    begin
        if OrderProposalLine_PT.FindSet() then
            repeat
                OrderProposalLine_LT := OrderProposalLine_PT;
                OrderProposalLine_LT.Delete(true);
            until OrderProposalLine_PT.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateReplenishmentDoc(var BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateOrderProposal(var BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeBuildBuffer(var BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; var TempBETFNOrderProposalLine: Record "BET FN Order Proposal Line" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFilter39(var PurchaseLine: Record "Purchase Line"; BETFNOrderProposalLine: Record "BET FN Order Proposal Line"; ToDate: Date)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFilter37(var SalesLine: Record "Sales Line"; BETFNOrderProposalLine: Record "BET FN Order Proposal Line"; ToDate: Date)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFilter5079407(var BETFNAdviceLine: Record "BET FN Advice Line"; BETFNOrderProposalLine: Record "BET FN Order Proposal Line"; ToDate: Date)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPurchCompQty(var BETFNOrderProposalLine: Record "BET FN Order Proposal Line"; ToDate: Date; var PurchCompQty: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPurchOrderQty(var BETFNOrderProposalLine: Record "BET FN Order Proposal Line"; ToDate: Date; var PurchOrderQty: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetAdviceQty(var BETFNOrderProposalLine: Record "BET FN Order Proposal Line"; ToDate: Date; var AdviceQty: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseLine(var PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header"; BETFNOrderProposalLine: Record "BET FN Order Proposal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseHeader(var PurchaseHeader: Record "Purchase Header"; BETFNOrderProposalLine: Record "BET FN Order Proposal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTestFields(var BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcBalance(var BETFNOrderProposalLine: Record "BET FN Order Proposal Line" temporary; var BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcBalance(var BETFNOrderProposalLine: Record "BET FN Order Proposal Line" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertOrderProposalLine(var BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; BETFNOrderProposalLine: Record "BET FN Order Proposal Line")
    begin
    end;

    [Obsolete('#49814. Pending removal - BETFNOrderProposalLine changed to var; Use OnBeforeInsertOrderProposalLine2 instead (will be removed in [31.0])', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertOrderProposalLine(var BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; BETFNOrderProposalLine: Record "BET FN Order Proposal Line"; var TempBETFNOrderProposalLine: Record "BET FN Order Proposal Line" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertOrderProposalLine2(var BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; var BETFNOrderProposalLine: Record "BET FN Order Proposal Line"; var TempBETFNOrderProposalLine: Record "BET FN Order Proposal Line" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateOrderProposal(var BETFNOrderProposalHeader: Record "BET FN Order Proposal Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBuildBufferFilterSalesLine(BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; var BETFNSalesLineOrdPrpsl: Query "BET FN Sales Line Ord Prpsl")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBuildBufferFilterComponentLine(BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; var BETFNPurchCompOrdPrps: Query "BET FN Purch Comp Ord Prps")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBuildBufferBeforeInsertModel(BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; var TempBETFNOrderProposalLine: Record "BET FN Order Proposal Line" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBuildBufferBeforeInsertComponent(BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; var TempBETFNOrderProposalLine: Record "BET FN Order Proposal Line" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindPurchaseHeader(var PurchHeader_PT: Record "Purchase Header"; OrderProposalLine_PT: Record "BET FN Order Proposal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckVendorNo(OrderProposalLine_PT: Record "BET FN Order Proposal Line"; var PurchHeader_PT: Record "Purchase Header"; var SkipCheckVendorNo: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnWriteSumLineBeforeInsertOrderPropLine(var OrderProposalLine: Record "BET FN Order Proposal Line"; var SumOrderProposalLine: Record "BET FN Order Proposal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindTempOrderProposalLine(var BETFNOrderProposalHeader: Record "BET FN Order Proposal Header"; var TempBETFNOrderProposalLine: Record "BET FN Order Proposal Line" temporary)
    begin
    end;
}

