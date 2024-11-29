/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079358 "BET FN Stock Item Cat Seas"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Stocktaking % Item Cat/Season';
    DataCaptionFields = "No.";
    PageType = List;
    SourceTable = "BET FN Stock Depr Item Cat Prd";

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
                field(Description; Rec.Description)
                {
                    Visible = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                }
                field("Season Age Group"; Rec."Season Age Group")
                {
                }
                field("Season Description"; Rec."Season Description")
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

