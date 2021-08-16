/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079351 "BET FN Stock Depr Item Cat Prd"
{
    Caption = 'Stockt. Depr.% Item C./Period';
    DataCaptionFields = "No.";
    PageType = ListPart;
    SourceTable = "BET FN Stock Depr Item Cat Prd";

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
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Season Age Group"; Rec."Season Age Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Age Group.';
                }
                field("Depreciation %"; Rec."Depreciation %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Depreciation %.';
                    Style = Strong;
                    StyleExpr = true;

                    trigger OnValidate()
                    begin
                        Depreciation37OnAfterValidate();
                    end;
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

    local procedure Depreciation37OnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

