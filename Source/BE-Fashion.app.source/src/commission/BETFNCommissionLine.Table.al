/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079325 "BET FN Commission Line"
{
    // [commission]

    Caption = 'Commission Code Line';
    DrillDownPageId = "BET FN Commission Lines";
    LookupPageId = "BET FN Commission Lines";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Commission Code"; Code[10])
        {
            Caption = 'Commission Code';
            NotBlank = true;
            TableRelation = "BET FN Commission".Code;
        }
        field(2; "Minimum Amount (Document)"; Decimal)
        {
            Caption = 'Minimum Amount';
        }
        field(3; "Commission %"; Decimal)
        {
            Caption = 'Commission %';
        }
        field(4; "Maximum Line Discount %"; Decimal)
        {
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

