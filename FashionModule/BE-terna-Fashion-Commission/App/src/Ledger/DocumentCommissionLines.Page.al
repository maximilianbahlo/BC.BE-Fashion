namespace BeTerna.Fashion.Commission.Ledger;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5595085 DocumentCommissionLines
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Document Commission Lines';
    PageType = List;
    SourceTable = DocumentCommissionLine;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Agent No."; Rec."Agent No.")
                {
                    Editable = false;
                }
                field("Agent Name"; Rec."Agent Name")
                {
                }
                field("Main Agent"; Rec."Main Agent")
                {
                }
                field("Commission Code"; Rec."Commission Code 20")
                {
                    Editable = EditableState;
                }
                field("Commission %"; Rec."Commission Rate")
                {
                    Editable = EditableState;
                }
                field("Calculated Commission %"; Rec."Calculated Commission Rate")
                {
                    Editable = false;
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    Editable = false;
                }
                field("Original Commission %"; Rec."Original Commission Rate")
                {
                    Editable = EditableState;
                }
                field("Original Commission Code"; Rec."Original Commission Code 20")
                {
                    Editable = false;
                }
                field("Changed by"; Rec."Changed by")
                {
                    Editable = false;
                }
                field("Changing Date"; Rec."Changing Date")
                {
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    Editable = false;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    Editable = false;
                }
                field("Discount Amount"; Rec."Discount Amount")
                {
                    Editable = false;
                }
                field("Base Amount"; Rec."Base Amount")
                {
                    Editable = false;
                }
                field("Commission Amount"; Rec."Commission Amount")
                {
                    Editable = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Editable = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Editable = false;
                }
                field("Manually Created Line"; Rec."Manually Created Line")
                {
                    Editable = false;
                }
                field("Manually Created Line by"; Rec."Manually Created Line by")
                {
                    Editable = false;
                }
                field("Manually Created Line at"; Rec."Manually Created Line at")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = false;
            }
            systempart(Control5079207; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        EditableState := Rec.Status = Rec.Status::Open;
    end;

    var
        EditableState: Boolean;
}

