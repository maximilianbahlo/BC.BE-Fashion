namespace BeTerna.Fashion.Commission.Setup;

using BeTerna.Fashion.Commission;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5595078 CommissionList
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Commission List';
    PageType = List;
    SourceTable = "Commission";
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
                field("Validity Date Type"; Rec."Validity Date Type")
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = false;
            }
            systempart(Control5079205; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Commission)
            {
                Caption = 'Commission';
                action(Lines)
                {
                    Caption = 'Lines';
                    ToolTip = 'View the commission lines for the selected commission code.';
                    Image = ViewDocumentLine;
                    RunObject = page CommissionLines;
                    RunPageLink = "Commission Code" = field(Code);
                    RunPageMode = View;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Lines_Promoted; Lines)
                {
                }
            }
        }
    }
}

