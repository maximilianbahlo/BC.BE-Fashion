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
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(Division; Rec.Division)
                {
                    ToolTip = 'Specifies the Division.';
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
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Caption = 'Description';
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
            part(Control7; "BET FN Stock Depr Div Prd")
            {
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

