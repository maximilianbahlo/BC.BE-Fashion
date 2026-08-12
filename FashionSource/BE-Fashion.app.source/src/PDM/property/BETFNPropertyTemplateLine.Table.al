/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138687 "BET FN Property Template Line"
{
    Caption = 'Property Template Line';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Property Template Line";
    DrillDownPageId = "BET FN Property Template Line";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Property Definition" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            TableRelation = "BET FN Property Template".Code;
            ToolTip = 'Specifies the Code.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(3; Property; Text[30])
        {
            Caption = 'Property';
            TableRelation = "BET FN Property Definition";
            ToolTip = 'Specifies the Property.';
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
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(5; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Text,Number,Material,Accessoire';
            OptionMembers = Text,Number,Material,Accessoire;
            ToolTip = 'Specifies the Type.';
        }
        field(7; "Property Group"; Code[20])
        {
            Caption = 'Property Group';
            TableRelation = "BET FN Property Groups";
            ToolTip = 'Specifies the Property Group.';
        }
        field(8; "Property Class"; Code[10])
        {

            CalcFormula = lookup("BET FN Property Definition"."Property Class" where(Property = field(Property),
                                                                                Type = field(Type)));
            Caption = 'Property Class';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Property Class.';
        }
        field(9; "Property Group Description"; Text[30])
        {

            CalcFormula = lookup("BET FN Property Groups".Description where(Code = field("Property Group")));
            Caption = 'Property Group Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Property Group Description.';
        }
        field(10; "Property Group Description 2"; Text[30])
        {

            CalcFormula = lookup("BET FN Property Definition".Description where(Property = field(Property)));
            Caption = 'Property Group Description 2';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Property Group Description 2.';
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

