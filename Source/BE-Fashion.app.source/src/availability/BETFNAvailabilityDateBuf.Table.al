/// <summary>
/// [availability]
/// Modules: 
/// </summary>
table 5079307 "BET FN Availability Date Buf"
{
    Caption = 'Date Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Date; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(2; "First of week"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First of week';
        }
        field(3; "Last of week"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last of week';
        }
        field(4; "Calendar Week"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Calendar Week';
        }
        field(5; Monday; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Monday';
        }
        field(6; Tuesday; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Tuesday';
        }
        field(7; Wednesday; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Wednesday';
        }
        field(8; Thursday; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Thursday';
        }
        field(9; Friday; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Friday';
        }
        field(10; Saturday; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Saturday';
        }
        field(11; Sunday; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sunday';
        }
        field(20; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(21; Plan; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan';
        }
    }

    keys
    {
        key(Key1; Date)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

