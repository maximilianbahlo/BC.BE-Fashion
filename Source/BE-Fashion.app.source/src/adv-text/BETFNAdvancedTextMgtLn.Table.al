/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232601 "BET FN Advanced Text Mgt Ln"
{
    // BEDAV TJ 20.06.13 Weiterentwicklung Textbausteine NAV-Standard

    Caption = 'Text Management Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Advanced Text Mgt. No."; BigInteger)
        {
            DataClassification = CustomerContent;
            Caption = 'Advanced Text Management No.';
            TableRelation = "BET FN Advanced Text Mgt Hdr";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; Text; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(4; "Change Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Date';
        }
        field(5; "Change Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Time';
        }
        field(6; "Change User"; Code[50])
        {
            DataClassification = CustomerContent;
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

    trigger OnInsert()
    begin
        "Change Date" := Today();
        "Change Time" := Time();
        "Change User" := UserId();
    end;

    trigger OnModify()
    begin
        "Change Date" := Today();
        "Change Time" := Time();
        "Change User" := UserId();
    end;
}

