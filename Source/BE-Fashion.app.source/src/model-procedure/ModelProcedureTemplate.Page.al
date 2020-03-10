page 5138683 "Model Procedure Template"
{
    Caption = 'Model Procedur Template';
    PageType = List;
    SourceTable = "Model Procedure Template";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Process Chain Type"; "Process Chain Type")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Template")
            {
                Caption = '&Template';
                action(Tasks)
                {
                    Caption = 'Tasks';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Model Procedure Template Line";
                    RunPageLink = Code = FIELD(Code);
                    RunPageView = SORTING(Code);
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

