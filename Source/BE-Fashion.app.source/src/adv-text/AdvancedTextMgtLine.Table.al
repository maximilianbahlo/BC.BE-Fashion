table 5232601 "Advanced Text Mgt. Line"
{
    // BEDAV TJ 20.06.13 Weiterentwicklung Textbausteine NAV-Standard

    Caption = 'Text Management Line';

    fields
    {
        field(1; "Advanced Text Mgt. No."; BigInteger)
        {
            Caption = 'Advanced Text Management No.';
            TableRelation = "Advanced Text Mgt. Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Text; Text[250])
        {
            Caption = 'Text';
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

