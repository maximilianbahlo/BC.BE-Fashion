/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079355 "BET FN Stocktaking Depr Div"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Stockt. Depr. Division';
    DataCaptionFields = "No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Stock Depr Div";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                    Editable = false;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Editable = false;
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stocktaking Date.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Caption = 'Description';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value before Depreciation.';
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value after Depreciation.';
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Depreciation Amount.';
                }
            }
            part(Control7; "BET FN Stock Depr Div Prd")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No."),
                              "Stocktaking Date" = field("Stocktaking Date"),
                              Division = field(Division);
                SubPageView = sorting("No.", "Stocktaking Date", Division, "Season Age Group");
            }
        }
    }

    actions
    {
    }
}

