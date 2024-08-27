/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5232708 "BET FN Mobile Inventory Matrix"
{
    ApplicationArea = All;
    Caption = 'Inventory Matrix';
    DeleteAllowed = false;
    PageType = Worksheet;
    PromotedActionCategories = 'New,Process,Report,Keep in Stock Qty.';
    SourceTable = "BET FN Inventory Matrix";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group("Item Filter")
                {
                    Caption = 'Item Filter';
                    field("Item No. Filter"; ItemNoFilter_G)
                    {
                        ToolTip = 'Specifies the Item No. Filter.';
                        Caption = 'Item No. Filter';
                        QuickEntry = false;
                        ShowMandatory = true;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemList_LP: Page "Item List";
                        begin
                            ItemList_LP.LookupMode(true);
                            if not (ItemList_LP.RunModal() = Action::LookupOK) then
                                exit(false)
                            else
                                Text := ItemList_LP.GetSelectionFilter();
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            ItemNoFilterGOnAfterValidate();
                        end;
                    }
                    field("Item No.2 Filter"; ItemNo2Filter_G)
                    {
                        ToolTip = 'Specifies the Item No. 2 Filter.';
                        Caption = 'Item No. 2 Filter';
                        QuickEntry = false;
                        Importance = Additional;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Item: Record Item;
                            SelectionFilterManagement: Codeunit SelectionFilterManagement;
                            ItemLookup: Page "Item Lookup";
                        begin
                            ItemLookup.LookupMode(true);
                            if not (ItemLookup.RunModal() = Action::LookupOK) then
                                exit(false)
                            else begin
                                Text := ItemLookup.BETFN_GetSelectionFilterItemNo2();
                                Item.Reset();
                                Item.SetFilter("No. 2", Text);
                                ItemNoFilter_G := CopyStr(SelectionFilterManagement.GetSelectionFilterForItem(Item), 1, 250);
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            ItemNo2FilterGOnAfterValidate();
                        end;
                    }

                    field("Colour Filter"; ColourFilter_G)
                    {
                        ToolTip = 'Specifies the Colour Filter.';
                        Caption = 'Colour Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNColoursAssigned: Record "BET FN Colours Assigned";
                            Item: Record Item;
                            BETFNColours: Page "BET FN Colours";
                            BETFNModelAssignedColours: Page "BET FN Model Assigned Colours";
                        begin
                            if Item.Get(ItemNoFilter_G) then begin // only if one item is specified
                                BETFNColoursAssigned.Reset();
                                BETFNColoursAssigned.SetRange("Item No.", ItemNoFilter_G);

                                BETFNModelAssignedColours.SetTableView(BETFNColoursAssigned);
                                BETFNModelAssignedColours.LookupMode(true);
                                if not (BETFNModelAssignedColours.RunModal() = Action::LookupOK) then
                                    exit(false);

                                Text := BETFNModelAssignedColours.GetSelectionFilter();
                                exit(true);
                            end else begin
                                BETFNColours.SetRecord(BETFNColoursAssigned);
                                BETFNColours.LookupMode(true);
                                if not (BETFNColours.RunModal() = Action::LookupOK) then
                                    exit(false);

                                Text := BETFNColours.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            ColourFilterGOnAfterValidate();
                        end;
                    }
                    field("Size Run Filter"; SizeRunFilter_G)
                    {
                        ToolTip = 'Specifies the Size Run Filter.';
                        Caption = 'Size Run Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNSizeRunAssigend: Record "BET FN Size Runs Assigned";
                            Item: Record Item;
                            BETFNAssigendSizeRuns: Page "BET FN Assigned Size Runs";
                            BETFNSizeRunList: Page "BET FN Size Run List";
                        begin
                            if Item.Get(ItemNoFilter_G) then begin // only if one item is specified
                                BETFNSizeRunAssigend.Reset();
                                BETFNSizeRunAssigend.SetRange("Item No.", ItemNoFilter_G);

                                BETFNAssigendSizeRuns.SetTableView(BETFNSizeRunAssigend);
                                BETFNAssigendSizeRuns.LookupMode(true);
                                if not (BETFNAssigendSizeRuns.RunModal() = Action::LookupOK) then
                                    exit(false);

                                Text := BETFNAssigendSizeRuns.GetSelectionFilter();
                                exit(true);
                            end else begin
                                BETFNSizeRunList.LookupMode(true);
                                if not (BETFNSizeRunList.RunModal() = Action::LookupOK) then
                                    exit(false);

                                Text := BETFNSizeRunList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            SizeRunFilterGOnAfterValidate();
                        end;
                    }
                    field("Location Filter"; LocationFilter_G)
                    {
                        ToolTip = 'Specifies the Location Filter.';
                        Caption = 'Location Filter';
                        QuickEntry = false;
                        Importance = Additional;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList_LP: Page "Location List";
                        begin
                            LocationList_LP.LookupMode(true);
                            if not (LocationList_LP.RunModal() = Action::LookupOK) then
                                exit(false)
                            else
                                Text := LocationList_LP.GetSelectionFilter();
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            LocationFilterGOnAfterValidate();
                        end;
                    }
                    field("Items With Inventory Only"; ItemsWithInventoryOnly_G)
                    {
                        Caption = 'Only show Items with Inventory';
                        ToolTip = 'Specifies if only items with inventory will be shown.';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Show Sale"; ShowSale_G)
                    {
                        ToolTip = 'Specifies if the sales will be shown.';
                        Caption = 'Show Sales';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                }
                group(Item)
                {
                    Visible = ScanVisible;
                    Caption = 'Item';
                    field(ScanField; Barcode_G)
                    {
                        ToolTip = 'Specifies the Scanfield.';
                        Caption = 'Scan';


                        trigger OnValidate()
                        var
                            ItemVariant_LT: Record "Item Variant";
                            BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                            VarCode_L: Code[10];
                            ItemNo_L: Code[20];
                        begin

                            Clear(BarcodeScanMgt_LC);
                            Clear(ItemNo_L);
                            Clear(VarCode_L);

                            if BarcodeScanMgt_LC.CheckBarcode(Barcode_G, ItemNo_L, VarCode_L) <> 0 then begin
                                ItemVariant_LT.Get(ItemNo_L, VarCode_L);

                                ItemNoFilter_G := ItemVariant_LT."Item No.";
                                ColourFilter_G := ItemVariant_LT."BET FN Colour";
                                SizeRunFilter_G := ItemVariant_LT."BET FN Size Run";

                                ItemNoFilterGOnAfterValidate();
                                ColourFilterGOnAfterValidate();
                                SizeRunFilterGOnAfterValidate();

                                StartCalcualtion();
                            end;

                            Clear(Barcode_G);

                            CurrPage.Update(false);
                        end;
                    }
                }
            }
            part(SubForm; "BET FN Mobile Inv Matrix Subp")
            {
            }
        }
        area(FactBoxes)
        {
            part(Control1902175407; "BET FN Item Picture Part")
            {
                Provider = SubForm;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Provider = SubForm;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Create Inventory Matrix")
            {
                Caption = 'Create Inventory Matrix';
                ToolTip = 'Create Inventory Matrix';
                Image = Refresh;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Gesture = RightSwipe;

                trigger OnAction()
                begin
                    StartCalcualtion();

                    CurrPage.SubForm.Page.ActivateFirstLine();//BEDAV TK 05.04.2016 Ticket 658
                end;
            }
            // action("Copy &Keep in Stock Qties.")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Copy Keep in Stock Qties.';
            //     ToolTip = 'Copy Keep in Stock Qties.';
            //     Image = Copy;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;

            //     trigger OnAction()
            //     var
            //         TempInventoryMatrix_LTT: Record "BET FN Inventory Matrix" temporary;
            //         TempInventoryMatrixRec_LTT: Record "BET FN Inventory Matrix" temporary;
            //         CopyKeepInStockQty_LR: Report "BET FN Copy Keep In Stock Qty";
            //         CreateInventoryMatrix_LC: Codeunit "BET FN Create Inventory Matrix";
            //     begin
            //         Clear(CreateInventoryMatrix_LC);
            //         CurrPage.SubForm.Page.GetTmpRec(TempInventoryMatrix_LTT);
            //         CreateInventoryMatrix_LC.WriteKeepInStockQty(TempInventoryMatrix_LTT, false);
            //         Commit();

            //         Clear(CreateInventoryMatrix_LC);
            //         CurrPage.SubForm.Page.GetTmpRec(TempInventoryMatrix_LTT);
            //         CurrPage.SubForm.Page.GetTmpRecSingle(TempInventoryMatrixRec_LTT);

            //         CopyKeepInStockQty_LR.SetMatrix(TempInventoryMatrixRec_LTT, TempInventoryMatrix_LTT);
            //         CopyKeepInStockQty_LR.RunModal();
            //     end;
            // }
            // action("Save keep in stock quantity")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Save keep in stock quantity';
            //     Tooltip = 'Save keep in stock quantity';
            //     Image = Save;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;

            //     trigger OnAction()
            //     var
            //         TempInventoryMatrix_LTT: Record "BET FN Inventory Matrix" temporary;
            //         CreateInventoryMatrix_LC: Codeunit "BET FN Create Inventory Matrix";
            //     begin
            //         Clear(CreateInventoryMatrix_LC);
            //         CurrPage.SubForm.Page.GetTmpRec(TempInventoryMatrix_LTT);
            //         CreateInventoryMatrix_LC.WriteKeepInStockQty(TempInventoryMatrix_LTT, true);
            //     end;
            // }
            action("&Print")
            {
                Caption = 'Print';
                ToolTip = 'Print';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    CurrPage.SubForm.Page.PrintInventoryMatrix();
                end;
            }
            action("Clear Filters")
            {
                Caption = 'Clear Filters';
                ToolTip = 'Clear Filters';
                Image = ClearFilter;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                Gesture = LeftSwipe;

                trigger OnAction()
                begin
                    Clear(ItemNoFilter_G);
                    Clear(Rec."Item No. Filter");

                    Clear(ColourFilter_G);
                    Clear(Rec."Colour Filter");

                    Clear(LocationFilter_G);
                    Clear(Rec."Location Filter");

                    Clear(SizeRunFilter_G);
                    Clear(Rec."Size Run Filter");
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        isHandled: Boolean;
    begin
        SetItemFilter(CopyStr(Rec.GetFilter("Item No. Filter"), 1, 20));

        if Rec.GetFilter("Colour Filter") <> '' then
            SetColourFilter(CopyStr(Rec.GetFilter("Colour Filter"), 1, 250));

        if Rec.GetFilter("Location Filter") <> '' then
            SetLocationFilter(CopyStr(Rec.GetFilter("Location Filter"), 1, 50));

        if Rec.GetFilter("Size Run Filter") <> '' then
            SetSizeRunFilter(CopyStr(Rec.GetFilter("Size Run Filter"), 1, 250));

        DateFilterInventory_G := '';
        Rec.SetFilter("Date Filter Inventory", DateFilterInventory_G);
        DateFilterSales_G := '';
        Rec.SetFilter("Date Filter Sales", DateFilterSales_G);
        DateFilterPurchase_G := '';
        Rec.SetFilter("Date Filter Purchase", DateFilterPurchase_G);
        DateFilterSalesOrder_G := '';
        Rec.SetFilter("Date Filter Sales Order", DateFilterSalesOrder_G);
        DateFilterPurchaseOrder_G := '';
        Rec.SetFilter("Date Filter Purchase Order", DateFilterPurchaseOrder_G);

        if not SetFilter_G then begin
            Rec.Reset();
            ItemsWithInventoryOnly_G := true;
            ShowInventory_G := true;
            ColourFilter_G := '';
            Rec.SetFilter("Colour Filter", ColourFilter_G);
            SizeRunFilter_G := '';
            Rec.SetFilter("Size Run Filter", SizeRunFilter_G);
        end else begin
            Rec.SetFilter("Colour Filter", '');
            Rec.SetFilter("Size Run Filter", '');
            Rec.SetFilter("Location Filter", '');

            Rec.SetFilter("Item No. Filter", ItemNoFilter_G);

            if ColourFilter_G <> '' then
                Rec.SetFilter("Colour Filter", ColourFilter_G);
            if SizeRunFilter_G <> '' then
                Rec.SetFilter("Size Run Filter", SizeRunFilter_G);
            if LocationFilter_G <> '' then
                Rec.SetFilter("Location Filter", LocationFilter_G);

            if not SkipSales_G then
                ShowSale_G := true;

            if not SkipPurchases_G then
                ShowPurchase_G := true;

            ShowInventory_G := true;

            OnBeforeStartCalculationOnOpenPage(Rec, isHandled);
            if isHandled then
                exit;
            StartCalcualtion();

            CurrPage.SubForm.Page.ActivateFirstLine();//BEDAV TK 05.04.2016 Ticket 658

            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
                UseAssignedColours := true
            else
                UseAssignedColours := false;
        end;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ItemsWithInventoryOnly_G: Boolean;
        ScanVisible: Boolean;
        SetFilter_G: Boolean;
        ShowInventory_G: Boolean;
        ShowKeepInStockQty_G: Boolean;
        ShowPurchase_G: Boolean;
        ShowPurchaseOrder_G: Boolean;
        ShowSale_G: Boolean;
        ShowSalesOrder_G: Boolean;
        ShowWhsShipment_G: Boolean;
        SkipPurchases_G: Boolean;
        SkipSales_G: Boolean;
        UseAssignedColours: Boolean;
        Barcode_G: Code[20];
        ColourFilter_G: Code[250];
        ItemNo2Filter_G: Code[250];
        ItemNoFilter_G: Code[250];
        LocationFilter_G: Code[250];
        SizeRunFilter_G: Code[250];
        DateFilterInventory_G: Text[30];
        DateFilterPurchase_G: Text[30];
        DateFilterPurchaseOrder_G: Text[30];
        DateFilterSales_G: Text[30];
        DateFilterSalesOrder_G: Text[30];

    /// <summary>
    /// StartCalcualtion.
    /// </summary>
    procedure StartCalcualtion()
    var
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
    begin
        BETFNMobStoremanagerSetup.Get();

        CurrPage.SaveRecord();
        CurrPage.SubForm.Page.SetLineTypeVisible(ShowSale_G or ShowPurchase_G);
        CurrPage.SubForm.Page.SetItemsWithInventoryOnly(ItemsWithInventoryOnly_G);
        CurrPage.SubForm.Page.SetStoremanagerLocationSorting(BETFNMobStoremanagerSetup."Type of Sorting");
        CurrPage.SubForm.Page.CallInventoryMatrixCreation(Rec, ShowInventory_G, ShowSale_G, ShowPurchase_G, ShowSalesOrder_G,
                                                          ShowPurchaseOrder_G, ShowKeepInStockQty_G, ShowWhsShipment_G); //BEDAV SF 22.02.16 ShowWhsShipment_G
    end;

    /// <summary>
    /// GetSubform.
    /// </summary>
    /// <returns>Return value of type Page "BET FN Mobile Inv Matrix Subp".</returns>
    procedure GetSubform(): Page "BET FN Mobile Inv Matrix Subp"
    begin
        exit(CurrPage.SubForm.Page);
    end;

    /// <summary>
    /// SetItemFilter.
    /// </summary>
    /// <param name="ItemNo_P">Code[250].</param>
    procedure SetItemFilter(ItemNo_P: Code[250])
    begin
        if ItemNo_P <> '' then begin
            ItemNoFilter_G := ItemNo_P;
            SetFilter_G := true;
        end;
    end;

    /// <summary>
    /// SetItemNoFilter.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    [Obsolete('#27083 replaced by SetItemFilter', '22.4.')]
    procedure SetItemNoFilter(ItemNo_P: Code[20])
    begin
        if ItemNo_P <> '' then begin
            ItemNoFilter_G := ItemNo_P;
            SetFilter_G := true;
        end;
    end;

    /// <summary>
    /// SetColourFilter.
    /// </summary>
    /// <param name="Colour_P">Code[250].</param>
    procedure SetColourFilter(Colour_P: Code[250])
    begin
        // BEDAV USC 04.11.15 Colour_P Code10=>Code35
        if Colour_P <> '' then begin
            ColourFilter_G := Colour_P;
            SetFilter_G := true;
        end;
    end;

    /// <summary>
    /// SetLocationFilter.
    /// </summary>
    /// <param name="Location_P">Code[250].</param>
    procedure SetLocationFilter(Location_P: Code[250])
    begin
        if Location_P <> '' then begin
            LocationFilter_G := Location_P;
            SetFilter_G := true;
        end;
    end;

    /// <summary>
    /// SetSizeRunFilter.
    /// </summary>
    /// <param name="SizeRun_P">Code[250].</param>
    procedure SetSizeRunFilter(SizeRun_P: Code[250])
    begin
        if SizeRun_P <> '' then begin
            SizeRunFilter_G := SizeRun_P;
            SetFilter_G := true;
        end;
    end;

    /// <summary>
    /// SetSkipSales.
    /// </summary>
    /// <param name="SkipSales_P">Boolean.</param>
    procedure SetSkipSales(SkipSales_P: Boolean)
    begin
        SkipSales_G := SkipSales_P;
    end;

    /// <summary>
    /// SetSkipPurchases.
    /// </summary>
    /// <param name="SkipPurchases_P">Boolean.</param>
    procedure SetSkipPurchases(SkipPurchases_P: Boolean)
    begin
        SkipPurchases_G := SkipPurchases_P;
    end;

    local procedure ItemNoFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Item No. Filter", ItemNoFilter_G);
        ItemNoFilter_G := CopyStr(Rec.GetFilter("Item No. Filter"), 1, 250);
    end;

    local procedure ItemNo2FilterGOnAfterValidate()
    var
        Item_LT: Record Item;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        ShowOnPush();
        Rec.SetFilter("Item No. 2 Filter", ItemNo2Filter_G);
        ItemNo2Filter_G := CopyStr(Rec.GetFilter("Item No. 2 Filter"), 1, 250);

        if ItemNo2Filter_G <> '' then begin
            ItemNo2Filter_G := CopyStr(Rec.GetFilter("Item No. 2 Filter"), 1, 250);
            Item_LT.Reset();
            Item_LT.SetFilter("No. 2", ItemNo2Filter_G);
            SetItemFilter(CopyStr(SelectionFilterManagement.GetSelectionFilterForItem(Item_LT), 1, 250));
        end;
    end;

    // local procedure DivisionFilterGOnAfterValidate()
    // begin
    //     ShowOnPush();
    //     Rec.SetFilter("Division Filter", DivisionFilter_G);
    //     DivisionFilter_G := Rec.GetFilter("Division Filter");
    // end;

    // local procedure MainWaregroupFilterGOnAfterVal()
    // begin
    //     ShowOnPush();
    //     Rec.SetFilter("Main Waregroup Filter", MainWaregroupFilter_G);
    //     MainWaregroupFilter_G := Rec.GetFilter("Main Waregroup Filter");
    // end;

    // local procedure ItemCatFilterGOnAfterValidate()
    // begin
    //     ShowOnPush();
    //     Rec.SetFilter("Item Category Filter", ItemCatFilter_G);
    //     ItemCatFilter_G := Rec.GetFilter("Item Category Filter");
    // end;

    // local procedure BrandFilterGOnAfterValidate()
    // begin
    //     ShowOnPush();
    //     Rec.SetFilter("Brand Filter", BrandFilter_G);
    //     BrandFilter_G := Rec.GetFilter("Brand Filter");
    // end;

    // local procedure VendorFilterGOnAfterValidate()
    // begin
    //     ShowOnPush();
    //     Rec.SetFilter("Vendor Filter", VendorFilter_G);
    //     VendorFilter_G := Rec.GetFilter("Vendor Filter");  // BEDAV USC 30.10.13
    // end;

    local procedure ColourFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Colour Filter", ColourFilter_G);
        ColourFilter_G := CopyStr(Rec.GetFilter("Colour Filter"), 1, 250);  // BEDAV USC 30.10.13
    end;

    local procedure SizeRunFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Size Run Filter", SizeRunFilter_G);
        SizeRunFilter_G := CopyStr(Rec.GetFilter("Size Run Filter"), 1, 250);  // BEDAV USC 30.10.13
    end;

    local procedure LocationFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Location Filter", LocationFilter_G);
        LocationFilter_G := CopyStr(Rec.GetFilter("Location Filter"), 1, 250);  // BEDAV USC 30.10.13
    end;

    // local procedure SeasonFilterGOnAfterValidate()
    // begin
    //     ShowOnPush();
    //     Rec.SetFilter("Season Filter", SeasonFilter_G);
    //     SeasonFilter_G := Rec.GetFilter("Season Filter");
    // end;

    // local procedure DateFilterInventoryGOnAfterVal()
    // begin
    //     MakeDateFilter(DateFilterInventory_G);  // beterna MTH 15.02.17
    //     ShowOnPush();
    //     Rec.SetFilter("Date Filter Inventory", DateFilterInventory_G);
    // end;

    // local procedure DateFilterSalesGOnAfterValidat()
    // begin
    //     MakeDateFilter(DateFilterSales_G);  // beterna MTH 15.02.17
    //     ShowOnPush();
    //     Rec.SetFilter("Date Filter Sales", DateFilterSales_G);
    // end;

    // local procedure DateFilterPurchaseGOnAfterVali()
    // begin
    //     MakeDateFilter(DateFilterPurchase_G);  // beterna MTH 15.02.17
    //     ShowOnPush();
    //     Rec.SetFilter("Date Filter Purchase", DateFilterPurchase_G);
    // end;

    // local procedure DateFilterSalesOrderGOnAfterVa()
    // begin
    //     MakeDateFilter(DateFilterSalesOrder_G);  // beterna MTH 15.02.17
    //     ShowOnPush();
    //     Rec.SetFilter("Date Filter Sales Order", DateFilterSalesOrder_G);
    // end;

    // local procedure DateFilterPurchaseOrderGOnAfte()
    // begin
    //     MakeDateFilter(DateFilterPurchaseOrder_G);  // beterna MTH 15.02.17
    //     ShowOnPush();
    //     Rec.SetFilter("Date Filter Purchase Order", DateFilterPurchaseOrder_G);
    // end;

    /// <summary>
    /// SetOnlyItemWithInv.
    /// </summary>
    /// <param name="ItemWithInventory_P">Boolean.</param>
    procedure SetOnlyItemWithInv(ItemWithInventory_P: Boolean)
    begin
        ItemsWithInventoryOnly_G := ItemWithInventory_P;
    end;

    local procedure ShowOnPush()
    begin
        CurrPage.SubForm.Page.DeleteTmpLines();
    end;

    // local procedure CompanyFilterGOnAfterValidate()
    // begin
    //     // BEDAV FN BSF 09.07.2015 ...
    //     ShowOnPush();
    //     Rec.SetFilter("Company Filter", CompanyFilter_G);
    //     CompanyFilter_G := Rec.GetFilter("Company Filter");
    //     // ... BEDAV FN BSF 09.07.2015
    // end;

    // local procedure DateFilterWhsShipmentGOnAfterVa()
    // begin
    //     MakeDateFilter(DateFilterWhsShipment_G);  // beterna MTH 15.02.17
    //     //BEDAV SF 22.02.16
    //     ShowOnPush();
    //     Rec.SetFilter("Date Filter Whs. Shipment", DateFilterWhsShipment_G);
    // end;

    // local procedure MakeDateFilter(var Filter_P: Text)
    // var
    //     Date_LT: Record Date;
    // begin
    //     // beterna MTH 15.02.17...
    //     Clear(Date_LT);
    //     Date_LT.SetFilter("Period Start", Filter_P);

    //     Filter_P := Date_LT.GetFilter("Period Start");
    //     // ...beterna MTH 15.02.17
    // end;

    // procedure SetShowKeepInStockQty(ShowKeepInStockQty_P: Boolean)
    // begin
    //     ShowKeepInStockQty_G := ShowKeepInStockQty_P;
    // end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeStartCalculationOnOpenPage(var BETFNInventoryMatrix: Record "BET FN Inventory Matrix"; var isHandled: Boolean)
    begin
    end;
}

