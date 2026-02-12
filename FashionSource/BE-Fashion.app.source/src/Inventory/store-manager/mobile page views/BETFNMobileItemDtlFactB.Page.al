/// <summary>
/// [store-manager]
/// </summary>
page 5407569 "BET FN Mobile Item Dtl. FactB"
{
    Caption = 'Item Details';
    PageType = CardPart;
    SourceTable = Item;
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "Item" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(NoOfColours; Rec."BET FN No Of Colours")
                {
                    ToolTip = 'Specifies the number of assigned colours.';
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        BETFNMobileStoremanagerMgt.ShowItemColours(Rec."No.");
                    end;
                }
                field(NoOfVariants; Rec."BET FN No Of Variants")
                {
                    DrillDownPageId = "Item Variants";
                    ToolTip = 'Specifies the number of assigned variants.';
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        BETFNMobileStoremanagerMgt.ShowItemVariants(Rec."No.");
                    end;
                }
                field(ItemSizesInTextNo; BETFNItemFunctions.ItemSizesInText_FN(Rec."No."))
                {
                    Caption = 'Used Sizes';
                    ToolTip = 'Specifies the used sizes.';
                    ApplicationArea = All;
                }
                field(Inventory; Rec.Inventory)
                {
                    ToolTip = 'Specifies the inventory of the item.';
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        BETFNMobileStoremanagerMgt.OpenMatrix(Rec."No.", GetPageFilterLocation(), true, false, false);
                    end;
                }
                field(QtyInFlow2; QtyInFlow)
                {
                    Caption = 'Qty. in flow';
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies quantity in flow.';
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        BETFNMobileStoremanagerMgt.OpenMatrix(Rec."No.", GetPageFilterLocation(), false, false, true);
                    end;
                }
                field(QtyInSelection2; QtyInSelection)
                {
                    Caption = 'Qty. in Choice Location';
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies the quantity in the location of choice.';
                    ApplicationArea = All;
                    Enabled = false;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        BETFNMobileStoremanagerMgt.OpenMatrix(Rec."No.", BETFNMobileStoremanagerMgt.GetSelectionLocation(), true, false, false);
                    end;
                }
                field(QtyCentralLoc2; QtyCentralLoc)
                {
                    Caption = 'Inventory for Company';
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies the quantity in the company.';
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        BETFNMobileStoremanagerMgt.OpenMatrix(Rec."No.", '', true, false, false);
                    end;
                }
                field(SalesQty; Rec."Sales (Qty.)")
                {
                    ToolTip = 'Specifies the sales quantity.';
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        BETFNMobileStoremanagerMgt.OpenMatrix(Rec."No.", GetPageFilterLocation(), false, true, false);
                    end;
                }
                field(UnitPrice; Rec."Unit Price")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the price for one unit of the item, in LCY. You can enter a price manually or have it entered according to the Price/Profit Calculation field.';
                    Visible = false;
                }
                field(NoOfCrossSellingItems2; NoOfCrossSellingItems)
                {
                    Caption = 'Cross-Selling items';
                    ToolTip = 'Specifies the Cross-Selling items.';
                    ApplicationArea = All;
                    Visible = false;
                    Enabled = false;

                    trigger OnDrillDown()
                    begin
                        // BEStoreManagement_GC.OpenCrossSelling("No.");
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        CalcValues();
    end;

    var
        BETFNItemFunctions: Codeunit "BET FN Item Functions";
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
        QtyCentralLoc: Decimal;
        QtyInFlow: Decimal;
        QtyInSelection: Decimal;
        NoOfCrossSellingItems: Integer;

    local procedure CalcValues()
    var
        Item: Record Item;
    begin
        Rec.CalcFields("Qty. on Purch. Order", "Qty. in Transit", Rec."BET FN Qty. on Transfer");
        QtyInFlow := Rec."Qty. on Purch. Order" + Rec."Qty. in Transit" + Rec."BET FN Qty. on Transfer";

        Item.Get(Rec."No.");
        QtyInSelection := BETFNMobileStoremanagerMgt.GetInventorySelectionLoc(Item);

        QtyCentralLoc := BETFNMobileStoremanagerMgt.GetInventoryCentralLoc(Item);

        // NoOfCrossSellingItems := BEStoreManagement_GC.GetNoOfCrossSelling("No.");
    end;

    local procedure GetPageFilterLocation(): Code[250]
    var
        LocationFilter: Code[250];
    begin
        Rec.FilterGroup(4);
        LocationFilter := CopyStr(Rec.GetFilter(Rec."Location Filter"), 1, MaxStrLen(LocationFilter));
        Rec.FilterGroup(0);
        exit(LocationFilter);
    end;
}

