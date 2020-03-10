table 5407726 "EDI Partner INVRPT Doc. Type"
{
    Caption = 'EDI PARTNER INVRPT Doc. Type';
    DrillDownPageID = "EDI Partner INVRPT Doc. Types";
    LookupPageID = "EDI Partner INVRPT Doc. Types";

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            NotBlank = true;
            TableRelation = "EDI Partner".Code;
        }
        field(2; "INVRPT Document Type"; Text[3])
        {
            Caption = 'Report Document Type';
            NotBlank = true;
        }
        field(3; "Process Inventory"; Boolean)
        {
            Caption = 'Process Inventory';
        }
        field(4; "Process Transfer"; Boolean)
        {
            Caption = 'Process Transfer';
        }
        field(5; "Process Transit Transfer"; Boolean)
        {
            Caption = 'Process Transit Transfer';
        }
        field(6; "Process Inventory Correction"; Boolean)
        {
            Caption = 'Process Inventory Correction';
        }
        field(7; "Process Returned Quantity"; Boolean)
        {
            Caption = 'Process Returned Quantity';
        }
        field(8; "Process Inventory Withdraw"; Boolean)
        {
            Caption = 'Process Inventory Withdraw';
        }
    }

    keys
    {
        key(Key1; "EDI Partner Code", "INVRPT Document Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

