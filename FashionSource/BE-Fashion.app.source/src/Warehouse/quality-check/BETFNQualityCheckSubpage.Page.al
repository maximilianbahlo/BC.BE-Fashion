/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232672 "BET FN Quality Check Subpage"
{

    AutoSplitKey = true;
    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Quality Check Line";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Quality Check Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                FreezeColumn = "Qty. Received";
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                }
                field("Colour Text"; Rec."Colour Text")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field("Comments Exists"; Rec."Comments Exists")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                }
                field("Qty. Received"; Rec."Qty. Received")
                {
                }
                field("Quality Check Type"; Rec."Quality Check Type")
                {
                }
                field("No. of Check Lines"; Rec."No. of Check Lines")
                {
                }
                field("No. of Lines to Check"; Rec."No. of Lines to Check")
                {
                }
                field("Gross Weight in kg"; Rec."Gross Weight in kg")
                {
                }
                field("Net Weight in kg"; Rec."Net Weight in kg")
                {
                    Editable = false;
                }
                field("Short Comment"; Rec."Short Comment")
                {
                }
                field("Neg. Adjustment Posted"; Rec."Neg. Adjustment Posted")
                {
                    Editable = false;
                }
                field("Post Neg. Adjustment"; Rec."Post Neg. Adjustment")
                {
                    Editable = false;
                }
                field("Qty. Neg. Adjustment"; Rec."Qty. Neg. Adjustment")
                {
                }
                field("Neg. Adj. Reason Code"; Rec."Neg. Adj. Reason Code")
                {
                }
                field("Neg. Adj. Reason Descr."; Rec."Neg. Adj. Reason Descr.")
                {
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

