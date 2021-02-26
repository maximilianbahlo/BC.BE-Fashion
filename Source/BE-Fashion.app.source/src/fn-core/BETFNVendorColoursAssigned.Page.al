/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5407656 "BET FN Vendor Colours Assigned"
{
    // BEDAV USC 14.10.15

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Assigned Vendor Colours';
    PageType = List;
    SourceTable = "BET FN Vendor Colours Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                    Visible = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Colour Code"; Rec."Vendor Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Code.';
                }
                field("Vendor Colour Description"; Rec."Vendor Colour Description")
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

