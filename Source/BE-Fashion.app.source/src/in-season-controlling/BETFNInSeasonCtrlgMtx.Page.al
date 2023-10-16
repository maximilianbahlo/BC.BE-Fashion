/// <summary>
/// 
/// 
/// Modules: [in-season-controlling]
/// </summary>
page 5232689 "BET FN In Season Ctrlg Mtx"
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
    //                             - "Ignore ItemEditable" -> IgnoreItemEditable_G

    ApplicationArea = All;
    Caption = 'In-Season Controlling Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
    ShowFilter = true;
    SourceTable = "BET FN In Season Ctrlg Mtx";
    UsageCategory = ReportsAndAnalysis;
    SourceTableTemporary = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#26179 - Pending removal - page will be replaced by new page BET FN In Season Ctrlg Mtx 2';
    ObsoleteTag = '22.1';

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(CompressionType; InSeasonControllingMatrix_GT."Compression Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Compression Type.';
                    Caption = 'Compression Type';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::CompressionType);
                        UpdateColumnsVisible();  // beterna FD 04.09.18
                    end;
                }
                field(CompanyFilter; InSeasonControllingMatrix_GT."Company Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company Filter.';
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
                        GOnAfterValidate(VarType_G::Company);
                    end;
                }
                field(ItemCategoryFilter; InSeasonControllingMatrix_GT."Item Category Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Filter.';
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Filter.';
                    Caption = 'Item Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList_LP: Page "Item List";
                    begin
                        if InSeasonControllingMatrix_GT."Item Category Filter" <> '' then begin
                            Item_GT.Reset();
                            Item_GT.SetCurrentKey("Item Category Code", "No.", "BET FN In Seas Show Item Trkg");
                            Item_GT.SetFilter("Item Category Code", InSeasonControllingMatrix_GT."Item Category Filter");
                        end else
                            Item_GT.Reset();


                        // beterna FD 04.09.18
                        ItemList_LP.LookupMode(true);
                        ItemList_LP.SetTableView(Item_GT);
                        if ItemList_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Item No. Filter" := ItemList_LP.GetSelectionFilter();
                            GOnAfterValidate(VarType_G::ItemNo);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::ItemNo);
                    end;
                }
                field(ColourFiler; InSeasonControllingMatrix_GT."Colour Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Filer.';
                    Caption = 'Colour Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Colours_LP: Page "BET FN Colours";
                    begin
                        // beterna FD 04.09.18
                        Colours_LP.LookupMode(true);
                        if Colours_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Colour Filter" := Colours_LP.GetSelectionFilter();
                            ;
                            GOnAfterValidate(VarType_G::Colour);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Colour);
                    end;
                }
                field(SeasonFilter; InSeasonControllingMatrix_GT."Season Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Filter.';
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
                        Season_GT.FilterGroup(2);
                        //TODO Season_GT.SetRange("Season Mode",Season_GT."Season Mode"::"0");
                        Season_GT.FilterGroup(0);
                        if Page.RunModal(0, Season_GT) = Action::LookupOK then begin
                            if (StrPos(InSeasonControllingMatrix_GT."Season Filter", '..') <> 0) or
                               (StrPos(InSeasonControllingMatrix_GT."Season Filter", '|') <> 0) or
                               (StrPos(InSeasonControllingMatrix_GT."Season Filter", '&') <> 0)
                            then
                                InSeasonControllingMatrix_GT."Season Filter" := InSeasonControllingMatrix_GT."Season Filter" + Season_GT.Code
                            else
                                InSeasonControllingMatrix_GT."Season Filter" := Season_GT.Code;
                            GOnAfterValidate(VarType_G::Season);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Season);
                    end;
                }
                field(VendorFilter; InSeasonControllingMatrix_GT."Vendor Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Filter.';
                    Caption = 'Vendor Filter';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VendorList_LP: Page "Vendor List";
                    begin
                        // beterna BB GVO 13.11.17...
                        VendorList_LP.LookupMode(true);
                        if VendorList_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Vendor Filter" := VendorList_LP.GetSelectionFilter();
                            GOnAfterValidate(VarType_G::Vendor);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Vendor);
                    end;
                }
                field(LocationFilter; InSeasonControllingMatrix_GT."Location Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                    Caption = 'Location / Branch Filter';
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
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Location);  // bbeterna FD 04.09.18
                    end;
                }
                field(PriceGroupFilter; InSeasonControllingMatrix_GT."Price Group Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group Filter.';
                    Caption = 'Price Group Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        // beterna BB GVO 13.11.17...
                        if Page.RunModal(0, CustomerPriceGroup_GT) = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Price Group Filter" := CustomerPriceGroup_GT.Code;
                            GOnAfterValidate(VarType_G::PriceGroup);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::PriceGroup);  // beterna FD 04.09.18
                    end;
                }
                field(DateFilter; InSeasonControllingMatrix_GT."Date Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date Filter.';
                    Caption = 'Start Date Filter';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::StartDate);  // beterna FD 04.09.18
                    end;
                }
                field(SeasonTypeFilter; InSeasonControllingMatrix_GT."Season Type Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Type Filter.';
                    Caption = 'Season Type';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::SeasonType);
                    end;
                }
                field(ReducedFilter; InSeasonControllingMatrix_GT."Reduced Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduced Filter.';
                    Caption = 'Reduced Filter';
                    OptionCaption = 'All Items,Reduced,Not Reduced';

                    trigger OnValidate()
                    begin
                        UpdateReductionAmount();

                        CurrPage.Update(false);
                    end;
                }
                field(SalesRateTo; InSeasonControllingMatrix_GT."Sales Rate To Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Sales Rate to".';
                    BlankZero = true;
                    Caption = 'Sales Rate to';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::ItemNo);  // beterna BB FD 17.10.17
                    end;
                }
                field(ReductionSum; ReductionSum_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Open Reduction Amount".';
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
                field("InSeasonControllingMatrix_GT.Summary"; InSeasonControllingMatrix_GT.Summary)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Summary.';
                    Caption = 'Summary';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Summary);
                    end;
                }
                field(OnlyWithInventory; InSeasonControllingMatrix_GT."Only With Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "Only Items with Inventory" is enabled.';
                    Caption = 'Only Items with Inventory';
                }
                field("Show Ignored Items"; InSeasonControllingMatrix_GT."Show Ignored Items")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "Ignored Items (Yes/No)" is enabled.';
                    Caption = 'Ignored Items (Yes/No)';
                }
                field("Calc. No. Of Branches"; CalcNoOfBranches_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the number of branches with inventory will be calculated.';
                    Caption = 'Calc. No. of Branches with Inventory';
                }
                field("Calc. With Swimming Loc."; CalcWithSwimmingLoc_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "advice locations" are used for calculation.';
                    Caption = 'Calc. with Advice Location';
                }
            }
            repeater(Control1117300000)
            {
                FreezeColumn = "Calendar Week";
                ShowCaption = false;
                field("Ignore Item"; Rec."Ignore Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item will be ignored.';
                    Editable = false;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        IgnoreItemOnPush();
                        IgnoreItemOnAfterValidate();
                    end;
                }
                field("In Gross Sales Price Reduction"; Rec."In Gross Sales Price Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is in a Price Management.';
                }
                field("In Inventory Restacking"; Rec."In Inventory Restacking")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is in an Inventory Restacking.';
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = ItemNoVisible_G;
                }
                field("No. 2"; Rec."No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. 2.';
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Visible = ColourCodeVisible_G;
                }
                field("Colour Text"; Rec."Colour Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Text.';
                    Visible = ColourTextVisible_G;
                }
                field(Year; Rec.Year)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Year.';
                }
                field("Calendar Week"; Rec."Calendar Week")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calendar Week.';
                }
                field("Week No."; Rec."Week No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Week No.';
                    Visible = false;
                }
                field("From Date"; Rec."From Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                }
                field("To Date"; Rec."To Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                    Visible = false;
                }
                field("Vendor Country/Region Code"; Rec."Vendor Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code of the vendor.';
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Item Description"; Rec."Vendor Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item Description.';
                    Editable = false;
                    Visible = false;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                    Visible = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Editable = false;
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                    Visible = false;
                }
                field("Season Code"; Rec."Season Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Season Type"; Rec."Season Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Type.';
                    Visible = false;
                }
                field("Campaign No."; Rec."Campaign No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Campaign No.';
                    Visible = false;
                }
                field("Campaign Description"; Rec."Campaign Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Campaign Description.';
                }
                field("Weekly Stock Turnover"; Rec."Weekly Stock Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weekly Stock Turnover.';
                }
                field("Total Stock Turnover"; Rec."Total Stock Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Stock Turnover.';
                }
                field("Weekly Sales Rate"; Rec."Weekly Sales Rate")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weekly Sales Rate.';
                }
                field("Total Sales Rate"; Rec."Total Sales Rate")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Sales Rate.';
                    BlankZero = true;
                    DrillDown = true;
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        OpenInSeasonContLocationMatrix();
                    end;
                }
                field("Total Sales Quantity"; Rec."Total Sales Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Sales Quantity.';

                    trigger OnDrillDown()
                    begin
                        DrillDownMovement(Rec, Rec.FieldNo("Total Sales Quantity"));
                    end;
                }
                field("Cumulated Sales Qty."; Rec."Cumulated Sales Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cumulated Sales Quantity.';

                    trigger OnDrillDown()
                    begin
                        DrillDownMovement(Rec, Rec.FieldNo("Cumulated Sales Qty."));
                    end;
                }
                field("Total Sales Quantity (IC)"; Rec."Total Sales Quantity (IC)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Sales Quantity (Intercompany).';
                }
                field("Total Starting Inventory"; Rec."Total Starting Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Starting Inventory.';
                }
                field("Total Ending Inventory"; Rec."Total Ending Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Ending Inventory.';

                    trigger OnDrillDown()
                    begin
                        DrillDownMovement(Rec, 0);
                    end;
                }
                field("Transfer Receipt Qty. Whse."; Rec."Transfer Receipt Qty. Whse.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total quantity in transfer receipts for the warehouse"';
                    Editable = false;
                }
                field("Transfer Receipt Qty. Branch"; Rec."Transfer Receipt Qty. Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total quantity in transfer receipts for shops.';
                    Editable = false;
                }
                field("No. of Branches with Inventory"; Rec."No. of Branches with Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Branches with Inventory.';
                    Visible = CalcNoOfBranches_G;
                }
                field("Warehouse Ending Iventory"; Rec."Warehouse Ending Iventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ending inventory of the warehouse.';
                    Enabled = false;
                    Visible = false;
                }
                field("Branch Ending Inventory"; Rec."Branch Ending Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ending inventory of the shop.';
                }
                field("Item Runtime Since"; Rec."Item Runtime Since")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the runtime of the item in weeks.';
                    Visible = false;
                }
                field("Realized Calculation"; Rec."Realized Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Calculation.';
                }
                field("Cumul. Realized Calculation"; Rec."Cumul. Realized Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cumulated Realized Calculation.';
                    BlankZero = true;
                }
                field("Current Rest Range in Weeks"; Rec."Current Rest Range in Weeks")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Rest Range in Weeks.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field("Current Gr. Sales Price"; Rec."Current Gr. Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Gross Sales Price.';
                }
                field("Av. Gr. SalesPr. (all colours)"; Rec."Av. Gr. SalesPr. (all colours)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the average Gross Sales Price for all colours.';
                    Visible = false;
                }
                field("New Gr. Sales Price"; Rec."New Gr. Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Gross Sales Price.';
                    Editable = Rec."Is Current Line";
                    Style = Attention;
                    StyleExpr = true;

                    trigger OnValidate()
                    var
                        TempControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
                        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
                        SetRecModified_L: Boolean;
                    begin
                        // beterna FD 04.09.18
                        if Rec."New Gr. Sales Price" <> xRec."New Gr. Sales Price" then begin
                            if (Rec."Gr. Sales Price Red Doc. No." <> '') and (Rec."Gr. Sales Price Red Line No." <> 0) then begin
                                Clear(TempControllingMatrix_LTT);
                                TempControllingMatrix_LTT.Init();
                                TempControllingMatrix_LTT.TransferFields(Rec);
                                Clear(ControllingMatrixMgt_GC);
                                ControllingMatrixMgt_GC.UpdateGrSalesPriceRedLine(TempControllingMatrix_LTT, PriceManagementLine_LT, false);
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Reduction Amount.';
                    BlankZero = true;
                    Editable = false;
                    Style = AttentionAccent;
                    StyleExpr = true;
                }
                field(Restacked; Rec.Restacked)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is Restacked.';
                }
                field(Reduced; Rec.Reduced)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is Reduced.';
                }
                field(Ordered; Rec.Ordered)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is Ordered.';
                }
                field("Average Inventory"; AverageInventory_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Average Inventory per Location.';
                    BlankZero = true;
                    Caption = 'Ø-Inventory per Location';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control1117300004; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = FIELD("Item No."),
                              "Colour Code" = Field("Colour Code");
            }
            part(InSeasonSubpage; "BET FN In Season Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Entry No." = FIELD("Entry No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action(Calculate)
                {
                    ApplicationArea = All;
                    Caption = 'Calculate';
                    ToolTip = 'Calculate';
                    Image = CalculateLines;
                    ShortCutKey = 'F7';

                    trigger OnAction()
                    begin
                        CallMatrixCreation();
                    end;
                }
                action("Propose Reduction")
                {
                    ApplicationArea = All;
                    Caption = 'Propose Reduction';
                    ToolTip = 'Propose Reduction';
                    Enabled = false;
                    Image = SalesLineDisc;
                    Visible = false;

                    trigger OnAction()
                    begin
                        Clear(ControllingMatrixMgt_GC);
                        ControllingMatrixMgt_GC.CallCreateReduction(Rec, InSeasonControllingMatrix_GT."Compression Type", true);
                    end;
                }
                action("Create Reductions")
                {
                    ApplicationArea = All;
                    Caption = 'Create New Reductions';
                    Image = Discount;
                    ToolTip = 'Create price management documents for collected reductions.';

                    trigger OnAction()
                    var
                        TempControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
                        TempControllingMatrix2_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
                        GrossSalesPriceRedLine_LT: Record "BET FN Price Mgt Line";
                        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
                        ControllingMatrixMgt_LC: Codeunit "BET FN In Season Ctrlg Mgt";
                        CalculateLbl: Label 'Calculate';
                        ContinueErr: Label 'There are %1 with value 0. Continue?', Comment = '%1';
                        ProposeGrossSalesPriceValue_L: Decimal;
                        UpdateReductionQst: Label 'There is already a reduction for item %1 in colour %2 with reduction value %3 Euro. Do you want to update them up to/down to %4 Euro?', Comment = '%1 %2 %3 %4';
                        CreateReduction_L: Boolean;
                        UpdateReduction_L: Boolean;
                    begin
                        // beterna FD 04.09.18
                        Clear(DialogMgt_LC);
                        Clear(ControllingMatrixMgt_LC);
                        TempControllingMatrix_LTT.Copy(Rec, true);
                        TempControllingMatrix2_LTT.Copy(Rec, true);

                        if ControllingMatrixMgt_LC.CheckIfNewPriceIsZero(TempControllingMatrix2_LTT) then
                            Error(ContinueErr, TempControllingMatrix_LTT.FieldCaption("New Gr. Sales Price"));

                        TempControllingMatrix_LTT.SetFilter("New Gr. Sales Price", '>%1', 0);

                        DialogMgt_LC.OpenDialog(TempControllingMatrix_LTT.Count(), CalculateLbl);
                        if TempControllingMatrix_LTT.Find('-') then
                            repeat
                                TempControllingMatrix2_LTT.Reset();
                                TempControllingMatrix2_LTT.Get(TempControllingMatrix_LTT."Entry No.");
                                if ControllingMatrixMgt_LC.CheckIfRedExist(TempControllingMatrix2_LTT, TempControllingMatrix2_LTT."Gr. Sales Price Red Doc. No.",
                                                                           TempControllingMatrix2_LTT."Gr. Sales Price Red Line No.", ProposeGrossSalesPriceValue_L)
                                then begin

                                    if ProposeGrossSalesPriceValue_L <> TempControllingMatrix2_LTT."New Gr. Sales Price" then begin
                                        if Confirm(StrSubstNo(UpdateReductionQst, TempControllingMatrix2_LTT."Item No.", TempControllingMatrix2_LTT."Colour Code",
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
                                    TempControllingMatrix2_LTT."Price Group Filter" := InSeasonControllingMatrix_GT."Price Group Filter";
                                    TempControllingMatrix2_LTT.SetFilter("Price Group Filter", InSeasonControllingMatrix_GT."Price Group Filter");
                                    ControllingMatrixMgt_LC.CallCreateReduction(TempControllingMatrix2_LTT, InSeasonControllingMatrix_GT."Compression Type", true);
                                end else
                                    if UpdateReduction_L then begin
                                        ControllingMatrixMgt_LC.UpdateGrSalesPriceRedLine(TempControllingMatrix2_LTT, GrossSalesPriceRedLine_LT, true);
                                        TempControllingMatrix2_LTT."New Gr. Sales Price" := GrossSalesPriceRedLine_LT.Value;
                                        TempControllingMatrix2_LTT.Modify();
                                    end;
                                DialogMgt_LC.UpdateDialog(0);
                            until TempControllingMatrix_LTT.Next() = 0;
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
                //         // ControllingMatrix_LTT: Record "In-Season Controlling Matrix" temporary;
                //         // ControllingMatrixFilter_LTT: Record "In-Season Controlling Matrix" temporary;
                //         // Text001_L: Label 'There is unposted gross sales price reduction for item %1.';
                //         // Text002_L: Label 'Do you want to open the item restacking?';
                //         // ProposeGrossSalesPrice_L: Decimal;
                //     begin
                //         // beterna FD 04.09.18
                //         /*ToDo
                //         Clear(ControllingMatrixMgt_GC);
                //         if ControllingMatrixMgt_GC.CheckIfRedExist(Rec,
                //                            "Gr. Sales Price Red Doc. No.","Gr. Sales Price Red Line No.",ProposeGrossSalesPrice_L)
                //         then begin
                //           Message(Text001_L,"Item No.");
                //           exit;
                //         end;

                //         Clear(ControllingMatrixMgt_GC);
                //         ControllingMatrixFilter_LTT.Reset();
                //         ControllingMatrixFilter_LTT.CopyFilters(Rec);
                //         ControllingMatrix_LTT.Copy(Rec,true);
                //         ControllingMatrix_LTT.Get("Entry No.");
                //         ControllingMatrixMgt_GC.CallCreateRestacking(Rec,InSeasonControllingMatrix_GT."Compression Type");

                //         if Confirm(Text002_L,true) then begin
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

                //         Rec.Reset();
                //         Rec.COPYFILTERS(ControllingMatrixFilter_LTT);
                //         */

                //     end;
                // }
            }
        }
        area(navigation)
        {
            group(Action1117300084)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#22922 Pending removal - action will be removed in future.';
                ObsoleteTag = '21.4';

                action("&Open Price Management List")
                {
                    ApplicationArea = All;
                    Caption = 'Price Managements';
                    Tooltip = 'Price Managements';
                    Image = SalesPrices;
                    RunObject = Page "BET FN Price Mgt List";
                    RunPageLink = "From In-Season Controlling" = CONST(true);
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22922 Pending removal - action will be removed in future.';
                    ObsoleteTag = '21.1';
                }

                // action("&Open Restack List")
                // {
                //    ApplicationArea = All;
                //     Caption = 'Open Restack List';
                // ToolTip = 'Open Restack List';
                //     Image = Shipment;
                //     Visible = false;
                // }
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
                actionref("Propose Reduction_Promoted"; "Propose Reduction")
                {
                }
                actionref("Create Reductions_Promoted"; "Create Reductions")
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

        Clear(TotalReduction_G);
        if Rec."New Gr. Sales Price" <> 0 then
            Rec."Total Reduction Amount" := Rec."Total Ending Inventory" * (Rec."Current Gr. Sales Price" - Rec."New Gr. Sales Price")
        else
            Rec."Total Reduction Amount" := 0;
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        InitPageParameters();
        UpdateColumnsVisible();

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        exit(SaveRecords());  // beterna FD 04.09.18
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        InSeasonControllingMatrix_GT: Record "BET FN In Season Ctrlg Mtx";
        Item_GT: Record Item;
        Season_GT: Record "BET FN Season";
        Company_GT: Record Company;
        CustomerPriceGroup_GT: Record "Customer Price Group";
        ControllingMatrixMgt_GC: Codeunit "BET FN In Season Ctrlg Mgt";
        Created_G: Boolean;
        AverageInventory_G: Decimal;
        YearVisible: Boolean;
        CalendarWeekVisible_G: Boolean;
        WeeklyStockTurnoverVisible_G: Boolean;
        WeeklySalesRateVisible_G: Boolean;
        CumulatedSalesQtyVisible_G: Boolean;
        BranchEndingInventoryVisible_G: Boolean;
        NoofBrancheswithInventoryVisib: Boolean;
        ItemRuntimeSinceVisible_G: Boolean;
        IgnoreItemVisible_G: Boolean;
        SalesQtyLastCalendarWeekVisibl: Boolean;
        ItemNoVisible_G: Boolean;
        No2Visible_G: Boolean;
        ColourCodeVisible_G: Boolean;
        ColourTextVisible_G: Boolean;
        FirstReceiptDateVisible_G: Boolean;
        FirstGrossSalesPriceVisible_G: Boolean;
        FirstReductionDateVisible_G: Boolean;
        GrSalesPrafterfirstRedVisible: Boolean;
        SecondReductionDateVisible_G: Boolean;
        GrSalesPraftersecRedVisible: Boolean;
        TotalSalesQuantityVisible_G: Boolean;
        TotalStartingInventoryVisible: Boolean;
        TotalEndingInventoryVisible_G: Boolean;
        RestackedVisible: Boolean;
        OrderedVisible: Boolean;
        ReducedVisible: Boolean;
        NOSVisible: Boolean;
        CurrentGrSalesPriceVisible_G: Boolean;
        RealizedCalculationVisible_G: Boolean;
        IgnoreItemEditable_G: Boolean;
        TotalReduction_G: Decimal;
        EntryNo_G: Integer;
        VarType_G: Option ItemNo,Colour,CompressionType,Summary,Season,Vendor,ItemCategory,PurchaseArea,SeasonType,,,,,Location,,Company,StartDate,PriceGroup;
        EntriesModified_G: Boolean;
        ReductionSum_G: Decimal;
        CalcNoOfBranches_G: Boolean;
        CalcWithSwimmingLoc_G: Boolean;
        ExternalCall_G: Boolean;
        UseAssignedColours: Boolean;

    procedure CallMatrixCreation()
    begin
        // beterna FD 04.09.18...
        if Created_G then
            SaveRecords();
        // ...beterna FD 04.09.18

        Clear(ControllingMatrixMgt_GC);
        CopyFiltersFromPage();
        CopyValuesToRec();
        ControllingMatrixMgt_GC.SetSwimmingLocation(CalcWithSwimmingLoc_G);  // beterna FD 04.09.18
        ControllingMatrixMgt_GC.SetCalcNoOfBranches(CalcNoOfBranches_G);  // beterna FD 04.09.18
        ControllingMatrixMgt_GC.SetCalcMode(0);  // beterna FD 04.09.18
        ControllingMatrixMgt_GC.SetSalesRateToFilter(Rec."Sales Rate To Filter");  // beterna FD 04.09.18
        Created_G := ControllingMatrixMgt_GC.CreateMatrix(Rec);

        EntriesModified_G := false;
        Rec.Reset();
        if Rec.FindFirst() then;  // beterna FD 04.09.18
        UpdateReductionAmount();

        CurrPage.Update(false);
    end;

    local procedure UpdateColumnsVisible()
    begin
        //exit;  // beterna FD 04.09.18

        if InSeasonControllingMatrix_GT.Summary then begin
            YearVisible := false;
            CalendarWeekVisible_G := false;
            WeeklyStockTurnoverVisible_G := false;
            WeeklySalesRateVisible_G := false;
            CumulatedSalesQtyVisible_G := false;
            BranchEndingInventoryVisible_G := false;
            NoofBrancheswithInventoryVisib := false;
            ItemRuntimeSinceVisible_G := true;
            IgnoreItemVisible_G := true;
            IgnoreItemEditable_G := true;
            SalesQtyLastCalendarWeekVisibl := true;
        end else begin
            YearVisible := true;
            CalendarWeekVisible_G := true;
            WeeklyStockTurnoverVisible_G := true;
            WeeklySalesRateVisible_G := true;
            CumulatedSalesQtyVisible_G := true;
            BranchEndingInventoryVisible_G := true;
            NoofBrancheswithInventoryVisib := true;
            ItemRuntimeSinceVisible_G := false;
            IgnoreItemVisible_G := false;
            IgnoreItemEditable_G := false;
            SalesQtyLastCalendarWeekVisibl := false;
        end;

        case InSeasonControllingMatrix_GT."Compression Type" of
            InSeasonControllingMatrix_GT."Compression Type"::"Item Category":
                begin
                    ItemNoVisible_G := false;
                    No2Visible_G := false;
                    ColourCodeVisible_G := false;
                    ColourTextVisible_G := false;
                    ItemRuntimeSinceVisible_G := false;
                    FirstReceiptDateVisible_G := false;
                    FirstGrossSalesPriceVisible_G := false;
                    FirstReductionDateVisible_G := false;
                    GrSalesPrafterfirstRedVisible := false;
                    SecondReductionDateVisible_G := false;
                    GrSalesPraftersecRedVisible := false;
                    NoofBrancheswithInventoryVisib := false;
                    IgnoreItemVisible_G := false;
                    IgnoreItemEditable_G := false;
                    TotalSalesQuantityVisible_G := true;
                    TotalStartingInventoryVisible := true;
                    TotalEndingInventoryVisible_G := true;
                    RestackedVisible := false;
                    OrderedVisible := false;
                    ReducedVisible := false;
                    NOSVisible := false;
                end;
            InSeasonControllingMatrix_GT."Compression Type"::Item:
                begin
                    ItemNoVisible_G := true;
                    ColourCodeVisible_G := false;
                    ColourTextVisible_G := false;
                    FirstReceiptDateVisible_G := true;
                    FirstGrossSalesPriceVisible_G := false;
                    FirstReductionDateVisible_G := true;
                    GrSalesPrafterfirstRedVisible := false;
                    SecondReductionDateVisible_G := true;
                    GrSalesPraftersecRedVisible := false;
                    NoofBrancheswithInventoryVisib := false;
                    TotalSalesQuantityVisible_G := true;
                    TotalStartingInventoryVisible := true;
                    TotalEndingInventoryVisible_G := true;
                    RestackedVisible := true;
                    OrderedVisible := true;
                    ReducedVisible := true;
                    NOSVisible := true;
                    CurrentGrSalesPriceVisible_G := false;
                    RealizedCalculationVisible_G := false;
                end;
            InSeasonControllingMatrix_GT."Compression Type"::"Item Colour":
                begin
                    ItemNoVisible_G := true;
                    ColourCodeVisible_G := true;
                    ColourTextVisible_G := true;
                    FirstReceiptDateVisible_G := true;
                    FirstGrossSalesPriceVisible_G := true;
                    FirstReductionDateVisible_G := true;
                    GrSalesPrafterfirstRedVisible := true;
                    SecondReductionDateVisible_G := true;
                    GrSalesPraftersecRedVisible := true;
                    TotalSalesQuantityVisible_G := true;
                    TotalStartingInventoryVisible := true;
                    TotalEndingInventoryVisible_G := true;
                    RestackedVisible := true;
                    OrderedVisible := true;
                    ReducedVisible := true;
                    NOSVisible := true;
                    CurrentGrSalesPriceVisible_G := true;
                    RealizedCalculationVisible_G := true;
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

    procedure SetCurrRec()
    begin
        Rec.Reset();
        Rec.SetFilter("Entry No.", '%1', EntryNo_G);
        if Rec.Find() then;
    end;

    procedure GOnAfterValidate(VarType_L: Option ItemNo,Colour,CompressionType,Summary,Season,Vendor,ItemCategory,PurchaseArea,SeasonType,,,,,Location,,Company,StartDate,PriceGroup)
    var
        ConfirmBoolean_L: Boolean;
        RecalculateDataQst: Label 'The filter criterias have changed. The data has to be recalculated.\\Continue and recalculate data?';
    begin

        Clear(ConfirmBoolean_L);
        case VarType_L of
            VarType_L::CompressionType:
                ConfirmBoolean_L := Created_G;
            else
                ConfirmBoolean_L := Created_G;
        end;

        if ConfirmBoolean_L then
            if Confirm(RecalculateDataQst, false) then
                CallMatrixCreation();
    end;

    procedure UpdateReductionAmount()
    begin
        if not Rec.IsEmpty() then
            Rec.CalcSums("Total Reduction Amount");
        ReductionSum_G := Rec."Total Reduction Amount";
    end;

    procedure SaveRecords(): Boolean
    var
        InSeasonControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx";
        InSeasonControllingMgt_LC: Codeunit "BET FN In Season Ctrlg Mgt";
        OvertakeChangedValuesQst: Label 'There exist records with changed values for %1. Do you want to take over the changed values to price depreciations?', Comment = '%1';
    begin
        if EntriesModified_G then begin
            Rec.Reset();
            Rec.SetRange("Record Modified", true);
            Rec.SetFilter("New Gr. Sales Price", '>%1', 0);
            if Rec.Find('-') then begin
                if Confirm(StrSubstNo(OvertakeChangedValuesQst, Rec.FieldCaption("New Gr. Sales Price")), false) then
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
        SetFlowFilters(Rec.FieldNo("Company Filter"), InSeasonControllingMatrix_GT."Company Filter");
        if InSeasonControllingMatrix_GT."Date Filter" <> 0D then  // beterna FD 04.09.18
            SetFlowFilters(Rec.FieldNo("Date Filter"), StrSubstNo('>=%1', Format(InSeasonControllingMatrix_GT."Date Filter")));  // beterna FD 04.09.18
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
        if not ExternalCall_G then begin
            InSeasonControllingMatrix_GT."Compression Type" := InSeasonControllingMatrix_GT."Compression Type"::"Item Colour";
            InSeasonControllingMatrix_GT."Company Filter" := CompanyName();
            InSeasonControllingMatrix_GT."Season Filter" := ControllingMatrixMgt_GC.GetCurrentSeason();
            InSeasonControllingMatrix_GT."Price Group Filter" := FashionSetup_LT."Retail Price Group";
        end;

        EntriesModified_G := false;
    end;

    procedure SetFiltersFromExternal(var InSeasonControllingMatrixFilter_PT: Record "BET FN In Season Ctrlg Mtx")
    begin
        // beterna FD 04.09.18
        ExternalCall_G := true;
        InSeasonControllingMatrix_GT := InSeasonControllingMatrixFilter_PT;
    end;

    procedure OpenInSeasonContLocationMatrix()
    var
        TempInSeasonLocContMatrix_LTT: Record "BET FN In Season Loc Cont Mtx" temporary;
        InSeasonControllingMatrix_LT: Record "BET FN In Season Ctrlg Mtx";
        InSeasonControllingMgt_LC: Codeunit "BET FN In Season Ctrlg Mgt";
    begin
        // beterna FD 04.09.18
        TempInSeasonLocContMatrix_LTT.Reset();
        InSeasonControllingMatrix_LT := Rec;
        InSeasonControllingMatrix_LT.SetFilter("Location Filter", InSeasonControllingMatrix_GT."Location Filter");
        InSeasonControllingMatrix_LT.SetFilter("Price Group Filter", InSeasonControllingMatrix_GT."Price Group Filter");
        InSeasonControllingMatrix_LT.SetFilter("Company Filter", InSeasonControllingMatrix_GT."Company Filter");

        InSeasonControllingMgt_LC.FillInSeasonLocationContMatrix(TempInSeasonLocContMatrix_LTT, InSeasonControllingMatrix_LT);
        Page.RunModal(Page::"BET FN In Season Loc Ctrlg Mtx", TempInSeasonLocContMatrix_LTT);
    end;
}

