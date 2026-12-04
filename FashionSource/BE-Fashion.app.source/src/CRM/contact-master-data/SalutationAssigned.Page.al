/// <summary>
/// [crm]
/// Lists the salutations assigned to a title, opened from the "Titles" page.
/// </summary>
namespace BeTerna.Fashion.CRM;

page 5079442 "Salutation Assigned"
{
    ApplicationArea = All;
    Caption = 'Salutation Assigned';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Salutation Assigned";
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Noble Title"; Rec."Noble Title")
                {
                }
                field("Academic Title"; Rec."Academic Title")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Salutation Code"; Rec."Salutation Code")
                {
                }
                field("Salutation Description"; Rec."Salutation Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}
