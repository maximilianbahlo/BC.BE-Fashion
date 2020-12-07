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
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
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
                Visible = false;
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
                action("&Properties")
                {
                    ApplicationArea = All;
                    Caption = '&Properties';
                    Tooltip = '&Properties';
                    Image = View;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN Property Template Line";
                    RunPageLink = Code = FIELD(Code);
                    RunPageView = SORTING(Code, "Line No.");
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

