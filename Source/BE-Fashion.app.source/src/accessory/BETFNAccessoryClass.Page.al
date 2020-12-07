/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5138720 "BET FN Accessory Class"
{
    ApplicationArea = All;
    Caption = 'Accessory Classe';
    PageType = List;
    SourceTable = "BET FN Accessory Class";
    UsageCategory = Administration;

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
    }
}

//#pragma implicitwith restore

