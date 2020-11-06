/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
page 5079352 "Stockt. Depr. Item Category"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Stockt. Depr. Item Category';
    DataCaptionFields = "No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SourceTable = "Stockt. Depr. Item Category";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Editable = false;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Editable = false;
                }
                field("Stocktaking Date"; "Stocktaking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stocktaking Date.';
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Value before Depreciation"; "Value before Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value before Depreciation.';
                }
                field("Value after Depreciation"; "Value after Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value after Depreciation.';
                }
                field("Depreciation Amount"; "Depreciation Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Depreciation Amount.';
                }
            }
            part(Control11; "Stockt. Depr.% Item C./Period")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No."),
                              "Stocktaking Date" = FIELD("Stocktaking Date"),
                              "Item Category Code" = FIELD("Item Category Code");
                SubPageView = SORTING("No.", "Stocktaking Date", "Item Category Code", "Season Age Group");
            }
        }
    }

    actions
    {
    }
}

