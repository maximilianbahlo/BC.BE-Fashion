/// <summary>
/// [stocktaking]
/// Modules: 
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
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Visible = false;
                }
                field("Stocktaking Date"; "Stocktaking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stocktaking Date.';
                    Visible = false;
                }
                field(Division; Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                    Visible = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Season Age Group"; "Season Age Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Age Group.';
                }
                field("Depreciation %"; "Depreciation %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Depreciation %.';
                    Style = Strong;
                    StyleExpr = TRUE;

                    trigger OnValidate()
                    begin
                        Depreciation37OnAfterValidate();
                    end;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                }
                field("Value before Depreciation"; "Value before Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value before Depreciation.';
                    BlankZero = true;
                }
                field("Value after Depreciation"; "Value after Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value after Depreciation.';
                    BlankZero = true;
                }
                field("Depreciation Amount"; "Depreciation Amount")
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

