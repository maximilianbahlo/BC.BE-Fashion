/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138636 "BET FN Financial Year"
{
    Caption = 'Financial Year';
    DrillDownPageID = "BET FN Financial Year";
    LookupPageID = "BET FN Financial Year";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            Description = 'PK';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(11; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(12; "Reference Period"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference Period';
            TableRelation = "BET FN Financial Year";
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

