table 5407522 "Related Sales Order Buffer"
{
    // BEDAV USC 17.07.14

    Caption = 'Related Sales Orders';

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(3; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
        }
        field(4; "Sell-to Name"; Text[50])
        {
            Caption = 'Sell-to Name';
        }
        field(7; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(8; "Outstanding Amount"; Decimal)
        {
            Caption = 'Outstanding Amount';
        }
        field(9; "First Delivery Date"; Date)
        {
            Caption = 'First Delivery Date';
        }
        field(10; "Last Delivery Date"; Date)
        {
            Caption = 'Last Delivery Date';
        }
        field(11; "Qty. shipped"; Decimal)
        {
            Caption = 'Qty. shipped';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Order No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

