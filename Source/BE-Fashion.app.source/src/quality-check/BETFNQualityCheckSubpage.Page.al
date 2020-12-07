/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232672 "BET FN Quality Check Subpage"
{
    // BEDAV SF 26.07.16 #725

    AutoSplitKey = true;
    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Quality Check Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                FreezeColumn = "Qty. Received";
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Colour Text"; "Colour Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Text.';
                }
                field("Colour Blob"; "Colour Blob")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Blob.';
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field("Comments Exists"; "Comments Exists")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if comments exist.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Editable = false;
                }
                field("Qty. Received"; "Qty. Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the received quantity.';
                }
                field("Quality Check Type"; "Quality Check Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Type.';
                }
                field("No. of Check Lines"; "No. of Check Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Check Lines.';
                }
                field("No. of Lines to Check"; "No. of Lines to Check")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Lines to Check.';
                }
                field("Gross Weight in kg"; "Gross Weight in kg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Weight in kg.';
                }
                field("Net Weight in kg"; "Net Weight in kg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Weight in kg.';
                    Editable = false;
                }
                field("Short Comment"; "Short Comment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Short Comment.';
                }
                field("Neg. Adjustment Posted"; "Neg. Adjustment Posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a negative adjustment was posted.';
                    Editable = false;
                }
                field("Post Neg. Adjustment"; "Post Neg. Adjustment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a negative adjustment will be posted.';
                    Editable = false;
                }
                field("Qty. Neg. Adjustment"; "Qty. Neg. Adjustment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity for a negative adjustment.';
                }
                field("Neg. Adj. Reason Code"; "Neg. Adj. Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code for posting a negative adjustment.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Neg. Adj. Reason Descr."; "Neg. Adj. Reason Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code Description.';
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
                    ApplicationArea = All;
                    Caption = 'Post neg. Adjustment';
                    Tooltip = 'Post neg. Adjustment';
                    Image = PostDocument;

                    trigger OnAction()
                    var
                        QualityCheckHeader_LT: Record "BET FN Quality Check Header";
                        PostWhseReceiptQuality_LC: Codeunit "BET FN Posting Whse Rcpt Qlty";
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
                    ApplicationArea = All;
                    Caption = 'Co&mments';
                    Tooltip = 'Co&mments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    RunObject = Page "BET FN Quality Check Comments";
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

