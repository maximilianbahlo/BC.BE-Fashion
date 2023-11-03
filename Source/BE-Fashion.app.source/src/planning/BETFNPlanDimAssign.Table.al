table 5079371 "BET FN Plan. Dim. Assign."
{
    Caption = 'Planning Dimension Assignment';
    DataClassification = CustomerContent;
    DrillDownPageID = "BET FN Plan. Dim. Assign.";
    LookupPageID = "BET FN Plan. Dim. Assign.";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
        }
        field(9; "Purchaser Code"; Code[10])
        {
            Caption = 'Purchaser Code';
            DataClassification = CustomerContent;
            TableRelation = "Salesperson/Purchaser".Code where("BET FN Purchaser Yes No" = const(true));
        }
        field(10; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
        }
        field(11; Brand; Code[20])
        {
            Caption = 'Brand';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Brand";
        }
        field(12; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup';
            DataClassification = CustomerContent;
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
