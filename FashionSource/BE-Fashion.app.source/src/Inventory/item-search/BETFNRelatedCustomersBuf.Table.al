/// <summary>
/// [item-search]
/// Modules: 
/// </summary>
table 5407521 "BET FN Related Customers Buf"
{

    Caption = 'Related Customers';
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
            ToolTip = 'Specifies the Item No.';
        }
        field(2; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Customer No.';
        }
        field(3; "Customer Name"; Text[100])
        {

            CalcFormula = lookup(Customer.Name where("No." = field("Customer No.")));
            Caption = 'Customer Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Customer Name.';
        }
        field(4; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Outstanding Quantity.';
        }
        field(5; "Outstanding Amount"; Decimal)
        {
            Caption = 'Outstanding Amount';
            ToolTip = 'Specifies the Outstanding Amount.';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Customer No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

