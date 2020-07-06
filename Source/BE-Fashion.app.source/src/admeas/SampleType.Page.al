page 5138717 "Sample Type"
{
    Caption = 'Sample Type';
    PageType = List;
    SourceTable = "Sample Type";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Sample Order Type"; "Sample Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sample Order Type.';
                }
                field("Order Type Code"; "Order Type Code")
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

