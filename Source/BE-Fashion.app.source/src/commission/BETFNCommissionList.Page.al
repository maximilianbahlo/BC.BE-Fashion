/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5079325 "BET FN Commission List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Commission List';
    PageType = List;
    SourceTable = "BET FN Commission";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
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
                    ToolTip = 'Lines';
                    Image = ViewDocumentLine;
                    RunObject = page "BET FN Commission Lines";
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

