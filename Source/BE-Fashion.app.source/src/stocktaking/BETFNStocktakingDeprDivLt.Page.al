/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
page 5079356 "BET FN Stocktaking Depr Div Lt"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Stockt. Depr. Division';
    CardPageID = "BET FN Stocktaking Depr Div";
    DataCaptionFields = "No.", Description;
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Stock Depr Div";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Stocktaking Date"; "Stocktaking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stocktaking Date.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Division; Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                }
                field("Comparison Stocktaking"; "Comparison Stocktaking")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comparison Stocktaking.';
                }
            }
        }
    }

    actions
    {
    }
}

