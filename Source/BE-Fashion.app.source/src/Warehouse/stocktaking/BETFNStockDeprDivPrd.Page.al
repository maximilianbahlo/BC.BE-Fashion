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
    ApplicationArea = All;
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
                    Visible = false;
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    Visible = false;
                }
                field(Division; Rec.Division)
                {
                    Visible = false;
                }
                field("Season Age Group"; Rec."Season Age Group")
                {
                }
                field("Description Season"; Rec."Description Season")
                {
                    Visible = false;
                }
                field("Depreciation %"; Rec."Depreciation %")
                {
                    Style = Strong;
                    StyleExpr = true;
                }
                field(Quantity; Rec.Quantity)
                {
                    BlankZero = true;
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                    BlankZero = true;
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                    BlankZero = true;
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
                    BlankZero = true;
                }
            }
        }
    }

    actions
    {
    }
}

