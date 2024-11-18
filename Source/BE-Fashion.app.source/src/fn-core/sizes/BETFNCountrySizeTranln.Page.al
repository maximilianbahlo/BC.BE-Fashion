/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079464 "BET FN Country Size Tranln"
{
    ApplicationArea = All;
    Caption = 'Size Run Country Translation';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Country Size Tranln";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("Country Code"; Rec."Country Code")
                {
                    ToolTip = 'Specifies the Country Code.';
                }
                field("Reference Size"; Rec."Reference Size")
                {
                    ToolTip = 'Specifies the Reference Size.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
            }
        }
    }

    actions
    {
    }
}

