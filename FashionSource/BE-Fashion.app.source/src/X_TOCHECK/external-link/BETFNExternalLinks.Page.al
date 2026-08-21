/// <summary>
/// [external-link]
/// Modules: 
/// </summary>
page 5407861 "BET FN External Links"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49903 Pending removal - has no references to other processes within Fashion (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'External Links';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN External Link";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field(Path1; Rec.Path1)
                {
                }
                field(Path2; Rec.Path2)
                {
                }
                field(Path3; Rec.Path3)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079208; MyNotes)
            {
            }
            systempart(Control5079209; Links)
            {
            }
        }
    }

    actions
    {
    }
}

