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
                    Editable = false;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    Editable = false;
                }
                field("Comparison Stocktaking"; Rec."Comparison Stocktaking")
                {
                    Visible = false;
                }
                field("Season Age Group"; Rec."Season Age Group")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Average Unit Cost"; Rec."Average Unit Cost")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Item Category Text"; Rec."Item Category Text")
                {
                }
                field("Fashion Risk Group"; Rec."Fashion Risk Group")
                {
                }
                field("Valuation Price"; Rec."Valuation Price")
                {
                    Editable = false;
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                    Editable = false;
                }
                field("Item Category Depreciation %"; Rec."Item Category Depreciation %")
                {
                    trigger OnValidate()
                    begin
                        ItemCategoryDepreciation37OnAf();
                    end;
                }
                field("Fashion Risk %"; Rec."Fashion Risk %")
                {
                    trigger OnValidate()
                    begin
                        FashionRisk37OnAfterValidate();
                    end;
                }
                field(Manual; Rec.Manual)
                {
                }
                field("Valuation Price after Depr."; Rec."Valuation Price after Depr.")
                {
                    Editable = false;
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                    Editable = false;
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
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

