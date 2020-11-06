/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407713 "EDI Partner Item Hirarchy Conv"
{
    // BEDAV BL 10.03.2016 : erstellt

    Caption = 'EDI Item Partner Hierarchy Conversion';
    DrillDownPageID = "EDI Partner ItemHirarchy Convs";
    LookupPageID = "EDI Partner ItemHirarchy Convs";

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            NotBlank = true;
            TableRelation = "EDI Partner";
        }
        field(2; "Allocation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Type';
            OptionCaption = 'All Items,,Division,Main Waregroup,Item Category,Item';
            OptionMembers = "All Items",,Division,"Main Waregroup","Item Category",Item;

            trigger OnValidate()
            begin
                if "Allocation Type" <> xRec."Allocation Type" then
                    "Allocation No." := '';
            end;
        }
        field(3; "Allocation No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation No.';
            TableRelation = IF ("Allocation Type" = CONST(Division)) Division.Code
            ELSE
            IF ("Allocation Type" = CONST("Main Waregroup")) "Main Waregroup".Code
            ELSE
            IF ("Allocation Type" = CONST("Item Category")) "Item Category".Code
            ELSE
            IF ("Allocation Type" = CONST(Item)) Item."No.";
        }
        field(4; "EDI Partner Waregroup"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Waregroup';
        }
    }

    keys
    {
        key(Key1; "EDI Partner Code", "Allocation Type", "Allocation No.")
        {
            Clustered = true;
        }
        key(Key2; "EDI Partner Waregroup")
        {
        }
    }

    fieldgroups
    {
    }
}

