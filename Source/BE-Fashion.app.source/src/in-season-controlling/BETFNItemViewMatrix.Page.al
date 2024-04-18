/// <summary>
/// 
/// 
/// Modules: [in-season-controlling]
/// </summary>
page 5232687 "BET FN Item View Matrix"
{
    // BEDAV DAN 11.11.16 Bild umgestellt auf Page Item Picture Part
    // beterna FD 04.09.18  - Merge JF/ML-Erweiterungen
    // beterna CLI 17.10.2018 - #1222: Variablennamen und Verwendung geändert:
    //                             - "Calendar WeekVisible" -> CalendarWeekVisible_G
    //                             - "Weekly Stock TurnoverVisible" -> WeeklyStockTurnoverVisible_G
    //                             - "Weekly Sales RateVisible" -> WeeklySalesRateVisible_G
    //                             - "Cumulated Sales Qty.Visible" -> CumulatedSalesQtyVisible_G
    //                             - "Branch Ending InventoryVisible" -> BranchEndingInventoryVisible_G
    //                             - "Item Runtime SinceVisible" -> ItemRuntimeSinceVisible_G
    //                             - "Ignore ItemVisible" -> IgnoreItemVisible_G
    //                             - "Item No.Visible" -> ItemNoVisible_G
    //                             - "No. 2Visible" -> No2Visible_G
    //                             - "Colour CodeVisible" -> ColourCodeVisible_G
    //                             - "Colour TextVisible" -> ColourTextVisible_G
    //                             - "First Receipt DateVisible" -> FirstReceiptDateVisible_G
    //                             - "First Gross Sales PriceVisible" -> FirstGrossSalesPriceVisible_G
    //                             - "First Reduction DateVisible" -> FirstReductionDateVisible_G
    //                             - "Second Reduction DateVisible" -> SecondReductionDateVisible_G
    //                             - "Total Sales QuantityVisible" -> TotalSalesQuantityVisible_G
    //                             - "Total Ending InventoryVisible" -> TotalEndingInventoryVisible_G
    //                             - "Current Gr. Sales PriceVisible" -> CurrentGrSalesPriceVisible_G
    //                             - "Realized CalculationVisible" -> RealizedCalculationVisible_G

    ApplicationArea = All;
    Caption = 'Item View Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
    ShowFilter = true;
    SourceTable = "BET FN In Season Ctrlg Mtx";
    SourceTableTemporary = true;
    UsageCategory = ReportsAndAnalysis;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(CompressionType; InSeasonControllingMatrix_GT."Compression Type")
                {
                    ToolTip = 'Specifies the Compression Type.';
                    Caption = 'Compression Type';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::CompressionType);
                        UpdateColumnsVisible();
                    end;
                }
                field(CompanyFilter; InSeasonControllingMatrix_GT."Company Filter")
                {
                    ToolTip = 'Specifies the Company Filter.';
                    Caption = 'Company Filter';
                    Enabled = false;
                    Importance = Additional;
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        // beterna FD 04.09.18
                        if Page.RunModal(0, Company_GT) = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Company Filter" := Company_GT.Name;
                            GOnAfterValidate(VarType_G::Company);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Company);  // beterna FD 04.09.18
                    end;
                }
                field(ItemCategoryFilter; InSeasonControllingMatrix_GT."Item Category Filter")
                {
                    ToolTip = 'Specifies the Item Category Filter.';
                    Caption = 'Item Category Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemCategories_LP: Page "Item Categories";
                    begin
                        // beterna FD 04.09.18
                        ItemCategories_LP.LookupMode(true);
                        if ItemCategories_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Item Category Filter" := ItemCategories_LP.GetSelectionFilter();
                            GOnAfterValidate(VarType_G::ItemCategory);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::ItemCategory);
                    end;
                }
                field(ItemFilter; InSeasonControllingMatrix_GT."Item No. Filter")
                {
                    ToolTip = 'Specifies the Item Filter.';
                    Caption = 'Item Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList_LP: Page "Item List";
                    begin
                        if InSeasonControllingMatrix_GT."Item Category Filter" <> '' then begin
                            Item_GT.Reset();
                            Item_GT.SetFilter("Item Category Code", InSeasonControllingMatrix_GT."Item Category Filter");
                        end else
                            Item_GT.Reset();

                        // beterna FD 04.09.18...
                        ItemList_LP.LookupMode(true);
                        ItemList_LP.SetTableView(Item_GT);
                        if ItemList_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Item No. Filter" := ItemList_LP.GetSelectionFilter();
                            GOnAfterValidate(VarType_G::ItemNo);
                        end;
                        // ...beterna FD 04.09.18
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::ItemNo);
                    end;
                }
                field(ColourFilter; InSeasonControllingMatrix_GT."Colour Filter")
                {
                    ToolTip = 'Specifies the Colour Filter.';
                    Caption = 'Colour Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Colours_LP: Page "BET FN Colours";
                    begin
                        // beterna FD 04.09.18...
                        Colours_LP.LookupMode(true);
                        if Colours_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Colour Filter" := Colours_LP.GetSelectionFilter();
                            ;
                            GOnAfterValidate(VarType_G::Colour);
                        end;
                        // ...beterna FD 04.09.18
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Colour);
                    end;
                }
                field(SeasonFilter; InSeasonControllingMatrix_GT."Season Filter")
                {
                    ToolTip = 'Specifies the Season Filter.';
                    Caption = 'Season Filter';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Season_LP: Page "BET FN Season";
                    begin
                        // beterna FD 04.09.18
                        Season_LP.LookupMode(true);
                        if Season_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Season Filter" := Season_LP.GetSelectionFilter_FN();
                            GOnAfterValidate(VarType_G::Season);
                        end;
                        // ...beterna FD 04.09.18
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Season);
                    end;
                }
                field(VendorFilter; InSeasonControllingMatrix_GT."Vendor Filter")
                {
                    ToolTip = 'Specifies the Vendor Filter.';
                    Caption = 'Vendor Filter';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VendorList_LP: Page "Vendor List";
                    begin
                        // beterna FD 04.09.18
                        VendorList_LP.LookupMode(true);
                        if VendorList_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Vendor Filter" := VendorList_LP.GetSelectionFilter();
                            GOnAfterValidate(VarType_G::Vendor);
                        end;
                        // ...beterna FD 04.09.18
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Vendor);
                    end;
                }
                field(LocationFilter; InSeasonControllingMatrix_GT."Location Filter")
                {
                    ToolTip = 'Specifies the Location Filter.';
                    Caption = 'Location Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList_LP: Page "Location List";
                    begin
                        // beterna FD 04.09.18
                        LocationList_LP.LookupMode(true);
                        if LocationList_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Location Filter" := LocationList_LP.GetSelectionFilter();
                            GOnAfterValidate(VarType_G::Location);
                        end;
                        // ...beterna FD 04.09.18
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Location);
                    end;
                }
                field(PriceGroupFilter; InSeasonControllingMatrix_GT."Price Group Filter")
                {
                    ToolTip = 'Specifies the Price Group Filter.';
                    Caption = 'Price Group Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        // beterna FD 04.09.18...
                        if Page.RunModal(0, CustomerPriceGroup_GT) = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Price Group Filter" := CustomerPriceGroup_GT.Code;
                            GOnAfterValidate(VarType_G::PriceGroup);
                        end;
                        // ...beterna FD 04.09.18
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::PriceGroup);  // beterna FD 04.09.18
                    end;
                }
                field(DateFilter; InSeasonControllingMatrix_GT."Date Filter")
                {
                    ToolTip = 'Specifies the Date Filter.';
                    Caption = 'Start Date Filter';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::StartDate);  // beterna FD 04.09.18
                    end;
                }
                field(SeasonTypeFilter; InSeasonControllingMatrix_GT."Season Type Filter")
                {
                    ToolTip = 'Specifies the Season Type Filter.';
                    Caption = 'Saison Type';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::SeasonType);
                    end;
                }
                field(ReducedFilter; InSeasonControllingMatrix_GT."Reduced Filter")
                {
                    ToolTip = 'Specifies the Reduced Filter.';
                    Caption = 'Reduced Filter';
                    OptionCaption = 'All Items,Reduced,Not Reduced';

                    trigger OnValidate()
                    begin
                        Rec.SetRange(Reduced);
                        case InSeasonControllingMatrix_GT."Reduced Filter" of
                            InSeasonControllingMatrix_GT."Reduced Filter"::Reduced:
                                Rec.SetRange(Reduced, true);
                            InSeasonControllingMatrix_GT."Reduced Filter"::"Not Reduced":
                                Rec.SetRange(Reduced, false);
                        end;

                        UpdateReductionAmount();

                        CurrPage.Update(false);
                    end;
                }
                field(SalesRateTo; InSeasonControllingMatrix_GT."Sales Rate To Filter")
                {
                    ToolTip = 'Specifies the Sales Rate To.';
                    BlankZero = true;
                    Caption = 'Sales Rate to';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::ItemNo);  // beterna FD 04.09.18
                    end;
                }
                field("Reduction Sum"; ReductionSum_G)
                {
                    ToolTip = 'Specifies the Open Reduction Amount.';
                    BlankZero = true;
                    Caption = 'Open Reduction Amount';
                    Editable = false;
                    Style = AttentionAccent;
                    StyleExpr = true;
                }
            }
            group(Settings)
            {
                Caption = 'Settings';
                field("Show Ignored Items"; InSeasonControllingMatrix_GT."Show Ignored Items")
                {
                    ToolTip = 'Specifies if Ignored Items are used.';
                    Caption = 'Ignored Items (Yes/No)';
                }
                field(OnlyWithInventory; InSeasonControllingMatrix_GT."Only With Inventory")
                {
                    ToolTip = 'Specifies if only Items with Inventory are used.';
                    Caption = 'Only Items with Inventory';
                }
                field("Gross Sales Profit Cumulative"; InSeasonControllingMatrix_GT."Gross Sales Profit Cumulative")
                {
                    ToolTip = 'Specifies if Gross Margin is cumulated.';
                    Caption = 'Gross Margin Cumulated';
                    Visible = false;
                }
                field("Calc. No. Of Branches"; CalcNoOfBranches_G)
                {
                    ToolTip = 'Specifies the number of branches with inventory.';
                    Caption = 'Calc. No. of Branches with Inventory';
                }
                field("Calc. With Swimming Loc."; CalcWithSwimmingLoc_G)
                {
                    ToolTip = 'Specifies if the advice location will be included in the calculation.';
                    Caption = 'Calc. with Advice Location';
                }
            }
            repeater(Zeilen)
            {
                Caption = 'Zeilen';
                FreezeColumn = Description;
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ToolTip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                    Editable = false;
                }
                field("Last Order No."; Rec."Last Order No.")
                {
                    ToolTip = 'Specifies the Last Order No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Visible = ItemNoVisible_G;
                }
                field("No. 2"; Rec."No. 2")
                {
                    ToolTip = 'Specifies the No. 2.';
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                    Visible = false;
                }
                field("Vendor Country/Region Code"; Rec."Vendor Country/Region Code")
                {
                    ToolTip = 'Specifies the Country/Region Code of the vendor.';
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Editable = false;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#31313 Pending removal - field will be replaced with field Vendor Item No. 50';
                    ObsoleteTag = '23.5';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Item Description"; Rec."Vendor Item Description")
                {
                    ToolTip = 'Specifies the Vendor Item Description.';
                    Editable = false;
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                    Visible = ColourCodeVisible_G;
                }
                field("Colour Text"; Rec."Colour Text")
                {
                    ToolTip = 'Specifies the Colour Text.';
                    Visible = ColourTextVisible_G;
                }
                field(Brand; Rec.Brand)
                {
                    ToolTip = 'Specifies the Brand.';
                    Visible = false;
                }
                field("Season Code"; Rec."Season Code")
                {
                    ToolTip = 'Specifies the Season Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Season Type"; Rec."Season Type")
                {
                    ToolTip = 'Specifies the Season Type.';
                    Visible = false;
                }
                field("From Date"; Rec."From Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("To Date"; Rec."To Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
                field("Total Stock Turnover"; Rec."Total Stock Turnover")
                {
                    ToolTip = 'Specifies the Total Stock Turnover.';
                }
                field("Total Sales Rate"; Rec."Total Sales Rate")
                {
                    ToolTip = 'Specifies the Total Sales Rate.';
                    BlankZero = true;
                    DrillDown = true;
                    DrillDownPageId = "BET FN In Season Loc Ctrlg Mtx";
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        OpenInSeasonContLocationMatrix();
                    end;
                }
                field("Total Sales Quantity"; Rec."Total Sales Quantity")
                {
                    ToolTip = 'Specifies the Total Sales Quantity.';

                    trigger OnDrillDown()
                    begin
                        DrillDownMovement(Rec, Rec.FieldNo("Total Sales Quantity"));
                    end;
                }
                field("Purchase Amount Sales (LCY)"; Rec."Purchase Amount Sales (LCY)")
                {
                    ToolTip = 'Specifies the Purchase Amount Sales (LCY).';
                    Visible = false;
                }
                field("Sales Amount (LCY)"; Rec."Sales Amount (LCY)")
                {
                    ToolTip = 'Specifies the Sales Amount (LCY).';
                    Visible = false;
                }
                field("Sales Qty. Curr. Calendar Week"; Rec."Sales Qty. Curr. Calendar Week")
                {
                    ToolTip = 'Specifies the sales quantity of the current Calendar Week".';
                    CaptionClass = WeekCaption_G[100];
                }
                field("Sales Qty. Last Calendar Week"; Rec."Sales Qty. Last Calendar Week")
                {
                    ToolTip = 'Specifies the sales quantity of the Last Calendar Week".';
                    CaptionClass = WeekCaption_G[1];
                }
                field("2Sales Qty. Last Calendar Week"; Rec."2Sales Qty. Last Calendar Week")
                {
                    ToolTip = 'Specifies the sales quantity of the Last Calendar Week".';
                    CaptionClass = WeekCaption_G[2];
                }
                field("3Sales Qty. Last Calendar Week"; Rec."3Sales Qty. Last Calendar Week")
                {
                    ToolTip = 'Specifies the sales quantity of the Last Calendar Week".';
                    CaptionClass = WeekCaption_G[3];
                }
                field("4Sales Qty. Last Calendar Week"; Rec."4Sales Qty. Last Calendar Week")
                {
                    ToolTip = 'Specifies the sales quantity of the Last Calendar Week".';
                    CaptionClass = WeekCaption_G[4];
                }
                field("Warehouse Ending Iventory"; Rec."Warehouse Ending Iventory")
                {
                    ToolTip = 'Specifies the ending inventory of the warehouse.';
                    Enabled = false;
                    Visible = false;
                }
                field("Total Ending Inventory"; Rec."Total Ending Inventory")
                {
                    ToolTip = 'Specifies the total closing inventory.';
                }
                field("Transfer Receipt Qty. Branch"; Rec."Transfer Receipt Qty. Branch")
                {
                    ToolTip = 'Specifies the total quantity in transfer receipts for shops.';
                    Editable = false;
                    Visible = false;
                }
                field("Branch Ending Inventory"; Rec."Branch Ending Inventory")
                {
                    ToolTip = 'Specifies the ending inventory of the shop.';
                }
                field("Item Runtime Since"; Rec."Item Runtime Since")
                {
                    ToolTip = 'Specifies the runtime of the item in weeks".';
                }
                field("First Gross Sales Price"; Rec."First Gross Sales Price")
                {
                    ToolTip = 'Specifies the First Gross Sales Price.';
                    Editable = false;
                }
                field("Current Gr. Sales Price"; Rec."Current Gr. Sales Price")
                {
                    ToolTip = 'Specifies the current Gross Sales Price.';
                }
                field("Av. Gr. SalesPr. (all colours)"; Rec."Av. Gr. SalesPr. (all colours)")
                {
                    ToolTip = 'Specifies the average Gross Sales Price for all colours.';
                }
                field("New Gr. Sales Price"; Rec."New Gr. Sales Price")
                {
                    ToolTip = 'Specifies the New Gross Sales Price.';
                    BlankZero = true;
                    Editable = not NewGrSalesPriceEdit_G;
                    Style = Attention;
                    StyleExpr = true;

                    trigger OnValidate()
                    var
                        TempControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
                        GrossSalesPriceRedLine_LT: Record "BET FN Price Mgt Line";
                        SetRecModified_L: Boolean;
                    begin
                        if (not CollectGrossSalesPrices_G) and (Rec."New Gr. Sales Price" <> xRec."New Gr. Sales Price") then begin
                            if (Rec."Gr. Sales Price Red Doc. No." <> '') and (Rec."Gr. Sales Price Red Line No." <> 0) then begin
                                Clear(TempControllingMatrix_LTT);
                                TempControllingMatrix_LTT.Init();
                                TempControllingMatrix_LTT.TransferFields(Rec);
                                Clear(ControllingMatrixMgt_GC);
                                ControllingMatrixMgt_GC.UpdateGrSalesPriceRedLine(TempControllingMatrix_LTT, GrossSalesPriceRedLine_LT, false);
                                Rec."New Gr. Sales Price" := TempControllingMatrix_LTT."New Gr. Sales Price";
                                SetRecModified_L := false;
                            end else
                                SetRecModified_L := true;

                            Rec."Record Modified" := SetRecModified_L;
                            if not EntriesModified_G then
                                EntriesModified_G := true;

                            ReductionSum_G := ReductionSum_G - Rec."Total Reduction Amount";
                            if Rec."New Gr. Sales Price" <> 0 then
                                Rec."Total Reduction Amount" := Rec."Total Ending Inventory" * (Rec."Current Gr. Sales Price" - Rec."New Gr. Sales Price")
                            else
                                if Rec."New Gr. Sales Price" = 0 then
                                    Rec."Total Reduction Amount" := 0;
                            ReductionSum_G := ReductionSum_G + Rec."Total Reduction Amount";
                        end;
                    end;
                }
                field("Total Reduction Amount"; Rec."Total Reduction Amount")
                {
                    ToolTip = 'Specifies the Total Reduction Amount.';
                    BlankZero = true;
                    Editable = false;
                    Style = AttentionAccent;
                    StyleExpr = true;

                    trigger OnValidate()
                    begin
                        if xRec."Total Reduction Amount" <> Rec."Total Reduction Amount" then
                            ReductionSum_G := ReductionSum_G - xRec."Total Reduction Amount" + Rec."Total Reduction Amount";
                    end;
                }
                field("Current Rest Range in Weeks"; Rec."Current Rest Range in Weeks")
                {
                    ToolTip = 'Specifies the Current Rest Range in Weeks.';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                }
                field("Last Receipt Date"; Rec."Last Receipt Date")
                {
                    ToolTip = 'Specifies the Last Receipt Date.';
                }
                field("Last Receipt Quantity"; Rec."Last Receipt Quantity")
                {
                    ToolTip = 'Specifies the Last Receipt Quantity.';
                    DecimalPlaces = 0 : 5;
                }
                field("Exp. Shipment Cur. Month"; Rec."Exp. Shipment Cur. Month")
                {
                    ToolTip = 'Specifies the expected shipments of the current month".';
                    CaptionClass = MonthCaption_G[1];
                    DecimalPlaces = 0 : 5;
                }
                field("Exp. Shipment Next Month"; Rec."Exp. Shipment Next Month")
                {
                    ToolTip = 'Specifies the expected shipments of the Next month".';
                    CaptionClass = MonthCaption_G[2];
                    DecimalPlaces = 0 : 5;
                }
                field("Exp. Shipment o.t.n. Month"; Rec."Exp. Shipment o.t.n. Month")
                {
                    ToolTip = 'Specifies the expected shipments of the next month".';
                    CaptionClass = MonthCaption_G[3];
                    DecimalPlaces = 0 : 5;
                }
                field("Exp. Shipment Foll. Month"; Rec."Exp. Shipment Foll. Month")
                {
                    ToolTip = 'Specifies the expected shipments of the following month';
                    CaptionClass = MonthCaption_G[4];
                    DecimalPlaces = 0 : 5;
                }
                field("Reference Price"; Rec."Reference Price")
                {
                    ToolTip = 'Specifies the Reference Price.';
                    Visible = false;
                }
                field("Last Reduction Date"; Rec."Last Reduction Date")
                {
                    ToolTip = 'Specifies the Last Reduction Date.';
                }
                field("Gross Sales Profit %"; Rec."Gross Sales Profit %")
                {
                    ToolTip = 'Specifies the Gross Sales Profit %.';
                }
                field("Average Inventory"; AverageInventory_G)
                {
                    ToolTip = 'Specifies the Average Inventory.';
                    BlankZero = true;
                    Caption = 'Ø-Inventory per Location';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1117300004; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("Colour Code");
            }
            part(InSeasonSubpage; "BET FN In Season Subpage")
            {
                SubPageLink = "Entry No." = field("Entry No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action(Calculate)
                {
                    Caption = 'Calculate';
                    ToolTip = 'Calculate';
                    Image = CalculateLines;
                    ShortcutKey = 'F7';

                    trigger OnAction()
                    begin
                        CallMatrixCreation();
                    end;
                }
                action("Create Reductions")
                {
                    Caption = 'Create New Reductions';
                    ToolTip = 'Create New Reductions';
                    Image = Discount;

                    trigger OnAction()
                    var
                        TempControllingMatrix2_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
                        TempControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
                        GrossSalesPriceRedLine_LT: Record "BET FN Price Mgt Line";
                        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
                        ControllingMatrixMgt_LC: Codeunit "BET FN In Season Ctrlg Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateReduction_L: Boolean;
                        UpdateReduction_L: Boolean;
                        ProposeGrossSalesPriceValue_L: Decimal;
                        CalculateLbl: Label 'Calculate';
                        ContinueQst: Label 'There are %1 with value 0. Continue?', Comment = '%1';
                        UpdateItemReductionQst: Label 'There is already a reduction for item %1 in colour %2 with reduction value %3 Euro. Do you want to update them up to/down to %4 Euro?', Comment = '%1 %2 %3 %4';
                    begin
                        Clear(DialogMgt_LC);
                        Clear(ControllingMatrixMgt_LC);
                        TempControllingMatrix_LTT.Copy(Rec, true);
                        TempControllingMatrix2_LTT.Copy(Rec, true);

                        if ControllingMatrixMgt_LC.CheckIfNewPriceIsZero(TempControllingMatrix2_LTT) then
                            Error(ContinueQst, TempControllingMatrix_LTT.FieldCaption("New Gr. Sales Price"));

                        TempControllingMatrix_LTT.SetFilter("New Gr. Sales Price", '>%1', 0);

                        //ML CZ 28.12.12 ...
                        DialogMgt_LC.OpenDialog(TempControllingMatrix_LTT.Count(), CalculateLbl);
                        if TempControllingMatrix_LTT.Find('-') then
                            repeat
                                TempControllingMatrix2_LTT.Reset();
                                TempControllingMatrix2_LTT.Get(TempControllingMatrix_LTT."Entry No.");
                                if ControllingMatrixMgt_LC.CheckIfRedExist(TempControllingMatrix2_LTT, TempControllingMatrix2_LTT."Gr. Sales Price Red Doc. No.",
                                                                           TempControllingMatrix2_LTT."Gr. Sales Price Red Line No.", ProposeGrossSalesPriceValue_L)
                                then begin

                                    if ProposeGrossSalesPriceValue_L <> TempControllingMatrix2_LTT."New Gr. Sales Price" then begin
                                        if ConfirmManagement.GetResponse(StrSubstNo(UpdateItemReductionQst, TempControllingMatrix2_LTT."Item No.", TempControllingMatrix2_LTT."Colour Code",
                                                   TempControllingMatrix2_LTT."New Gr. Sales Price", ProposeGrossSalesPriceValue_L), false)
                                        then begin
                                            UpdateReduction_L := true;
                                            CreateReduction_L := false;
                                        end else begin
                                            UpdateReduction_L := false;
                                            CreateReduction_L := false;
                                            TempControllingMatrix2_LTT."New Gr. Sales Price" := ProposeGrossSalesPriceValue_L;
                                        end;
                                    end else begin
                                        UpdateReduction_L := false;
                                        CreateReduction_L := false;
                                    end;
                                    TempControllingMatrix2_LTT.Modify();

                                end else begin
                                    UpdateReduction_L := false;
                                    CreateReduction_L := true;
                                end;

                                if CreateReduction_L then begin
                                    TempControllingMatrix2_LTT.SetFilter("Price Group Filter", InSeasonControllingMatrix_GT."Price Group Filter");  // beterna FD 04.09.18
                                    ControllingMatrixMgt_LC.CallCreateReduction(TempControllingMatrix2_LTT, InSeasonControllingMatrix_GT."Compression Type", true);
                                end else
                                    if UpdateReduction_L then begin
                                        ControllingMatrixMgt_LC.UpdateGrSalesPriceRedLine(TempControllingMatrix2_LTT, GrossSalesPriceRedLine_LT, true);
                                        TempControllingMatrix2_LTT."New Gr. Sales Price" := GrossSalesPriceRedLine_LT.Value;
                                        TempControllingMatrix2_LTT.Modify();
                                    end;
                                DialogMgt_LC.UpdateDialog(0);
                            until TempControllingMatrix_LTT.Next() = 0;
                        //... ML CZ 28.12.12
                        DialogMgt_LC.CloseDialog();

                        EntriesModified_G := false;
                    end;
                }
                // action("Create Restack")
                // {
                //    ApplicationArea = All;
                //     Caption = 'Propose Restacking';
                //     ToolTip = 'Propose Restacking';
                //     Image = NewWarehouseShipment;
                //     Promoted = true;
                //     PromotedCategory = Process;
                //     ShortCutKey = 'Ctrl+U';
                //     Visible = false;

                //     trigger OnAction()
                //     var
                //         // Text001_L: Label 'There is unposted gross sales price reduction for item %1.';
                //         // Text002_L: Label 'Do you want to open the item restacking?';
                //         // ControllingMatrix_LTT: Record "In-Season Controlling Matrix" temporary;
                //         // ProposeGrossSalesPrice_L: Decimal;
                //     begin
                //         /*ToDo Umschichtung
                //         Clear(ControllingMatrixMgt_GC);
                //         if ControllingMatrixMgt_GC.CheckIfRedExist(Rec,
                //                            "Gr. Sales Price Red Doc. No.","Gr. Sales Price Red Line No.",ProposeGrossSalesPrice_L) then begin  //ML CZ 13.12.12
                //           Message(Text001_L,"Item No.");
                //           exit;
                //          end;
                //          //...ML CZ 30.08.12
                //          Clear(ControllingMatrixMgt_GC);
                //          ControllingMatrix_LTT.Copy(Rec,true);
                //          ControllingMatrix_LTT.Get("Entry No.");
                //          ControllingMatrixMgt_GC.CallCreateRestacking(Rec,InSeasonControllingMatrix_GT."Compression Type");

                //          //ML CZ 11.09.12 ...
                //          if Confirm(Text002_L,true) then begin
                //           ItemRestackSelLine_LT.Reset();
                //           ItemRestackSelLine_LT.SetRange("Item No.","Item No.");
                //           ItemRestackSelLine_LT.SetRange("Colour Code","Colour Code");
                //           if ItemRestackSelLine_LT.FindLast() then begin
                //             ItemRestackSelection_LT.Reset();
                //             ItemRestackSelection_LT.SetRange("No.",ItemRestackSelLine_LT."Item Transfer Sel. No.");
                //             if ItemRestackSelection_LT.FindLast() then
                //               Page.Run(Page::"Item Restack Selection",ItemRestackSelection_LT);
                //           end;
                //         end;
                //         // ... ML CZ 11.09.12
                //         */

                //     end;
                // }
            }
        }
        area(Navigation)
        {
            group(Action1117300084)
            {
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#23033 Pending removal - group will be removed in future.';
                ObsoleteTag = '21.1';
                action("&Open Gr. Sales Price Reduction List")
                {
                    Caption = 'Gr. Sales Price Reduction List';
                    ToolTip = 'Gr. Sales Price Reduction List';
                    Image = SalesPrices;
                    RunObject = page "BET FN Price Mgt List";
                    RunPageLink = "From In-Season Controlling" = const(true);
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23033 Pending removal - action will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                action("&Open Item Restack List")
                {
                    Caption = 'Open Item Restack List';
                    ToolTip = 'Open Item Restack List';
                    Image = Shipment;
                    RunObject = page "BET FN Inventory Rstkg Lns";
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23033 Pending removal - action will be removed in future.';
                    ObsoleteTag = '21.1';

                }
            }
            action("Gr. Sales Price Reduction List")
            {
                Caption = 'Price Managements';
                ToolTip = 'Price Managements';
                Image = SalesPrices;
                RunObject = page "BET FN Price Mgt List";
                RunPageLink = "From In-Season Controlling" = const(true);
            }

        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Calculate_Promoted; Calculate)
                {
                }
                actionref("Create Reductions_Promoted"; "Create Reductions")
                {
                }
                actionref("Sales Price Reduction List"; "Gr. Sales Price Reduction List")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        EntryNo_G := Rec."Entry No.";
        CurrPage.InSeasonSubpage.Page.GetCurrRec(Rec);
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec."No. of Branches with Inventory" <> 0 then
            AverageInventory_G := Rec."Total Ending Inventory" / Rec."No. of Branches with Inventory"
        else
            Clear(AverageInventory_G);

        ShowWeekNosAndMonthCaption();
        Clear(TotalReduction_G);
        if Rec."New Gr. Sales Price" <> 0 then
            Rec."Total Reduction Amount" := Rec."Total Ending Inventory" * (Rec."Current Gr. Sales Price" - Rec."New Gr. Sales Price")
        else
            Rec."Total Reduction Amount" := 0;
    end;

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        InitPageParameters();   // beterna FD 04.09.18
        UpdateColumnsVisible();
        ShowWeekNosAndMonthCaption();
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Item View Matrix");

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        exit(SaveRecords());
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        InSeasonControllingMatrix_GT: Record "BET FN In Season Ctrlg Mtx";
        Company_GT: Record Company;
        CustomerPriceGroup_GT: Record "Customer Price Group";
        Item_GT: Record Item;
        ControllingMatrixMgt_GC: Codeunit "BET FN In Season Ctrlg Mgt";
        CalcNoOfBranches_G: Boolean;
        CalcWithSwimmingLoc_G: Boolean;
        CollectGrossSalesPrices_G: Boolean;
        ColourCodeVisible_G: Boolean;
        ColourTextVisible_G: Boolean;
        Created_G: Boolean;
        EntriesModified_G: Boolean;
        GrossSalesProfitCumulative_G: Boolean;
        //         // WeeklyStockTurnoverVisible_G: Boolean;
        //         // WeeklySalesRateVisible_G: Boolean;
        //         // CumulatedSalesQtyVisible_G: Boolean;
        //         // BranchEndingInventoryVisible_G: Boolean;
        //         // ItemRuntimeSinceVisible_G: Boolean;
        //         // IgnoreItemVisible_G: Boolean;
        ItemNoVisible_G: Boolean;
        MainWaregroupVisible: Boolean;
        NewGrSalesPriceEdit_G: Boolean;
        No2Visible_G: Boolean;
        UseAssignedColours: Boolean;
        AverageInventory_G: Decimal;
        ReductionSum_G: Decimal;
        TotalReduction_G: Decimal;
        EntryNo_G: Integer;
        RecalculateDataQst: Label 'The filter criteria have changed. The data must be recalculated.\\Continue and recalculate data?';
        VarType_G: Option ItemNo,Colour,CompressionType,Summary,Season,Vendor,ItemCategory,PurchaseArea,SeasonType,Location,,,,,,Company,StartDate,PriceGroup;
        MonthCaption_G: array[4] of Text;
        //         // FirstReceiptDateVisible_G: Boolean;
        //         // FirstGrossSalesPriceVisible_G: Boolean;
        //         // FirstReductionDateVisible_G: Boolean;
        //         // SecondReductionDateVisible_G: Boolean;
        //         // TotalSalesQuantityVisible_G: Boolean;
        //         // TotalEndingInventoryVisible_G: Boolean;
        //         // CurrentGrSalesPriceVisible_G: Boolean;
        //         // RealizedCalculationVisible_G: Boolean;
        WeekCaption_G: array[100] of Text;

    local procedure CallMatrixCreation()
    begin
        Clear(ControllingMatrixMgt_GC);
        CopyFiltersFromPage();
        CopyValuesToRec();
        // beterna FD 04.09.18...
        Rec.Summary := true;
        ControllingMatrixMgt_GC.SetSwimmingLocation(CalcWithSwimmingLoc_G);
        ControllingMatrixMgt_GC.SetCalcNoOfBranches(CalcNoOfBranches_G);
        ControllingMatrixMgt_GC.SetCalcMode(1);
        ControllingMatrixMgt_GC.SetSalesRateToFilter(Rec."Sales Rate To Filter");
        // ...beterna FD 04.09.18
        Created_G := ControllingMatrixMgt_GC.CreateMatrix(Rec);

        EntriesModified_G := false;
        Rec.Reset();
        UpdateReductionAmount();


        CurrPage.Update(false);
    end;

    local procedure UpdateColumnsVisible()
    begin
        // beterna FD 04.09.18 redesigned
        case InSeasonControllingMatrix_GT."Compression Type" of
            InSeasonControllingMatrix_GT."Compression Type"::"Item Category":
                begin
                    ItemNoVisible_G := false;
                    No2Visible_G := false;
                    ColourCodeVisible_G := false;
                    ColourTextVisible_G := false;
                end;
            InSeasonControllingMatrix_GT."Compression Type"::Item:
                begin
                    ItemNoVisible_G := true;
                    No2Visible_G := true;
                    ColourCodeVisible_G := false;
                    ColourTextVisible_G := false;
                end;
            InSeasonControllingMatrix_GT."Compression Type"::"Item Colour":
                begin
                    ItemNoVisible_G := true;
                    No2Visible_G := true;
                    ColourCodeVisible_G := true;
                    ColourTextVisible_G := true;
                end;
        end;
    end;

    procedure DrillDownMovement(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; FieldNo_P: Integer)
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        if ControllingMatrix_PT."Line Type" in [ControllingMatrix_PT."Line Type"::Spaceline,
                                                ControllingMatrix_PT."Line Type"::Size]
        then
            exit;

        case InSeasonControllingMatrix_GT."Compression Type" of
            InSeasonControllingMatrix_GT."Compression Type"::"Item Category":
                begin
                    ItemLedgerEntry_LT.SetCurrentKey("Item Category Code", "Entry Type");
                    ItemLedgerEntry_LT.SetRange("Item Category Code", ControllingMatrix_PT."Item Category Code");
                    if FieldNo_P <> ControllingMatrix_PT.FieldNo("Total Sales Quantity") then
                        ItemLedgerEntry_LT.SetFilter("Posting Date", '..%1', ControllingMatrix_PT."To Date")
                    else
                        ItemLedgerEntry_LT.SetRange("Posting Date", ControllingMatrix_PT."From Date", ControllingMatrix_PT."To Date");
                    if (FieldNo_P = ControllingMatrix_PT.FieldNo("Cumulated Sales Qty.")) or
                       (FieldNo_P = ControllingMatrix_PT.FieldNo("Total Sales Quantity"))
                    then
                        ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
                end;
            InSeasonControllingMatrix_GT."Compression Type"::Item:
                begin
                    ItemLedgerEntry_LT.SetCurrentKey("Item No.", "Posting Date");
                    ItemLedgerEntry_LT.SetRange("Item No.", ControllingMatrix_PT."Item No.");
                    if FieldNo_P <> ControllingMatrix_PT.FieldNo("Total Sales Quantity") then
                        ItemLedgerEntry_LT.SetFilter("Posting Date", '..%1', ControllingMatrix_PT."To Date")
                    else
                        ItemLedgerEntry_LT.SetRange("Posting Date", ControllingMatrix_PT."From Date", ControllingMatrix_PT."To Date");
                    if (FieldNo_P = ControllingMatrix_PT.FieldNo("Cumulated Sales Qty.")) or
                       (FieldNo_P = ControllingMatrix_PT.FieldNo("Total Sales Quantity"))
                    then
                        ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
                end;
            InSeasonControllingMatrix_GT."Compression Type"::"Item Colour":
                begin
                    ItemLedgerEntry_LT.SetCurrentKey("Item No.", "Posting Date");
                    ItemLedgerEntry_LT.SetRange("Item No.", ControllingMatrix_PT."Item No.");
                    ItemLedgerEntry_LT.SetRange("BET FN Colour", ControllingMatrix_PT."Colour Code");
                    if FieldNo_P <> ControllingMatrix_PT.FieldNo("Total Sales Quantity") then
                        ItemLedgerEntry_LT.SetFilter("Posting Date", '..%1', ControllingMatrix_PT."To Date")
                    else
                        ItemLedgerEntry_LT.SetRange("Posting Date", ControllingMatrix_PT."From Date", ControllingMatrix_PT."To Date");
                    if (FieldNo_P = ControllingMatrix_PT.FieldNo("Cumulated Sales Qty.")) or
                       (FieldNo_P = ControllingMatrix_PT.FieldNo("Total Sales Quantity"))
                    then
                        ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
                end;
        end;

        Page.RunModal(0, ItemLedgerEntry_LT);
    end;

    local procedure IgnoreItemOnAfterValidate()
    begin
        CurrPage.Update(false);
    end;

    local procedure IgnoreItemOnPush()
    begin
        Rec.Validate("Ignore Item", not Rec."Ignore Item");
        Rec.Modify();
    end;

    procedure ShowWeekNosAndMonthCaption()
    var
        CurrentWeekLbl: Label 'CW';
        FollowingMonthsLbl: Label 'Following Months';
    begin

        Clear(WeekCaption_G);
        WeekCaption_G[100] := '11,' + '' + ',' + '0' + ',' + CurrentWeekLbl + Format(Date2DWY(CalcDate('<0W>', WorkDate()), 2)); //Current
        WeekCaption_G[1] := '11,' + '' + ',' + '1' + ',' + CurrentWeekLbl + Format(Date2DWY(CalcDate('<-1W>', WorkDate()), 2));
        WeekCaption_G[2] := '11,' + '' + ',' + '2' + ',' + CurrentWeekLbl + Format(Date2DWY(CalcDate('<-2W>', WorkDate()), 2));
        WeekCaption_G[3] := '11,' + '' + ',' + '3' + ',' + CurrentWeekLbl + Format(Date2DWY(CalcDate('<-3W>', WorkDate()), 2));
        WeekCaption_G[4] := '11,' + '' + ',' + '4' + ',' + CurrentWeekLbl + Format(Date2DWY(CalcDate('<-4W>', WorkDate()), 2));

        MonthCaption_G[1] := '11,' + '' + ',' + '1' + ',' + GetCurrMonthCaption(CalcDate('<CM>', WorkDate()));
        MonthCaption_G[2] := '11,' + '' + ',' + '2' + ',' + GetCurrMonthCaption(CalcDate('<+1M>', WorkDate()));
        MonthCaption_G[3] := '11,' + '' + ',' + '3' + ',' + GetCurrMonthCaption(CalcDate('<+2M>', WorkDate()));
        MonthCaption_G[4] := '11,' + '' + ',' + '3' + ',' + FollowingMonthsLbl;
    end;

    procedure GetCurrMonthCaption(Date_L: Date): Text
    var
        AprilLbl: Label 'April';
        AugustLbl: Label 'August';
        DecemberLbl: Label 'December';
        FebruaryLbl: Label 'February';
        JanuaryLbl: Label 'January';
        JulyLbl: Label 'July';
        JuneLbl: Label 'June';
        MarchLbl: Label 'March';
        MayLbl: Label 'May';
        NovemberLbl: Label 'November';
        OctoberLbl: Label 'October';
        SeptemberLbl: Label 'September';
    begin
        case Date2DMY(Date_L, 2) of
            1:
                exit(JanuaryLbl);
            2:
                exit(FebruaryLbl);
            3:
                exit(MarchLbl);
            4:
                exit(AprilLbl);
            5:
                exit(MayLbl);
            6:
                exit(JuneLbl);
            7:
                exit(JulyLbl);
            8:
                exit(AugustLbl);
            9:
                exit(SeptemberLbl);
            10:
                exit(OctoberLbl);
            11:
                exit(NovemberLbl);
            12:
                exit(DecemberLbl);
        end;
    end;

    procedure SetCurrRec()
    begin
        Rec.Reset();
        Rec.SetFilter("Entry No.", '%1', EntryNo_G);
        if Rec.Find() then;
    end;

    procedure GOnAfterValidate(VarType_L: Option ItemNo,Colour,CompressionType,Summary,Season,Vendor,ItemCategory,PurchaseArea,SeasonType,Location,,,,,,Company,StartDate,PriceGroup)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmBoolean_L: Boolean;
    begin
        Clear(ConfirmBoolean_L);
        case VarType_L of
            VarType_L::CompressionType:
                ConfirmBoolean_L := Created_G;
            else
                ConfirmBoolean_L := Created_G;
        end;

        if ConfirmBoolean_L then
            if ConfirmManagement.GetResponse(RecalculateDataQst, false) then begin
                Clear(ControllingMatrixMgt_GC);

                CallMatrixCreation();
                //STATT:
                /*
                if Created_G then
                  SaveRecords;

                Created_G := ControllingMatrixMgt_GC.CreateMatrix(Rec);

                EntriesModified_G := false;
                Reset();
                UpdateReductionAmount;

                CurrPage.Update(false);
                */
            end;

    end;

    procedure UpdateReductionAmount()
    begin
        Clear(ReductionSum_G);
        if not Rec.IsEmpty() then
            Rec.CalcSums("Total Reduction Amount");
        ReductionSum_G := Rec."Total Reduction Amount";
    end;

    procedure SaveRecords(): Boolean
    var
        InSeasonControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx";
        InSeasonControllingMgt_LC: Codeunit "BET FN In Season Ctrlg Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        OvertakeChangedValuesQst: Label 'There exist records with changed values for %1. Do you want to take over the changed values to price depreciations?', Comment = '%1';
    begin
        if EntriesModified_G then begin
            Rec.Reset();
            Rec.SetRange("Record Modified", true);
            Rec.SetFilter("New Gr. Sales Price", '>%1', 0);
            if Rec.Find('-') then begin
                if ConfirmManagement.GetResponse(StrSubstNo(OvertakeChangedValuesQst, Rec.FieldCaption("New Gr. Sales Price")), false) then
                    repeat
                        Clear(InSeasonControllingMgt_LC);
                        Clear(InSeasonControllingMatrix_LTT);
                        InSeasonControllingMatrix_LTT.Reset();
                        InSeasonControllingMatrix_LTT.DeleteAll();
                        InSeasonControllingMatrix_LTT.Init();
                        InSeasonControllingMatrix_LTT.TransferFields(Rec);
                        InSeasonControllingMatrix_LTT.Insert();
                        InSeasonControllingMatrix_LTT.SetFilter("Price Group Filter", InSeasonControllingMatrix_GT."Price Group Filter");  // beterna FD 04.09.18
                        InSeasonControllingMgt_LC.CallCreateReduction(InSeasonControllingMatrix_LTT, InSeasonControllingMatrix_GT."Compression Type", true);
                    until Rec.Next() = 0;

                EntriesModified_G := false;
            end;
            exit(true);
        end else
            exit(true);
    end;

    local procedure CopyFiltersFromPage()
    begin
        SetFlowFilters(Rec.FieldNo("Item No. Filter"), InSeasonControllingMatrix_GT."Item No. Filter");
        SetFlowFilters(Rec.FieldNo("Item Category Filter"), InSeasonControllingMatrix_GT."Item Category Filter");
        SetFlowFilters(Rec.FieldNo("Colour Filter"), InSeasonControllingMatrix_GT."Colour Filter");
        SetFlowFilters(Rec.FieldNo("Season Filter"), InSeasonControllingMatrix_GT."Season Filter");
        SetFlowFilters(Rec.FieldNo("Vendor Filter"), InSeasonControllingMatrix_GT."Vendor Filter");
        SetFlowFilters(Rec.FieldNo("Location Filter"), InSeasonControllingMatrix_GT."Location Filter");
        SetFlowFilters(Rec.FieldNo("Company Filter"), InSeasonControllingMatrix_GT."Company Filter");  // beterna FD 04.09.18
        SetFlowFilters(Rec.FieldNo("Date Filter"), Format(InSeasonControllingMatrix_GT."Date Filter"));  // beterna FD 04.09.18
        SetFlowFilters(Rec.FieldNo("Location Filter"), InSeasonControllingMatrix_GT."Location Filter");  // beterna FD 04.09.18
    end;

    local procedure CopyValuesToRec()
    begin
        Rec."Compression Type" := InSeasonControllingMatrix_GT."Compression Type";
        Rec."Show Ignored Items" := InSeasonControllingMatrix_GT."Show Ignored Items";
        Rec."Season Type Filter" := InSeasonControllingMatrix_GT."Season Type Filter";
        Rec."Reduced Filter" := InSeasonControllingMatrix_GT."Reduced Filter";
        Rec."Only With Inventory" := InSeasonControllingMatrix_GT."Only With Inventory";
        Rec."Reduction Sum" := InSeasonControllingMatrix_GT."Reduction Sum";
        Rec."Gross Sales Profit Cumulative" := InSeasonControllingMatrix_GT."Gross Sales Profit Cumulative";
        Rec.Summary := InSeasonControllingMatrix_GT.Summary;
        Rec."Company Filter" := InSeasonControllingMatrix_GT."Company Filter";  // beterna FD 04.09.18
        Rec."Date Filter" := InSeasonControllingMatrix_GT."Date Filter";  // beterna FD 04.09.18
        Rec."Location Filter" := InSeasonControllingMatrix_GT."Location Filter";  // beterna FD 04.09.18
        Rec."Price Group Filter" := InSeasonControllingMatrix_GT."Price Group Filter";  // beterna FD 04.09.18
        Rec."Sales Rate To Filter" := InSeasonControllingMatrix_GT."Sales Rate To Filter";  // beterna FD 04.09.18
    end;

    local procedure SetFlowFilters(FieldNo_P: Integer; FilterText_P: Text)
    var
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
    begin
        RecRef_LRR.GetTable(Rec);
        FieldRef_LFR := RecRef_LRR.Field(FieldNo_P);
        FieldRef_LFR.SetFilter(FilterText_P);
        RecRef_LRR.SetTable(Rec);
    end;

    local procedure InitPageParameters()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna FD 04.09.18
        FashionSetup_LT.Get();
        Clear(ControllingMatrixMgt_GC);
        InSeasonControllingMatrix_GT."Compression Type" := InSeasonControllingMatrix_GT."Compression Type"::"Item Colour";
        InSeasonControllingMatrix_GT."Company Filter" := CompanyName();
        InSeasonControllingMatrix_GT."Season Filter" := ControllingMatrixMgt_GC.GetCurrentSeason();
        InSeasonControllingMatrix_GT."Price Group Filter" := FashionSetup_LT."Retail Price Group";

        EntriesModified_G := false;
        GrossSalesProfitCumulative_G := true;
    end;

    procedure OpenInSeasonContLocationMatrix()
    var
        InSeasonControllingMatrix_LT: Record "BET FN In Season Ctrlg Mtx";
        TempInSeasonLocContMatrix_LTT: Record "BET FN In Season Loc Cont Mtx" temporary;
        InSeasonControllingMgt_LC: Codeunit "BET FN In Season Ctrlg Mgt";
    begin
        // beterna FD 04.09.18
        TempInSeasonLocContMatrix_LTT.Reset();
        InSeasonControllingMatrix_LT := Rec;
        InSeasonControllingMatrix_LT."Location Filter" := InSeasonControllingMatrix_GT."Location Filter";
        InSeasonControllingMatrix_LT."Price Group Filter" := InSeasonControllingMatrix_GT."Price Group Filter";
        InSeasonControllingMatrix_LT."Company Filter" := InSeasonControllingMatrix_GT."Company Filter";

        InSeasonControllingMgt_LC.FillInSeasonLocationContMatrix(TempInSeasonLocContMatrix_LTT, InSeasonControllingMatrix_LT);
        Page.RunModal(Page::"BET FN In Season Loc Ctrlg Mtx", TempInSeasonLocContMatrix_LTT);
    end;
}

