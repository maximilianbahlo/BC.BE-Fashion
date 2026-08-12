/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079265 "BET FN Opening Times"
{
    AccessByPermission = tabledata "BET FN Opening Times" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Opening Times';
    DataCaptionFields = "Location Code";
    PageType = List;
    SourceTable = "BET FN Opening Times";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Location Code"; Rec."Location Code")
                {
                }
                field(Weekday; Rec.Weekday)
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                    Visible = false;
                }
                field("Open from"; Rec."Open from")
                {
                }
                field("Open till"; Rec."Open till")
                {
                }
                field("Open from (2)"; Rec."Open from (2)")
                {
                    Visible = false;
                }
                field("Open till (2)"; Rec."Open till (2)")
                {
                    Visible = false;
                }
                field(Hours; Rec.Hours)
                {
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

