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
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Process Chain Type"; Rec."Process Chain Type")
                {
                    ToolTip = 'Specifies the Process Chain Type.';
                }
            }
        }
        area(FactBoxes)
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
        area(Navigation)
        {
            group("&Template")
            {
                Caption = 'Template';
                action(Tasks)
                {
                    Caption = 'Tasks';
                    ToolTip = 'Tasks';
                    Image = View;
                    RunObject = page "BET FN Model Proc Tmplt Ln";
                    RunPageLink = Code = field(Code);
                    RunPageView = sorting(Code);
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

