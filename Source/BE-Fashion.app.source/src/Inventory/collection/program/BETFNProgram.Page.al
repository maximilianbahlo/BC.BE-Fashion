/// <summary>
/// [program]
/// Modules: 
/// </summary>
page 5079228 "BET FN Program"
{
    ApplicationArea = All;
    Caption = 'Program';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Program";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                    Visible = false;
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

