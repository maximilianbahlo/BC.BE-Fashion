/// <summary>
/// [sales-order-statistic]
/// Modules: 
/// </summary>
table 5079411 "BET FN Sales Order Statistic"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV SF 10.12.14 Query von OL
    // BEDAV USC 21.10.15 + 29.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Sales Order Statistic';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(10; "Document Type"; Enum "Sales Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
        }
        field(11; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FIELD("Document Type"));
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
        field(15; "Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date';
        }
        field(16; "Latest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Shipment Date';
        }
        field(17; "Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "Reason Code";
        }
        field(50; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            Editable = false;
            TableRelation = Customer;
        }
        field(51; "Sell-to Customer Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer Name';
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
            Caption = 'Code';
            Description = 'USC 30.11.11 Text => Code';
            TableRelation = "BET FN Brand";
        }
        field(55; "Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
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
        field(58; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (Variable)';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(59; "Order Type Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type Description';
        }
        field(60; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
        }
        field(61; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(62; Status; enum "Sales Document Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
        }
        field(65; "Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season';
            TableRelation = "BET FN Season";
        }
        field(66; "Ship-to Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(68; "Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("Sell-to Customer No."));
        }
        field(69; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup';
            TableRelation = "BET FN Main Waregroup";
        }
        field(70; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division';
            TableRelation = "BET FN Division";
        }
        field(72; "Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            Editable = false;
            TableRelation = Customer;
        }
        field(73; "Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(74; "Shipping Agent Service Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
        field(75; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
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
        field(104; "Quantity in Whs. Shipment"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity in Whs. Shipment';
        }
        field(105; "Quantity Outst. Order"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Outst. Order';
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
            Caption = 'Quantity Shipped Amount (LCY)';
        }
        field(123; "Amount (LCY) Invoiced"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) Invoiced';
        }
        field(124; "Amount (LCY)  in Whs. Shipm."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY)  in Whs. Shipm.';
        }
        field(125; "Amount (LCY) Outst. Order"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) Outst. Order';
        }
        field(1000; "Sell-to Customer No. Filter"; Code[50])
        {

            Caption = 'Sell-to Customer No. Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1001; "Location Code Filter"; Code[50])
        {

            Caption = 'Location Code Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1002; "Order Type (var.) Filter"; Code[50])
        {

            Caption = 'Order Type (variable) Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1003; "Whs. Shipment Date Filter"; Date)
        {

            Caption = 'Whs. Shipment Date Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1004; "Agent Filter"; Code[50])
        {

            Caption = 'Agent Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1005; "Order Season Filter"; Code[10])
        {

            Caption = 'Order Season Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1006; "Document No. Filter"; Code[100])
        {

            Caption = 'Document No. Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1009; "Item No. Filter"; Code[50])
        {

            Caption = 'Item No. Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1010; "Brand Filter"; Code[50])
        {

            Caption = 'Brand Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1011; "LatestWhs. Shipment DateFilter"; Date)
        {

            Caption = 'LatestWhs. Shipment DateFilter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1012; "Cancel Reason Filter"; Code[20])
        {

            Caption = 'Cancel Reason Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1014; "Status Filter"; Option)
        {

            Caption = 'Status Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            OptionCaption = ' ,Open,Released';
            OptionMembers = " ",Open,Released;
        }
        field(1015; "Colour Filter"; Code[35])
        {

            Caption = 'Colour Filter';
            Description = 'FlowFilter, BEDAV USC 21.10.15 Code10 => Code35';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No. Filter"));
        }
        field(1016; "Size Run Filter"; Code[10])
        {

            Caption = 'Size Run Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No. Filter"));
        }
        field(1017; "Item No. 2 Filter"; Code[50])
        {

            Caption = 'Item No. 2 Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
            SumIndexFields = Quantity, "Quantity Canceled", "Quantity Shipped", "Quantity Invoiced", "Quantity in Whs. Shipment", "Quantity Outst. Order", "Amount (LCY)", "Amount (LCY) Canceled", "Amount (LCY) Shipped", "Amount (LCY) Invoiced", "Amount (LCY)  in Whs. Shipm.", "Amount (LCY) Outst. Order";
        }
        key(Key2; "Document No.", "Sell-to Customer No.")
        {
        }
        key(Key3; "Sell-to Customer No.")
        {
        }
        key(Key4; Brand)
        {
        }
        key(Key5; "No.", Colour, "Size Run")
        {
        }
        key(Key6; "Order Season")
        {
        }
        key(Key7; "Sell-to Customer No.", "Order Season", "Shipment Date")
        {
        }
        key(Key8; "Shipment Date", "Order Type (variable)")
        {
        }
        key(Key9; "Agent No.", Brand, "Order Season", "Sell-to Customer No.", "Order Type (variable)")
        {
            SumIndexFields = "Amount (LCY) Outst. Order";
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure OpenFilterPageAsRunModal(CustomerNoAsFilter_P: Code[20])
    var
        SalesOrderStatistic_LT: Record "BET FN Sales Order Statistic";
        SalesOrderStatisticFilter_LP: Page "BET FN Sales Order Stats Fltr";
    begin
        // Fkt. um in der Page die nachfolgende Statistikpage über OK und nicht über den obigen Button zu starten!!!
        if not SalesOrderStatistic_LT.FindFirst() then begin
            SalesOrderStatistic_LT.Reset();
            SalesOrderStatistic_LT.Init();
            SalesOrderStatistic_LT.Insert();
            Commit();
        end;

        Clear(SalesOrderStatisticFilter_LP);
        SalesOrderStatisticFilter_LP.Editable(true);
        SalesOrderStatisticFilter_LP.LookupMode(true);
        SalesOrderStatisticFilter_LP.SetRecord(SalesOrderStatistic_LT);
        SalesOrderStatisticFilter_LP.RunModal();
    end;

    [Scope('OnPrem')]
    procedure OpenSalesOrderStatistik(DocumentNoFilter_P: Text; SelltoCustomerNoFilter_P: Text; LocationCodeFilter_P: Text; OrderTypeFilter_P: Text; StatusFilter_P: Text; OrderSeasonFilter_P: Text; ShipmentDateFilter_P: Text; ItemNoFilter_P: Text; ItemNo2Filter_P: Text; BrandFilter_P: Text; ColourFilter_P: Text; SizeRunFilter_P: Text; AgentFilter_P: Text; LatestWhsShipmentDateFilter_P: Text; CancelReasonFilter_P: Text)
    var
        SalesOrderStatistic_LT: Record "BET FN Sales Order Statistic";
        TempSalesOrderStatistic_LTT: Record "BET FN Sales Order Statistic" temporary;
        SalesOrderStatistic_LP: Page "BET FN Sales Order Statistic";
    begin
        SalesOrderStatistic_LT.Reset();
        SalesOrderStatistic_LT.SetFilter("Document No. Filter", DocumentNoFilter_P);
        SalesOrderStatistic_LT.SetFilter("Sell-to Customer No. Filter", SelltoCustomerNoFilter_P);
        SalesOrderStatistic_LT.SetFilter("Location Code Filter", LocationCodeFilter_P);
        SalesOrderStatistic_LT.SetFilter("Order Type (var.) Filter", OrderTypeFilter_P);
        SalesOrderStatistic_LT.SetFilter("Status Filter", StatusFilter_P);
        SalesOrderStatistic_LT.SetFilter("Order Season Filter", OrderSeasonFilter_P);
        SalesOrderStatistic_LT.SetFilter("Whs. Shipment Date Filter", ShipmentDateFilter_P);
        SalesOrderStatistic_LT.SetFilter("Item No. Filter", ItemNoFilter_P);
        SalesOrderStatistic_LT.SetFilter("Item No. 2 Filter", ItemNo2Filter_P);
        SalesOrderStatistic_LT.SetFilter("Brand Filter", BrandFilter_P);
        SalesOrderStatistic_LT.SetFilter("Colour Filter", ColourFilter_P);
        SalesOrderStatistic_LT.SetFilter("Size Run Filter", SizeRunFilter_P);
        SalesOrderStatistic_LT.SetFilter("Agent Filter", AgentFilter_P);
        SalesOrderStatistic_LT.SetFilter("LatestWhs. Shipment DateFilter", LatestWhsShipmentDateFilter_P);
        SalesOrderStatistic_LT.SetFilter("Cancel Reason Filter", CancelReasonFilter_P);

        // Temp. Rec erzeugen....
        TempSalesOrderStatistic_LTT.DeleteAll();
        TempSalesOrderStatistic_LTT.CreateLinesWithQuery(SalesOrderStatistic_LT, TempSalesOrderStatistic_LTT);

        // Temp. Rec anzeigen....
        Clear(SalesOrderStatistic_LP);
        SalesOrderStatistic_LP.CopyTempRec(TempSalesOrderStatistic_LTT);
        SalesOrderStatistic_LP.RunModal();
    end;

    [Scope('OnPrem')]
    procedure CreateLinesWithQuery(var SalesOrderStatisticFilter_PT: Record "BET FN Sales Order Statistic"; var SalesOrderStatisticTemp_PT: Record "BET FN Sales Order Statistic")
    var
        SalesHeader_LT: Record "Sales Header";
        SalesOrderStatistic_LQ: Query "BET FN Sales Order Statistic";
        Nextcounter_L: Integer;
        DecimalBuffer_L: Decimal;
    begin
        Nextcounter_L := 10;
        SalesOrderStatisticTemp_PT.DeleteAll();
        SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);

        Clear(SalesOrderStatistic_LQ);
        SalesOrderStatistic_LQ.SetFilter(Document_Type_Filter, SalesHeader_LT.GetFilter("Document Type"));
        SalesOrderStatistic_LQ.SetFilter(No_Filter, SalesOrderStatisticFilter_PT.GetFilter("Document No. Filter"));
        SalesOrderStatistic_LQ.SetFilter(Sell_to_Customer_No_Filter, SalesOrderStatisticFilter_PT.GetFilter("Sell-to Customer No. Filter"));
        SalesOrderStatistic_LQ.SetFilter(Order_Type_variable_Filter, SalesOrderStatisticFilter_PT.GetFilter("Order Type (var.) Filter"));
        SalesOrderStatistic_LQ.SetFilter(Order_Season_Filter, SalesOrderStatisticFilter_PT.GetFilter("Order Season Filter"));
        SalesOrderStatistic_LQ.SetFilter(Status_Filter, SalesOrderStatisticFilter_PT.GetFilter("Status Filter"));
        SalesOrderStatistic_LQ.SetFilter(ItemNo_Filter, SalesOrderStatisticFilter_PT.GetFilter("Item No. Filter"));
        SalesOrderStatistic_LQ.SetFilter(ItemNo_2_Filter, SalesOrderStatisticFilter_PT.GetFilter("Item No. 2 Filter"));
        SalesOrderStatistic_LQ.SetFilter(Colour_Filter, SalesOrderStatisticFilter_PT.GetFilter("Colour Filter"));
        SalesOrderStatistic_LQ.SetFilter(Size_Run_Filter, SalesOrderStatisticFilter_PT.GetFilter("Size Run Filter"));
        //!!SalesOrderStatisticFilter_PT.setfilter(Season_Filter,
        SalesOrderStatistic_LQ.SetFilter(Brand_Filter, SalesOrderStatisticFilter_PT.GetFilter("Brand Filter"));
        SalesOrderStatistic_LQ.SetFilter(Shipment_Date_Filter, SalesOrderStatisticFilter_PT.GetFilter("Whs. Shipment Date Filter"));
        SalesOrderStatistic_LQ.SetFilter(Location_Code_Filter, SalesOrderStatisticFilter_PT.GetFilter("Location Code Filter"));
        SalesOrderStatistic_LQ.SetFilter(Agent_No_Filter, SalesOrderStatisticFilter_PT.GetFilter("Agent Filter"));
        SalesOrderStatistic_LQ.SetFilter(Latest_Shipment_Date_Filter, SalesOrderStatisticFilter_PT.GetFilter("LatestWhs. Shipment DateFilter"));
        SalesOrderStatistic_LQ.SetFilter(Cancel_Reason_Code_Filter, SalesOrderStatisticFilter_PT.GetFilter("Cancel Reason Filter"));
        SalesOrderStatistic_LQ.Open();
        while SalesOrderStatistic_LQ.Read() do begin

            SalesOrderStatisticTemp_PT.Init();
            SalesOrderStatisticTemp_PT."Entry No." := Nextcounter_L;
            Nextcounter_L += 10;

            SalesOrderStatisticTemp_PT."Document Type" := SalesOrderStatistic_LQ.Document_Type;
            SalesOrderStatisticTemp_PT."Document No." := SalesOrderStatistic_LQ.No;
            SalesOrderStatisticTemp_PT."Sell-to Customer No." := SalesOrderStatistic_LQ.Sell_to_Customer_No;
            SalesOrderStatisticTemp_PT."Sell-to Customer Name" := SalesOrderStatistic_LQ.Sell_to_Customer_Name;
            SalesOrderStatisticTemp_PT."Shipping Agent Code" := SalesOrderStatistic_LQ.Shipping_Agent_Code;
            SalesOrderStatisticTemp_PT."Shipping Agent Service Code" := SalesOrderStatistic_LQ.Shipping_Agent_Service_Code;
            SalesOrderStatisticTemp_PT."Order Season" := SalesOrderStatistic_LQ.Order_Season;
            //!! := SalesOrderStatistic_LQ.Order_Type_variable;
            SalesOrderStatisticTemp_PT."Order Date" := SalesOrderStatistic_LQ.Order_Date;
            SalesOrderStatisticTemp_PT.Status := SalesOrderStatistic_LQ.Status;

            SalesOrderStatisticTemp_PT."No." := SalesOrderStatistic_LQ.ItemNo;
            SalesOrderStatisticTemp_PT."No. 2" := SalesOrderStatistic_LQ.ItemNo_2;
            SalesOrderStatisticTemp_PT."Item Description" := SalesOrderStatistic_LQ.Description;
            //!! := SalesOrderStatistic_LQ.Description_2;
            SalesOrderStatisticTemp_PT."Size Run" := SalesOrderStatistic_LQ.Size_Run;
            SalesOrderStatisticTemp_PT.Colour := SalesOrderStatistic_LQ.Colour;
            SalesOrderStatisticTemp_PT."Colour Description" := SalesOrderStatistic_LQ.Colour_Description;
            SalesOrderStatisticTemp_PT.Brand := SalesOrderStatistic_LQ.Brand;
            SalesOrderStatisticTemp_PT."Order Date" := SalesOrderStatistic_LQ.Order_Date;
            SalesOrderStatisticTemp_PT."Shipment Date" := SalesOrderStatistic_LQ.Shipment_Date;
            SalesOrderStatisticTemp_PT."Location Code" := SalesOrderStatistic_LQ.Location_Code;
            //!! := SalesOrderStatistic_LQ.Season;

            // Werte berechnen...............................................................................................
            DecimalBuffer_L := 0;
            if SalesOrderStatistic_LQ.Sum_Quantity <> 0 then
                DecimalBuffer_L := Round(SalesOrderStatistic_LQ.Sum_Amount_LCY / SalesOrderStatistic_LQ.Sum_Quantity, 0.01);

            // Mengenwerte.....
            SalesOrderStatisticTemp_PT.Quantity := SalesOrderStatistic_LQ.Sum_Quantity;
            SalesOrderStatisticTemp_PT."Quantity Outst. Order" := SalesOrderStatistic_LQ.Sum_Outstanding_Quantity;
            SalesOrderStatisticTemp_PT."Quantity Canceled" := SalesOrderStatistic_LQ.Sum_Canceled_Quantity;
            SalesOrderStatisticTemp_PT."Quantity Shipped" := SalesOrderStatistic_LQ.Sum_Quantity_Shipped;
            SalesOrderStatisticTemp_PT."Quantity Invoiced" := SalesOrderStatistic_LQ.Sum_Quantity_Invoiced;
            SalesOrderStatisticTemp_PT."Quantity in Whs. Shipment" := CalcQtyInWhseShipment(Database::"Sales Line",
                                                                                            SalesOrderStatisticTemp_PT."Document Type".AsInteger(),
                                                                                            SalesOrderStatisticTemp_PT."Document No.",
                                                                                            SalesOrderStatisticTemp_PT."No.",
                                                                                            SalesOrderStatisticTemp_PT.Colour,
                                                                                            SalesOrderStatisticTemp_PT."Size Run",
                                                                                            SalesOrderStatisticTemp_PT."Location Code");

            // Betragswerte.....
            SalesOrderStatisticTemp_PT."Amount (LCY)" := SalesOrderStatistic_LQ.Sum_Amount_LCY;
            SalesOrderStatisticTemp_PT."Amount (LCY) Outst. Order" := SalesOrderStatistic_LQ.Sum_Outstanding_Quantity * DecimalBuffer_L;

            SalesOrderStatisticTemp_PT."Amount (LCY) Canceled" := SalesOrderStatistic_LQ.Sum_Canceled_Quantity * DecimalBuffer_L;
            SalesOrderStatisticTemp_PT."Amount (LCY) Shipped" := SalesOrderStatistic_LQ.Sum_Quantity_Shipped * DecimalBuffer_L;
            SalesOrderStatisticTemp_PT."Amount (LCY) Invoiced" := SalesOrderStatistic_LQ.Sum_Quantity_Invoiced * DecimalBuffer_L;

            SalesOrderStatisticTemp_PT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure CalcQtyInWhseShipment(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]): Decimal
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        // BEDAV USC 29.10.15 Colour_P Code 10=>Code35
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetCurrentKey("Source No.", "Item No.", "BET FN Colour", "BET FN Size Run", "Location Code", "Source Type", "Source Subtype");
        WarehouseShipmentLine_LT.SetRange("Source Type", SourceType_P);
        WarehouseShipmentLine_LT.SetRange("Source Subtype", SourceSubtype_P);
        WarehouseShipmentLine_LT.SetRange("Source No.", SourceNo_P);
        WarehouseShipmentLine_LT.SetRange("Item No.", ItemNo_P);
        WarehouseShipmentLine_LT.SetRange("BET FN Colour", Colour_P);
        WarehouseShipmentLine_LT.SetRange("BET FN Size Run", SizeRun_P);
        WarehouseShipmentLine_LT.SetRange("Location Code", LocationCode_P);
        WarehouseShipmentLine_LT.CalcSums(Quantity);
        //!!WarehouseShipmentLine_LT.calcsums("Qty. Outstanding");
        exit(WarehouseShipmentLine_LT.Quantity);
    end;
}

