/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5138683 "Model Procedure Template"
{
    ApplicationArea = All;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Process Chain Type"; "Process Chain Type")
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
                    Promoted = true;
                    PromotedOnly = true;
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

