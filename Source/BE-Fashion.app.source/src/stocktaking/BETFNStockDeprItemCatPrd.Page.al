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
    ApplicationArea = All;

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
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = false;
                }
                field("Season Age Group"; Rec."Season Age Group")
                {
                }
                field("Depreciation %"; Rec."Depreciation %")
                {
                    Style = Strong;
                    StyleExpr = true;

                    trigger OnValidate()
                    begin
                        Depreciation37OnAfterValidate();
                    end;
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

    local procedure Depreciation37OnAfterValidate()
    begin
        CurrPage.Update(false);
    end;
}

