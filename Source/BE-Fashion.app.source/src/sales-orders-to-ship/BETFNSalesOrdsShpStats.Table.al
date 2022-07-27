/// <summary>
/// [sales-orders-to-ship]
/// Modules: 
/// </summary>
table 5079413 "BET FN Sales Ords Shp Stats"
{
    Caption = 'Sales Orders To Ship Statistic';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document Type"; Enum "Sales Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
        }
        field(2; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
        }
        field(3; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(4; "Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            NotBlank = true;
            TableRelation = Customer;
        }
        field(5; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(100; "Order Quantity Total"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity Total';
        }
        field(101; "Order Amount Total"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Amount Total';
        }
        field(102; "Quantity in Whs.Shipm."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity in Whs.Shipm.';
        }
        field(103; "Quantity in Whs.Shipm. Packed"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity in Whs.Shipm. Packed';
        }
        field(104; "Quantity in Whs.Shipm. To Pack"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity in Whs.Shipm. To Pack';
        }
        field(105; "Order Quantity not allocated"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity not allocated';
        }
        field(106; "Order Quantity Outstanding"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity Outstanding';
        }
        field(107; "Order Quantity shipped"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity shipped';
            DecimalPlaces = 0 : 5;
        }
        field(108; "Order Quantity invoiced"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity invoiced';
            DecimalPlaces = 0 : 5;
        }
        field(150; "Sell-to Customer Name"; Text[100])
        {

            CalcFormula = Lookup("Sales Header"."Sell-to Customer Name" WHERE("Document Type" = CONST(Order),
                                                                               "No." = FIELD("Document No.")));
            Caption = 'Sell-to Customer Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(151; "Bill-to Customer Name"; Text[100])
        {

            CalcFormula = Lookup("Sales Header"."Bill-to Name" WHERE("Document Type" = CONST(Order),
                                                                      "No." = FIELD("Document No.")));
            Caption = 'Bill-to Customer Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(152; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type";
        }
        field(157; "Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date';
        }
        field(164; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
        }
        field(166; "Agent Name"; Text[50])
        {

            CalcFormula = Lookup("BET FN Agent".Description WHERE(Code = FIELD("Agent No.")));
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(170; Status; Enum "Sales Document Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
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

