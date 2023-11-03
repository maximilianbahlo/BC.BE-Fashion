/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138687 "BET FN Property Template Line"
{
    Caption = 'Property Template Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            TableRelation = "BET FN Property Template".Code;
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
            TableRelation = "BET FN Property Definition";

            trigger OnValidate()
            var
                ModPropDef_LT: Record "BET FN Property Definition";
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
            TableRelation = "BET FN Property Groups";
        }
        field(8; "Property Class"; Code[10])
        {

            CalcFormula = lookup("BET FN Property Definition"."Property Class" where(Property = field(Property),
                                                                                Type = field(Type)));
            Caption = 'Property Class';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Property Group Description"; Text[30])
        {

            CalcFormula = lookup("BET FN Property Groups".Description where(Code = field("Property Group")));
            Caption = 'Property Group Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Property Group Description 2"; Text[30])
        {

            CalcFormula = lookup("BET FN Property Definition".Description where(Property = field(Property)));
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

