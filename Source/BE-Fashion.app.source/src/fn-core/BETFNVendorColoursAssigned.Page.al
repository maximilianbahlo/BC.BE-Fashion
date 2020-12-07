/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5407656 "BET FN Vendor Colours Assigned"
{
    // BEDAV USC 14.10.15

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Assigned Vendor Colours';
    PageType = List;
    SourceTable = "BET FN Vendor Colours Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                    Visible = false;
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Colour Code"; "Vendor Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Code.';
                }
                field("Vendor Colour Description"; "Vendor Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Description.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079209; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079208; Notes)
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

