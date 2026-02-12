/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
page 5079299 "BET FN Transport Medium"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Transport Medium';
    PageType = List;
    SourceTable = "BET FN Transport Medium";
    ObsoleteReason = '#35376 - Transport Medium not used anymore';
    ObsoleteTag = '25.1';
    ObsoleteState = Pending;


    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079205; Links)
            {
            }
            systempart(Control5079206; MyNotes)
            {
            }
        }
    }

    actions
    {
    }
}

