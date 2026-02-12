/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232601 "BET FN Advanced Text Mgt Ln"
{

    Caption = 'Text Management Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Advanced Text Mgt. No."; BigInteger)
        {
            Caption = 'Advanced Text Management No.';
            TableRelation = "BET FN Advanced Text Mgt Hdr";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Text; Text[250])
        {
            Caption = 'Text';
            ToolTip = 'Specifies the Text.';
        }
        field(4; "Change Date"; Date)
        {
            Caption = 'Change Date';
        }
        field(5; "Change Time"; Time)
        {
            Caption = 'Change Time';
        }
        field(6; "Change User"; Code[50])
        {
            Caption = 'Change User';
        }
    }

    keys
    {
        key(Key1; "Advanced Text Mgt. No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnInsert()
    begin
        "Change Date" := Today();
        "Change Time" := Time();
        "Change User" := BETFNHelpersGeneral.ReturnUserId();
    end;

    trigger OnModify()
    begin
        "Change Date" := Today();
        "Change Time" := Time();
        "Change User" := BETFNHelpersGeneral.ReturnUserId();
    end;
}

