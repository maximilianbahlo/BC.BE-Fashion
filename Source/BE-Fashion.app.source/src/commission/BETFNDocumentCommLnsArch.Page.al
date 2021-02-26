/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232631 "BET FN Document Comm Lns Arch"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Line No.';
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent Name.';
                }
                field("Version No."; Rec."Version No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Version No.';
                }
                field("Doc. No. Occurrence"; Rec."Doc. No. Occurrence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Doc. No. Occurrence.';
                }
                field("Main Agent"; Rec."Main Agent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Agent.';
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Code.';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission %.';
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Commission.';
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission %.';
                }
                field("Original Commission Code"; Rec."Original Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission Code.';
                }
                field("Changed by"; Rec."Changed by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the changing user.';
                }
                field("Changing Date"; Rec."Changing Date")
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

