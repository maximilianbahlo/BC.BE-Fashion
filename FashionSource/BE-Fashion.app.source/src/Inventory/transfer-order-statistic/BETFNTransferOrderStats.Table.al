/// <summary>
/// [transfer-order-statistic]
/// Modules: 
/// </summary>
table 5407540 "BET FN Transfer Order Stats"
{

    ObsoleteState = Pending;
    ObsoleteReason = '#36361 Pending - Module not used/ not working properly (Will be removed-On-Version 29)';
    ObsoleteTag = '26.0';
    Caption = 'Transfer Order Statistic';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(10; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
        }
        field(20; "Transfer-from Code"; Code[10])
        {
            Caption = 'Transfer-from Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Transfer-from Code.';
        }
        field(21; "Transfer-from Name"; Text[50])
        {
            Caption = 'Transfer-from Name';
            ToolTip = 'Specifies the Transfer-from Name.';
        }
        field(22; "Transfer-from Name 2"; Text[50])
        {
            Caption = 'Transfer-from Name 2';
            ToolTip = 'Specifies the Transfer-from Name 2.';
        }
        field(23; "Transfer-from Address"; Text[50])
        {
            Caption = 'Transfer-from Address';
            ToolTip = 'Specifies the Transfer-from Address.';
        }
        field(24; "Transfer-from Address 2"; Text[50])
        {
            Caption = 'Transfer-from Address 2';
            ToolTip = 'Specifies the Transfer-from Address 2.';
        }
        field(25; "Transfer-from Post Code"; Code[20])
        {
            Caption = 'Transfer-from Post Code';
            TableRelation = if ("Trsf.-from Country/Region Code" = const('')) "Post Code"
            else
            if ("Trsf.-from Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Trsf.-from Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Transfer-from Post Code.';
        }
        field(26; "Transfer-from City"; Text[30])
        {
            Caption = 'Transfer-from City';
            TableRelation = if ("Trsf.-from Country/Region Code" = const('')) "Post Code".City
            else
            if ("Trsf.-from Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Trsf.-from Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Transfer-from City.';
        }
        field(28; "Trsf.-from Country/Region Code"; Code[10])
        {
            Caption = 'Trsf.-from Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Transfer-from Country/Region Code.';
        }
        field(30; "Transfer-to Code"; Code[10])
        {
            Caption = 'Transfer-to Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Transfer-to Code.';
        }
        field(31; "Transfer-to Name"; Text[50])
        {
            Caption = 'Transfer-to Name';
            ToolTip = 'Specifies the Transfer-to Name.';
        }
        field(32; "Transfer-to Name 2"; Text[50])
        {
            Caption = 'Transfer-to Name 2';
            ToolTip = 'Specifies the Transfer-to Name 2.';
        }
        field(33; "Transfer-to Address"; Text[50])
        {
            Caption = 'Transfer-to Address';
            ToolTip = 'Specifies the Transfer-to Address.';
        }
        field(34; "Transfer-to Address 2"; Text[50])
        {
            Caption = 'Transfer-to Address 2';
            ToolTip = 'Specifies the Transfer-to Address 2.';
        }
        field(35; "Transfer-to Post Code"; Code[20])
        {
            Caption = 'Transfer-to Post Code';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Transfer-to Post Code.';
        }
        field(36; "Transfer-to City"; Text[30])
        {
            Caption = 'Transfer-to City';
            TableRelation = if ("Trsf.-to Country/Region Code" = const('')) "Post Code".City
            else
            if ("Trsf.-to Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Trsf.-to Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Transfer-to City.';
        }
        field(38; "Trsf.-to Country/Region Code"; Code[10])
        {
            Caption = 'Trsf.-to Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Transfer-to Country/Region Code.';
        }
        field(40; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
            ToolTip = 'Specifies the Status.';
        }
        field(41; "Order Season"; Code[10])
        {
            Caption = 'Order Season';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Order Season.';
        }
        field(100; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(101; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(102; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description.';
        }
        field(103; "Item Description 2"; Text[50])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description 2.';
        }
        field(104; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(105; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(106; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(107; Brand; Code[10])
        {
            Caption = 'Brand Code';
            Enabled = false;
            TableRelation = "BET FN Brand";
        }
        field(108; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(110; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the Shipment Date.';
        }
        field(111; "Receipt Date"; Date)
        {
            Caption = 'Receipt Date';
            ToolTip = 'Specifies the Receipt Date.';
        }
        field(200; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Quantity.';
        }
        field(201; "Outstanding Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the Outstanding Quantity.';
        }
        field(202; "Quantity Shipped"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity Shipped';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Shipped Quantity.';
        }
        field(203; "Quantity Received"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the received quantity.';
        }
        field(204; "Quantity in Whs. Shipment"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whs. Shipment';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Quantity in Warehouse Shipment.';
        }
        field(205; "Quantity in Whs. Receipt"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Whs. Shipment';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Quantity in Warehouse Receipts.';
        }
        field(1000; "Document No. Filter"; Code[20])
        {

            Caption = 'Document No.';
            FieldClass = FlowFilter;
        }
        field(1001; "Transfer-from Code Filter"; Code[10])
        {

            Caption = 'Transfer-from Code';
            FieldClass = FlowFilter;
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(1002; "Transfer-to Code Filter"; Code[10])
        {

            Caption = 'Transfer-to Code';
            FieldClass = FlowFilter;
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(1003; "Shipment Date Filter"; Date)
        {

            Caption = 'Shipment Date';
            FieldClass = FlowFilter;
        }
        field(1004; "Receipt Date Filter"; Date)
        {

            Caption = 'Receipt Date';
            FieldClass = FlowFilter;
        }
        field(1005; "Order Season Filter"; Code[10])
        {

            Caption = 'Order Season Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
        }
        field(1006; "Status Filter"; Option)
        {

            Caption = 'Status Filter';
            FieldClass = FlowFilter;
            OptionCaption = ' ,Open,Released';
            OptionMembers = " ",Open,Released;
        }
        field(1010; "Item No. Filter"; Code[50])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
        }
        field(1011; "Brand Filter"; Code[50])
        {

            Caption = 'Brand Filter';
            Enabled = false;
            FieldClass = FlowFilter;
        }
        field(1012; "Size Run Filter"; Code[10])
        {

            Caption = 'Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No. Filter"));
        }
        field(1013; "Colour Filter"; Code[35])
        {

            Caption = 'Colour Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No. Filter"));
        }
        field(1014; "Item No. 2 Filter"; Code[50])
        {

            Caption = 'Item No. 2 Filter';
            FieldClass = FlowFilter;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    [Obsolete('#36361 Pending - Module not used/ not working properly (Will be removed-On-Version 29)', '27.4')]
    procedure OpenFilterPageAsRunModal(TranferFromCodeAsFilter_P: Code[20]; TranferToCodeAsFilter_P: Code[20])
    var
        TransferOrderStatistic_LT: Record "BET FN Transfer Order Stats";
        TranferOrderStatisticFil_LP: Page "BET FN Transfer Ord Stats Fltr";
    begin
        // Fkt. um in der Page die nachfolgende Statistikpage über OK und nicht über den obigen Button zu starten
        // aktuell werden die übergebenen Filter TranferFromCodeAsFilter_P & TranferToCodeAsFilter_P nicht weiter verwendet
        if not TransferOrderStatistic_LT.FindFirst() then begin
            TransferOrderStatistic_LT.Reset();
            TransferOrderStatistic_LT.Init();
            TransferOrderStatistic_LT.Insert();
            Commit(); // persist the created transfer order statistics before continuing
        end;

        Clear(TranferOrderStatisticFil_LP);
        TranferOrderStatisticFil_LP.Editable(true);
        TranferOrderStatisticFil_LP.LookupMode(true);
#pragma warning disable PC0018
        TranferOrderStatisticFil_LP.SetRecord(TransferOrderStatistic_LT);
#pragma warning restore PC0018
        TranferOrderStatisticFil_LP.RunModal();
    end;

    procedure OpenTransferOrderStatistic(DocumentNoFilter_P: Text; TransferfromCodeFilter_P: Text; TransfertoCodeFilter_P: Text; OrderSeasonFilter_P: Text; StatusFilter_P: Text; ShipmentDateFilter_P: Text; ReceiptDateFilter_P: Text; ItemNoFilter_P: Text; ItemNo2Filter_P: Text; ColourFilter_P: Text; SizeRunFilter_P: Text)
    var
        TempTransferOrderStatistic_LTT: Record "BET FN Transfer Order Stats" temporary;
        TransferOrderStatistic_LT: Record "BET FN Transfer Order Stats";
        TransferOrderStatistic_LP: Page "BET FN Transfer Order Stats";
    begin
        TransferOrderStatistic_LT.Reset();
        TransferOrderStatistic_LT.SetFilter("Document No. Filter", DocumentNoFilter_P);
        TransferOrderStatistic_LT.SetFilter("Transfer-from Code Filter", TransferfromCodeFilter_P);
        TransferOrderStatistic_LT.SetFilter("Transfer-to Code Filter", TransfertoCodeFilter_P);
        TransferOrderStatistic_LT.SetFilter("Order Season Filter", OrderSeasonFilter_P);
        TransferOrderStatistic_LT.SetFilter("Status Filter", StatusFilter_P);
        TransferOrderStatistic_LT.SetFilter("Shipment Date Filter", ShipmentDateFilter_P);
        TransferOrderStatistic_LT.SetFilter("Receipt Date Filter", ReceiptDateFilter_P);
        TransferOrderStatistic_LT.SetFilter("Item No. Filter", ItemNoFilter_P);
        TransferOrderStatistic_LT.SetFilter("Item No. 2 Filter", ItemNo2Filter_P);
        TransferOrderStatistic_LT.SetFilter("Colour Filter", ColourFilter_P);
        TransferOrderStatistic_LT.SetFilter("Size Run Filter", SizeRunFilter_P);

        // Temp. Rec erzeugen....
        TempTransferOrderStatistic_LTT.DeleteAll();
        TempTransferOrderStatistic_LTT.CreateLinesWithQuery(TransferOrderStatistic_LT, TempTransferOrderStatistic_LTT);

        // Temp. Rec anzeigen....
        Clear(TransferOrderStatistic_LP);
        TransferOrderStatistic_LP.CopyTempRec(TempTransferOrderStatistic_LTT);
        TransferOrderStatistic_LP.RunModal();
    end;

    procedure CreateLinesWithQuery(var TransferOrderStatisticFilter_PT: Record "BET FN Transfer Order Stats"; var TransferOrderStatisticTemp_PT: Record "BET FN Transfer Order Stats")
    var
        SalesOrderStatistic_LT: Record "BET FN Sales Order Statistic";
        TransferOrderStatistic_LQ: Query "BET FN Transfer Order Stats";
        Nextcounter_L: Integer;
    begin
        Nextcounter_L := 10;
        TransferOrderStatisticTemp_PT.DeleteAll();

        Clear(TransferOrderStatistic_LQ);
        TransferOrderStatistic_LQ.SetFilter(No_Filter, TransferOrderStatisticFilter_PT.GetFilter("Document No. Filter"));
        TransferOrderStatistic_LQ.SetFilter(Transfer_from_Code_Filter, TransferOrderStatisticFilter_PT.GetFilter("Transfer-from Code Filter"));
        TransferOrderStatistic_LQ.SetFilter(Transfer_to_Code_Filter, TransferOrderStatisticFilter_PT.GetFilter("Transfer-to Code Filter"));
        TransferOrderStatistic_LQ.SetFilter(Status_Filter, TransferOrderStatisticFilter_PT.GetFilter("Status Filter"));
        TransferOrderStatistic_LQ.SetFilter(ItemNo_Filter, TransferOrderStatisticFilter_PT.GetFilter("Item No. Filter"));
        //!!TransferOrderStatistic_LQ.SetFilter(ItemNo_2_Filter,
        TransferOrderStatistic_LQ.SetFilter(Colour_Filter, TransferOrderStatisticFilter_PT.GetFilter("Colour Filter"));
        TransferOrderStatistic_LQ.SetFilter(Size_Run_Filter, TransferOrderStatisticFilter_PT.GetFilter("Size Run Filter"));
        //!!TransferOrderStatistic_LQ.SetFilter(Season_Filter,
        TransferOrderStatistic_LQ.SetFilter(Shipment_Date_Filter, TransferOrderStatisticFilter_PT.GetFilter("Shipment Date Filter"));
        TransferOrderStatistic_LQ.SetFilter(Receipt_Date_Filter, TransferOrderStatisticFilter_PT.GetFilter("Receipt Date Filter"));
        TransferOrderStatistic_LQ.Open();
        while TransferOrderStatistic_LQ.Read() do begin

            TransferOrderStatisticTemp_PT.Init();
            TransferOrderStatisticTemp_PT."Entry No." := Nextcounter_L;
            Nextcounter_L += 10;

            TransferOrderStatisticTemp_PT."Document No." := TransferOrderStatistic_LQ.No;
            TransferOrderStatisticTemp_PT."Transfer-from Code" := TransferOrderStatistic_LQ.Transfer_from_Code;
            TransferOrderStatisticTemp_PT."Transfer-from Name" := TransferOrderStatistic_LQ.Transfer_from_Name;
            TransferOrderStatisticTemp_PT."Transfer-from Name 2" := TransferOrderStatistic_LQ.Transfer_from_Name_2;
            TransferOrderStatisticTemp_PT."Transfer-from Address" := TransferOrderStatistic_LQ.Transfer_from_Address;
            TransferOrderStatisticTemp_PT."Transfer-from Address 2" := TransferOrderStatistic_LQ.Transfer_from_Address_2;
            TransferOrderStatisticTemp_PT."Transfer-from Post Code" := TransferOrderStatistic_LQ.Transfer_from_Post_Code;
            TransferOrderStatisticTemp_PT."Transfer-from City" := TransferOrderStatistic_LQ.Transfer_from_City;
            TransferOrderStatisticTemp_PT."Trsf.-from Country/Region Code" := TransferOrderStatistic_LQ.Trsf_from_Country_Region_Code;
            TransferOrderStatisticTemp_PT."Transfer-to Code" := TransferOrderStatistic_LQ.Transfer_to_Code;
            TransferOrderStatisticTemp_PT."Transfer-to Name" := TransferOrderStatistic_LQ.Transfer_to_Name;
            TransferOrderStatisticTemp_PT."Transfer-to Name 2" := TransferOrderStatistic_LQ.Transfer_to_Name_2;
            TransferOrderStatisticTemp_PT."Transfer-to Address" := TransferOrderStatistic_LQ.Transfer_to_Address;
            TransferOrderStatisticTemp_PT."Transfer-to Address 2" := TransferOrderStatistic_LQ.Transfer_to_Address_2;
            TransferOrderStatisticTemp_PT."Transfer-to Post Code" := TransferOrderStatistic_LQ.Transfer_to_Post_Code;
            TransferOrderStatisticTemp_PT."Transfer-to City" := TransferOrderStatistic_LQ.Transfer_to_City;
            TransferOrderStatisticTemp_PT."Trsf.-to Country/Region Code" := TransferOrderStatistic_LQ.Trsf_to_Country_Region_Code;
            TransferOrderStatisticTemp_PT.Status := TransferOrderStatistic_LQ.Status;
            TransferOrderStatisticTemp_PT."Item No." := TransferOrderStatistic_LQ.ItemNo;
            TransferOrderStatisticTemp_PT."Item No. 2" := TransferOrderStatistic_LQ.ItemNo_2;
            TransferOrderStatisticTemp_PT."Item Description" := TransferOrderStatistic_LQ.Description;
            TransferOrderStatisticTemp_PT."Item Description 2" := TransferOrderStatistic_LQ.Description_2;
            TransferOrderStatisticTemp_PT."Size Run" := TransferOrderStatistic_LQ.Size_Run;
            TransferOrderStatisticTemp_PT.Colour := TransferOrderStatistic_LQ.Colour;
            TransferOrderStatisticTemp_PT."Colour Description" := TransferOrderStatistic_LQ.Colour_Description;
            TransferOrderStatisticTemp_PT."Shipment Date" := TransferOrderStatistic_LQ.Shipment_Date;
            TransferOrderStatisticTemp_PT."Receipt Date" := TransferOrderStatistic_LQ.Receipt_Date;

            // Werte berechnen...............................................................................................
            TransferOrderStatisticTemp_PT.Quantity := TransferOrderStatistic_LQ.Sum_Quantity;
            TransferOrderStatisticTemp_PT."Outstanding Quantity" := TransferOrderStatistic_LQ.Sum_Outstanding_Quantity;
            TransferOrderStatisticTemp_PT."Quantity Shipped" := TransferOrderStatistic_LQ.Sum_Quantity_Shipped;
            TransferOrderStatisticTemp_PT."Quantity Received" := TransferOrderStatistic_LQ.Sum_Quantity_Received;

            TransferOrderStatisticTemp_PT."Quantity in Whs. Shipment" := SalesOrderStatistic_LT.CalcQtyInWhseShipment(Database::"Transfer Line",
                                                                                                                      1,
                                                                                                                      TransferOrderStatisticTemp_PT."Document No.",
                                                                                                                      TransferOrderStatisticTemp_PT."Item No.",
                                                                                                                      TransferOrderStatisticTemp_PT.Colour,
                                                                                                                      TransferOrderStatisticTemp_PT."Size Run",
                                                                                                                      TransferOrderStatisticTemp_PT."Transfer-from Code");

            TransferOrderStatisticTemp_PT."Quantity in Whs. Receipt" := CalcQtyInWhseReceipt(Database::"Transfer Line",
                                                                                                                       1,
                                                                                                                       TransferOrderStatisticTemp_PT."Document No.",
                                                                                                                       TransferOrderStatisticTemp_PT."Item No.",
                                                                                                                       TransferOrderStatisticTemp_PT.Colour,
                                                                                                                       TransferOrderStatisticTemp_PT."Size Run",
                                                                                                                       TransferOrderStatisticTemp_PT."Transfer-to Code");

            TransferOrderStatisticTemp_PT.Insert();
        end;
    end;

    local procedure CalcQtyInWhseReceipt(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; ItemNo: Code[20]; ColourCode: Code[35]; SizeRun: Code[10]; LocationCode: Code[10]): Decimal
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetCurrentKey("Source No.", "Item No.", "BET FN Colour", "BET FN Size Run", "Location Code", "Source Type", "Source Subtype");
        WarehouseReceiptLine.SetRange("Source Type", SourceType);
        WarehouseReceiptLine.SetRange("Source Subtype", SourceSubtype);
        WarehouseReceiptLine.SetRange("Source No.", SourceNo);
        WarehouseReceiptLine.SetRange("Item No.", ItemNo);
        WarehouseReceiptLine.SetRange("BET FN Colour", ColourCode);
        WarehouseReceiptLine.SetRange("BET FN Size Run", SizeRun);
        WarehouseReceiptLine.SetRange("Location Code", LocationCode);
        WarehouseReceiptLine.CalcSums(Quantity);

        exit(WarehouseReceiptLine.Quantity);
    end;

    procedure SetFlowFiltersOnTempRec(var TransferOrderStatistic_PT: Record "BET FN Transfer Order Stats"; FilterFieldOption_P: Option "Document No. Filter","Transfer-from Code Filter","Transfer-to Code Filter","Shipment Date Filter","Receipt Date Filter","Order Season Filter","Status Filter","Item No. Filter","Size Run Filter","Colour Filter","Item No. 2 Filter"; FilterFieldValue_P: Text)
    begin
        case FilterFieldOption_P of
            FilterFieldOption_P::"Document No. Filter":
                TransferOrderStatistic_PT.SetFilter("Document No. Filter", FilterFieldValue_P);
            FilterFieldOption_P::"Transfer-from Code Filter":
                TransferOrderStatistic_PT.SetFilter("Transfer-from Code Filter", FilterFieldValue_P);
            FilterFieldOption_P::"Transfer-to Code Filter":
                TransferOrderStatistic_PT.SetFilter("Transfer-to Code Filter", FilterFieldValue_P);
            FilterFieldOption_P::"Shipment Date Filter":
                TransferOrderStatistic_PT.SetFilter("Shipment Date Filter", FilterFieldValue_P);
            FilterFieldOption_P::"Receipt Date Filter":
                TransferOrderStatistic_PT.SetFilter("Receipt Date Filter", FilterFieldValue_P);
            FilterFieldOption_P::"Order Season Filter":
                TransferOrderStatistic_PT.SetFilter("Order Season Filter", FilterFieldValue_P);
            FilterFieldOption_P::"Status Filter":
                TransferOrderStatistic_PT.SetFilter("Status Filter", FilterFieldValue_P);
            FilterFieldOption_P::"Item No. Filter":
                TransferOrderStatistic_PT.SetFilter("Item No. Filter", FilterFieldValue_P);
            FilterFieldOption_P::"Item No. 2 Filter":
                TransferOrderStatistic_PT.SetFilter("Item No. 2 Filter", FilterFieldValue_P);
            FilterFieldOption_P::"Size Run Filter":
                TransferOrderStatistic_PT.SetFilter("Size Run Filter", FilterFieldValue_P);
            FilterFieldOption_P::"Colour Filter":
                TransferOrderStatistic_PT.SetFilter("Colour Filter", FilterFieldValue_P);
        end;

        Message(GetFilters());
    end;

    procedure OpenReleatedTransferDocument(var TransferOrderStatistic_PT: Record "BET FN Transfer Order Stats")
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        TransferHeader_LT.Reset();
        TransferHeader_LT.SetRange("No.", "Document No.");
        Page.RunModal(Page::"Transfer Order", TransferHeader_LT);
    end;

    procedure OpenReleatedTransferLines(var TransferOrderStatistic_PT: Record "BET FN Transfer Order Stats")
    var
        TransferLine_LT: Record "Transfer Line";
    begin
        TransferLine_LT.Reset();
        TransferLine_LT.SetCurrentKey("Document No.", "Item No.", "Variant Code");
        TransferLine_LT.SetRange("Document No.", "Document No.");
        TransferLine_LT.SetRange("Item No.", "Item No.");
        TransferLine_LT.SetRange("BET FN Colour", Colour);
        TransferLine_LT.SetRange("BET FN Size Run", "Size Run");
        TransferLine_LT.SetRange("Derived From Line No.", 0);
        Page.RunModal(Page::"Transfer Lines", TransferLine_LT);
    end;
}

