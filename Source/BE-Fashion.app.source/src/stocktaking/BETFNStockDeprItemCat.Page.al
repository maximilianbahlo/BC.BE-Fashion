/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079352 "BET FN Stock Depr Item Cat"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Stockt. Depr. Item Category';
    DataCaptionFields = "No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Stock Depr Item Cat";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Editable = false;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    Editable = false;
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    ToolTip = 'Specifies the Stocktaking Date.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                    ToolTip = 'Specifies the Value before Depreciation.';
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                    ToolTip = 'Specifies the Value after Depreciation.';
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
                    ToolTip = 'Specifies the Depreciation Amount.';
                }
            }
            part(Control11; "BET FN Stock Depr Item Cat Prd")
            {
                SubPageLink = "No." = field("No."),
                              "Stocktaking Date" = field("Stocktaking Date"),
                              "Item Category Code" = field("Item Category Code");
                SubPageView = sorting("No.", "Stocktaking Date", "Item Category Code", "Season Age Group");
            }
        }
    }

    actions
    {
    }
}

