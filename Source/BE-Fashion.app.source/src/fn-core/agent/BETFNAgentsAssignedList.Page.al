/// <summary>
/// [agent]
/// Modules: 
/// </summary>
page 5232633 "BET FN Agents Assigned List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Agents Assigned';
    PageType = List;
    SourceTable = "BET FN Agents Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Main Agent No."; Rec."Main Agent No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the Main Agent No.';
                }
                field("Sub Agent No."; Rec."Sub Agent No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sub Agent No.';
                }
                field("Name (Sub Agent)"; Rec."Name (Sub Agent)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Name (Sub Agent).';
                }
                field("Commission Code (Sub Agent)"; Rec."Commission Code (Sub Agent)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Commission Code (Sub Agent).';
                }
                field("Commission % (Sub Agent)"; Rec."Commission % (Sub Agent)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Commission % (Sub Agent).';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079208; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079207; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

