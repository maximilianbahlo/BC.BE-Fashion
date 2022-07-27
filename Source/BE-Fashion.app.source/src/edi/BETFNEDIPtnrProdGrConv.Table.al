/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407715 "BET FN EDI Ptnr Prod Gr Conv"
{
    // BEDAV BL 10.03.2016 : erstellt

    Caption = 'EDI Product Group Conversion';
    DrillDownPageID = "BET FN EDI Ptnr Prod Gr Convs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            NotBlank = true;
            TableRelation = "BET FN EDI Partner";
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
            TableRelation = if ("Allocation Type" = CONST(Division)) "BET FN Division".Code
            else
            if ("Allocation Type" = CONST("Main Waregroup")) "BET FN Main Waregroup".Code
            else
            if ("Allocation Type" = CONST("Item Category")) "Item Category".Code
            else
            if ("Allocation Type" = CONST(Item)) Item."No.";
        }
        field(4; "EDI Partner Product Group"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Product Group';
        }
    }

    keys
    {
        key(Key1; "EDI Partner Code", "Allocation Type", "Allocation No.")
        {
            Clustered = true;
        }
        key(Key2; "EDI Partner Product Group")
        {
        }
    }

    fieldgroups
    {
    }
}