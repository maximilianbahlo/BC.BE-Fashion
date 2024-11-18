/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079241 "BET FN Price Class Rngs"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Price Class Ranges';
    DataCaptionFields = "Price Class Code";
    PageType = List;
    SourceTable = "BET FN Price Class Rngs";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Price Class Code"; Rec."Price Class Code")
                {
                    ToolTip = 'Specifies the Price Class Code.';
                    Visible = false;
                }
                field("Area"; Rec.Area)
                {
                    ToolTip = 'Specifies the Area.';
                    Visible = false;
                }
                field("From Price"; Rec."From Price")
                {
                    ToolTip = 'Specifies the start of the price range.';
                }
                field("To Price"; Rec."To Price")
                {
                    ToolTip = 'Specifies the end of the price range.';
                }
                field("Price Class Range Sign"; Rec."Price Class Range Sign")
                {
                    ToolTip = 'Specifies the Price Class Sign.';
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
    }
}

