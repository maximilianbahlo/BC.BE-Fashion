table 5079325 "Commission Line"
{
    // Fashion PROV

    Caption = 'Commission Code Line';
    DrillDownPageID = "Commission Lines";
    LookupPageID = "Commission Lines";

    fields
    {
        field(1; "Commission Code"; Code[10])
        {
            Caption = 'Commission Code';
            NotBlank = true;
            TableRelation = Commission.Code;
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

