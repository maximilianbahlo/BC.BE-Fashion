table 5079344 "BET FN Item Ledger Entry Temp"
{
    DataClassification = CustomerContent;
    TableType = Temporary;

    fields
    {
        field(1; "Item Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
        }
        field(2; "Applied Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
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