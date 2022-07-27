/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
table 5407522 "BET FN Related Sales Order Buf"
{
    // BEDAV USC 17.07.14

    Caption = 'Related Sales Orders';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(3; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
        }
        field(4; "Sell-to Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Name';
        }
        field(7; "Outstanding Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(8; "Outstanding Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Amount';
        }
        field(9; "First Delivery Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Delivery Date';
        }
        field(10; "Last Delivery Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Delivery Date';
        }
        field(11; "Qty. shipped"; Decimal)
        {
            DataClassification = CustomerContent;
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

