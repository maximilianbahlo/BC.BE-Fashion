/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079357 "BET FN Stock Depr Item Cat Lt"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Stockt. Depr. Item Category';
    CardPageId = "BET FN Stock Depr Item Cat";
    DataCaptionFields = "No.", Description;
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Stock Depr Item Cat";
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
                field("Item Category Code"; Rec."Item Category Code")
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

