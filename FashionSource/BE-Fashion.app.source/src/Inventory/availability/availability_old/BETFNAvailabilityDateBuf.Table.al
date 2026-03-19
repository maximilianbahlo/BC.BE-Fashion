/// <summary>
/// [availability]
/// Modules: 
/// </summary>
table 5079307 "BET FN Availability Date Buf"
{
    Caption = 'Date Buffer';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(2; "First of week"; Date)
        {
            Caption = 'First of week';
        }
        field(3; "Last of week"; Date)
        {
            Caption = 'Last of week';
        }
        field(4; "Calendar Week"; Integer)
        {
            Caption = 'Calendar Week';
        }
        field(5; Monday; Date)
        {
            Caption = 'Monday';
        }
        field(6; Tuesday; Date)
        {
            Caption = 'Tuesday';
        }
        field(7; Wednesday; Date)
        {
            Caption = 'Wednesday';
        }
        field(8; Thursday; Date)
        {
            Caption = 'Thursday';
        }
        field(9; Friday; Date)
        {
            Caption = 'Friday';
        }
        field(10; Saturday; Date)
        {
            Caption = 'Saturday';
        }
        field(11; Sunday; Date)
        {
            Caption = 'Sunday';
        }
        field(20; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(21; Plan; Boolean)
        {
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

