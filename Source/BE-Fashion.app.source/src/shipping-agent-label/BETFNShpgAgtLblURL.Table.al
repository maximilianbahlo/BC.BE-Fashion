/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
table 5079266 "BET FN Shpg Agt Lbl URL"
{
    Caption = 'Shipping Agent Label URL';
    DrillDownPageID = "BET FN Shpg Agt Lbl URL";
    LookupPageID = "BET FN Shpg Agt Lbl URL";
    DataClassification = CustomerContent;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    fields
    {
        field(10; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(20; URL; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'URL';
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

