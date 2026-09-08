/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5079264 "BET FN Order Correction Entrs"
{
    AccessByPermission = tabledata "BET FN Order Correction Header" = r;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Correction Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posting Order Cor Ent";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079216)
            {
                ShowCaption = false;
                field("Source Document No."; Rec."Source Document No.")
                {
                }
                field("Source Document Line No."; Rec."Source Document Line No.")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Quantity; Rec.Quantity)
                {
                    DecimalPlaces = 0 : 3;
                }
                field("Substitute Item No."; Rec."Substitute Item No.")
                {
                }
                field("Substitute Colour"; Rec."Substitute Colour")
                {
                }
                field("Substitute Size Run"; Rec."Substitute Size Run")
                {
                }
                field("Substitute Size"; Rec."Substitute Size")
                {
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

