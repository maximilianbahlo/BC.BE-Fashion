/// <summary>
/// [purch-order-statistic]
/// Modules: 
/// </summary>
table 5079410 "BET FN Purchase Order Stats"
{
    Caption = 'Purchase Order Statistic';
    DataClassification = CustomerContent;
    ObsoleteState = Removed;
    ObsoleteReason = '#19040 Removed - Page will be removed in future updates.';
    ObsoleteTag = '23.5';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(10; "Document Type"; Enum "Purchase Document Type")
        {
            Caption = 'Document Type';
        }
        field(11; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = field("Document Type"));
            ToolTip = 'Specifies the Document No.';
        }
        field(12; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = Item;
            ToolTip = 'Specifies the No.';
        }
        field(13; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(14; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(50; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            Editable = false;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Buy-from Vendor No.';
        }
        field(51; "Buy-from Vendor Name"; Text[100])
        {
            Caption = 'Buy-from Vendor Name';
            ToolTip = 'Specifies the Buy-from Vendor Name.';
        }
        field(52; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
        }
        field(53; Brand; Code[10])
        {
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Brand.';
        }
        field(55; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description.';
        }
        field(56; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(57; "No. 2"; Code[20])
        {
            Caption = 'No. 2';
            ToolTip = 'Specifies the No. 2.';
        }
        field(63; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            ToolTip = 'Specifies the Expected Receipt Date.';
        }
        field(69; "Shipping Agent Code"; Code[10])
        {
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the Shipping Agent Code.';
        }
        field(70; "Shipping Agent Service Code"; Code[10])
        {
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
            ToolTip = 'Specifies the Shipping Agent Service Code.';
        }
        field(71; "Shipping Time"; DateFormula)
        {
            Caption = 'Shipping Time';
            ToolTip = 'Specifies the Shipping Time.';
        }
        field(73; "Order Season"; Code[10])
        {
            Caption = 'Order Season';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Order Season.';
        }
        field(74; "Order Date"; Date)
        {
            Caption = 'Purchase Order Date';
            ToolTip = 'Specifies the Order Date.';
        }
        field(80; Status; Enum "Purchase Document Status")
        {
            Caption = 'Status';
            Editable = false;
            ToolTip = 'Specifies the Status.';
        }
        field(100; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the Quantity.';
        }
        field(101; "Quantity Canceled"; Decimal)
        {
            Caption = 'Quantity Canceled';
            ToolTip = 'Specifies the canceled quantity.';
        }
        field(102; "Quantity Shipped"; Decimal)
        {
            Caption = 'Quantity Shipped';
            ToolTip = 'Specifies the Shipped Quantity.';
        }
        field(103; "Quantity Invoiced"; Decimal)
        {
            Caption = 'Quantity Invoiced';
            ToolTip = 'Specifies the quantity that is already invoiced.';
        }
        field(104; "Quantity in Whs. Receipt"; Decimal)
        {
            Caption = 'Quantity in Whs. Shipment';
            ToolTip = 'Specifies the Quantity in Warehouse Receipts.';
        }
        field(105; "Quantity Outst. Order"; Decimal)
        {
            Caption = 'Quantity Outst. Order';
            ToolTip = 'Specifies the Outstanding Quantity.';
        }
        field(106; "Quantity received"; Decimal)
        {
            Caption = 'Quantity received';
        }
        field(107; "Original Quantity"; Decimal)
        {
            Caption = 'Original Quantity';
        }
        field(120; "Amount (LCY)"; Decimal)
        {
            Caption = 'Amount (LCY)';
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(121; "Amount (LCY) Canceled"; Decimal)
        {
            Caption = 'Amount (LCY) Canceled';
            ToolTip = 'Specifies the canceled Amount (LCY).';
        }
        field(122; "Amount (LCY) Shipped"; Decimal)
        {
            Caption = 'Amount (LCY) Shipped';
            ToolTip = 'Specifies the shipped Amount (LCY).';
        }
        field(123; "Amount (LCY) Invoiced"; Decimal)
        {
            Caption = 'Amount (LCY) Invoiced';
            ToolTip = 'Specifies the invoiced Amount (LCY).';
        }
        field(124; "Amount (LCY) in Whs. Receipt"; Decimal)
        {
            Caption = 'Amount (LCY) in Whs. Receipt';
            ToolTip = 'Specifies the Amount (LCY) in Warehouse Receipts.';
        }
        field(125; "Amount (LCY) Outst. Order"; Decimal)
        {
            Caption = 'Amount (LCY) Outst. Order';
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(126; "Amount (LCY) received"; Decimal)
        {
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
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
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
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No. Filter"));
        }
        field(1013; "Size Run Filter"; Code[10])
        {

            Caption = 'Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No. Filter"));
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
    procedure OpenFilterPageAsRunModal(VendorNoAsFilter_P: Code[20])
    begin
    end;

    procedure CreateLinesWithQuery(var PurchaseOrderStatisticFilter_PT: Record "BET FN Purchase Order Stats"; var PurchaseOrderStatisticTemp_PT: Record "BET FN Purchase Order Stats")
    begin
    end;

    procedure CalcQtyInWhseReceipt(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]): Decimal
    begin
    end;
}