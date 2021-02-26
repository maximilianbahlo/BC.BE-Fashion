/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079353 "BET FN Stocktaking Depr Invt"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Stockt. Depr. Inventory';
    DataCaptionFields = "No.";
    Editable = false;
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "BET FN Stocktaking Depr Invt";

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
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stocktaking Date.';
                    Editable = false;
                }
                field("Comparison Stocktaking"; Rec."Comparison Stocktaking")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comparison Stocktaking.';
                    Visible = false;
                }
                field("Season Age Group"; Rec."Season Age Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Age Group.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Average Unit Cost"; Rec."Average Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Average Unit Cost.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Item Category Text"; Rec."Item Category Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Text.';
                }
                field("Fashion Risk Group"; Rec."Fashion Risk Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Risk Group.';
                }
                field("Valuation Price"; Rec."Valuation Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuation Price.';
                    Editable = false;
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value before Depreciation.';
                    Editable = false;
                }
                field("Item Category Depreciation %"; Rec."Item Category Depreciation %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Depreciation %.';

                    trigger OnValidate()
                    begin
                        ItemCategoryDepreciation37OnAf();
                    end;
                }
                field("Fashion Risk %"; Rec."Fashion Risk %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Risk %.';

                    trigger OnValidate()
                    begin
                        FashionRisk37OnAfterValidate();
                    end;
                }
                field(Manual; Rec.Manual)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual.';
                }
                field("Valuation Price after Depr."; Rec."Valuation Price after Depr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuation Price after Depr.';
                    Editable = false;
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value after Depreciation.';
                    Editable = false;
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Depreciation Amount.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    local procedure ItemCategoryDepreciation37OnAf()
    begin
        if xRec."Item Category Depreciation %" <> Rec."Item Category Depreciation %" then
            Rec.Manual := true;
    end;

    local procedure FashionRisk37OnAfterValidate()
    begin
        if xRec."Fashion Risk %" <> Rec."Fashion Risk %" then
            Rec.Manual := true;
    end;
}

