/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138706 "BET FN Property Text Header"
{
    ApplicationArea = All;
    Caption = 'Property Text';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Property Text Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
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
                field(Textclass; Rec.Textclass)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Textclass.';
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
            group("&Description")
            {
                Caption = '&Description';
                action("&Lines")
                {
                    ApplicationArea = All;
                    Caption = '&Lines';
                    Tooltip = '&Lines';
                    Image = GetLines;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN Property Text Line";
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

