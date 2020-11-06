/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
page 5079355 "Stockt. Depr. Division"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Stockt. Depr. Division';
    DataCaptionFields = "No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SourceTable = "Stockt. Depr. Division";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Division; Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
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
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Caption = 'Description';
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
            part(Control7; "Stockt. Depr.% Division/Period")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No."),
                              "Stocktaking Date" = FIELD("Stocktaking Date"),
                              Division = FIELD(Division);
                SubPageView = SORTING("No.", "Stocktaking Date", Division, "Season Age Group");
            }
        }
    }

    actions
    {
    }
}

