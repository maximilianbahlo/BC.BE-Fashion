page 5232672 "Quality Check Subpage"
{
    // BEDAV SF 26.07.16 #725

    AutoSplitKey = true;
    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Quality Check Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                FreezeColumn = "Qty. Received";
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                }
                field("Colour Text"; "Colour Text")
                {
                }
                field("Colour Blob"; "Colour Blob")
                {
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field("Comments Exists"; "Comments Exists")
                {
                }
                field(Quantity; Quantity)
                {
                    Editable = false;
                }
                field("Qty. Received"; "Qty. Received")
                {
                }
                field("Quality Check Type"; "Quality Check Type")
                {
                }
                field("No. of Check Lines"; "No. of Check Lines")
                {
                }
                field("No. of Lines to Check"; "No. of Lines to Check")
                {
                }
                field("Gross Weight in kg"; "Gross Weight in kg")
                {
                }
                field("Net Weight in kg"; "Net Weight in kg")
                {
                    Editable = false;
                }
                field("Short Comment"; "Short Comment")
                {
                }
                field("Neg. Adjustment Posted"; "Neg. Adjustment Posted")
                {
                    Editable = false;
                }
                field("Post Neg. Adjustment"; "Post Neg. Adjustment")
                {
                    Editable = false;
                }
                field("Qty. Neg. Adjustment"; "Qty. Neg. Adjustment")
                {
                }
                field("Neg. Adj. Reason Code"; "Neg. Adj. Reason Code")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Neg. Adj. Reason Descr."; "Neg. Adj. Reason Descr.")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action(PostNegAdj)
                {
                    Caption = 'Post neg. Adjustment';

                    trigger OnAction()
                    var
                        QualityCheckHeader_LT: Record "Quality Check Header";
                        PostWhseReceiptQuality_LC: Codeunit "Post Whse. Receipt Quality";
                    begin
                        QualityCheckHeader_LT.Get("Document No.");
                        Clear(PostWhseReceiptQuality_LC);
                        PostWhseReceiptQuality_LC.PostNegAdjustments(QualityCheckHeader_LT);
                    end;
                }
            }
            group(Lines)
            {
                Caption = 'Lines';
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Quality Check Comments";
                    RunPageLink = "No." = FIELD("Document No."),
                                  "Document Line No." = FIELD("Line No.");
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalcFields("Colour Blob")
    end;
}

