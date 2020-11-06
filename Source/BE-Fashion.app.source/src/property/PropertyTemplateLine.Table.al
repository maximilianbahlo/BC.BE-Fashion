/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138687 "Property Template Line"
{
    Caption = 'Property Template Line';

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            TableRelation = "Property Template".Code;
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; Property; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Property';
            TableRelation = "Property Definitions";

            trigger OnValidate()
            var
                ModPropDef_LT: Record "Property Definitions";
            begin
                if ModPropDef_LT.Get(Property) then begin
                    Description := ModPropDef_LT.Description;
                    Type := ModPropDef_LT.Type;
                end;
            end;
        }
        field(4; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(5; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Text,Number,Material,Accessoire';
            OptionMembers = Text,Number,Material,Accessoire;
        }
        field(7; "Property Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Property Group';
            TableRelation = "Property Groups";
        }
        field(8; "Property Class"; Code[10])
        {

            CalcFormula = Lookup ("Property Definitions"."Property Class" WHERE(Property = FIELD(Property),
                                                                                Type = FIELD(Type)));
            Caption = 'Property Class';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Property Group Description"; Text[30])
        {

            CalcFormula = Lookup ("Property Groups".Description WHERE(Code = FIELD("Property Group")));
            Caption = 'Property Group Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Property Group Description 2"; Text[30])
        {

            CalcFormula = Lookup ("Property Definitions".Description WHERE(Property = FIELD(Property)));
            Caption = 'Property Group Description 2';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Code", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

