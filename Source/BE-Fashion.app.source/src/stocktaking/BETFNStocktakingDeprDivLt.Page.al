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

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    ToolTip = 'Specifies the Stocktaking Date.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Division; Rec.Division)
                {
                    ToolTip = 'Specifies the Division.';
                }
                field("Comparison Stocktaking"; Rec."Comparison Stocktaking")
                {
                    ToolTip = 'Specifies the Comparison Stocktaking.';
                }
            }
        }
    }

    actions
    {
    }
}

