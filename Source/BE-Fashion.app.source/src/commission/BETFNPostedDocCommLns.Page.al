/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232632 "BET FN Posted Doc Comm Lns"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Posted Document Commission Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posted Document Comm Ln";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source Document Type"; "Source Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Type.';
                }
                field("Source Document No."; "Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                }
                field("Source Document Line No."; "Source Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Line No.';
                }
                field("Agent No."; "Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("Agent Name"; "Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent Name.';
                }
                field("Main Agent"; "Main Agent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Agent.';
                }
                field("Posted Document No."; "Posted Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Document No.';
                }
                field("Posted Document Line No."; "Posted Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Document Line No.';
                }
                field("Commission Code"; "Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Code.';
                }
                field("Commission %"; "Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission.';
                }
                field("Manual Commission"; "Manual Commission")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Commission.';
                }
                field("Original Commission %"; "Original Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission.';
                }
                field("Original Commission Code"; "Original Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission Code.';
                }
                field("Changed by"; "Changed by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Changed by.';
                }
                field("Changing Date"; "Changing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Changing Date.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079211; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

