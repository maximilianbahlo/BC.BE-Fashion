/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
page 5079357 "BET FN Stock Depr Item Cat Lt"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Stockt. Depr. Item Category';
    CardPageID = "BET FN Stock Depr Item Cat";
    DataCaptionFields = "No.", Description;
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Stock Depr Item Cat";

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
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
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

