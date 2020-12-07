/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5138717 "BET FN Sample Type"
{
    ApplicationArea = All;
    Caption = 'Sample Type';
    PageType = List;
    SourceTable = "BET FN Sample Type";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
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
                field("Sample Order Type"; Rec."Sample Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sample Order Type.';
                }
                field("Order Type Code"; Rec."Order Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type Code.';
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

