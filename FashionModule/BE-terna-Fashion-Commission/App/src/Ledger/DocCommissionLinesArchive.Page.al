namespace BeTerna.Fashion.Commission.Ledger;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5595088 DocCommissionLinesArchive
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Document Commission Lines Archive';
    Editable = false;
    PageType = List;
    SourceTable = DocumentCommissionLnArch;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Source Document Type")
                {
                }
                field("Document No."; Rec."Source Document No.")
                {
                }
                field("Document Line No."; Rec."Source Document Line No.")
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
                field("Commission %"; Rec."Commission rate")
                {
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                }
                field("Original Commission %"; Rec."Original Commission Rate")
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

