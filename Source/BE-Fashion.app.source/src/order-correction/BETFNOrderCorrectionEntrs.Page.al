/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5079264 "BET FN Order Correction Entrs"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Correction Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posting Order Cor Ent";

    layout
    {
        area(Content)
        {
            repeater(Control5079216)
            {
                ShowCaption = false;
                field("Source Document No."; Rec."Source Document No.")
                {
                    ToolTip = 'Specifies the Source Document No.';
                }
                field("Source Document Line No."; Rec."Source Document Line No.")
                {
                    ToolTip = 'Specifies the Source Document Line No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    DecimalPlaces = 0 : 3;
                }
                field("Substitute Item No."; Rec."Substitute Item No.")
                {
                    ToolTip = 'Specifies the Substitute Item No.';
                }
                field("Substitute Colour"; Rec."Substitute Colour")
                {
                    ToolTip = 'Specifies the Substitute Colour.';
                }
                field("Substitute Size Run"; Rec."Substitute Size Run")
                {
                    ToolTip = 'Specifies the Substitute Size Run.';
                }
                field("Substitute Size"; Rec."Substitute Size")
                {
                    ToolTip = 'Specifies the Substitute Size.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Show Document")
            {
                Caption = 'Show Document';
                ToolTip = 'Show Document';
                Image = Document;

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.ShowDocumentofCorrEntry(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Show Document_Promoted"; "Show Document")
                {
                }
            }
        }
    }
}

