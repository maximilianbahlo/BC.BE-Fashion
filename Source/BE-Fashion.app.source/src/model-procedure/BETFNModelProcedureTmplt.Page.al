/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5138683 "BET FN Model Procedure Tmplt"
{
    ApplicationArea = All;
    Caption = 'Model Procedur Template';
    PageType = List;
    SourceTable = "BET FN Model Procedure Tmplt";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Process Chain Type"; Rec."Process Chain Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Process Chain Type.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Tasks';
                    Tooltip = 'Tasks';
                    Image = View;
                    RunObject = Page "BET FN Model Proc Tmplt Ln";
                    RunPageLink = Code = FIELD(Code);
                    RunPageView = SORTING(Code);
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Tasks_Promoted; Tasks)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

