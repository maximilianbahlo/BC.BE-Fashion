/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079356 "BET FN Stocktaking Depr Div Lt"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Stockt. Depr. Division';
    CardPageId = "BET FN Stocktaking Depr Div";
    DataCaptionFields = "No.", Description;
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Stock Depr Div";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Division; Rec.Division)
                {
                }
                field("Comparison Stocktaking"; Rec."Comparison Stocktaking")
                {
                }
            }
        }
    }

    actions
    {
    }
}

