/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079325 "BET FN Commission Line"
{
    // [commission]

    Caption = 'Commission Code Line';
    DrillDownPageID = "BET FN Commission Lines";
    LookupPageID = "BET FN Commission Lines";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Commission Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            NotBlank = true;
            TableRelation = "BET FN Commission".Code;
        }
        field(2; "Minimum Amount (Document)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Minimum Amount';
        }
        field(3; "Commission %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Commission %';
        }
        field(4; "Maximum Line Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Maximum Discount %';
        }
    }

    keys
    {
        key(Key1; "Commission Code", "Minimum Amount (Document)", "Maximum Line Discount %")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

