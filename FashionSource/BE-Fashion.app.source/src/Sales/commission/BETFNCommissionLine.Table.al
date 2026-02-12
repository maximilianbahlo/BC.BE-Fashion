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
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    ObsoleteState = Pending;
    ObsoleteReason = '#35780: Change in Primary KeyThe table "BET FN Commission Line" is no longer used. Use the "BET FN Commission Line 2" table instead.';
    ObsoleteTag = '26.2';

    fields
    {
#pragma warning disable LC0076
        field(1; "Commission Code"; Code[10])
#pragma warning restore LC0076
        {
            Caption = 'Commission Code';
            NotBlank = true;
            TableRelation = "BET FN Commission".Code;
            ToolTip = 'Specifies the Commission Code.';
        }
        field(2; "Minimum Amount (Document)"; Decimal)
        {
            Caption = 'Minimum Amount';
            ToolTip = 'Specifies the Minimum Amount.';
        }
        field(3; "Commission %"; Decimal)
        {
            Caption = 'Commission %';
            ToolTip = 'Specifies the Commission.';
        }
        field(4; "Maximum Line Discount %"; Decimal)
        {
            Caption = 'Maximum Discount %';
            ToolTip = 'Specifies the Maximum Line Discount.';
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

