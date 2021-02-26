/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079354 "BET FN Stock Depr Div Prd"
{
    Caption = 'Stockt. Depr.% Division/Period';
    DataCaptionFields = "No.";
    PageType = ListPart;
    SourceTable = "BET FN Stock Depr Div Prd";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Visible = false;
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stocktaking Date.';
                    Visible = false;
                }
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                    Visible = false;
                }
                field("Season Age Group"; Rec."Season Age Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Age Group.';
                }
                field("Description Season"; Rec."Description Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Season.';
                    Visible = false;
                }
                field("Depreciation %"; Rec."Depreciation %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Depreciation %.';
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value before Depreciation.';
                    BlankZero = true;
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value after Depreciation.';
                    BlankZero = true;
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Depreciation Amount.';
                    BlankZero = true;
                }
            }
        }
    }

    actions
    {
    }
}

