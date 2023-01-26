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
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079208; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079205; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Commission)
            {
                Caption = 'Commission';
                action(Lines)
                {
                    ApplicationArea = All;
                    Caption = 'Lines';
                    Tooltip = 'Lines';
                    Image = ViewDocumentLine;
                    RunObject = Page "BET FN Commission Lines";
                    RunPageLink = "Commission Code" = FIELD(Code);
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

