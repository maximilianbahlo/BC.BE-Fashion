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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Country Code"; Rec."Country Code")
                {
                }
                field("Reference Size"; Rec."Reference Size")
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
    }

    actions
    {
    }
}

