namespace BeTerna.Fashion.Commission.Ledger;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Document;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5595089 PostedDocCommissionLines
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Posted Document Commission Lines';
    Editable = false;
    PageType = List;
    SourceTable = PostedDocCommissionLine;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Source Document Type"; Rec."Source Document Type")
                {
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                }
                field("Source Document Line No."; Rec."Source Document Line No.")
                {
                }
                field("Agent No."; Rec."Agent No.")
                {
                }
                field("Agent Name"; Rec."Agent Name")
                {
                }
                field("Main Agent"; Rec."Main Agent")
                {
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                }
                field("Posted Document Line No."; Rec."Posted Document Line No.")
                {
                }
                field("Commission Code"; Rec."Commission Code 20")
                {
                }
                field("Commission %"; Rec."Commission Rate")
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
            systempart(Control5079211; Links)
            {
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {

            }
        }
    }

    actions
    {
    }
}

