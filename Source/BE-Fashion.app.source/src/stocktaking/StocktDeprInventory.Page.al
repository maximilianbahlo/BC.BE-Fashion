page 5079353 "Stockt. Depr. Inventory"
{
    Caption = 'Stockt. Depr. Inventory';
    DataCaptionFields = "No.";
    Editable = false;
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "Stockt. Depr. Inventory";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Stocktaking Date"; "Stocktaking Date")
                {
                    Editable = false;
                }
                field("Comparison Stocktaking"; "Comparison Stocktaking")
                {
                    Visible = false;
                }
                field("Season Age Group"; "Season Age Group")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field("Average Unit Cost"; "Average Unit Cost")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Item Category Text"; "Item Category Text")
                {
                }
                field("Fashion Risk Group"; "Fashion Risk Group")
                {
                }
                field("Valuation Price"; "Valuation Price")
                {
                    Editable = false;
                }
                field("Value before Depreciation"; "Value before Depreciation")
                {
                    Editable = false;
                }
                field("Item Category Depreciation %"; "Item Category Depreciation %")
                {

                    trigger OnValidate()
                    begin
                        ItemCategoryDepreciation37OnAf();
                    end;
                }
                field("Fashion Risk %"; "Fashion Risk %")
                {

                    trigger OnValidate()
                    begin
                        FashionRisk37OnAfterValidate();
                    end;
                }
                field(Manual; Manual)
                {
                }
                field("Valuation Price after Depr."; "Valuation Price after Depr.")
                {
                    Editable = false;
                }
                field("Value after Depreciation"; "Value after Depreciation")
                {
                    Editable = false;
                }
                field("Depreciation Amount"; "Depreciation Amount")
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
        if xRec."Item Category Depreciation %" <> "Item Category Depreciation %" then
            Manual := true;
    end;

    local procedure FashionRisk37OnAfterValidate()
    begin
        if xRec."Fashion Risk %" <> "Fashion Risk %" then
            Manual := true;
    end;
}

