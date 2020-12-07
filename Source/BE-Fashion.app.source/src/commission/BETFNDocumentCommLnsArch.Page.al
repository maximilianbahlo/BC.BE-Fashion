/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232631 "BET FN Document Comm Lns Arch"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Document Commission Lines Archive';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Document Comm Ln Arch";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Document Line No."; "Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Line No.';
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
                field("Version No."; "Version No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Version No.';
                }
                field("Doc. No. Occurrence"; "Doc. No. Occurrence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Doc. No. Occurrence.';
                }
                field("Main Agent"; "Main Agent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Agent.';
                }
                field("Commission Code"; "Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Code.';
                }
                field("Commission %"; "Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission %.';
                }
                field("Manual Commission"; "Manual Commission")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Commission.';
                }
                field("Original Commission %"; "Original Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission %.';
                }
                field("Original Commission Code"; "Original Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission Code.';
                }
                field("Changed by"; "Changed by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the changing user.';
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
            systempart(Control5079218; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079217; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

