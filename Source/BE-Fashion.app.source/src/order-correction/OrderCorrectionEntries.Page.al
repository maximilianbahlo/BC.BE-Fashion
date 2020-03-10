page 5079264 "Order Correction Entries"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen

    Caption = 'Correction Entries';
    Editable = false;
    PageType = List;
    SourceTable = "Post. Order Correction Entry";

    layout
    {
        area(content)
        {
            repeater(Control5079216)
            {
                ShowCaption = false;
                field("Source Document No."; "Source Document No.")
                {
                }
                field("Source Document Line No."; "Source Document Line No.")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field(Type; Type)
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field(Colour; Colour)
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field(Quantity; Quantity)
                {
                    DecimalPlaces = 0 : 3;
                }
                field("Substitute Item No."; "Substitute Item No.")
                {
                }
                field("Substitute Colour"; "Substitute Colour")
                {
                }
                field("Substitute Size Run"; "Substitute Size Run")
                {
                }
                field("Substitute Size"; "Substitute Size")
                {
                }
            }
        }
        area(factboxes)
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
        area(processing)
        {
            action("Show Document")
            {
                Caption = 'Show Document';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                begin
                    OrderCorrectionMgt_LC.ShowDocumentofCorrEntry(Rec);
                end;
            }
        }
    }
}

