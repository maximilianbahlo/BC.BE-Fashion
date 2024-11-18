/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079265 "BET FN Opening Times"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Opening Times';
    DataCaptionFields = "Location Code";
    PageType = List;
    SourceTable = "BET FN Opening Times";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field(Weekday; Rec.Weekday)
                {
                    ToolTip = 'Specifies the Weekday.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the Start Date.';
                    Visible = false;
                }
                field("Open from"; Rec."Open from")
                {
                    ToolTip = 'Specifies the opening time.';
                }
                field("Open till"; Rec."Open till")
                {
                    ToolTip = 'Specifies the closing time.';
                }
                field("Open from (2)"; Rec."Open from (2)")
                {
                    ToolTip = 'Specifies the opening time (2).';
                    Visible = false;
                }
                field("Open till (2)"; Rec."Open till (2)")
                {
                    ToolTip = 'Specifies the closing time (2).';
                    Visible = false;
                }
                field(Hours; Rec.Hours)
                {
                    ToolTip = 'Specifies the opening hours.';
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

