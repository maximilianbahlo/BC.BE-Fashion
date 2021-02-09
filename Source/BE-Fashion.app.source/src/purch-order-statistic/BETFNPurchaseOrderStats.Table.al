/// <summary>
/// [purch-order-statistic]
/// Modules: 
/// </summary>
table 5079410 "BET FN Purchase Order Stats"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV SF 10.12.14 Query aus OL new fkt.
    //                                     OpenFilterPageAsRunModal
    //                                     OpenPurchOrderStatistik
    //                                     CreateLinesWithQuery
    //                                     CalcQtyInWhseReceipt
    // BEDAV USC 21.10.15 + 29.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV LT 21.06.16 nur Belegart Bestellung u. nicht Rechnungen/Reklamationen etc.
    // beterna USC 28.04.2017 in Fkt. CreateLinesWithQuery im in Fkts.-aufruf CalcQtyInWhseReceipt PurchaseOrderStatisticFilter_PT durch PurchaseOrderStatisticTemp_PT ersetzt (#903)

    Caption = 'Purchase Order Statistic';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(10; "Document Type"; Enum "Purchase Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
        }
        field(11; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(12; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            TableRelation = Item;
        }
        field(13; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."));
        }
        field(14; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."));
        }
        field(50; "Buy-from Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            Editable = false;
            TableRelation = Vendor;
        }
        field(51; "Buy-from Vendor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor Name';
        }
        field(52; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(53; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
            Description = 'USC 30.11.11 Text => Code';
            TableRelation = "BET FN Brand";
        }
        field(55; "Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
            Description = 'USC 17.07.14 Text30 => Text50';
        }
        field(56; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'BEDAV USC 21.10.15 Text30 => Text50';
        }
        field(57; "No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
        }
        field(63; "Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';
        }
        field(69; "Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(70; "Shipping Agent Service Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
        field(71; "Shipping Time"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Time';
        }
        field(73; "Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season';
            TableRelation = "BET FN Season";
        }
        field(74; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(80; Status; Enum "Purchase Document Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
        }
        field(100; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
        }
        field(101; "Quantity Canceled"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Canceled';
        }
        field(102; "Quantity Shipped"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Shipped';
        }
        field(103; "Quantity Invoiced"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Invoiced';
        }
        field(104; "Quantity in Whs. Receipt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity in Whs. Shipment';
        }
        field(105; "Quantity Outst. Order"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Outst. Order';
        }
        field(106; "Quantity received"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity received';
        }
        field(107; "Original Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Original Quantity';
        }
        field(120; "Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY)';
        }
        field(121; "Amount (LCY) Canceled"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) Canceled';
        }
        field(122; "Amount (LCY) Shipped"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) Shipped';
        }
        field(123; "Amount (LCY) Invoiced"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) Invoiced';
        }
        field(124; "Amount (LCY) in Whs. Receipt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) in Whs. Receipt';
        }
        field(125; "Amount (LCY) Outst. Order"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) Outst. Order';
        }
        field(126; "Amount (LCY) received"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) received';
        }
        field(1000; "Buy-from Vendor No. Filter"; Code[50])
        {

            Caption = 'Sell-to Customer No. Filter';
            FieldClass = FlowFilter;
        }
        field(1001; "Location Code Filter"; Code[50])
        {

            Caption = 'Location Code Filter';
            FieldClass = FlowFilter;
        }
        field(1002; "Order Type (var.) Filter"; Code[50])
        {

            Caption = 'Order Type (variable) Filter';
            FieldClass = FlowFilter;
        }
        field(1003; "Exp. Whs. Receipt Date Filter"; Date)
        {

            Caption = 'Exp. Whs. Receipt Date Filter';
            FieldClass = FlowFilter;
        }
        field(1005; "Order Season Filter"; Code[10])
        {

            Caption = 'Order Season Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
        }
        field(1006; "Document No. Filter"; Code[100])
        {

            Caption = 'Document No. Filter';
            FieldClass = FlowFilter;
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(1009; "Item No. Filter"; Code[50])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
        }
        field(1010; "Brand Filter"; Code[50])
        {

            Caption = 'Brand Filter';
            FieldClass = FlowFilter;
        }
        field(1012; "Colour Filter"; Code[35])
        {

            Caption = 'Colour Filter';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No. Filter"));
        }
        field(1013; "Size Run Filter"; Code[10])
        {

            Caption = 'Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No. Filter"));
        }
        field(1014; "Status Filter"; Option)
        {

            Caption = 'Status Filter';
            FieldClass = FlowFilter;
            OptionCaption = ' ,Open,Released';
            OptionMembers = " ",Open,Released;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
            SumIndexFields = Quantity, "Quantity Canceled", "Quantity Shipped", "Quantity Invoiced", "Quantity in Whs. Receipt", "Quantity Outst. Order", "Amount (LCY)", "Amount (LCY) Canceled", "Amount (LCY) Shipped", "Amount (LCY) Invoiced", "Amount (LCY) in Whs. Receipt", "Amount (LCY) Outst. Order", "Quantity received";
        }
        key(Key2; "Document No.", "Buy-from Vendor No.")
        {
        }
        key(Key3; Brand)
        {
        }
        key(Key4; "No.", Colour, "Size Run")
        {
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure OpenFilterPageAsRunModal(VendorNoAsFilter_P: Code[20])
    var
        PurchaseOrderStatistic_LT: Record "BET FN Purchase Order Stats";
        PurchaseOrderStatisticFilt_LP: Page "BET FN Purchase Ord Stats Fltr";
    begin
        // Fkt. um in der Page die nachfolgende Statistikpage über OK und nicht über den obigen Button zu starten!!!
        if not PurchaseOrderStatistic_LT.FindFirst() then begin
            PurchaseOrderStatistic_LT.Reset();
            PurchaseOrderStatistic_LT.Init();
            PurchaseOrderStatistic_LT.Insert();
            Commit();
        end;

        Clear(PurchaseOrderStatisticFilt_LP);
        PurchaseOrderStatisticFilt_LP.Editable(true);
        PurchaseOrderStatisticFilt_LP.LookupMode(true);
        PurchaseOrderStatisticFilt_LP.SetRecord(PurchaseOrderStatistic_LT);
        PurchaseOrderStatisticFilt_LP.RunModal();
    end;

    [Scope('OnPrem')]
    procedure OpenPurchOrderStatistik(DocumentNoFilter_P: Text; BuyfromVendorNoFilter_P: Text; TargetBuyfromVendorNoFilter_P: Text; LocationCodeFilter_P: Text; OrderTypeFilter_P: Text; StatusFilter_P: Text; OrderSeasonFilter_P: Text; ExpWhsReceiptDateFilter_P: Text; ItemNoFilter_P: Text; ItemNo2Filter_P: Text; BrandFilter_P: Text; ColourFilter_P: Text; SizeRunFilter_P: Text)
    var
        PurchaseOrderStatistic_LT: Record "BET FN Purchase Order Stats";
        TempPurchaseOrderStatistic_LTT: Record "BET FN Purchase Order Stats" temporary;
        PurchaseOrderStatistic_LP: Page "BET FN Purchase Order Stats";
    begin
        PurchaseOrderStatistic_LT.Reset();
        PurchaseOrderStatistic_LT.SetFilter("Document No. Filter", DocumentNoFilter_P);
        PurchaseOrderStatistic_LT.SetFilter("Buy-from Vendor No. Filter", BuyfromVendorNoFilter_P);
        PurchaseOrderStatistic_LT.SetFilter("Location Code Filter", LocationCodeFilter_P);
        PurchaseOrderStatistic_LT.SetFilter("Order Type (var.) Filter", OrderTypeFilter_P);
        PurchaseOrderStatistic_LT.SetFilter("Status Filter", StatusFilter_P);
        PurchaseOrderStatistic_LT.SetFilter("Order Season Filter", OrderSeasonFilter_P);
        PurchaseOrderStatistic_LT.SetFilter("Exp. Whs. Receipt Date Filter", ExpWhsReceiptDateFilter_P);
        PurchaseOrderStatistic_LT.SetFilter("Item No. Filter", ItemNoFilter_P);
        //PurchaseOrderStatistic_LT.SetFilter("Item No. 2 Filter",ItemNo2Filter_P);
        PurchaseOrderStatistic_LT.SetFilter("Brand Filter", BrandFilter_P);
        PurchaseOrderStatistic_LT.SetFilter("Colour Filter", ColourFilter_P);
        PurchaseOrderStatistic_LT.SetFilter("Size Run Filter", SizeRunFilter_P);

        // Temp. Rec erzeugen....
        TempPurchaseOrderStatistic_LTT.DeleteAll();
        TempPurchaseOrderStatistic_LTT.CreateLinesWithQuery(PurchaseOrderStatistic_LT, TempPurchaseOrderStatistic_LTT);

        // Temp. Rec anzeigen....
        Clear(PurchaseOrderStatistic_LP);
        PurchaseOrderStatistic_LP.CopyTempRec_FN(TempPurchaseOrderStatistic_LTT);
        PurchaseOrderStatistic_LP.RunModal();
    end;

    [Scope('OnPrem')]
    procedure CreateLinesWithQuery(var PurchaseOrderStatisticFilter_PT: Record "BET FN Purchase Order Stats"; var PurchaseOrderStatisticTemp_PT: Record "BET FN Purchase Order Stats")
    var
        PurchaseOrderStatistic_LQ: Query "BET FN Purchase Order Stats";
        Nextcounter_L: Integer;
        DecimalBuffer_L: Decimal;
    begin
        Nextcounter_L := 10;
        PurchaseOrderStatisticTemp_PT.DeleteAll();


        Clear(PurchaseOrderStatistic_LQ);

        //BEDAV LT 21.06.16...
        //PurchaseOrderStatistic_LQ.SetFilter(Document_Type_Filter,PurchHeader_LT.GetFilter("Document Type"));
        PurchaseOrderStatistic_LQ.SetRange(Document_Type_Filter, PurchaseOrderStatisticFilter_PT."Document Type"::Order);
        //...BEDAV LT 21.06.16

        PurchaseOrderStatistic_LQ.SetFilter(No_Filter, PurchaseOrderStatisticFilter_PT.GetFilter("Document No. Filter"));
        PurchaseOrderStatistic_LQ.SetFilter(Buy_from_Vendor_No_Filter, PurchaseOrderStatisticFilter_PT.GetFilter("Buy-from Vendor No. Filter"));
        PurchaseOrderStatistic_LQ.SetFilter(Order_Type_variable_Filter, PurchaseOrderStatisticFilter_PT.GetFilter("Order Type (var.) Filter"));
        PurchaseOrderStatistic_LQ.SetFilter(Order_Season_Filter, PurchaseOrderStatisticFilter_PT.GetFilter("Order Season Filter"));
        PurchaseOrderStatistic_LQ.SetFilter(Status_Filter, PurchaseOrderStatisticFilter_PT.GetFilter("Status Filter"));
        PurchaseOrderStatistic_LQ.SetFilter(ItemNo_Filter, PurchaseOrderStatisticFilter_PT.GetFilter("Item No. Filter"));
        //PurchaseOrderStatistic_LQ.SetFilter(ItemNo_2_Filter,PurchaseOrderStatisticFilter_PT.GetFilter("Item No. 2 Filter"));
        PurchaseOrderStatistic_LQ.SetFilter(Colour_Filter, PurchaseOrderStatisticFilter_PT.GetFilter("Colour Filter"));
        PurchaseOrderStatistic_LQ.SetFilter(Size_Run_Filter, PurchaseOrderStatisticFilter_PT.GetFilter("Size Run Filter"));
        //!!PurchaseOrderStatistic_LQ.setfilter(Season_Filter,
        PurchaseOrderStatistic_LQ.SetFilter(Brand_Filter, PurchaseOrderStatisticFilter_PT.GetFilter("Brand Filter"));
        PurchaseOrderStatistic_LQ.SetFilter(Expected_Receipt_Date_Filter, PurchaseOrderStatisticFilter_PT.GetFilter("Exp. Whs. Receipt Date Filter"));
        PurchaseOrderStatistic_LQ.SetFilter(Location_Code_Filter, PurchaseOrderStatisticFilter_PT.GetFilter("Location Code Filter"));
        PurchaseOrderStatistic_LQ.Open();
        while PurchaseOrderStatistic_LQ.Read() do begin

            PurchaseOrderStatisticTemp_PT.Init();
            PurchaseOrderStatisticTemp_PT."Entry No." := Nextcounter_L;
            Nextcounter_L += 10;

            PurchaseOrderStatisticTemp_PT."Document Type" := PurchaseOrderStatistic_LQ.Document_Type;
            PurchaseOrderStatisticTemp_PT."Document No." := PurchaseOrderStatistic_LQ.No;
            PurchaseOrderStatisticTemp_PT."Buy-from Vendor No." := PurchaseOrderStatistic_LQ.Buy_from_Vendor_No;
            PurchaseOrderStatisticTemp_PT."Buy-from Vendor Name" := PurchaseOrderStatistic_LQ.Buy_from_Vendor_Name;
            //!! := PurchaseOrderStatistic_LQ.Buy_from_Vendor_Name_2;
            //!! := purchaseOrderStatistic_LQ.Buy_from_Address;
            //!! := PurchaseOrderStatistic_LQ.Buy_from_City;
            //!! := PurchaseOrderStatistic_LQ.buy_from_Post_Code;
            //!! := PurchaseOrderStatistic_LQ.Buy_from_Country_Region_Code;
            PurchaseOrderStatisticTemp_PT."Shipping Agent Code" := PurchaseOrderStatistic_LQ.Shipping_Agent_Code;
            PurchaseOrderStatisticTemp_PT."Shipping Agent Service Code" := PurchaseOrderStatistic_LQ.Shipping_Agent_Service_Code;
            PurchaseOrderStatisticTemp_PT."Order Season" := PurchaseOrderStatistic_LQ.Order_Season;
            //!! := PurchaseOrderStatistic_LQ.Order_Type_variable;
            PurchaseOrderStatisticTemp_PT."Order Date" := PurchaseOrderStatistic_LQ.Order_Date;
            PurchaseOrderStatisticTemp_PT.Status := PurchaseOrderStatistic_LQ.Status;

            PurchaseOrderStatisticTemp_PT."No." := PurchaseOrderStatistic_LQ.ItemNo;
            PurchaseOrderStatisticTemp_PT."No. 2" := PurchaseOrderStatistic_LQ.ItemNo_2;
            PurchaseOrderStatisticTemp_PT."Item Description" := PurchaseOrderStatistic_LQ.Description;
            //!! := PurchaseOrderStatistic_LQ.Description_2;
            PurchaseOrderStatisticTemp_PT."Size Run" := PurchaseOrderStatistic_LQ.Size_Run;
            PurchaseOrderStatisticTemp_PT.Colour := PurchaseOrderStatistic_LQ.Colour;
            PurchaseOrderStatisticTemp_PT."Colour Description" := PurchaseOrderStatistic_LQ.Colour_Description;
            PurchaseOrderStatisticTemp_PT.Brand := PurchaseOrderStatistic_LQ.Brand;
            PurchaseOrderStatisticTemp_PT."Order Date" := PurchaseOrderStatistic_LQ.Order_Date;
            PurchaseOrderStatisticTemp_PT."Expected Receipt Date" := PurchaseOrderStatistic_LQ.Expected_Receipt_Date;
            PurchaseOrderStatisticTemp_PT."Location Code" := PurchaseOrderStatistic_LQ.Location_Code;
            //!! := PurchaseOrderStatistic_LQ.Season;

            // Werte berechnen...............................................................................................
            DecimalBuffer_L := 0;
            if PurchaseOrderStatistic_LQ.Sum_Quantity <> 0 then
                DecimalBuffer_L := Round(PurchaseOrderStatistic_LQ.Sum_Amount_LCY / PurchaseOrderStatistic_LQ.Sum_Quantity, 0.01);

            // Mengenwerte.....
            PurchaseOrderStatisticTemp_PT.Quantity := PurchaseOrderStatistic_LQ.Sum_Quantity;
            PurchaseOrderStatisticTemp_PT."Original Quantity" := PurchaseOrderStatistic_LQ.Sum_Quantity - PurchaseOrderStatistic_LQ.Sum_Qty_overshipped;
            PurchaseOrderStatisticTemp_PT."Quantity Outst. Order" := PurchaseOrderStatistic_LQ.Sum_Outstanding_Quantity;
            PurchaseOrderStatisticTemp_PT."Quantity Canceled" := PurchaseOrderStatistic_LQ.Sum_Canceled_Quantity;
            PurchaseOrderStatisticTemp_PT."Quantity Shipped" := PurchaseOrderStatistic_LQ.Sum_Quantity_Received;
            PurchaseOrderStatisticTemp_PT."Quantity received" := PurchaseOrderStatistic_LQ.Sum_Quantity_Received;
            PurchaseOrderStatisticTemp_PT."Quantity Invoiced" := PurchaseOrderStatistic_LQ.Sum_Quantity_Invoiced;

            // beterna USC 28.04.2017 PurchaseOrderStatisticFilter_PT durch PurchaseOrderStatisticTemp_PT ersetzt in Fkts.-aufruf CalcQtyInWhseReceipt (#903)
            PurchaseOrderStatisticTemp_PT."Quantity in Whs. Receipt" := CalcQtyInWhseReceipt(Database::"Purchase Line",
                                                                                             PurchaseOrderStatisticTemp_PT."Document Type".AsInteger(),
                                                                                             PurchaseOrderStatisticTemp_PT."Document No.",
                                                                                             PurchaseOrderStatisticTemp_PT."No.",
                                                                                             PurchaseOrderStatisticTemp_PT.Colour,
                                                                                             PurchaseOrderStatisticTemp_PT."Size Run",
                                                                                             PurchaseOrderStatisticTemp_PT."Location Code");

            // Betragswerte.....
            PurchaseOrderStatisticTemp_PT."Amount (LCY)" := PurchaseOrderStatistic_LQ.Sum_Amount_LCY;
            PurchaseOrderStatisticTemp_PT."Amount (LCY) Outst. Order" := PurchaseOrderStatistic_LQ.Sum_Outstanding_Quantity * DecimalBuffer_L;

            PurchaseOrderStatisticTemp_PT."Amount (LCY) Canceled" := PurchaseOrderStatistic_LQ.Sum_Canceled_Quantity * DecimalBuffer_L;
            PurchaseOrderStatisticTemp_PT."Amount (LCY) Shipped" := PurchaseOrderStatistic_LQ.Sum_Quantity_Received * DecimalBuffer_L;
            PurchaseOrderStatisticTemp_PT."Amount (LCY) received" := PurchaseOrderStatistic_LQ.Sum_Quantity_Received * DecimalBuffer_L;
            PurchaseOrderStatisticTemp_PT."Amount (LCY) Invoiced" := PurchaseOrderStatistic_LQ.Sum_Quantity_Invoiced * DecimalBuffer_L;
            PurchaseOrderStatisticTemp_PT."Amount (LCY) in Whs. Receipt" := PurchaseOrderStatisticTemp_PT."Quantity in Whs. Receipt" * DecimalBuffer_L;

            PurchaseOrderStatisticTemp_PT.Insert();
        end;

        PurchaseOrderStatisticTemp_PT.SetCurrentKey("Expected Receipt Date", "Buy-from Vendor No.", "No. 2");
    end;

    [Scope('OnPrem')]
    procedure CalcQtyInWhseReceipt(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]): Decimal
    var
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
    begin
        // BEDAV USC 29.10.15 Colour_P Code 10=>Code35
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetCurrentKey("Source No.", "Item No.", "BET FN Colour", "BET FN Size Run", "Location Code", "Source Type", "Source Subtype");
        WarehouseReceiptLine_LT.SetRange("Source Type", SourceType_P);
        WarehouseReceiptLine_LT.SetRange("Source Subtype", SourceSubtype_P);
        WarehouseReceiptLine_LT.SetRange("Source No.", SourceNo_P);
        WarehouseReceiptLine_LT.SetRange("Item No.", ItemNo_P);
        WarehouseReceiptLine_LT.SetRange("BET FN Colour", Colour_P);
        WarehouseReceiptLine_LT.SetRange("BET FN Size Run", SizeRun_P);
        WarehouseReceiptLine_LT.SetRange("Location Code", LocationCode_P);
        WarehouseReceiptLine_LT.CalcSums(Quantity);
        //!!WarehouseReceiptLine_LT.calcsums("Qty. Outstanding");
        exit(WarehouseReceiptLine_LT.Quantity);
    end;
}

