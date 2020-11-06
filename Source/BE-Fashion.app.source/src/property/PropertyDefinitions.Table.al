/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138683 "Property Definitions"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Property Definitions';
    DrillDownPageID = "Property Definitions";
    LookupPageID = "Property Definitions";

    fields
    {
        field(1; Property; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Property';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Text,Number,Material,Accessoire';
            OptionMembers = Text,Number,Material,Accessoire;
        }
        field(7; "Property Class"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Property Class';
            TableRelation = IF (Type = CONST(Accessoire)) "Accessory Class"
            ELSE
            IF (Type = CONST(Material)) "Material Class"
            ELSE
            IF (Type = CONST(Text)) "Property Text Class";

            trigger OnValidate()
            begin
                if Type <> xRec.Type then
                    "Property Class" := '';
            end;
        }
    }

    keys
    {
        key(Key1; Property)
        {
            Clustered = true;
        }
        key(Key2; Type)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renamig is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

