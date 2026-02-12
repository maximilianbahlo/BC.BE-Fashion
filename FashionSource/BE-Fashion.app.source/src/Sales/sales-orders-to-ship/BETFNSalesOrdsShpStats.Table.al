/// <summary>
/// [sales-orders-to-ship]
/// Modules: 
/// </summary>
table 5079413 "BET FN Sales Ords Shp Stats"
{
    Caption = 'Sales Orders To Ship Statistic';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
        }
        field(2; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Sell-to Customer No.';
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Sales Header"."No." where("Document Type" = field("Document Type"));
            ToolTip = 'Specifies the Document No.';
        }
        field(4; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            NotBlank = true;
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
        field(5; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
        }
        field(100; "Order Quantity Total"; Decimal)
        {
            Caption = 'Order Quantity Total';
            ToolTip = 'Specifies the Total Order Quantity.';
        }
        field(101; "Order Amount Total"; Decimal)
        {
            Caption = 'Order Amount Total';
            ToolTip = 'Specifies the Total Order Amount.';
        }
        field(102; "Quantity in Whs.Shipm."; Decimal)
        {
            Caption = 'Quantity in Whs.Shipm.';
            ToolTip = 'Specifies the Quantity in Warehouse Shipments.';
        }
        field(103; "Quantity in Whs.Shipm. Packed"; Decimal)
        {
            Caption = 'Quantity in Whs.Shipm. Packed';
            ToolTip = 'Specifies the Packed Quantity in Warehouse Shipments.';
        }
        field(104; "Quantity in Whs.Shipm. To Pack"; Decimal)
        {
            Caption = 'Quantity in Whs.Shipm. To Pack';
            ToolTip = 'Specifies the Quantity in Warehouse Shipments To Pack.';
        }
        field(105; "Order Quantity not allocated"; Decimal)
        {
            Caption = 'Order Quantity not allocated';
            ToolTip = 'Specifies the not allocated Order Quantity.';
        }
        field(106; "Order Quantity Outstanding"; Decimal)
        {
            Caption = 'Order Quantity Outstanding';
            ToolTip = 'Specifies the Outstanding Order Quantity.';
        }
        field(107; "Order Quantity shipped"; Decimal)
        {
            Caption = 'Order Quantity shipped';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the shipped Order Quantity.';
        }
        field(108; "Order Quantity invoiced"; Decimal)
        {
            Caption = 'Order Quantity invoiced';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the invoiced Order Quantity.';
        }
        field(150; "Sell-to Customer Name"; Text[100])
        {

            CalcFormula = lookup("Sales Header"."Sell-to Customer Name" where("Document Type" = const(Order),
                                                                               "No." = field("Document No.")));
            Caption = 'Sell-to Customer Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sell-to Customer Name.';
        }
        field(151; "Bill-to Customer Name"; Text[100])
        {

            CalcFormula = lookup("Sales Header"."Bill-to Name" where("Document Type" = const(Order),
                                                                      "No." = field("Document No.")));
            Caption = 'Bill-to Customer Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Bill-to Customer Name.';
        }
        field(152; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type";
        }
        field(157; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the Shipment Date.';
        }
        field(164; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent No.';
        }
        field(166; "Agent Name"; Text[50])
        {

            CalcFormula = lookup("BET FN Agent".Description where(Code = field("Agent No.")));
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Agent Name.';
        }
        field(170; Status; Enum "Sales Document Status")
        {
            Caption = 'Status';
            Editable = false;
            ToolTip = 'Specifies the Status.';
        }
        field(500; "Document No. Filter"; Text[50])
        {

            Caption = 'Document No. Filter';
            FieldClass = FlowFilter;
        }
        field(501; "Sell-to Customer No. Filter"; Code[50])
        {

            Caption = 'Sell-to Customer No.';
            FieldClass = FlowFilter;
        }
        field(502; "Bill-to Customer No. Filter"; Code[50])
        {

            Caption = 'Bill-to Customer No.';
            FieldClass = FlowFilter;
            NotBlank = true;
        }
        field(507; "Shipment Date Filter"; Date)
        {

            Caption = 'Shipment Date';
            FieldClass = FlowFilter;
        }
        field(508; "Order Season Filter"; Code[50])
        {

            Caption = 'Order Season Filter';
            FieldClass = FlowFilter;
        }
        field(516; "Agent No. Filter"; Code[20])
        {

            Caption = 'Agent No. Filter';
            FieldClass = FlowFilter;
        }
        field(517; "Order Type (variable) Filter"; Code[10])
        {

            Caption = 'Order Type (variable) Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Order Type";
        }
    }

    keys
    {
        key(Key1; "Document Type", "Document No.")
        {
            Clustered = true;
        }
        key(Key2; "Sell-to Customer No.")
        {
        }
    }

    fieldgroups
    {
    }
}

