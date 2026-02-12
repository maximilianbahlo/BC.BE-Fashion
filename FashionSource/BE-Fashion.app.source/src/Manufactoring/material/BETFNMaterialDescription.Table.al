/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138703 "BET FN Material Description"
{

    Caption = 'Material Description';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Source Code"; Code[30])
        {
            Caption = 'Source Code';
            TableRelation = if (Type = const(Material)) "BET FN Material"
            else
            if (Type = const(Accessoire)) "BET FN Accessory";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Text; Text[80])
        {
            Caption = 'Text';
            ToolTip = 'Specifies the Description.';
        }
        field(4; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Material,Accessoire';
            OptionMembers = Material,Accessoire;
        }
    }

    keys
    {
        key(Key1; Type, "Source Code", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

}

