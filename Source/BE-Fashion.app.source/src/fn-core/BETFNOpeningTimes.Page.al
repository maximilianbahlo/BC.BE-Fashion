/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079265 "BET FN Opening Times"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Opening Times';
    DataCaptionFields = "Location Code";
    PageType = List;
    SourceTable = "BET FN Opening Times";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Weekday; Weekday)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weekday.';
                }
                field("Start Date"; "Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Visible = false;
                }
                field("Open from"; "Open from")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the opening time.';
                }
                field("Open till"; "Open till")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the closing time.';
                }
                field("Open from (2)"; "Open from (2)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the opening time (2).';
                    Visible = false;
                }
                field("Open till (2)"; "Open till (2)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the closing time (2).';
                    Visible = false;
                }
                field(Hours; Hours)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the opening hours.';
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

