/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079241 "BET FN Price Class Rngs"
{
    AccessByPermission = tabledata "BET FN Price Classification" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Price Class Ranges';
    DataCaptionFields = "Price Class Code";
    PageType = List;
    SourceTable = "BET FN Price Class Rngs";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Price Class Code"; Rec."Price Class Code")
                {
                    Visible = false;
                }
                field("Area"; Rec.Area)
                {
                    Visible = false;
                }
                field("From Price"; Rec."From Price")
                {
                }
                field("To Price"; Rec."To Price")
                {
                }
                field("Price Class Range Sign"; Rec."Price Class Range Sign")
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

