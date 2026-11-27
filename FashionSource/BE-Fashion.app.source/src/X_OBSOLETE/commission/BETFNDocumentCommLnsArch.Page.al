/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232631 "BET FN Document Comm Lns Arch"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Document Commission Lines Archive';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Document Comm Ln Arch";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                }
                field("Agent No."; Rec."Agent No.")
                {
                }
                field("Agent Name"; Rec."Agent Name")
                {
                }
                field("Version No."; Rec."Version No.")
                {
                }
                field("Doc. No. Occurrence"; Rec."Doc. No. Occurrence")
                {
                }
                field("Main Agent"; Rec."Main Agent")
                {
                }
                field("Commission Code"; Rec."Commission Code 20")
                {
                }
                field("Commission %"; Rec."Commission %")
                {
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                }
                field("Original Commission Code"; Rec."Original Commission Code 20")
                {
                }
                field("Changed by"; Rec."Changed by")
                {
                }
                field("Changing Date"; Rec."Changing Date")
                {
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

