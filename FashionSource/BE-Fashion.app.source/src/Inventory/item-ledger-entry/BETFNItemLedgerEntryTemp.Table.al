table 5079344 "BET FN Item Ledger Entry Temp"
{
    DataClassification = CustomerContent;
    TableType = Temporary;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
        }
        field(2; "Applied Quantity"; Decimal)
        {
            Caption = 'Applied Quantity';
        }
    }

    keys
    {
        key(Key1; "Item Ledger Entry No.")
        {
            Clustered = true;
        }
    }
}