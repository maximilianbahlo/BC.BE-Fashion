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
        area(content)
        {
            repeater(Group)
            {
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Country Code"; Rec."Country Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Code.';
                }
                field("Reference Size"; Rec."Reference Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference Size.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
    }

    actions
    {
    }
}

