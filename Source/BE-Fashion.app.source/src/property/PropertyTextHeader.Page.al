page 5138706 "Property Text Header"
{
    Caption = 'Property Text';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Property Text Header";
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
                field(Textclass; Textclass)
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
            group("&Description")
            {
                Caption = '&Description';
                action("&Lines")
                {
                    Caption = '&Lines';
                    Image = GetLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Property Text Line";
                    RunPageLink = "Text Code" = FIELD(Code);
                    RunPageView = SORTING("Text Code", "Line No.");
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

