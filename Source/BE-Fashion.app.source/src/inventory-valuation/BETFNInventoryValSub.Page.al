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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                FreezeColumn = Colour;
                field(ItemNo; Rec."Item No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No.';
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour.';
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Description.';
                }
                field(VariantCode; Rec."Variant Code")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Variant Code.';
                }
                field(SizeRun; Rec."Size Run")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Size.';
                }
                field(Location; Rec.Location)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location.';
                }
                field(FirstReceiptDate; Rec."First Receipt Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the First Receipt Date.';
                }
                field(LastReceiptDate; Rec."Last Receipt Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Receipt Date.';
                }
                field(SourceSeason; Rec."Source Season")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Source Season.';
                }
                field(CalculatedAge; Rec."Calculated Age")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Calculated Age.';
                }
                field(Inventory; Rec.Inventory)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Inventory.';
                }
                field(InventoryValuePerUnit; Rec."Inventory Value per Unit")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Inventory Value per Unit.';
                }
                field(CostAmountTotAct; Rec."Cost Amount Tot. (Act)")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Cost Amount tot. Actual.';
                }
                field(CostAmountTotExp; Rec."Cost Amount Tot. (Exp)")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Cost Amount Tot. Expected.';
                }
                field(RetailAmount; Rec."Retail Amount")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Retail Amount.';
                }
                field(Depreciation; Rec."Depreciation Pctg")
                {
                    Style = Strong;
                    StyleExpr = true;
                    ApplicationArea = All;
                    MinValue = 0;
                    MaxValue = 100;
                    ToolTip = 'Specifies the Depreciation %.';
                }
                field(DepreciationAmount; Rec."Depreciation Amount")
                {
                    Style = Unfavorable;
                    StyleExpr = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Depreciation Amount.';
                }
                field("New Unit Cost"; Rec."New Unit Cost")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the New Unit Cost field.';
                }
                field(ManualReduction; Rec."Manual Reduction")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Manual Reduction.';
                }
                field(RevaluationQuantity; Rec."Revaluation Quantity")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Revaluation Quantity.';
                }
                field(RevaluationAmount; Rec."Revaluation Amount")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Revaluation Amount.';
                }
                field(NewTotalCostAmount; Rec."New Total Cost Amount")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the New Total Cost Amount.';
                }
                field(HasError; Rec."Has Error")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Has Error.';
                }
                field(OpenNegativeEntries; Rec."Open Negative Entries")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Open Negative Entries.';
                }
                field(NoOrNegativeInventory; Rec."No or negative Inventory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No or negative Inventory.';
                }
                field(NoActualCostAmount; Rec."No Actual Cost Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No Actual Cost Amount.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ValueEntries)
            {
                Caption = 'Value Entries';
                Image = Entries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page "Value Entries";
                RunPageLink = "Item No." = field("Item No."),
                              "Variant Code" = field(filter("Variant Code")),
                              "Location Code" = field(filter(Location));
                ApplicationArea = All;
                ToolTip = 'Value Entries';
            }
        }
    }
}

