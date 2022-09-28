/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
page 5079434 "BET FN Shpg Agt Lbl URL"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Shipping Agent Label URL';
    PageType = List;
    SourceTable = "BET FN Shpg Agt Lbl URL";
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(URL; Rec.URL)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the URL.';
                    ExtendedDatatype = URL;
                }
            }
        }
    }

    actions
    {
    }
}

