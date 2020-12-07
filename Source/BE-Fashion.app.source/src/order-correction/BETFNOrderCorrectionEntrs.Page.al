/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5079264 "BET FN Order Correction Entrs"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Correction Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posting Order Cor Ent";

    layout
    {
        area(content)
        {
            repeater(Control5079216)
            {
                ShowCaption = false;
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
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    DecimalPlaces = 0 : 3;
                }
                field("Substitute Item No."; "Substitute Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Item No.';
                }
                field("Substitute Colour"; "Substitute Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Colour.';
                }
                field("Substitute Size Run"; "Substitute Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Size Run.';
                }
                field("Substitute Size"; "Substitute Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Size.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Show Document")
            {
                ApplicationArea = All;
                Caption = 'Show Document';
                Tooltip = 'Show Document';
                Image = Document;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.ShowDocumentofCorrEntry(Rec);
                end;
            }
        }
    }
}

