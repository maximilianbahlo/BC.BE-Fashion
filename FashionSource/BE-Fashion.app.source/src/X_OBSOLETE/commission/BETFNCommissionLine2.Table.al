/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5138730 "BET FN Commission Line 2"
{
    // [commission]
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - replaced by table "Commission Line" in the BE-terna Fashion Commission app, the data is copied on install (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    Caption = 'Commission Code Line';
    DrillDownPageId = "BET FN Commission Lines 2";
    LookupPageId = "BET FN Commission Lines 2";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Commission Code"; Code[20])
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

