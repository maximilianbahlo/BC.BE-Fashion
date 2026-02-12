/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
table 5407522 "BET FN Related Sales Order Buf"
{

    Caption = 'Related Sales Orders';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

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
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Order No.';
        }
        field(3; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Sell-to Customer No.';
        }
        field(4; "Sell-to Name"; Text[100])
        {
            Caption = 'Sell-to Name';
            ToolTip = 'Specifies the Sell-to Name.';
        }
        field(7; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Outstanding Quantity.';
        }
        field(8; "Outstanding Amount"; Decimal)
        {
            Caption = 'Outstanding Amount';
            ToolTip = 'Specifies the Outstanding Amount.';
        }
        field(9; "First Delivery Date"; Date)
        {
            Caption = 'First Delivery Date';
            ToolTip = 'Specifies the First Delivery Date.';
        }
        field(10; "Last Delivery Date"; Date)
        {
            Caption = 'Last Delivery Date';
            ToolTip = 'Specifies the Last Delivery Date.';
        }
        field(11; "Qty. shipped"; Decimal)
        {
            Caption = 'Qty. shipped';
            ToolTip = 'Specifies the Shipped Quantity.';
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

