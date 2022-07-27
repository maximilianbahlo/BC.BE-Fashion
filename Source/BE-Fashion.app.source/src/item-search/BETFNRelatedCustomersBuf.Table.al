/// <summary>
/// [item-search]
/// Modules: 
/// </summary>
table 5407521 "BET FN Related Customers Buf"
{
    // BEDAV USC 24.07.14

    Caption = 'Related Customers';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
            TableRelation = Customer;
        }
        field(3; "Customer Name"; Text[100])
        {

            CalcFormula = Lookup(Customer.Name WHERE("No." = FIELD("Customer No.")));
            Caption = 'Customer Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Outstanding Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(5; "Outstanding Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Amount';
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

