/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5407602 "BET FN Order Cor Comments"
{
    AutoSplitKey = true;
    Caption = 'Order Correction Comment Sheet';
    DataCaptionFields = "Document Type", "No.";
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = List;
    SourceTable = "Sales Comment Line";
    PopulateAllFields = true;
    UsageCategory = None;
    ApplicationArea = Comments;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Date"; Rec."Date")
                {
                }
                field(Comment; Rec.Comment)
                {
                }
                field("BET FN Picking Document"; Rec."BET FN Picking Document")
                {
                }
                field("BET FN Order Confirmation"; Rec."BET FN Order Confirmation")
                {
                }
                field("BET FN Invoice"; Rec."BET FN Invoice")
                {
                }
                field("BET FN Delivery Note"; Rec."BET FN Delivery Note")
                {
                }
                field("BET FN Credit Memo"; Rec."BET FN Credit Memo")
                {
                }
                field("Code"; Rec."Code")
                {
                }
            }
        }
    }
    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.SetUpNewLine();
    end;
}

