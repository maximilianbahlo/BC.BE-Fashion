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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                FreezeColumn = "Qty. Received";
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Colour Text"; Rec."Colour Text")
                {
                    ToolTip = 'Specifies the Colour Text.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Editable = false;
                }
                field("Comments Exists"; Rec."Comments Exists")
                {
                    ToolTip = 'Specifies if comments exist.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    Editable = false;
                }
                field("Qty. Received"; Rec."Qty. Received")
                {
                    ToolTip = 'Specifies the received quantity.';
                }
                field("Quality Check Type"; Rec."Quality Check Type")
                {
                    ToolTip = 'Specifies the Quality Check Type.';
                }
                field("No. of Check Lines"; Rec."No. of Check Lines")
                {
                    ToolTip = 'Specifies the number of Check Lines.';
                }
                field("No. of Lines to Check"; Rec."No. of Lines to Check")
                {
                    ToolTip = 'Specifies the number of Lines to Check.';
                }
                field("Gross Weight in kg"; Rec."Gross Weight in kg")
                {
                    ToolTip = 'Specifies the Gross Weight in kg.';
                }
                field("Net Weight in kg"; Rec."Net Weight in kg")
                {
                    ToolTip = 'Specifies the Net Weight in kg.';
                    Editable = false;
                }
                field("Short Comment"; Rec."Short Comment")
                {
                    ToolTip = 'Specifies the Short Comment.';
                }
                field("Neg. Adjustment Posted"; Rec."Neg. Adjustment Posted")
                {
                    ToolTip = 'Specifies if a negative adjustment was posted.';
                    Editable = false;
                }
                field("Post Neg. Adjustment"; Rec."Post Neg. Adjustment")
                {
                    ToolTip = 'Specifies if a negative adjustment will be posted.';
                    Editable = false;
                }
                field("Qty. Neg. Adjustment"; Rec."Qty. Neg. Adjustment")
                {
                    ToolTip = 'Specifies the quantity for a negative adjustment.';
                }
                field("Neg. Adj. Reason Code"; Rec."Neg. Adj. Reason Code")
                {
                    ToolTip = 'Specifies the Reason Code for posting a negative adjustment.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Neg. Adj. Reason Descr."; Rec."Neg. Adj. Reason Descr.")
                {
                    ToolTip = 'Specifies the Reason Code Description.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action(PostNegAdj)
                {
                    Caption = 'Post neg. Adjustment';
                    ToolTip = 'Post neg. Adjustment';
                    Image = PostDocument;

                    trigger OnAction()
                    var
                        QualityCheckHeader_LT: Record "BET FN Quality Check Header";
                        PostWhseReceiptQuality_LC: Codeunit "BET FN Posting Whse Rcpt Qlty";
                    begin
                        QualityCheckHeader_LT.Get(Rec."Document No.");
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
                    Caption = 'Comments';
                    ToolTip = 'Comments';
                    Image = ViewComments;
                    RunObject = page "BET FN Quality Check Comments";
                    RunPageLink = "No." = field("Document No."),
                                  "Document Line No." = field("Line No.");
                }
            }
        }
    }
}

