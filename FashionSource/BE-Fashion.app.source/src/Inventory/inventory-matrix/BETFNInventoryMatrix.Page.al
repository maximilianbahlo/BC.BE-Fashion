/// <summary>
/// [inventory-matrix]
/// Modules: 
/// </summary>
page 5079316 "BET FN Inventory Matrix"
{
    ApplicationArea = All;
    Caption = 'Inventory Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Inventory Matrix";
    UsageCategory = ReportsAndAnalysis;
    Extensible = true;
    Permissions = tabledata "BET FN Brand" = r,
                      tabledata "BET FN Colour" = r,
                      tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Division" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Inventory Matrix" = r,
                      tabledata "BET FN Main Waregroup" = r,
                      tabledata "BET FN Season" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Size Runs Total" = r,
                      tabledata "Company" = r,
                      tabledata "Date" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r;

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
                    field("Item No. Filter"; ItemNoFilterGlobal)
                    {
                        ToolTip = 'Specifies the Item No. Filter.';
                        Caption = 'Item No. Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemList: Page "Item List";
                        begin
                            ItemList.LookupMode(true);
                            if not (ItemList.RunModal() = Action::LookupOK) then
                                exit(false);

                            ItemNoFilterGlobal := CopyStr(ItemList.GetSelectionFilter(), 1, 250);
                            Text := ItemNoFilterGlobal;
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            ItemNoFilterGOnAfterValidate();
                        end;
                    }
                    field("Item No.2 Filter"; ItemNo2FilterGlobal)
                    {
                        ToolTip = 'Specifies the Item No. 2 Filter.';
                        Caption = 'Item No. 2 Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Item: Record Item;
                            SelectionFilterManagement: Codeunit SelectionFilterManagement;
                            ItemLookup: Page "Item Lookup";
                        begin
                            ItemLookup.LookupMode(true);
                            if not (ItemLookup.RunModal() = Action::LookupOK) then
                                exit(false);

                            ItemNo2FilterGlobal := CopyStr(ItemLookup.BETFN_GetSelectionFilterItemNo2(), 1, 250);
                            Text := ItemNo2FilterGlobal;
                            Item.Reset();
                            Item.SetFilter("No. 2", ItemNo2FilterGlobal);
                            ItemNoFilterGlobal := CopyStr(SelectionFilterManagement.GetSelectionFilterForItem(Item), 1, 250);
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            ItemNo2FilterGOnAfterValidate();
                        end;
                    }
                    field("Division Filter"; DivisionFilterGlobal)
                    {
                        ToolTip = 'Specifies the Division Filter.';
                        Caption = 'Division Filter';
                        QuickEntry = false;
                        Visible = DivisionVisible;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNDivision: Record "BET FN Division";
                            BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
                        begin
                            BETFNDivision.Reset();
                            if Page.RunModal(0, BETFNDivision) <> Action::LookupOK then
                                exit(false);

                            DivisionFilterGlobal := CopyStr(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNDivision, BETFNDivision.FieldNo(Code)), 1, 250);
                            if DivisionFilterGlobal = '' then
                                DivisionFilterGlobal := BETFNDivision.Code;

                            Text := DivisionFilterGlobal;
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            DivisionFilterGOnAfterValidate();
                        end;
                    }
                    field("Main Waregroup Filter"; MainWaregroupFilterGlobal)
                    {
                        ToolTip = 'Specifies the Main Waregroup Filter.';
                        Caption = 'Main Waregroup Filter';
                        QuickEntry = false;
                        Visible = MainWaregroupVisible;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNMainWaregroup: Record "BET FN Main Waregroup";
                            BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
                        begin
                            BETFNMainWaregroup.Reset();
                            if Page.RunModal(0, BETFNMainWaregroup) <> Action::LookupOK then
                                exit(false);

                            MainWaregroupFilterGlobal := CopyStr(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNMainWaregroup, BETFNMainWaregroup.FieldNo(Code)), 1, 250);
                            if MainWaregroupFilterGlobal = '' then
                                MainWaregroupFilterGlobal := BETFNMainWaregroup.Code;

                            Text := MainWaregroupFilterGlobal;
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            MainWaregroupFilterGOnAfterVal();
                        end;
                    }
                    field("Item Cat. Filter"; ItemCategoryFilterGlobal)
                    {
                        ToolTip = 'Specifies the item category filter.';
                        Caption = 'Item Category Filter';
                        QuickEntry = false;
                        Visible = ItemCategoryCodeVisible;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemCategory: Record "Item Category";
                            BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
                        begin
                            ItemCategory.Reset();
                            if Page.RunModal(0, ItemCategory) <> Action::LookupOK then
                                exit(false);

                            ItemCategoryFilterGlobal := CopyStr(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(ItemCategory, ItemCategory.FieldNo(Code)), 1, 250);
                            if ItemCategoryFilterGlobal = '' then
                                ItemCategoryFilterGlobal := ItemCategory.Code;

                            Text := ItemCategoryFilterGlobal;
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            ItemCatFilterGOnAfterValidate();
                        end;
                    }
                    field("Brand Filter"; BrandFilterGlobal)
                    {
                        ToolTip = 'Specifies the Brand Filter.';
                        Caption = 'Brand Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNBrand: Record "BET FN Brand";
                            BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
                        begin
                            BETFNBrand.Reset();
                            if Page.RunModal(0, BETFNBrand) <> Action::LookupOK then
                                exit(false);

                            BrandFilterGlobal := CopyStr(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNBrand, BETFNBrand.FieldNo(Code)), 1, 250);
                            if BrandFilterGlobal = '' then
                                BrandFilterGlobal := BETFNBrand.Code;

                            Text := BrandFilterGlobal;
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            BrandFilterGOnAfterValidate();
                        end;
                    }
                    field("Vendor Filter"; VendorFilterGlobal)
                    {
                        ToolTip = 'Specifies the Vendor Filter.';
                        Caption = 'Vendor Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            VendorList: Page "Vendor List";
                        begin
                            VendorList.LookupMode(true);
                            if not (VendorList.RunModal() = Action::LookupOK) then
                                exit(false);

                            VendorFilterGlobal := CopyStr(VendorList.GetSelectionFilter(), 1, 250);
                            Text := VendorFilterGlobal;
                            exit(true);

                        end;

                        trigger OnValidate()
                        begin
                            VendorFilterGOnAfterValidate();
                        end;
                    }
                    field("Colour Filter"; ColourFilterGlobal)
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
                            if Item.Get(CopyStr(ItemNoFilterGlobal, 1, MaxStrLen(Item."No."))) then begin
                                BETFNColoursAssigned.Reset();
                                BETFNColoursAssigned.SetRange("Item No.", ItemNoFilterGlobal);

                                BETFNModelAssignedColours.SetTableView(BETFNColoursAssigned);
                                BETFNModelAssignedColours.LookupMode(true);
                                if not (BETFNModelAssignedColours.RunModal() = Action::LookupOK) then
                                    exit(false);

                                ColourFilterGlobal := CopyStr(BETFNModelAssignedColours.GetSelectionFilter(), 1, 250);
                                Text := ColourFilterGlobal;
                                exit(true);
                            end else begin
                                BETFNColours.LookupMode(true);
                                if not (BETFNColours.RunModal() = Action::LookupOK) then
                                    exit(false);

                                ColourFilterGlobal := CopyStr(BETFNColours.GetSelectionFilter(), 1, 250);
                                Text := ColourFilterGlobal;
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            ColourFilterGOnAfterValidate();
                        end;
                    }
                    field("Size Run Filter"; SizeRunFilterGlobal)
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
                            if Item.Get(CopyStr(ItemNoFilterGlobal, 1, MaxStrLen(Item."No."))) then begin
                                BETFNSizeRunAssigend.Reset();
                                BETFNSizeRunAssigend.SetRange("Item No.", ItemNoFilterGlobal);

                                BETFNAssigendSizeRuns.SetTableView(BETFNSizeRunAssigend);
                                BETFNAssigendSizeRuns.LookupMode(true);
                                if not (BETFNAssigendSizeRuns.RunModal() = Action::LookupOK) then
                                    exit(false);

                                SizeRunFilterGlobal := CopyStr(BETFNAssigendSizeRuns.GetSelectionFilter(), 1, 250);
                                Text := SizeRunFilterGlobal;
                                exit(true);
                            end else begin
                                BETFNSizeRunList.LookupMode(true);
                                if not (BETFNSizeRunList.RunModal() = Action::LookupOK) then
                                    exit(false);

                                SizeRunFilterGlobal := CopyStr(BETFNSizeRunList.GetSelectionFilter(), 1, 250);
                                Text := SizeRunFilterGlobal;
                                exit(true);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            SizeRunFilterGOnAfterValidate();
                        end;
                    }
                    field("Location Filter"; LocationFilterGlobal)
                    {
                        ToolTip = 'Specifies the Location Filter.';
                        Caption = 'Location Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList: Page "Location List";
                        begin
                            LocationList.LookupMode(true);
                            if not (LocationList.RunModal() = Action::LookupOK) then
                                exit(false);

                            LocationFilterGlobal := CopyStr(LocationList.GetSelectionFilter(), 1, 250);
                            Text := LocationFilterGlobal;
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            LocationFilterGOnAfterValidate();
                        end;
                    }
                    field("Company Filter"; CompanyFilterGlobal)
                    {
                        ToolTip = 'Specifies the Company Filter.';
                        Caption = 'Company Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Company: Record Company;
                            BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
                            Companies: Page Companies;
                        begin
                            Companies.LookupMode(true);
                            if Companies.RunModal() <> Action::LookupOK then
                                exit(false);

                            Companies.SetSelectionFilter(Company);

                            CompanyFilterGlobal := BETFNSelctnFltrMgtFuncs.GetSelectionFilter(Company, Company.FieldNo(Name));
                            if CompanyFilterGlobal = '' then
                                CompanyFilterGlobal := Company.Name;

                            Text := CompanyFilterGlobal;

                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            CompanyFilterGOnAfterValidate();
                        end;
                    }
                    field("Items With Inventory Only"; ItemsWithInventoryOnlyGlobal)
                    {
                        ToolTip = 'Specifies if only items with inventory will be shown.';
                        Caption = 'Only show Items with Inventory';
                        QuickEntry = false;
                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Season Filter"; SeasonFilterGlobal)
                    {
                        ToolTip = 'Specifies the Season Filter.';
                        Caption = 'Season';
                        QuickEntry = false;
                        Visible = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNSeason: Record "BET FN Season";
                            BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
                        begin
                            BETFNSeason.Reset();
                            if Page.RunModal(0, BETFNSeason) <> Action::LookupOK then
                                exit(false);

                            SeasonFilterGlobal := CopyStr(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNSeason, BETFNSeason.FieldNo(Code)), 1, 250);
                            if SeasonFilterGlobal = '' then
                                SeasonFilterGlobal := BETFNSeason.Code;

                            Text := SeasonFilterGlobal;
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            SeasonFilterGOnAfterValidate();
                        end;
                    }
                }
                group(Visibility)
                {
                    Caption = 'Visibility';

                    field(ItemNoVisible; ItemNoVisible)
                    {
                        Caption = 'Item No. visible';
                        ToolTip = 'Toggles the visibility of Field Item No. in lines.';
                        QuickEntry = false;
                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field(ItemNo2Visible; ItemNo2Visible)
                    {
                        Caption = 'Item No. 2 visible';
                        ToolTip = 'Toggles the visibility of Field Item No. 2 in lines.';
                        QuickEntry = false;
                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field(ItemDescriptionVisible; ItemDescriptionVisible)
                    {
                        Caption = 'Item Description visible';
                        ToolTip = 'Toggles the visibility of Field Item Description in lines.';
                        QuickEntry = false;
                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field(LocationNameVisible; LocationNameVisible)
                    {
                        Caption = 'Location Name visible';
                        ToolTip = 'Toggles the visibility of Field Location Name in lines.';
                        QuickEntry = false;
                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                }
                group("Date Filter")
                {
                    Caption = 'Date Filter';
                    field("Show Inventory"; ShowInventoryGlobal)
                    {
                        ToolTip = 'Specifies if the inventory will be shown.';
                        Caption = 'Inventory';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Date Filter Inventory"; DateFilterInventoryGlobal)
                    {
                        ToolTip = 'Specifies the Date Filter for the Inventory.';
                        Caption = 'Date Filter Inventory';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            DateFilterInventoryGOnAfterVal();
                        end;
                    }
                    field("Show Sale"; ShowSaleGlobal)
                    {
                        ToolTip = 'Specifies if the sales will be shown.';
                        Caption = 'Sale';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Date Filter Sales"; DateFilterSalesGlobal)
                    {
                        ToolTip = 'Specifies the Date Filter for Sales.';
                        Caption = 'Date Filter Sales';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            DateFilterSalesGOnAfterValidat();
                        end;
                    }
                    field("Show Purchase"; ShowPurchaseGlobal)
                    {
                        ToolTip = 'Specifies if the purchases will be shown.';
                        Caption = 'Purchase';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Date Filter Purchase"; DateFilterPurchaseGlobal)
                    {
                        ToolTip = 'Specifies the Date Filter for Purchases.';
                        Caption = 'Date Filter Purchase';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            DateFilterPurchaseGOnAfterVali();
                        end;
                    }
                    field("Sales Order"; ShowSalesOrderGlobal)
                    {
                        ToolTip = 'Specifies if sales orders will be shown.';
                        Caption = 'Sales Order';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Sales Order Filter"; DateFilterSalesOrderGlobal)
                    {
                        ToolTip = 'Specifies the Sales Order Filter.';
                        Caption = 'Date Filter Sales Order';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            DateFilterSalesOrderGOnAfterVa();
                        end;
                    }
                    field("Show Whse. Shipment"; ShowWarehouseShipmentGlobal)
                    {
                        ToolTip = 'Specifies if warehouse shipments will be shown.';
                        Caption = 'Warehouse Shipment';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Date Filter Whse. Shipment"; DateFilterWarehouseShipmentGlobal)
                    {
                        ToolTip = 'Specifies the Date Filter for warehouse shipments.';
                        Caption = 'Datefilter Whs. Shipment';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            DateFilterWhsShipmentGOnAfterVa();
                        end;
                    }
                    field("Show Purchase Order"; ShowPurchaseOrderGlobal)
                    {
                        ToolTip = 'Specifies if purchase orders will be shown.';
                        Caption = 'Purchase Order';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Date Filter Purchase Order"; DateFilterPurchaseOrderGlobal)
                    {
                        ToolTip = 'Specifies the Date Filter for Purchase Orders.';
                        Caption = 'Date Filter Purchase Order';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            DateFilterPurchaseOrderGOnAfte();
                        end;
                    }
                    field("Show Keep In Stock Qty."; ShowKeepInStockQtyGlobal)
                    {
                        Caption = 'Keep in Stock Quantity';
                        ToolTip = 'Specifies if the Keep In Stock quantity will be shown in the matrix. The line shows only the latest keep in stock qty!';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                            if ShowKeepInStockQtyGlobal then begin
                                Rec."Start Date Keep in Stock Qty." := Today();
                                Rec."Ending Date Keep in Stock Qty." := 0D;

                                if not Rec.Modify() then
                                    Rec.Insert();
                            end;
                            CurrPage.Update(false);
                        end;
                    }
                    group("")
                    {
                        Visible = ShowKeepInStockQtyGlobal;
                        ShowCaption = false;
                        field("Start Date Keep in Stock Qty."; Rec."Start Date Keep in Stock Qty.")
                        {
                            Caption = 'Start Date Keep in Stock Qty.';
                            ShowMandatory = true;

                            trigger OnValidate()
                            begin
                                ShowOnPush();
                            end;
                        }
                        field("End Date Keep in Stock Qty."; Rec."Ending Date Keep in Stock Qty.")
                        {
                            Caption = 'End Date Keep in Stock Qty.';
                        }
                    }
                }
                group(Item)
                {
                    Caption = 'Item';
                    field(ScanField; BarcodeGlobal)
                    {
                        ToolTip = 'Specifies the Scanfield.';
                        Caption = 'Scan';

                        trigger OnValidate()
                        var
                            ItemVariant: Record "Item Variant";
                            BETFNBarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
                            ItemNo: Code[20];
                            VariantCode: Code[10];
                        begin

                            Clear(BETFNBarcodeScanMgt);
                            Clear(ItemNo);
                            Clear(VariantCode);

                            if BETFNBarcodeScanMgt.CheckBarcodeEx(BarcodeGlobal, ItemNo, VariantCode) <> Enum::"BET FN Barcode Scan Source"::" " then begin
                                ItemVariant.Get(ItemNo, VariantCode);

                                ItemNoFilterGlobal := ItemVariant."Item No.";
                                ColourFilterGlobal := ItemVariant."BET FN Colour";
                                SizeRunFilterGlobal := ItemVariant."BET FN Size Run";

                                ItemNoFilterGOnAfterValidate();
                                ColourFilterGOnAfterValidate();
                                SizeRunFilterGOnAfterValidate();

                                StartCalcualtion();
                            end;

                            Clear(BarcodeGlobal);

                            CurrPage.Update(false);
                        end;
                    }
                }
            }
            group(AvailLines)
            {
                ShowCaption = false;
                part(SubForm; "BET FN Inventory Matrix Subp")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1902175407; "BET FN Item Picture Part")
            {
                Provider = SubForm;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColoursGlobal;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Provider = SubForm;
                Visible = UseAssignedColoursGlobal;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                Provider = SubForm;
                SubPageLink = "No." = field("Item No.");
                Visible = true;
            }
            part(Control; "BET FN Keep In Stock Qty FactB")
            {
                Provider = SubForm;
                SubPageLink = "Item No." = field("Item No."), "Location Code" = field("Location Code"), Colour = field(Colour), "Size Run" = field("Size Run");
                SubPageView = sorting("Item No.", Colour, "Size Run", Size, "Starting Date");
                Visible = ShowKeepInStockQtyGlobal;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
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
                ToolTip = 'Calculates the lines corresponding to the entered filters and options.';
                Image = Refresh;
                ShortcutKey = 'F7';

                trigger OnAction()
                var
                    DateFilterInventory: Date;
                begin
                    StartCalcualtion();

                    CurrPage.SubForm.Page.ActivateFirstLine();
                    if Rec.GetFilter("Date Filter Inventory") <> '' then
                        DateFilterInventory := Rec.GetRangeMax("Date Filter Inventory");
                    CurrPage.SubForm.Page.SetGlobalFilterRec(DateFilterInventory, DateFilterSalesGlobal, DateFilterPurchaseGlobal, DateFilterSalesOrderGlobal, DateFilterWarehouseShipmentGlobal, DateFilterPurchaseOrderGlobal);
                end;
            }
            action("Copy Keep in Stock Qties.")
            {
                Caption = 'Copy Keep in Stock Qties.';
                ToolTip = 'Copy Keep in Stock Qties.';
                Image = Copy;
                Enabled = ShowKeepInStockQtyGlobal;

                trigger OnAction()
                var
                    TempBETFNInventoryMatrix: Record "BET FN Inventory Matrix" temporary;
                    BETFNCopyKeepInStckQty: Report "BET FN Copy Keep In Stck Qty";
                    BETFNCreateInventoryMatrix: Codeunit "BET FN Create Inventory Matrix";
                begin

                    Clear(BETFNCreateInventoryMatrix);
                    CurrPage.SubForm.Page.GetTmpRec(TempBETFNInventoryMatrix);

                    OnBeforeCopyKeepInStockQty(TempBETFNInventoryMatrix, Rec);

                    BETFNCopyKeepInStckQty.SetMatrix(Rec, TempBETFNInventoryMatrix);
                    BETFNCopyKeepInStckQty.RunModal();
                end;
            }
            action("Save keep in stock quantity")
            {
                Caption = 'Save keep in stock quantity';
                ToolTip = 'Save keep in stock quantity';
                Image = Save;
                Enabled = ShowKeepInStockQtyGlobal;

                trigger OnAction()
                var
                    TempBETFNInventoryMatrix: Record "BET FN Inventory Matrix" temporary;
                    BETFNCreateInventoryMatrix: Codeunit "BET FN Create Inventory Matrix";
                begin
                    Clear(BETFNCreateInventoryMatrix);
                    CurrPage.SubForm.Page.GetTmpRec(TempBETFNInventoryMatrix);
                    BETFNCreateInventoryMatrix.WriteKeepInStockQty(TempBETFNInventoryMatrix, Rec, true);
                    StartCalcualtion();
                    CurrPage.SubForm.Page.ActivateFirstLine();
                end;
            }
            action("&Print")
            {
                Caption = 'Print';
                ToolTip = 'Print';
                Image = Print;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36962 Pending - Not used anymore';
                ObsoleteTag = '25.3';


                trigger OnAction()
                begin
#pragma warning disable AL0432
                    CurrPage.SubForm.Page.PrintInventoryMatrix();
#pragma warning restore AL0432
                end;
            }
            action(AvailabilityMatrix)
            {
                Caption = 'Availability Matrix';
                ToolTip = 'Opens Availability Matrix prefiltered with values on this page.';
                Image = ItemAvailability;
                Visible = true;

                trigger OnAction()
                var
                    Item: Record Item;
                    Location: Record Location;
                    BETFNColour: Record "BET FN Colour";
                    BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
                    BETFNItemAvailabilityMtx: Page "BET FN Item Availability Mtx";
                    MultipleItemsErr: Label 'Availability matrix needs one specific item. Empty filter or filter with multiple items not allowed.';
                begin
                    if Item.Get(CopyStr(ItemNoFilterGlobal, 1, MaxStrLen(Item."No."))) then
                        BETFNItemAvailabilityMtx.SetItemNoFilter(CopyStr(ItemNoFilterGlobal, 1, 20))
                    else
                        Error(MultipleItemsErr);
                    if LocationFilterGlobal <> '' then
                        if Location.Get(CopyStr(LocationFilterGlobal, 1, MaxStrLen(Location."Code"))) then
                            BETFNItemAvailabilityMtx.SetLocationFilter(CopyStr(LocationFilterGlobal, 1, 10));
                    if ColourFilterGlobal <> '' then
                        if BETFNColour.Get(CopyStr(ColourFilterGlobal, 1, MaxStrLen(BETFNColour.Code))) then
                            BETFNItemAvailabilityMtx.SetColourFilter(CopyStr(ColourFilterGlobal, 1, 35));
                    if SizeRunFilterGlobal <> '' then
                        if BETFNSizeRunsTotal.Get(CopyStr(SizeRunFilterGlobal, 1, MaxStrLen(BETFNSizeRunsTotal.Code))) then
                            BETFNItemAvailabilityMtx.SetSizeRunFilter(CopyStr(SizeRunFilterGlobal, 1, 10));
                    BETFNItemAvailabilityMtx.RunModal();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Create Inventory Matrix_Promoted"; "Create Inventory Matrix")
                {
                }
                actionref("Save keep in stock quantity_Promoted"; "Save keep in stock quantity")
                {
                }
                actionref("Copy Keep in Stock Qties._Promoted"; "Copy Keep in Stock Qties.")
                {
                }
#pragma warning disable AL0432
                actionref("&Print_Promoted"; "&Print")
#pragma warning restore AL0432
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#36962 Pending - Not used anymore';
                    ObsoleteTag = '25.3';
                    Visible = false;
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Keep in Stock Qty.', Comment = 'Generated from the PromotedActionCategories property index 3.';
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        ItemCategoryCodeVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"BET FN Inventory Matrix");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Inventory Matrix");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Inventory Matrix");
        SetGeneralVisibility();

        SetItemFilter(CopyStr(Rec.GetFilter("Item No. Filter"), 1, 250));

        if Rec.GetFilter("Colour Filter") <> '' then
            SetColourFilter(CopyStr(Rec.GetFilter("Colour Filter"), 1, 250));

        if Rec.GetFilter("Location Filter") <> '' then
            SetLocationFilter(CopyStr(Rec.GetFilter("Location Filter"), 1, 250));

        if Rec.GetFilter("Size Run Filter") <> '' then
            SetSizeRunFilter(CopyStr(Rec.GetFilter("Size Run Filter"), 1, 250));

        DateFilterInventoryGlobal := '';
        Rec.SetFilter("Date Filter Inventory", DateFilterInventoryGlobal);
        DateFilterSalesGlobal := '';
        Rec.SetFilter("Date Filter Sales", DateFilterSalesGlobal);
        DateFilterPurchaseGlobal := '';
        Rec.SetFilter("Date Filter Purchase", DateFilterPurchaseGlobal);
        DateFilterSalesOrderGlobal := '';
        Rec.SetFilter("Date Filter Sales Order", DateFilterSalesOrderGlobal);
        DateFilterPurchaseOrderGlobal := '';
        Rec.SetFilter("Date Filter Purchase Order", DateFilterPurchaseOrderGlobal);

        if not SetFilterGlobal then begin
            Rec.Reset();
            ShowInventoryGlobal := true;
            ColourFilterGlobal := '';
            Rec.SetFilter("Colour Filter", ColourFilterGlobal);
            SizeRunFilterGlobal := '';
            Rec.SetFilter("Size Run Filter", SizeRunFilterGlobal);
        end else begin
            Rec.SetFilter("Colour Filter", '');
            Rec.SetFilter("Size Run Filter", '');
            Rec.SetFilter("Location Filter", '');

            Rec.SetFilter("Item No. Filter", ItemNoFilterGlobal);

            if ColourFilterGlobal <> '' then
                Rec.SetFilter("Colour Filter", ColourFilterGlobal);
            if SizeRunFilterGlobal <> '' then
                Rec.SetFilter("Size Run Filter", SizeRunFilterGlobal);
            if LocationFilterGlobal <> '' then
                Rec.SetFilter("Location Filter", LocationFilterGlobal);

            if not SkipSalesGlobal then
                ShowSaleGlobal := true;

            if not SkipPurchasesGlobal then
                ShowPurchaseGlobal := true;

            ShowInventoryGlobal := true;
            StartCalcualtion();

            CurrPage.SubForm.Page.ActivateFirstLine();

            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
                UseAssignedColoursGlobal := true
            else
                UseAssignedColoursGlobal := false;
        end;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        DivisionVisible: Boolean;
        ItemsWithInventoryOnlyGlobal: Boolean;
        MainWaregroupVisible: Boolean;
        ItemCategoryCodeVisible: Boolean;
        SetFilterGlobal: Boolean;
        ShowInventoryGlobal: Boolean;
        ShowKeepInStockQtyGlobal: Boolean;
        ShowPurchaseGlobal: Boolean;
        ShowPurchaseOrderGlobal: Boolean;
        ShowSaleGlobal: Boolean;
        ShowSalesOrderGlobal: Boolean;
        ShowWarehouseShipmentGlobal: Boolean;
        SkipPurchasesGlobal: Boolean;
        SkipSalesGlobal: Boolean;
        UseAssignedColoursGlobal: Boolean;
        BarcodeGlobal: Code[50];
        BrandFilterGlobal: Code[250];
        ColourFilterGlobal: Code[250];
        DivisionFilterGlobal: Code[250];
        ItemCategoryFilterGlobal: Code[250];
        ItemNo2FilterGlobal: Code[250];
        ItemNoFilterGlobal: Code[250];
        LocationFilterGlobal: Code[250];
        MainWaregroupFilterGlobal: Code[250];
        SeasonFilterGlobal: Code[250];
        SizeRunFilterGlobal: Code[250];
        VendorFilterGlobal: Code[250];
        CompanyFilterGlobal: Text;
        DateFilterInventoryGlobal: Text;
        DateFilterPurchaseGlobal: Text;
        DateFilterPurchaseOrderGlobal: Text;
        DateFilterSalesGlobal: Text;
        DateFilterSalesOrderGlobal: Text;
        DateFilterWarehouseShipmentGlobal: Text;
        ItemNoVisible: Boolean;
        ItemNo2Visible: Boolean;
        ItemDescriptionVisible: Boolean;
        LocationNameVisible: Boolean;

    procedure StartCalcualtion()
    begin
        CurrPage.SaveRecord();
        CurrPage.SubForm.Page.SetItemsWithInventoryOnly(ItemsWithInventoryOnlyGlobal);
        CurrPage.SubForm.Page.SetVisibility(ItemNoVisible, ItemNo2Visible, ItemDescriptionVisible, LocationNameVisible);
        CurrPage.SubForm.Page.CallInventoryMatrixCreation(Rec,
                                                          ShowInventoryGlobal,
                                                          ShowSaleGlobal,
                                                          ShowPurchaseGlobal,
                                                          ShowSalesOrderGlobal,
                                                          ShowPurchaseOrderGlobal,
                                                          ShowKeepInStockQtyGlobal,
                                                          ShowWarehouseShipmentGlobal);


    end;

    procedure GetSubform(): Page "BET FN Inventory Matrix Subp"
    begin
        exit(CurrPage.SubForm.Page);
    end;

    procedure SetItemFilter(ItemNoFilter: Code[250])
    begin
        if ItemNoFilter <> '' then begin
            ItemNoFilterGlobal := ItemNoFilter;
            SetFilterGlobal := true;
        end;
    end;

    procedure SetColourFilter(ColourFilter: Code[250])
    begin
        if ColourFilter <> '' then begin
            ColourFilterGlobal := ColourFilter;
            SetFilterGlobal := true;
        end;
    end;

    procedure SetLocationFilter(LocationFilter: Code[250])
    begin
        if LocationFilter <> '' then begin
            LocationFilterGlobal := LocationFilter;
            SetFilterGlobal := true;
        end;
    end;

    procedure SetSizeRunFilter(SizeRunFilter: Code[250])
    begin
        if SizeRunFilter <> '' then begin
            SizeRunFilterGlobal := SizeRunFilter;
            SetFilterGlobal := true;
        end;
    end;

    procedure SetSkipSales(SkipSales: Boolean)
    begin
        SkipSalesGlobal := SkipSales;
    end;

    procedure SetSkipPurchases(SkipPurchases: Boolean)
    begin
        SkipPurchasesGlobal := SkipPurchases;
    end;

    local procedure ItemNoFilterGOnAfterValidate()
    var
        ItemRec: Record Item;
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        ShowOnPush();
        Rec.SetFilter("Item No. Filter", ItemNoFilterGlobal);
        ItemNoFilterGlobal := CopyStr(Rec.GetFilter("Item No. Filter"), 1, 250);

        if ItemNoFilterGlobal = '' then begin
            ItemNo2FilterGlobal := '';
            Rec.SetFilter("Item No. 2 Filter", ItemNo2FilterGlobal);
            CurrPage.Update(false);
            exit;
        end;

        ItemRec.Reset();
        ItemRec.SetFilter("No.", ItemNoFilterGlobal);
        ItemNo2FilterGlobal := CopyStr(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(ItemRec, ItemRec.FieldNo("No. 2")), 1, 250);
        Rec.SetFilter("Item No. 2 Filter", ItemNo2FilterGlobal);
        ItemNo2FilterGlobal := CopyStr(Rec.GetFilter("Item No. 2 Filter"), 1, 250);
        CurrPage.Update(false);
    end;

    local procedure ItemNo2FilterGOnAfterValidate()
    var
        Item2: Record Item;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        ShowOnPush();
        Rec.SetFilter("Item No. 2 Filter", ItemNo2FilterGlobal);
        ItemNo2FilterGlobal := CopyStr(Rec.GetFilter("Item No. 2 Filter"), 1, 250);

        if ItemNo2FilterGlobal = '' then begin
            ItemNoFilterGlobal := '';
            Rec.SetFilter("Item No. Filter", ItemNoFilterGlobal);
            CurrPage.Update(false);
            exit;
        end;

        Item2.Reset();
        Item2.SetFilter("No. 2", ItemNo2FilterGlobal);
        ItemNoFilterGlobal := CopyStr(SelectionFilterManagement.GetSelectionFilterForItem(Item2), 1, 250);
        Rec.SetFilter("Item No. Filter", ItemNoFilterGlobal);
        ItemNoFilterGlobal := CopyStr(Rec.GetFilter("Item No. Filter"), 1, 250);

        CurrPage.Update(false);
    end;

    local procedure DivisionFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Division Filter", DivisionFilterGlobal);
        DivisionFilterGlobal := CopyStr(Rec.GetFilter("Division Filter"), 1, 250);
    end;

    local procedure MainWaregroupFilterGOnAfterVal()
    begin
        ShowOnPush();
        Rec.SetFilter("Main Waregroup Filter", MainWaregroupFilterGlobal);
        MainWaregroupFilterGlobal := CopyStr(Rec.GetFilter("Main Waregroup Filter"), 1, 250);
    end;

    local procedure ItemCatFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Item Category Filter", ItemCategoryFilterGlobal);
        ItemCategoryFilterGlobal := CopyStr(Rec.GetFilter("Item Category Filter"), 1, 250);
    end;

    local procedure BrandFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Brand Filter", BrandFilterGlobal);
        BrandFilterGlobal := CopyStr(Rec.GetFilter("Brand Filter"), 1, 250);
    end;

    local procedure VendorFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Vendor Filter", VendorFilterGlobal);
        VendorFilterGlobal := CopyStr(Rec.GetFilter("Vendor Filter"), 1, 250);
    end;

    local procedure ColourFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Colour Filter", ColourFilterGlobal);
        ColourFilterGlobal := CopyStr(Rec.GetFilter("Colour Filter"), 1, 250);
    end;

    local procedure SizeRunFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Size Run Filter", SizeRunFilterGlobal);
        SizeRunFilterGlobal := CopyStr(Rec.GetFilter("Size Run Filter"), 1, 250);
    end;

    local procedure LocationFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Location Filter", LocationFilterGlobal);
        LocationFilterGlobal := CopyStr(Rec.GetFilter("Location Filter"), 1, 250);
    end;

    local procedure SeasonFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Season Filter", SeasonFilterGlobal);
        SeasonFilterGlobal := CopyStr(Rec.GetFilter("Season Filter"), 1, 250);
    end;

    local procedure DateFilterInventoryGOnAfterVal()
    begin
        MakeDateFilter(DateFilterInventoryGlobal);
        ShowOnPush();
        Rec.SetFilter("Date Filter Inventory", DateFilterInventoryGlobal);
    end;

    local procedure DateFilterSalesGOnAfterValidat()
    begin
        MakeDateFilter(DateFilterSalesGlobal);
        ShowOnPush();
        Rec.SetFilter("Date Filter Sales", DateFilterSalesGlobal);
    end;

    local procedure DateFilterPurchaseGOnAfterVali()
    begin
        MakeDateFilter(DateFilterPurchaseGlobal);
        ShowOnPush();
        Rec.SetFilter("Date Filter Purchase", DateFilterPurchaseGlobal);
    end;

    local procedure DateFilterSalesOrderGOnAfterVa()
    begin
        MakeDateFilter(DateFilterSalesOrderGlobal);
        ShowOnPush();
        Rec.SetFilter("Date Filter Sales Order", DateFilterSalesOrderGlobal);
    end;

    local procedure DateFilterPurchaseOrderGOnAfte()
    begin
        MakeDateFilter(DateFilterPurchaseOrderGlobal);
        ShowOnPush();
        Rec.SetFilter("Date Filter Purchase Order", DateFilterPurchaseOrderGlobal);
    end;

    procedure SetOnlyItemWithInv(ItemsWithInventoryOnly: Boolean)
    begin
        ItemsWithInventoryOnlyGlobal := ItemsWithInventoryOnly;
    end;

    local procedure ShowOnPush()
    begin
        CurrPage.SubForm.Page.DeleteTmpLines();
    end;

    local procedure CompanyFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Company Filter", CompanyFilterGlobal);
        CompanyFilterGlobal := Rec.GetFilter("Company Filter");
    end;

    local procedure DateFilterWhsShipmentGOnAfterVa()
    begin
        MakeDateFilter(DateFilterWarehouseShipmentGlobal);
        ShowOnPush();
        Rec.SetFilter("Date Filter Whs. Shipment", DateFilterWarehouseShipmentGlobal);
    end;

    local procedure MakeDateFilter(var DateFilter: Text)
    var
        Date: Record Date;
    begin
        Clear(Date);
        Date.SetFilter("Period Start", DateFilter);

        DateFilter := Date.GetFilter("Period Start");
    end;

    procedure SetShowKeepInStockQty(ShowKeepInStockQty: Boolean)
    begin
        ShowKeepInStockQtyGlobal := ShowKeepInStockQty;
    end;

    local procedure SetGeneralVisibility()
    begin
        OnSetGeneralVisibilityOnSetItemNoVisible(ItemNoVisible);
        OnSetGeneralVisibilityOnSetItemNo2Visible(ItemNo2Visible);
        OnSetGeneralVisibilityOnSetItemDescriptionVisible(ItemDescriptionVisible);
        OnSetGeneralVisibilityOnSetLocationNameVisible(LocationNameVisible);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCopyKeepInStockQty(var BETFNInventoryMatrixTemp: Record "BET FN Inventory Matrix" temporary; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetGeneralVisibilityOnSetItemNoVisible(var ItemNoVisible: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetGeneralVisibilityOnSetItemNo2Visible(var ItemNo2Visible: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetGeneralVisibilityOnSetItemDescriptionVisible(var ItemDescriptionVisible: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetGeneralVisibilityOnSetLocationNameVisible(var LocationNameVisible: Boolean)
    begin
    end;
}