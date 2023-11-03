/// <summary>
/// [inventory-matrix]
/// Modules: 
/// </summary>
page 5079316 "BET FN Inventory Matrix"
{
    // BEDAV SF 22.04.15 Anp. in LookUps, damit Validierung ausgelöst wird
    // BEDAV FN BSF 09.07.2015 - Mandantenfilter eingebaut
    // BEDAV USC 04.11.15 Anpassung an neues Farbdatenmodell
    // BEDAV USC 23.12.15 Druck der Bestandsanzeigematrix ausgeblendet, da dieser mit Anzeige nicht übereinstimmt (Ticket 579)
    // BEDAV SF 22.02.16 WA's anzeigen + new fkt DateFilterWhsShipmentGOnAfterVa
    // beterna USC 07.04.17 Sollmengen-Actions promoted (#873)
    // beterna MTH 15.02.17 - Datumsfilter korrekt anzeigen
    //                      - Scanfunktion
    // beterna KWE 26.04.19 - Code-Isolierung: FocusHandler + PingPong entfernt
    // beterna KWE 04.06.19 - Code-Isolierung: QuickEntry auf FALSE gesetzt (außer bei Scanfield)

    ApplicationArea = All;
    Caption = 'Inventory Matrix';
    DeleteAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Inventory Matrix";
    UsageCategory = ReportsAndAnalysis;


    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group("Item Filter")
                {
                    Caption = 'Item Filter';
                    field("Item No. Filter"; ItemNoFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No. Filter.';
                        Caption = 'Item No. Filter';
                        QuickEntry = false;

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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No. 2 Filter.';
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
                    field("Division Filter"; DivisionFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Division Filter.';
                        Caption = 'Division Filter';
                        QuickEntry = false;
                        Visible = DivisionVisible;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Division_LT: Record "BET FN Division";
                        begin
                            Division_LT.Reset();
                            if Page.RunModal(0, Division_LT) = Action::LookupOK then
                                if DivisionFilter_G = '' then
                                    DivisionFilter_G := Division_LT.Code
                                else
                                    DivisionFilter_G := DivisionFilter_G + '|' + Division_LT.Code;

                            DivisionFilterGOnAfterValidate(); //BEDAV SF 22.04.15 Damit Validate ausgelöst wird
                        end;

                        trigger OnValidate()
                        begin
                            DivisionFilterGOnAfterValidate();
                        end;
                    }
                    field("Main Waregroup Filter"; MainWaregroupFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Main Waregroup Filter.';
                        Caption = 'Main Waregroup Filter';
                        QuickEntry = false;
                        Visible = MainWaregroupVisible;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            MainWaregroup_LT: Record "BET FN Main Waregroup";
                        begin
                            MainWaregroup_LT.Reset();
                            if Page.RunModal(0, MainWaregroup_LT) = Action::LookupOK then
                                if MainWaregroupFilter_G = '' then
                                    MainWaregroupFilter_G := MainWaregroup_LT.Code
                                else
                                    MainWaregroupFilter_G := MainWaregroupFilter_G + '|' + MainWaregroup_LT.Code;

                            MainWaregroupFilterGOnAfterVal(); //BEDAV SF 22.04.15 Damit Validate ausgelöst wird
                        end;

                        trigger OnValidate()
                        begin
                            MainWaregroupFilterGOnAfterVal();
                        end;
                    }
                    field("Item Cat. Filter"; ItemCatFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the item category filter.';
                        Caption = 'Item Category Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemCat_LT: Record "Item Category";
                        begin
                            ItemCat_LT.Reset();
                            if Page.RunModal(0, ItemCat_LT) = Action::LookupOK then
                                if ItemCatFilter_G = '' then
                                    ItemCatFilter_G := ItemCat_LT.Code
                                else
                                    ItemCatFilter_G := ItemCatFilter_G + '|' + ItemCat_LT.Code;

                            ItemCatFilterGOnAfterValidate(); //BEDAV SF 22.04.15 Damit Validate ausgelöst wird
                        end;

                        trigger OnValidate()
                        begin
                            ItemCatFilterGOnAfterValidate();
                        end;
                    }
                    field("Brand Filter"; BrandFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Brand Filter.';
                        Caption = 'Brand Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Brand_LT: Record "BET FN Brand";
                        begin
                            Brand_LT.Reset();
                            if Page.RunModal(0, Brand_LT) = Action::LookupOK then
                                if BrandFilter_G = '' then
                                    BrandFilter_G := Brand_LT.Code
                                else
                                    BrandFilter_G := BrandFilter_G + '|' + Brand_LT.Code;

                            BrandFilterGOnAfterValidate(); //BEDAV SF 22.04.15 Damit Validate ausgelöst wird
                        end;

                        trigger OnValidate()
                        begin
                            BrandFilterGOnAfterValidate();
                        end;
                    }
                    field("Vendor Filter"; VendorFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Filter.';
                        Caption = 'Vendor Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            VendorList_LP: Page "Vendor List";
                        begin
                            VendorList_LP.LookupMode(true);
                            if not (VendorList_LP.RunModal() = Action::LookupOK) then
                                exit(false)
                            else
                                Text := VendorList_LP.GetSelectionFilter();
                            exit(true);

                            // VendorFilterGOnAfterValidate(); //BEDAV SF 22.04.15 Damit Validate ausgelöst wird
                        end;

                        trigger OnValidate()
                        begin
                            VendorFilterGOnAfterValidate();
                        end;
                    }
                    field("Colour Filter"; ColourFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour Filter.';
                        Caption = 'Colour Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Item: Record Item;
                            BETFNColoursAssigned: Record "BET FN Colours Assigned";
                            BETFNModelAssignedColours: Page "BET FN Model Assigned Colours";
                            BETFNColours: Page "BET FN Colours";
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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run Filter.';
                        Caption = 'Size Run Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Item: Record Item;
                            BETFNSizeRunAssigend: Record "BET FN Size Runs Assigned";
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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Location Filter.';
                        Caption = 'Location Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList_LP: Page "Location List";
                        begin
                            LocationList_LP.LookupMode(true);
                            if not (LocationList_LP.RunModal() = Action::LookupOK) then
                                exit(false);

                            Text := LocationList_LP.GetSelectionFilter();
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            LocationFilterGOnAfterValidate();
                        end;
                    }
                    field("Company Filter"; CompanyFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Company Filter.';
                        Caption = 'Company Filter';
                        QuickEntry = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Company_LT: Record Company;
                        begin
                            // BEDAV FN BSF 09.07.2015 ...
                            if Page.RunModal(Page::Companies, Company_LT) = Action::LookupOK then
                                if CompanyFilter_G = '' then
                                    CompanyFilter_G := Company_LT.Name
                                else
                                    CompanyFilter_G := CompanyFilter_G + '|' + Company_LT.Name;

                            CompanyFilterGOnAfterValidate();
                            // ... BEDAV FN BSF 09.07.2015
                        end;

                        trigger OnValidate()
                        begin
                            CompanyFilterGOnAfterValidate(); // ... BEDAV FN BSF 09.07.2015 ...
                        end;
                    }
                    field("Items With Inventory Only"; ItemsWithInventoryOnly_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if only items with inventory will be shown.';
                        Caption = 'Only show Items with Inventory';
                        QuickEntry = false;
                    }
                    field("Season Filter"; SeasonFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Season Filter.';
                        Caption = 'Season';
                        QuickEntry = false;
                        Visible = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Season_LT: Record "BET FN Season";
                        begin
                            Season_LT.Reset();
                            if Page.RunModal(0, Season_LT) = Action::LookupOK then
                                if SeasonFilter_G = '' then
                                    SeasonFilter_G := Season_LT.Code
                                else
                                    SeasonFilter_G := SeasonFilter_G + '|' + Season_LT.Code;

                            SeasonFilterGOnAfterValidate();//BEDAV SF 22.04.15 Damit Validate ausgelöst wird
                        end;

                        trigger OnValidate()
                        begin
                            SeasonFilterGOnAfterValidate();
                        end;
                    }
                }
                group("Date Filter")
                {
                    Caption = 'Date Filter';
                    field("Show Inventory"; ShowInventory_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the inventory will be shown.';
                        Caption = 'Inventory';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Date Filter Inventory"; DateFilterInventory_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Date Filter for the Inventory.';
                        Caption = 'Date Filter Inventory';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            DateFilterInventoryGOnAfterVal();
                        end;
                    }
                    field("Show Sale"; ShowSale_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the sales will be shown.';
                        Caption = 'Sale';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Date Filter Sales"; DateFilterSales_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Date Filter for Sales.';
                        Caption = 'Date Filter Sales';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            DateFilterSalesGOnAfterValidat();
                        end;
                    }
                    field("Show Purchase"; ShowPurchase_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the purchases will be shown.';
                        Caption = 'Purchase';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Date Filter Purchase"; DateFilterPurchase_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Date Filter for Purchases.';
                        Caption = 'Date Filter Purchase';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            DateFilterPurchaseGOnAfterVali();
                        end;
                    }
                    field("Sales Order"; ShowSalesOrder_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if sales orders will be shown.';
                        Caption = 'Sales Order';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Sales Order Filter"; DateFilterSalesOrder_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sales Order Filter.';
                        Caption = 'Date Filter Sales Order';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            DateFilterSalesOrderGOnAfterVa();
                        end;
                    }
                    field("Show Whse. Shipment"; ShowWhsShipment_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if warehouse shipments will be shown.';
                        Caption = 'Warehouse Shipment';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            //BEDAV SF 22.02.16
                            ShowOnPush();
                        end;
                    }
                    field("Date Filter Whse. Shipment"; DateFilterWhsShipment_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Date Filter for warehouse shipments.';
                        Caption = 'Datefilter Whs. Shipment';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            //BEDAV SF 22.02.16
                            DateFilterWhsShipmentGOnAfterVa();
                        end;
                    }
                    field("Show Purchase Order"; ShowPurchaseOrder_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if purchase orders will be shown.';
                        Caption = 'Purchase Order';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                        end;
                    }
                    field("Date Filter Purchase Order"; DateFilterPurchaseOrder_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Date Filter for Purchase Orders.';
                        Caption = 'Date Filter Purchase Order';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            DateFilterPurchaseOrderGOnAfte();
                        end;
                    }
                    field("Show Keep In Stock Qty."; ShowKeepInStockQty_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Keep in Stock Quantity';
                        Tooltip = 'Specifies if the Keep In Stock quantity will be shown in the matrix. The line shows only the latest keep in stock qty!';
                        QuickEntry = false;

                        trigger OnValidate()
                        begin
                            ShowOnPush();
                            if ShowKeepInStockQty_G then begin
                                Rec."Start Date Keep in Stock Qty." := Today();
                                Rec."Ending Date Keep in Stock Qty." := 0D;
                            end;
                            CurrPage.Update();
                        end;
                    }
                    group("")
                    {
                        Visible = ShowKeepInStockQty_G;
                        ShowCaption = false;
                        field("Start Date Keep in Stock Qty."; Rec."Start Date Keep in Stock Qty.")
                        {
                            ApplicationArea = All;
                            Caption = 'Start Date Keep in Stock Qty.';
                            ToolTip = 'Specifies the start date to be saved for the keep in stock qty. Only the qty with this specific start date will be saved later.';
                            ShowMandatory = true;

                            trigger OnValidate()
                            begin
                                ShowOnPush();
                                CurrPage.Update();
                            end;
                        }
                        field("End Date Keep in Stock Qty."; Rec."Ending Date Keep in Stock Qty.")
                        {
                            ApplicationArea = All;
                            Caption = 'End Date Keep in Stock Qty.';
                            ToolTip = 'Specifies the end date to be saved for the keep in stock qty. If specified only the Qty with this specific end date will be saved later.';

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                    }
                }
                group(Item)
                {
                    Caption = 'Item';
                    field(ScanField; Barcode_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Scanfield.';
                        Caption = 'Scan';

                        trigger OnValidate()
                        var
                            ItemVariant_LT: Record "Item Variant";
                            BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                            ItemNo_L: Code[20];
                            VarCode_L: Code[10];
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
            group(AvailLines)
            {
                Caption = 'Available Lines';
                part(SubForm; "BET FN Inventory Matrix Subp")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            part(Control1902175407; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = SubForm;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = SubForm;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = SubForm;
                SubPageLink = "No." = field("Item No.");
                Visible = true;
            }
            part(Control; "BET FN Keep In Stock Qty FactB")
            {
                ApplicationArea = All;
                Provider = SubForm;
                SubPageLink = "Item No." = field("Item No."), "Location Code" = field("Location Code"), Colour = field(Colour), "Size Run" = field("Size Run");
                SubPageView = sorting("Item No.", Colour, "Size Run", Size, "Starting Date");
                Visible = ShowKeepInStockQty_G;
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Create Inventory Matrix")
            {
                ApplicationArea = All;
                Caption = 'Create Inventory Matrix';
                Tooltip = 'Create Inventory Matrix';
                Image = Refresh;
                ShortCutKey = 'F7';

                trigger OnAction()
                begin
                    StartCalcualtion();

                    CurrPage.SubForm.Page.ActivateFirstLine();//BEDAV TK 05.04.2016 Ticket 658
                end;
            }
#pragma warning disable AL0432
            action("Copy &Keep in Stock Qties.")
            {
                ApplicationArea = All;
                Caption = 'Copy Keep in Stock Qties.';
                ToolTip = 'Copy Keep in Stock Qties.';
                Image = Copy;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by new action Copy Keep in Stock Qties.';
                ObsoleteTag = '21.5';

                trigger OnAction()
                var
                    TempInventoryMatrix_LTT: Record "BET FN Inventory Matrix" temporary;
                    TempInventoryMatrixRec_LTT: Record "BET FN Inventory Matrix" temporary;
                    CopyKeepInStockQty_LR: Report "BET FN Copy Keep In Stock Qty";
                    CreateInventoryMatrix_LC: Codeunit "BET FN Create Inventory Matrix";
                begin
                    Clear(CreateInventoryMatrix_LC);
                    CurrPage.SubForm.Page.GetTmpRec(TempInventoryMatrix_LTT);
                    CreateInventoryMatrix_LC.WriteKeepInStockQty(TempInventoryMatrix_LTT, false);
                    Commit();

                    Clear(CreateInventoryMatrix_LC);
                    CurrPage.SubForm.Page.GetTmpRec(TempInventoryMatrix_LTT);
                    CurrPage.SubForm.Page.GetTmpRecSingle(TempInventoryMatrixRec_LTT);

                    CopyKeepInStockQty_LR.SetMatrix(TempInventoryMatrixRec_LTT, TempInventoryMatrix_LTT);
                    CopyKeepInStockQty_LR.RunModal();
                end;
            }
#pragma warning restore AL0432
            action("Copy Keep in Stock Qties.")
            {
                ApplicationArea = All;
                Caption = 'Copy Keep in Stock Qties.';
                ToolTip = 'Copy Keep in Stock Qties.';
                Image = Copy;
                Enabled = ShowKeepInStockQty_G;

                trigger OnAction()
                var
                    TempInventoryMatrix_LTT: Record "BET FN Inventory Matrix" temporary;
                    BETFNCopyKeepInStckQty: Report "BET FN Copy Keep In Stck Qty";
                    CreateInventoryMatrix_LC: Codeunit "BET FN Create Inventory Matrix";
                begin

                    Clear(CreateInventoryMatrix_LC);
                    CurrPage.SubForm.Page.GetTmpRec(TempInventoryMatrix_LTT);

                    OnBeforeCopyKeepInStockQty(TempInventoryMatrix_LTT, Rec);

                    BETFNCopyKeepInStckQty.SetMatrix(Rec, TempInventoryMatrix_LTT);
                    BETFNCopyKeepInStckQty.RunModal();

                    // StartCalcualtion();
                    // CurrPage.SubForm.Page.ActivateFirstLine();
                end;
            }
            action("Save keep in stock quantity")
            {
                ApplicationArea = All;
                Caption = 'Save keep in stock quantity';
                Tooltip = 'Save keep in stock quantity';
                Image = Save;
                Enabled = ShowKeepInStockQty_G;

                trigger OnAction()
                var
                    TempInventoryMatrix_LTT: Record "BET FN Inventory Matrix" temporary;
                    CreateInventoryMatrix_LC: Codeunit "BET FN Create Inventory Matrix";
                begin
                    Clear(CreateInventoryMatrix_LC);
                    CurrPage.SubForm.Page.GetTmpRec(TempInventoryMatrix_LTT);
                    CreateInventoryMatrix_LC.WriteKeepInStockQty(TempInventoryMatrix_LTT, Rec, true);
                    StartCalcualtion();
                    CurrPage.SubForm.Page.ActivateFirstLine();
                end;
            }
            action("&Print")
            {
                ApplicationArea = All;
                Caption = 'Print';
                ToolTip = 'Print';
                Image = Print;
                Visible = false;

                trigger OnAction()
                begin
                    CurrPage.SubForm.Page.PrintInventoryMatrix();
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
#pragma warning disable AL0432
                actionref("Copy &Keep in Stock Qties._Promoted"; "Copy &Keep in Stock Qties.")
                {
                    Visible = false;
                }
#pragma warning restore AL0432
                actionref("Copy Keep in Stock Qties._Promoted"; "Copy Keep in Stock Qties.")
                {
                }
                actionref("&Print_Promoted"; "&Print")
                {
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
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Inventory Matrix");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Inventory Matrix");

        SetItemFilter(Rec.GetFilter("Item No. Filter"));

        if Rec.GetFilter("Colour Filter") <> '' then
            SetColourFilter(Rec.GetFilter("Colour Filter"));

        if Rec.GetFilter("Location Filter") <> '' then
            SetLocationFilter(Rec.GetFilter("Location Filter"));

        if Rec.GetFilter("Size Run Filter") <> '' then
            SetSizeRunFilter(Rec.GetFilter("Size Run Filter"));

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
        ShowInventory_G: Boolean;
        ShowSale_G: Boolean;
        ShowPurchase_G: Boolean;
        ShowSalesOrder_G: Boolean;
        ShowPurchaseOrder_G: Boolean;
        ShowKeepInStockQty_G: Boolean;
        SetFilter_G: Boolean;
        SkipSales_G: Boolean;
        SkipPurchases_G: Boolean;
        ItemsWithInventoryOnly_G: Boolean;
        ItemNoFilter_G: Code[250];
        DivisionFilter_G: Code[250];
        MainWaregroupFilter_G: Code[250];
        ItemCatFilter_G: Code[250];
        BrandFilter_G: Code[250];
        VendorFilter_G: Code[250];
        ColourFilter_G: Code[250];
        SizeRunFilter_G: Code[250];
        LocationFilter_G: Code[250];
        SeasonFilter_G: Code[250];
        DateFilterInventory_G: Text[30];
        DateFilterSales_G: Text[30];
        DateFilterPurchase_G: Text[30];
        DateFilterSalesOrder_G: Text[30];
        DateFilterPurchaseOrder_G: Text[30];
        ItemNo2Filter_G: Code[250];
        CompanyFilter_G: Text;
        ShowWhsShipment_G: Boolean;
        DateFilterWhsShipment_G: Text[30];
        Barcode_G: Code[20];
        MainWaregroupVisible: Boolean;
        DivisionVisible: Boolean;
        UseAssignedColours: Boolean;

    procedure StartCalcualtion()
    begin
        CurrPage.SaveRecord();
        CurrPage.SubForm.Page.SetItemsWithInventoryOnly(ItemsWithInventoryOnly_G);
        CurrPage.SubForm.Page.CallInventoryMatrixCreation(Rec, ShowInventory_G, ShowSale_G, ShowPurchase_G, ShowSalesOrder_G,
                                                          ShowPurchaseOrder_G, ShowKeepInStockQty_G, ShowWhsShipment_G); //BEDAV SF 22.02.16 ShowWhsShipment_G

    end;

    procedure GetSubform(): Page "BET FN Inventory Matrix Subp"
    begin
        exit(CurrPage.SubForm.Page);
    end;

    procedure SetItemFilter(ItemNo_P: Code[250])
    begin
        if ItemNo_P <> '' then begin
            ItemNoFilter_G := ItemNo_P;
            SetFilter_G := true;
        end;
    end;

    [Obsolete('#27083 replaced by SetItemFilter', '22.4.')]
    procedure SetItemNoFilter(ItemNo_P: Code[20])
    begin
        if ItemNo_P <> '' then begin
            ItemNoFilter_G := ItemNo_P;
            SetFilter_G := true;
        end;
    end;

    procedure SetColourFilter(Colour_P: Code[250])
    begin
        // BEDAV USC 04.11.15 Colour_P Code10=>Code35
        if Colour_P <> '' then begin
            ColourFilter_G := Colour_P;
            SetFilter_G := true;
        end;
    end;

    procedure SetLocationFilter(Location_P: Code[250])
    begin
        if Location_P <> '' then begin
            LocationFilter_G := Location_P;
            SetFilter_G := true;
        end;
    end;

    procedure SetSizeRunFilter(SizeRun_P: Code[250])
    begin
        if SizeRun_P <> '' then begin
            SizeRunFilter_G := SizeRun_P;
            SetFilter_G := true;
        end;
    end;

    procedure SetSkipSales(SkipSales_P: Boolean)
    begin
        SkipSales_G := SkipSales_P;
    end;

    procedure SetSkipPurchases(SkipPurchases_P: Boolean)
    begin
        SkipPurchases_G := SkipPurchases_P;
    end;

    local procedure ItemNoFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Item No. Filter", ItemNoFilter_G);
        ItemNoFilter_G := Rec.GetFilter("Item No. Filter");
    end;

    local procedure ItemNo2FilterGOnAfterValidate()
    var
        Item: Record Item;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        ShowOnPush();
        Rec.SetFilter("Item No. 2 Filter", ItemNo2Filter_G);
        ItemNo2Filter_G := Rec.GetFilter("Item No. 2 Filter");

        if ItemNo2Filter_G <> '' then begin
            ItemNo2Filter_G := CopyStr(Rec.GetFilter("Item No. 2 Filter"), 1, 250);
            Item.Reset();
            Item.SetFilter("No. 2", ItemNo2Filter_G);
            SetItemFilter(CopyStr(SelectionFilterManagement.GetSelectionFilterForItem(Item), 1, 250));
        end;
    end;

    local procedure DivisionFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Division Filter", DivisionFilter_G);
        DivisionFilter_G := Rec.GetFilter("Division Filter");
    end;

    local procedure MainWaregroupFilterGOnAfterVal()
    begin
        ShowOnPush();
        Rec.SetFilter("Main Waregroup Filter", MainWaregroupFilter_G);
        MainWaregroupFilter_G := Rec.GetFilter("Main Waregroup Filter");
    end;

    local procedure ItemCatFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Item Category Filter", ItemCatFilter_G);
        ItemCatFilter_G := Rec.GetFilter("Item Category Filter");
    end;

    local procedure BrandFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Brand Filter", BrandFilter_G);
        BrandFilter_G := Rec.GetFilter("Brand Filter");
    end;

    local procedure VendorFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Vendor Filter", VendorFilter_G);
        VendorFilter_G := Rec.GetFilter("Vendor Filter");  // BEDAV USC 30.10.13
    end;

    local procedure ColourFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Colour Filter", ColourFilter_G);
        ColourFilter_G := Rec.GetFilter("Colour Filter");  // BEDAV USC 30.10.13
    end;

    local procedure SizeRunFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Size Run Filter", SizeRunFilter_G);
        SizeRunFilter_G := Rec.GetFilter("Size Run Filter");  // BEDAV USC 30.10.13
    end;

    local procedure LocationFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Location Filter", LocationFilter_G);
        LocationFilter_G := Rec.GetFilter("Location Filter");  // BEDAV USC 30.10.13
    end;

    local procedure SeasonFilterGOnAfterValidate()
    begin
        ShowOnPush();
        Rec.SetFilter("Season Filter", SeasonFilter_G);
        SeasonFilter_G := Rec.GetFilter("Season Filter");
    end;

    local procedure DateFilterInventoryGOnAfterVal()
    begin
        MakeDateFilter(DateFilterInventory_G);  // beterna MTH 15.02.17
        ShowOnPush();
        Rec.SetFilter("Date Filter Inventory", DateFilterInventory_G);
    end;

    local procedure DateFilterSalesGOnAfterValidat()
    begin
        MakeDateFilter(DateFilterSales_G);  // beterna MTH 15.02.17
        ShowOnPush();
        Rec.SetFilter("Date Filter Sales", DateFilterSales_G);
    end;

    local procedure DateFilterPurchaseGOnAfterVali()
    begin
        MakeDateFilter(DateFilterPurchase_G);  // beterna MTH 15.02.17
        ShowOnPush();
        Rec.SetFilter("Date Filter Purchase", DateFilterPurchase_G);
    end;

    local procedure DateFilterSalesOrderGOnAfterVa()
    begin
        MakeDateFilter(DateFilterSalesOrder_G);  // beterna MTH 15.02.17
        ShowOnPush();
        Rec.SetFilter("Date Filter Sales Order", DateFilterSalesOrder_G);
    end;

    local procedure DateFilterPurchaseOrderGOnAfte()
    begin
        MakeDateFilter(DateFilterPurchaseOrder_G);  // beterna MTH 15.02.17
        ShowOnPush();
        Rec.SetFilter("Date Filter Purchase Order", DateFilterPurchaseOrder_G);
    end;

    procedure SetOnlyItemWithInv(ItemWithInventory_P: Boolean)
    begin
        ItemsWithInventoryOnly_G := ItemWithInventory_P;
    end;

    local procedure ShowOnPush()
    begin
        CurrPage.SubForm.Page.DeleteTmpLines();
    end;

    local procedure CompanyFilterGOnAfterValidate()
    begin
        // BEDAV FN BSF 09.07.2015 ...
        ShowOnPush();
        Rec.SetFilter("Company Filter", CompanyFilter_G);
        CompanyFilter_G := Rec.GetFilter("Company Filter");
        // ... BEDAV FN BSF 09.07.2015
    end;

    local procedure DateFilterWhsShipmentGOnAfterVa()
    begin
        MakeDateFilter(DateFilterWhsShipment_G);  // beterna MTH 15.02.17
        //BEDAV SF 22.02.16
        ShowOnPush();
        Rec.SetFilter("Date Filter Whs. Shipment", DateFilterWhsShipment_G);
    end;

    local procedure MakeDateFilter(var Filter_P: Text)
    var
        Date_LT: Record Date;
    begin
        // beterna MTH 15.02.17...
        Clear(Date_LT);
        Date_LT.SetFilter("Period Start", Filter_P);

        Filter_P := Date_LT.GetFilter("Period Start");
        // ...beterna MTH 15.02.17
    end;

    procedure SetShowKeepInStockQty(ShowKeepInStockQty_P: Boolean)
    begin
        ShowKeepInStockQty_G := ShowKeepInStockQty_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCopyKeepInStockQty(var BETFNInventoryMatrixTemp: Record "BET FN Inventory Matrix" temporary; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix")
    begin
    end;
}

