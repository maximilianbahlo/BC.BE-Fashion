/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138709 "BET FN Property Template"
{
    ApplicationArea = All;
    Caption = 'Property Template';
    PageType = List;
    SourceTable = "BET FN Property Template";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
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
                Visible = false;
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
                action("&Properties")
                {
                    Caption = 'Properties';
                    ToolTip = 'Properties';
                    Image = View;
                    RunObject = page "BET FN Property Template Line";
                    RunPageLink = Code = field(Code);
                    RunPageView = sorting(Code, "Line No.");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Properties_Promoted"; "&Properties")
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

