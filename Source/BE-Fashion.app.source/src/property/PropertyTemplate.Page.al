page 5138709 "Property Template"
{
    Caption = 'Property Template';
    PageType = List;
    SourceTable = "Property Template";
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
                }
                field(Description; Description)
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
                    Caption = '&Properties';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Property Template Line";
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

