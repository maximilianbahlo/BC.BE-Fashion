/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
page 5594082 "BET FN Inventory Val. Sub"
{
    // version FN,LB

    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Inventory Val. Line";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                FreezeColumn = Colour;
                field(ItemNo; Rec."Item No.")
                {
                    Editable = false;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                }
                field(ColourDescription; Rec."Colour Description")
                {
                }
                field(VariantCode; Rec."Variant Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field(SizeRun; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field(Location; Rec.Location)
                {
                    Editable = false;
                }
                field(FirstReceiptDate; Rec."First Receipt Date")
                {
                    Editable = false;
                }
                field(LastReceiptDate; Rec."Last Receipt Date")
                {
                    Editable = false;
                }
                field(SourceSeason; Rec."Source Season")
                {
                    Editable = false;
                }
                field(CalculatedAge; Rec."Calculated Age")
                {
                    Editable = false;
                }
                field(Inventory; Rec.Inventory)
                {
                    Editable = false;
                }
                field(InventoryValuePerUnit; Rec."Inventory Value per Unit")
                {
                    Editable = false;
                }
                field(CostAmountTotAct; Rec."Cost Amount Tot. (Act)")
                {
                    Editable = false;
                }
                field(CostAmountTotExp; Rec."Cost Amount Tot. (Exp)")
                {
                    Editable = false;
                }
                field(RetailAmount; Rec."Retail Amount")
                {
                    Editable = false;
                }
                field(Depreciation; Rec."Depreciation Pctg")
                {
                    Style = Strong;
                    StyleExpr = true;
                    MinValue = 0;
                    MaxValue = 100;
                }
                field(DepreciationAmount; Rec."Depreciation Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = true;
                }
                field("New Unit Cost"; Rec."New Unit Cost")
                {
                    Editable = false;
                }
                field(ManualReduction; Rec."Manual Reduction")
                {
                    Editable = false;
                }
                field(RevaluationQuantity; Rec."Revaluation Quantity")
                {
                    Editable = false;
                }
                field(RevaluationAmount; Rec."Revaluation Amount")
                {
                    Editable = false;
                }
                field(NewTotalCostAmount; Rec."New Total Cost Amount")
                {
                    Editable = false;
                }
                field(HasError; Rec."Has Error")
                {
                    Editable = false;
                }
                field(OpenNegativeEntries; Rec."Open Negative Entries")
                {
                    Editable = false;
                }
                field(NoOrNegativeInventory; Rec."No or negative Inventory")
                {
                }
                field(NoActualCostAmount; Rec."No Actual Cost Amount")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ValueEntries)
            {
                Caption = 'Value Entries';
                Image = Entries;
                RunObject = page "Value Entries";
                RunPageLink = "Item No." = field("Item No."),
                              "Variant Code" = field(filter("Variant Code")),
                              "Location Code" = field(filter(Location));
                ToolTip = 'Value Entries';
            }
        }
    }
}

