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
        area(Content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ToolTip = 'Specifies the Document Line No.';
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ToolTip = 'Specifies the Agent No.';
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    ToolTip = 'Specifies the Agent Name.';
                }
                field("Version No."; Rec."Version No.")
                {
                    ToolTip = 'Specifies the Version No.';
                }
                field("Doc. No. Occurrence"; Rec."Doc. No. Occurrence")
                {
                    ToolTip = 'Specifies the Doc. No. Occurrence.';
                }
                field("Main Agent"; Rec."Main Agent")
                {
                    ToolTip = 'Specifies the Main Agent.';
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    ToolTip = 'Specifies the Commission Code.';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the Commission %.';
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    ToolTip = 'Specifies the Manual Commission.';
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                    ToolTip = 'Specifies the Original Commission %.';
                }
                field("Original Commission Code"; Rec."Original Commission Code")
                {
                    ToolTip = 'Specifies the Original Commission Code.';
                }
                field("Changed by"; Rec."Changed by")
                {
                    ToolTip = 'Specifies the changing user.';
                }
                field("Changing Date"; Rec."Changing Date")
                {
                    ToolTip = 'Specifies the Changing Date.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079218; Links)
            {
                Visible = false;
            }
            systempart(Control5079217; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

