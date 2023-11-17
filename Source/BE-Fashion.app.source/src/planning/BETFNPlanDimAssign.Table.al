table 5079371 "BET FN Plan. Dim. Assign."
{
    Caption = 'Planning Dimension Assignment';
    DataClassification = CustomerContent;
    DrillDownPageId = "BET FN Plan. Dim. Assign.";
    LookupPageId = "BET FN Plan. Dim. Assign.";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(9; "Purchaser Code"; Code[10])
        {
            Caption = 'Purchaser Code';
            TableRelation = "Salesperson/Purchaser".Code where("BET FN Purchaser Yes No" = const(true));
        }
        field(10; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(11; Brand; Code[20])
        {
            Caption = 'Brand';
            TableRelation = "BET FN Brand";
        }
        field(12; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup';
            TableRelation = "BET FN Main Waregroup";
        }

    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
