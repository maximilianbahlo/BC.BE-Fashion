table 5079413 "Sales Orders To Ship Statisti"
{
    Caption = 'Sales Orders To Ship Statistic';

    fields
    {
        field(1; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(2; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(4; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            NotBlank = true;
            TableRelation = Customer;
        }
        field(5; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(100; "Order Quantity Total"; Decimal)
        {
            Caption = 'Order Quantity Total';
        }
        field(101; "Order Amount Total"; Decimal)
        {
            Caption = 'Order Amount Total';
        }
        field(102; "Quantity in Whs.Shipm."; Decimal)
        {
            Caption = 'Quantity in Whs.Shipm.';
        }
        field(103; "Quantity in Whs.Shipm. Packed"; Decimal)
        {
            Caption = 'Quantity in Whs.Shipm. Packed';
        }
        field(104; "Quantity in Whs.Shipm. To Pack"; Decimal)
        {
            Caption = 'Quantity in Whs.Shipm. To Pack';
        }
        field(105; "Order Quantity not allocated"; Decimal)
        {
            Caption = 'Order Quantity not allocated';
        }
        field(106; "Order Quantity Outstanding"; Decimal)
        {
            Caption = 'Order Quantity Outstanding';
        }
        field(107; "Order Quantity shipped"; Decimal)
        {
            Caption = 'Order Quantity shipped';
            DecimalPlaces = 0 : 5;
        }
        field(108; "Order Quantity invoiced"; Decimal)
        {
            Caption = 'Order Quantity invoiced';
            DecimalPlaces = 0 : 5;
        }
        field(150; "Sell-to Customer Name"; Text[50])
        {
            CalcFormula = Lookup ("Sales Header"."Sell-to Customer Name" WHERE("Document Type" = CONST(Order),
                                                                               "No." = FIELD("Document No.")));
            Caption = 'Sell-to Customer Name';
            Description = 'BEDAV USC 01.10.14 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(151; "Bill-to Customer Name"; Text[50])
        {
            CalcFormula = Lookup ("Sales Header"."Bill-to Name" WHERE("Document Type" = CONST(Order),
                                                                      "No." = FIELD("Document No.")));
            Caption = 'Bill-to Customer Name';
            Description = 'BEDAV USC 01.10.14 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(152; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "Order Type";
        }
        field(157; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
        }
        field(164; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            TableRelation = Agent;
        }
        field(166; "Agent Name"; Text[50])
        {
            CalcFormula = Lookup (Agent.Description WHERE(Code = FIELD("Agent No.")));
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(170; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment';
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment";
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
            TableRelation = "Order Type";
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

