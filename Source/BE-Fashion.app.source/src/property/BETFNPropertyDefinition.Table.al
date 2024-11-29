/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138683 "BET FN Property Definition"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Property Definitions';
    DrillDownPageId = "BET FN Property Definition";
    LookupPageId = "BET FN Property Definition";
    DataClassification = CustomerContent;

    fields
    {
        field(1; Property; Text[30])
        {
            Caption = 'Property';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
            NotBlank = true;
            ToolTip = 'Specifies the Property.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Text,Number,Material,Accessoire';
            OptionMembers = Text,Number,Material,Accessoire;
            ToolTip = 'Specifies the Type.';
        }
        field(7; "Property Class"; Code[10])
        {
            Caption = 'Property Class';
            TableRelation = if (Type = const(Accessoire)) "BET FN Accessory Class"
            else
            if (Type = const(Material)) "BET FN Material Classification"
            else
            if (Type = const(Text)) "BET FN Property Text Class";
            ToolTip = 'Specifies the Property Class.';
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

