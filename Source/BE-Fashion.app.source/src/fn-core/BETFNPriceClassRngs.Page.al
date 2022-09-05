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
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Price Class Code"; Rec."Price Class Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Class Code.';
                    Visible = false;
                }
                field("Area"; Rec.Area)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Area.';
                    Visible = false;
                }
                field("From Price"; Rec."From Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the start of the price range.';
                }
                field("To Price"; Rec."To Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the end of the price range.';
                }
                field("Price Class Sign"; Rec."Price Class Sign")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Class Sign.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'v20 #18474 field wil be replaced by new field Price Class Range Sign';
                    ObsoleteTag = '20.2';
                }
                field("Price Class Range Sign"; Rec."Price Class Range Sign")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Class Sign.';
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
    }
}

