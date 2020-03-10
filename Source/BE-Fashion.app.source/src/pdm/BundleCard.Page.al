page 5079217 "Bundle Card"
{
    // BEDAV USC 18.09.15 - OptionCaptionML bei Feld "Replenishment System" auf Default zurückgesetzt (Sharepoint Fehler ID 543)
    // beterna CLI 09.12.2018 Code im Zuge Upgrade BC 130 CU1 auskommentiert

    Caption = 'Bundle';
    DataCaptionFields = "No.", Description;
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = Item;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if BundleAssistEdit() then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                }
                field(Division; Division)
                {
                }
                field("Item Category Code"; "Item Category Code")
                {

                    trigger OnValidate()
                    begin
                        ItemCategoryCodeOnAfterValidat();
                    end;
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                }
                field(Season; Season)
                {
                }
                field("Search Description"; "Search Description")
                {
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                }
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Costing Method"; "Costing Method")
                {
                }
                field("Cost is Adjusted"; "Cost is Adjusted")
                {
                }
                field("Average Cost LCY"; AverageCostLCY_G)
                {
                    AutoFormatType = 2;
                    Caption = 'Average Cost (LCY)';
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        Codeunit.Run(Codeunit::"Show Avg. Calc. - Item", Rec);
                    end;
                }
                field("Standard Cost"; "Standard Cost")
                {
                }
                field("Unit Cost"; "Unit Cost")
                {
                }
                field("Overhead Rate"; "Overhead Rate")
                {
                }
                field("Indirect Cost %"; "Indirect Cost %")
                {
                }
                field("Last Direct Cost"; "Last Direct Cost")
                {
                }
                field("Price/Profit Calculation"; "Price/Profit Calculation")
                {
                }
                field("Profit %"; "Profit %")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Label Price (LCY)"; "Label Price (LCY)")
                {
                }
                field("Gen. Prod. Posting Group"; "Gen. Prod. Posting Group")
                {
                }
                field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                {
                }
                field("Inventory Posting Group"; "Inventory Posting Group")
                {
                }
                field("Net Invoiced Qty."; "Net Invoiced Qty.")
                {
                }
                field("Allow Invoice Disc."; "Allow Invoice Disc.")
                {
                }
                field("Item Disc. Group"; "Item Disc. Group")
                {
                }
                field("Sales Unit of Measure"; "Sales Unit of Measure")
                {
                }
                field("Price Includes VAT"; "Price Includes VAT")
                {
                }
            }
            group(Replenishment)
            {
                Caption = 'Replenishment';
                field("Replenishment System"; "Replenishment System")
                {
                }
                group(Purchase)
                {
                    Caption = 'Purchase';
                    field("Vendor No."; "Vendor No.")
                    {
                    }
                    field("Vendor Item No."; "Vendor Item No.")
                    {
                    }
                    field("Purch. Unit of Measure"; "Purch. Unit of Measure")
                    {
                    }
                    field("Lead Time Calculation"; "Lead Time Calculation")
                    {
                    }
                    field("Purchase Type"; "Purchase Type")
                    {
                    }
                    field("Sales Zone"; "Sales Zone")
                    {
                    }
                }
                group(Control230)
                {
                    Caption = 'Production';
                    field("Manufacturing Policy"; "Manufacturing Policy")
                    {
                    }
                    field("Routing No."; "Routing No.")
                    {
                    }
                    field("Production BOM No."; "Production BOM No.")
                    {
                    }
                    field("Rounding Precision"; "Rounding Precision")
                    {
                    }
                    field("Flushing Method"; "Flushing Method")
                    {
                    }
                    field("Scrap %"; "Scrap %")
                    {
                    }
                    field("Lot Size"; "Lot Size")
                    {
                    }
                }
            }
            group(Planning)
            {
                Caption = 'Planning';
                field("Reordering Policy"; "Reordering Policy")
                {

                    trigger OnValidate()
                    begin
                        EnablePlanningControls();
                    end;
                }
                field("Include Inventory Enable"; IncludeInventoryEnable_G)
                {
                    Enabled = IncludeInventoryEnable_G;

                    trigger OnValidate()
                    begin
                        EnablePlanningControls();
                    end;
                }
                field(Reserve; Reserve)
                {
                }
                field("Order Tracking Policy"; "Order Tracking Policy")
                {
                }
                field("Stockkeeping Unit Exists"; "Stockkeeping Unit Exists")
                {
                }
                field(Critical; Critical)
                {
                }
                field("Safety Lead Time"; "Safety Lead Time")
                {
                    Enabled = SafetyLeadTimeEnable_G;
                }
                field("Safety Stock Quantity"; "Safety Stock Quantity")
                {
                    Enabled = SafetyStockQtyEnable_G;
                }
                field("Reorder Point"; "Reorder Point")
                {
                    Enabled = ReorderPointEnable_G;
                }
                field("Reorder Quantity"; "Reorder Quantity")
                {
                    Enabled = ReorderQtyEnable_G;
                }
                field("Maximum Inventory"; "Maximum Inventory")
                {
                    Enabled = MaximumInventoryEnable_G;
                }
                field("Minimum Order Quantity"; "Minimum Order Quantity")
                {
                    Enabled = MinimumOrderQtyEnable_G;
                }
                field("Maximum Order Quantity"; "Maximum Order Quantity")
                {
                    Enabled = MaximumOrderQtyEnable_G;
                }
                field("Order Multiple"; "Order Multiple")
                {
                    Enabled = OrderMultipleEnable_G;
                }
            }
            group("Foreign Trade")
            {
                Caption = 'Foreign Trade';
                field("Tariff No."; "Tariff No.")
                {
                }
                field("Country/Region of Origin Code"; "Country/Region of Origin Code")
                {
                }
                field("Net Weight"; "Net Weight")
                {
                }
                field("Gross Weight"; "Gross Weight")
                {
                }
            }
            group("Item Tracking")
            {
                Caption = 'Item Tracking';
                field("Item Tracking Code"; "Item Tracking Code")
                {
                }
                field("Serial Nos."; "Serial Nos.")
                {
                }
                field("Lot Nos."; "Lot Nos.")
                {
                }
                field("Expiration Calculation"; "Expiration Calculation")
                {
                }
            }
            group(Warehouse)
            {
                Caption = 'Warehouse';
                field("Special Equipment Code"; "Special Equipment Code")
                {
                }
                field("Put-away Template Code"; "Put-away Template Code")
                {
                }
                field("Put-away Unit of Measure Code"; "Put-away Unit of Measure Code")
                {
                }
                field("Phys Invt Counting Period Code"; "Phys Invt Counting Period Code")
                {
                }
                field("Last Phys. Invt. Date"; "Last Phys. Invt. Date")
                {
                }
                field("Last Counting Period Update"; "Last Counting Period Update")
                {
                }
                field("Identifier Code"; "Identifier Code")
                {
                }
                field("Use Cross-Docking"; "Use Cross-Docking")
                {
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Set Item"; "Set Item")
                {
                }
                field(Ingredient; Ingredient)
                {
                }
                field("Item Type"; "Item Type")
                {
                }
                field("Model Status"; "Model Status")
                {
                }
                field(FDim1; FDim1)
                {
                    CaptionClass = DimCaption_G[1];
                }
                field(FDim2; FDim2)
                {
                    CaptionClass = DimCaption_G[2];
                }
                field(FDim3; FDim3)
                {
                    CaptionClass = DimCaption_G[3];
                }
                field(FDim4; FDim4)
                {
                    CaptionClass = DimCaption_G[4];
                }
                field(FDim5; FDim5)
                {
                    CaptionClass = DimCaption_G[5];
                }
                field(FDim6; FDim6)
                {
                    CaptionClass = DimCaption_G[6];
                }
                field(FDim7; FDim7)
                {
                    CaptionClass = DimCaption_G[7];
                }
                field(FDim8; FDim8)
                {
                    CaptionClass = DimCaption_G[8];
                }
                field(FDim9; FDim9)
                {
                    CaptionClass = DimCaption_G[9];
                }
                field(FDim10; FDim10)
                {
                    CaptionClass = DimCaption_G[10];
                }
            }
        }
        area(factboxes)
        {
            part(Control1902175407; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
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
        area(navigation)
        {
            group("&Item")
            {
                Caption = '&Item';
                action("Stockkeepin&g Units")
                {
                    Caption = 'Stockkeepin&g Units';
                    Image = SKU;
                    RunObject = Page "Stockkeeping Unit List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                group("E&ntries")
                {
                    Caption = 'E&ntries';
                    Image = Entries;
                    action("Ledger E&ntries")
                    {
                        Caption = 'Ledger E&ntries';
                        Image = ItemLedger;
                        RunObject = Page "Item Ledger Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                        ShortCutKey = 'Ctrl+F7';
                    }
                    action("&Reservation Entries")
                    {
                        Caption = '&Reservation Entries';
                        Image = ReservationLedger;
                        RunObject = Page "Reservation Entries";
                        RunPageLink = "Reservation Status" = CONST(Reservation),
                                      "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Reservation Status");
                    }
                    action("&Phys. Inventory Ledger Entries")
                    {
                        Caption = '&Phys. Inventory Ledger Entries';
                        Image = PhysicalInventoryLedger;
                        RunObject = Page "Phys. Inventory Ledger Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("&Value Entries")
                    {
                        Caption = '&Value Entries';
                        Image = ValueLedger;
                        RunObject = Page "Value Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("Item &Tracking Entries")
                    {
                        Caption = 'Item &Tracking Entries';
                        Image = ItemTrackingLedger;

                        trigger OnAction()
                        var
                            ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
                        begin
                            ItemTrackingDocMgt.ShowItemTrackingForMasterData(3, '', "No.", '', '', '', '');
                        end;
                    }
                    action("&Warehouse Entries")
                    {
                        Caption = '&Warehouse Entries';
                        Image = BinLedger;
                        RunObject = Page "Warehouse Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
                    }
                    action("Application Worksheet")
                    {
                        Caption = 'Application Worksheet';
                        Image = ApplicationWorksheet;
                        RunObject = Page "Application Worksheet";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    separator(Action1117300024)
                    {
                    }
                    action("Deducer Entries")
                    {
                        Caption = 'Deducer Entries';
                        Image = ValueLedger;
                        RunObject = Page "Price Management Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Entry No.");
                    }
                    action("Sales Bonus Entries")
                    {
                        Caption = 'Sales Bonus Entries';
                        Image = EntriesList;
                        RunObject = Page "Sales Bonus Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Correction Entries")
                    {
                        Caption = 'Correction Entries';
                        Image = EntriesList;
                        RunObject = Page "Correction Entry Item";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Correction Done");
                    }
                }
                group(Action1117300016)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Statistics)
                    {
                        Caption = 'Statistics';
                        Image = Statistics;
                        Promoted = true;
                        PromotedCategory = Process;
                        ShortCutKey = 'F7';

                        trigger OnAction()
                        var
                            ItemStatistics: Page "Item Statistics";
                        begin
                            ItemStatistics.SetItem(Rec);
                            ItemStatistics.RunModal();
                        end;
                    }
                    action("Entry Statistics")
                    {
                        Caption = 'Entry Statistics';
                        Image = EntryStatistics;
                        RunObject = Page "Item Entry Statistics";
                        RunPageLink = "No." = FIELD("No."),
                                      "Date Filter" = FIELD("Date Filter"),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                    action("T&urnover")
                    {
                        Caption = 'T&urnover';
                        Image = Turnover;
                        RunObject = Page "Item Turnover";
                        RunPageLink = "No." = FIELD("No."),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                }
                group(Inventory)
                {
                    Caption = 'Inventory';
                    Image = Inventory;
                    action("Items b&y Location")
                    {
                        Caption = 'Items b&y Location';
                        Image = ItemAvailbyLoc;

                        trigger OnAction()
                        var
                            ItemsByLocation_LP: Page "Items by Location";
                        begin
                            ItemsByLocation_LP.SetRecord(Rec);
                            ItemsByLocation_LP.Run();
                        end;
                    }
                    action("Items b&y colours and sizes")
                    {
                        Caption = 'Items b&y colours and sizes';
                        Image = ItemTrackingLines;
                        Promoted = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        var
                            InventoryMatrix_LP: Page "Inventory Matrix";
                        begin
                            Clear(InventoryMatrix_LP);
                            InventoryMatrix_LP.SetItemNoFilter("No.");
                            InventoryMatrix_LP.RunModal();
                        end;
                    }
                }
                group("&Item Availability by")
                {
                    Caption = '&Item Availability by';
                    Image = AvailableToPromise;
                    action("<Action110>")
                    {
                        Caption = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailabilityFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailabilityFormsMgt_GC.ByEvent());
                        end;
                    }
                    action(Period)
                    {
                        Caption = 'Period';
                        Image = ItemAvailabilitybyPeriod;
                        RunObject = Page "Item Availability by Periods";
                        RunPageLink = "No." = FIELD("No."),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                    action("Item Variant")
                    {
                        Caption = 'Item Variant';
                        Image = ItemAvailability;
                        RunObject = Page "Item Availability by Variant";
                        RunPageLink = "No." = FIELD("No."),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                    action(Location)
                    {
                        Caption = 'Location';
                        Image = ItemAvailbyLoc;
                        RunObject = Page "Item Availability by Location";
                        RunPageLink = "No." = FIELD("No."),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                    action("BOM Level")
                    {
                        Caption = 'BOM Level';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            ItemAvailabilityFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailabilityFormsMgt_GC.ByBOM());
                        end;
                    }
                    action(Timeline)
                    {
                        Caption = 'Timeline';
                        Image = Timeline;

                        trigger OnAction()
                        begin
                            ShowTimelineFromItem(Rec);
                        end;
                    }
                    action(Calculated)
                    {
                        Caption = 'Calculated';
                        Image = ItemAvailability;
                        RunObject = Page "Whole Sale Availability";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Colour Code");
                    }
                    action("Item Availibilitymatrix")
                    {
                        Caption = 'Item Availibilitymatrix';
                        Image = CalculateLines;
                        Promoted = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        var
                            ItemAvailabilityMatrix_LP: Page "Item Availability Matrix";
                        begin
                            Clear(ItemAvailabilityMatrix_LP);
                            ItemAvailabilityMatrix_LP.SetItemNoFilter("No.");
                            ItemAvailabilityMatrix_LP.RunModal();
                        end;
                    }
                }
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Item),
                                  "No." = FIELD("No.");
                }
                group("Fashion Details")
                {
                    Caption = 'Fashion Details';
                    Image = ViewDetails;
                    action(EAN)
                    {
                        Caption = 'EAN';
                        Image = BarCode;
                        RunObject = Page "EAN List";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("Retail Actions")
                    {
                        Caption = 'Retail Actions';
                        Image = "Action";
                        RunObject = Page "Retail Actions";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Action);
                    }
                }
                action("&Units of Measure")
                {
                    Caption = '&Units of Measure';
                    Image = UnitOfMeasure;
                    RunObject = Page "Item Units of Measure";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Cross Re&ferences")
                {
                    Caption = 'Cross Re&ferences';
                    Image = Change;
                    RunObject = Page "Item Cross Reference Entries";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Substituti&ons")
                {
                    Caption = 'Substituti&ons';
                    Image = ItemSubstitution;
                    RunObject = Page "Item Substitution Entry";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                }
                action("Nonstoc&k Items")
                {
                    Caption = 'Nonstoc&k Items';
                    Image = NonStockItem;
                    RunObject = Page "Catalog Item List";
                }
                action(Translations)
                {
                    Caption = 'Translations';
                    Image = Translations;
                    RunObject = Page "Item Translations";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action(AdvancedTexts)
                {
                    Caption = 'Advanced Texts';
                    Image = Text;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        AdvancedTextMgt_LC: Codeunit "Advanced Text Mgt.";
                        RecordRef_LRR: RecordRef;
                    begin
                        // Fashion TB
                        RecordRef_LRR.GetTable(Rec);
                        AdvancedTextMgt_LC.EditAdvancedText(RecordRef_LRR, true);
                    end;
                }
            }
            group("Assembly/Production")
            {
                Caption = 'Assembly/Production';
                Image = Production;
                action(Structure)
                {
                    Caption = 'Structure';
                    Image = Hierarchy;

                    trigger OnAction()
                    var
                        BOMStructure: Page "BOM Structure";
                    begin
                        BOMStructure.InitItem(Rec);
                        BOMStructure.Run();
                    end;
                }
                action("Cost Shares")
                {
                    Caption = 'Cost Shares';
                    Image = CostBudget;

                    trigger OnAction()
                    var
                        BOMCostShares: Page "BOM Cost Shares";
                    begin
                        BOMCostShares.InitItem(Rec);
                        BOMCostShares.Run();
                    end;
                }
                group("Assemb&ly")
                {
                    Caption = 'Assemb&ly';
                    Image = AssemblyBOM;
                    action(AssemblyBOM)
                    {
                        Caption = 'Assembly BOM';
                        Image = BOM;
                        RunObject = Page "Assembly BOM";
                        RunPageLink = "Parent Item No." = FIELD("No.");
                    }
                    action("Where-Used")
                    {
                        Caption = 'Where-Used';
                        Image = Track;
                        RunObject = Page "Where-Used List";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.");
                    }
                    action("Calc. Stan&dard Cost")
                    {
                        Caption = 'Calc. Stan&dard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcItem("No.", true);
                        end;
                    }
                    action("Calc. Unit Price")
                    {
                        Caption = 'Calc. Unit Price';
                        Image = SuggestItemPrice;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcAssemblyItemPrice("No.")
                        end;
                    }
                }
                group(Production)
                {
                    Caption = 'Production';
                    Image = Production;
                    action("Production BOM")
                    {
                        Caption = 'Production BOM';
                        Image = BOM;
                        RunObject = Page "Production BOM";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action(Action1117300078)
                    {
                        Caption = 'Where-Used';
                        Image = "Where-Used";

                        trigger OnAction()
                        var
                            ProdBOMWhereUsed: Page "Prod. BOM Where-Used";
                        begin
                            ProdBOMWhereUsed.SetItem(Rec, WorkDate());
                            ProdBOMWhereUsed.RunModal();
                        end;
                    }
                    action(Action1117300077)
                    {
                        Caption = 'Calc. Stan&dard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcItem("No.", false);
                        end;
                    }
                }
            }
            group("S&ales")
            {
                Caption = 'S&ales';
                Image = Sales;
                action(Prices)
                {
                    Caption = 'Prices';
                    Image = SalesPrices;
                    RunObject = Page "Sales Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action("Line Discounts")
                {
                    Caption = 'Line Discounts';
                    Image = LineDiscount;
                    RunObject = Page "Sales Line Discounts";
                    RunPageLink = Type = CONST(Item),
                                  Code = FIELD("No.");
                    RunPageView = SORTING(Type, Code);
                }
                action("Prepa&yment Percentages")
                {
                    Caption = 'Prepa&yment Percentages';
                    Image = PrepaymentPercentages;
                    RunObject = Page "Sales Prepayment Percentages";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                group(Documents)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action(Orders)
                    {
                        Caption = 'Orders';
                        Image = "Order";
                        RunObject = Page "Sales Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action("Return Orders")
                    {
                        Caption = 'Return Orders';
                        Image = ReturnOrder;
                        RunObject = Page "Sales Return Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                        Visible = false;
                    }
                    separator(Action1117300099)
                    {
                    }
                    action("Whs. Shipments")
                    {
                        Caption = 'Whs. Shipments';
                        Image = ShipmentLines;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Whse. Shipment Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Location Code", "Variant Code", "Due Date");
                    }
                }
                group("Posted Documents")
                {
                    Caption = 'Posted Documents';
                    Image = PostBatch;
                    action("Posted Whs. Shipments")
                    {
                        Caption = 'Posted Whs. Shipments';
                        Image = PostedShipment;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Posted Whse. Shipment Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("Sales Shipments")
                    {
                        Caption = 'Sales Shipments';
                        Image = PostedShipment;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Posted Sales Shipment Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("No.", Colour, "Size Run", Size, "Posting Date");
                    }
                    action("Posted Invoices")
                    {
                        Caption = 'Posted Invoices';
                        Image = PostedTaxInvoice;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Posted Sales Invoice Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("No.", "Variant Code", "Bill-to Customer No.", Type);
                    }
                    action("Posted Credit Memos")
                    {
                        Caption = 'Posted Credit Memos';
                        Image = PostedCreditMemo;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Posted Sales Credit Memo Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("No.", Colour, "Size Run", Size, "Posting Date");
                    }
                }
            }
            group("&Purchases")
            {
                Caption = '&Purchases';
                Image = Purchasing;
                action("Ven&dors")
                {
                    Caption = 'Ven&dors';
                    Image = Vendor;
                    RunObject = Page "Item Vendor Catalog";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Action1117300116)
                {
                    Caption = 'Prices';
                    Image = ResourcePrice;
                    RunObject = Page "Purchase Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Action1117300115)
                {
                    Caption = 'Line Discounts';
                    Image = LineDiscount;
                    RunObject = Page "Purchase Line Discounts";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Pla&nned Delivery Dates")
                {
                    Caption = 'Pla&nned Delivery Dates';
                    Image = CalendarWorkcenter;
                    Visible = false;

                    trigger OnAction()
                    var
                        FashionSetup_LT: Record "Fashion Setup";
                        ProdPlan_LT: Record "Product Planning";
                        NoProductPlanDefinedErr: Label 'No Product Plan defined for Season %1.', Comment = '%1';
                    begin
                        FashionSetup_LT.Get();
                        FashionSetup_LT.TestField(FashionSetup_LT."Current Purchase Season");
                        if not ProdPlan_LT.PlanExistsForItem(Rec, ProdPlan_LT) then
                            Error(NoProductPlanDefinedErr, FashionSetup_LT."Current Purchase Season")
                        else
                            Page.RunModal(0, ProdPlan_LT);
                    end;
                }
                group(Action1117300112)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action(Action1117300111)
                    {
                        Caption = 'Orders';
                        Image = Document;
                        RunObject = Page "Purchase Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action(Action1117300110)
                    {
                        Caption = 'Return Orders';
                        Image = ReturnOrder;
                        RunObject = Page "Purchase Return Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                        Visible = false;
                    }
                }
                group(Action1117300108)
                {
                    Caption = 'Posted Documents';
                    Image = PostBatch;
                    action("Purchase Receipts")
                    {
                        Caption = 'Purchase Receipts';
                        RunObject = Page "Posted Purchase Receipt Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.", "Qty. Rcd. Not Invoiced", "Posting Date");
                    }
                    action(Action1117300103)
                    {
                        Caption = 'Posted Invoices';
                        Image = Invoice;
                        RunObject = Page "Posted Purchase Invoice Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.", "Variant Code");
                    }
                    action(Action1117300006)
                    {
                        Caption = 'Posted Credit Memos';
                        Image = CreditMemo;
                        RunObject = Page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("No.", Colour, "Size Run", Size, "Posting Date");
                    }
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Create &Bundles")
                {
                    Caption = 'Create &Bundles';
                    Image = New;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Bundle Line";
                    RunPageLink = "Bundle No." = FIELD("No.");
                    RunPageView = SORTING("Bundle No.", "Item No.", "Line No.");
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ItemCostMgt_GC.CalculateAverageCost(Rec, AverageCostLCY_G, AverageCostACY_G);
        EnablePlanningControls();

        ShowDim();

        SetTextValues();
    end;

    trigger OnInit()
    begin
        IncludeInventoryEnable_G := true;
        OrderMultipleEnable_G := true;
        MaximumInventoryEnable_G := true;
        ReorderPointEnable_G := true;
        SafetyLeadTimeEnable_G := true;
        ReorderPointEnable_G := true;
        ReorderQtyEnable_G := true;
        MaximumInventoryEnable_G := true;
        MinimumOrderQtyEnable_G := true;
        MaximumOrderQtyEnable_G := true;
        OrderMultipleEnable_G := true;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Ingredient := false;
        "Item Type" := "Item Type"::Bundle;
        "Model Status" := "Model Status"::Sale;
        "Ident Numbers Type" := 0;
    end;

    trigger OnOpenPage()
    begin
        FilterGroup(2);
        SetRange(Ingredient, false);
        SetRange("Item Type", "Item Type"::Bundle);
        FilterGroup(0);
    end;

    var
        FashionPlanTab_GT: Record "Product Planning";
        ItemAvailabilityFormsMgt_GC: Codeunit "Item Availability Forms Mgt";
        CalculateStandardCost_GC: Codeunit "Calculate Standard Cost";
        ItemCostMgt_GC: Codeunit ItemCostManagement;
        AverageCostACY_G: Decimal;
        AverageCostLCY_G: Decimal;
        DimCaption_G: array[10] of Code[30];
        DimName_G: array[10] of Text[50];
        ItemCatDescription_G: Text[50];
        [InDataSet]
        TimeBucketEnable_G: Boolean;
        [InDataSet]
        SafetyLeadTimeEnable_G: Boolean;
        [InDataSet]
        SafetyStockQtyEnable_G: Boolean;
        [InDataSet]
        ReorderPointEnable_G: Boolean;
        [InDataSet]
        ReorderQtyEnable_G: Boolean;
        [InDataSet]
        MaximumInventoryEnable_G: Boolean;
        [InDataSet]
        MinimumOrderQtyEnable_G: Boolean;
        [InDataSet]
        MaximumOrderQtyEnable_G: Boolean;
        [InDataSet]
        OrderMultipleEnable_G: Boolean;
        [InDataSet]
        IncludeInventoryEnable_G: Boolean;
        [InDataSet]
        ReschedulingPeriodEnable_G: Boolean;
        [InDataSet]
        LotAccumulationPeriodEnable_G: Boolean;
        [InDataSet]
        DampenerPeriodEnable_G: Boolean;
        [InDataSet]
        DampenerQtyEnable_G: Boolean;
        [InDataSet]
        OverflowLevelEnable_G: Boolean;

    [Scope('OnPrem')]
    procedure EnablePlanningControls()
    var
        PlanningGetParam_LC: Codeunit "Planning-Get Parameters";
        TimeBucketEnabled_L: Boolean;
        SafetyLeadTimeEnabled_L: Boolean;
        SafetyStockQtyEnabled_L: Boolean;
        ReorderPointEnabled_L: Boolean;
        ReorderQtyEnabled_L: Boolean;
        MaximumInventoryEnabled_L: Boolean;
        MinimumOrderQtyEnabled_L: Boolean;
        MaximumOrderQtyEnabled_L: Boolean;
        OrderMultipleEnabled_L: Boolean;
        IncludeInventoryEnabled_L: Boolean;
        ReschedulingPeriodEnabled_L: Boolean;
        LotAccumulationPeriodEnabled_L: Boolean;
        DampenerPeriodEnabled_L: Boolean;
        DampenerQtyEnabled_L: Boolean;
        OverflowLevelEnabled_L: Boolean;
    begin
        PlanningGetParam_LC.SetUpPlanningControls("Reordering Policy", "Include Inventory",
          TimeBucketEnabled_L, SafetyLeadTimeEnabled_L, SafetyStockQtyEnabled_L,
          ReorderPointEnabled_L, ReorderQtyEnabled_L, MaximumInventoryEnabled_L,
          MinimumOrderQtyEnabled_L, MaximumOrderQtyEnabled_L, OrderMultipleEnabled_L, IncludeInventoryEnabled_L,
          ReschedulingPeriodEnabled_L, LotAccumulationPeriodEnabled_L,
          DampenerPeriodEnabled_L, DampenerQtyEnabled_L, OverflowLevelEnabled_L);

        TimeBucketEnable_G := TimeBucketEnabled_L;
        SafetyLeadTimeEnable_G := SafetyLeadTimeEnabled_L;
        SafetyStockQtyEnable_G := SafetyStockQtyEnabled_L;
        ReorderPointEnable_G := ReorderPointEnabled_L;
        ReorderQtyEnable_G := ReorderQtyEnabled_L;
        MaximumInventoryEnable_G := MaximumInventoryEnabled_L;
        MinimumOrderQtyEnable_G := MinimumOrderQtyEnabled_L;
        MaximumOrderQtyEnable_G := MaximumOrderQtyEnabled_L;
        OrderMultipleEnable_G := OrderMultipleEnabled_L;
        IncludeInventoryEnable_G := IncludeInventoryEnabled_L;
        ReschedulingPeriodEnable_G := ReschedulingPeriodEnabled_L;
        LotAccumulationPeriodEnable_G := LotAccumulationPeriodEnabled_L;
        DampenerPeriodEnable_G := DampenerPeriodEnabled_L;
        DampenerQtyEnable_G := DampenerQtyEnabled_L;
        OverflowLevelEnable_G := OverflowLevelEnabled_L;
    end;

    [Scope('OnPrem')]
    procedure ShowDim()
    var
        FashionSetup: Record "Fashion Setup";
        DimValue_LT: Record "Dimension Value";
    begin
        FashionSetup.Reset();
        FashionSetup.Get();

        if FashionSetup.FDim1 <> '' then
            DimCaption_G[1] := '12,' + FashionSetup.FDim1 + ',1'
        else
            DimCaption_G[1] := '12,' + 'Dimension 1' + ',1';
        if FashionSetup.FDim2 <> '' then
            DimCaption_G[2] := '12,' + FashionSetup.FDim2 + ',2'
        else
            DimCaption_G[2] := '12,' + 'Dimension 2' + ',2';
        if FashionSetup.FDim3 <> '' then
            DimCaption_G[3] := '12,' + FashionSetup.FDim3 + ',3'
        else
            DimCaption_G[3] := '12,' + 'Dimension 3' + ',3';
        if FashionSetup.FDim4 <> '' then
            DimCaption_G[4] := '12,' + FashionSetup.FDim4 + ',4'
        else
            DimCaption_G[4] := '12,' + 'Dimension 4' + ',4';
        if FashionSetup.FDim5 <> '' then
            DimCaption_G[5] := '12,' + FashionSetup.FDim5 + ',5'
        else
            DimCaption_G[5] := '12,' + 'Dimension 5' + ',5';
        if FashionSetup.FDim6 <> '' then
            DimCaption_G[6] := '12,' + FashionSetup.FDim6 + ',6'
        else
            DimCaption_G[6] := '12,' + 'Dimension 6' + ',6';
        if FashionSetup.FDim7 <> '' then
            DimCaption_G[7] := '12,' + FashionSetup.FDim7 + ',7'
        else
            DimCaption_G[7] := '12,' + 'Dimension 7' + ',7';
        if FashionSetup.FDim8 <> '' then
            DimCaption_G[8] := '12,' + FashionSetup.FDim8 + ',8'
        else
            DimCaption_G[8] := '12,' + 'Dimension 8' + ',8';
        if FashionSetup.FDim9 <> '' then
            DimCaption_G[9] := '12,' + FashionSetup.FDim9 + ',9'
        else
            DimCaption_G[9] := '12,' + 'Dimension 9' + ',9';
        if FashionSetup.FDim10 <> '' then
            DimCaption_G[10] := '12,' + FashionSetup.FDim10 + ',10'
        else
            DimCaption_G[10] := '12,' + 'Dimension 10' + ',10';

        // Dim Werte holen...
        if FDim1 <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim1, FDim1);
            DimName_G[1] := DimValue_LT.Name;
        end else
            DimName_G[1] := '';

        if FDim2 <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim2, FDim2);
            DimName_G[2] := DimValue_LT.Name;
        end else
            DimName_G[2] := '';

        if FDim3 <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim3, FDim3);
            DimName_G[3] := DimValue_LT.Name;
        end else
            DimName_G[3] := '';

        if FDim4 <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim4, FDim4);
            DimName_G[4] := DimValue_LT.Name;
        end else
            DimName_G[4] := '';

        if FDim5 <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim5, FDim5);
            DimName_G[5] := DimValue_LT.Name;
        end else
            DimName_G[5] := '';

        if FDim6 <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim6, FDim6);
            DimName_G[6] := DimValue_LT.Name;
        end else
            DimName_G[6] := '';

        if FDim7 <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim7, FDim7);
            DimName_G[7] := DimValue_LT.Name;
        end else
            DimName_G[7] := '';

        if FDim8 <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim8, FDim8);
            DimName_G[8] := DimValue_LT.Name;
        end else
            DimName_G[8] := '';

        if FDim9 <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim9, FDim9);
            DimName_G[9] := DimValue_LT.Name;
        end else
            DimName_G[9] := '';

        if FDim10 <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim10, FDim10);
            DimName_G[10] := DimValue_LT.Name;
        end else
            DimName_G[10] := '';
        // ...Dim Werte holen
    end;

    [Scope('OnPrem')]
    procedure FashionFindPlan(ItemNo: Code[20]; ColourCodeText: Text[250]; VendorNo: Code[20]; ProdGroupCode: Code[10]; DivisCode: Code[10]; ItemCatCode: Code[10]; SaisCode: Code[10]) Found: Boolean
    var
        ItemTab: Record Item;
        SaisTab: Record Season;
        VendTab: Record Vendor;
        ItemCatTab: Record "Item Category";
        DivisTab: Record Division;
    begin
        Found := false;
        SaisTab.Get(SaisCode);
        FashionPlanTab_GT.Reset();
        FashionPlanTab_GT.SetRange(Season, SaisCode);
        FashionPlanTab_GT.SetRange("Not activ", false);
        FashionPlanTab_GT.SetFilter("End Date", '>%1', WorkDate());

        if (ColourCodeText <> '') and (ItemNo <> '') then begin
            ItemTab.Get(ItemNo);
            FashionPlanTab_GT.SetRange("Plan Type", FashionPlanTab_GT."Plan Type"::Colour);
            FashionPlanTab_GT.SetRange("Item No.", ItemNo);
            FashionPlanTab_GT.SetFilter(Colour, ColourCodeText);
            if FashionPlanTab_GT.Find('-') then begin
                Found := true;
                repeat
                    FashionPlanTab_GT.Mark(true);
                until FashionPlanTab_GT.Next() = 0;
            end;
            FashionPlanTab_GT.SetRange(Colour);

            if ItemNo <> '' then begin
                FashionPlanTab_GT.SetRange(Colour);
                FashionPlanTab_GT.SetRange("Plan Type", FashionPlanTab_GT."Plan Type"::Item);
                if FashionPlanTab_GT.Find('-') then begin
                    Found := true;
                    repeat
                        FashionPlanTab_GT.Mark(true);
                    until FashionPlanTab_GT.Next() = 0;
                end;
            end;
        end;
        FashionPlanTab_GT.SetRange("Item No.");

        if not Found then
            if VendorNo <> '' then begin
                VendTab.Get(VendorNo);
                FashionPlanTab_GT.SetRange("Plan Type", FashionPlanTab_GT."Plan Type"::Vendor);
                FashionPlanTab_GT.SetRange("Vendor No.", VendorNo);
                if FashionPlanTab_GT.Find('-') then begin
                    Found := true;
                    repeat
                        FashionPlanTab_GT.Mark(true);
                    until FashionPlanTab_GT.Next() = 0;
                end;
            end;

        FashionPlanTab_GT.SetRange("Vendor No.");

        if not Found then begin
            // beterna CLI 09.12.2018...
            //  IF (ProdGroupCode <>'') AND (ItemCatCode<>'') THEN BEGIN
            //    ItemCatTab.GET(ItemCatCode);
            //    ProdGroupTab.GET(ItemCatCode,ProdGroupCode);
            //    FashionPlanTab_GT.SETRANGE("Plan Type",FashionPlanTab_GT."Plan Type"::"Product Group");
            //    FashionPlanTab_GT.SETRANGE("Product Group Code",ProdGroupCode);
            //    FashionPlanTab_GT.SETRANGE("Item Category Code",ItemCatCode);
            //    IF FashionPlanTab_GT.FIND('-') THEN BEGIN
            //      Found := TRUE;
            //      REPEAT
            //        FashionPlanTab_GT.MARK(TRUE);
            //      UNTIL FashionPlanTab_GT.Next() = 0;
            //    END;
            //    FashionPlanTab_GT.SETRANGE("Product Group Code");
            //    FashionPlanTab_GT.SETRANGE("Item Category Code");
            //  END;
            // ...beterna CLI 09.12.2018

            if ItemCatCode <> '' then begin
                ItemCatTab.Get(ItemCatCode);
                FashionPlanTab_GT.SetRange("Plan Type", FashionPlanTab_GT."Plan Type"::"Item Category");
                FashionPlanTab_GT.SetRange("Item Category Code", ItemCatCode);
                if FashionPlanTab_GT.Find('-') then begin
                    Found := true;
                    repeat
                        FashionPlanTab_GT.Mark(true);
                    until FashionPlanTab_GT.Next() = 0;
                end;
                FashionPlanTab_GT.SetRange("Item Category Code");
            end;

            if DivisCode <> '' then begin
                DivisTab.Get(DivisCode);
                FashionPlanTab_GT.SetRange("Plan Type", FashionPlanTab_GT."Plan Type"::Division);
                FashionPlanTab_GT.SetRange(Division, DivisCode);
                if FashionPlanTab_GT.Find('-') then begin
                    Found := true;
                    repeat
                        FashionPlanTab_GT.Mark(true);
                    until FashionPlanTab_GT.Next() = 0;
                end;
                FashionPlanTab_GT.SetRange(Division, DivisCode);
            end;
        end;

        if Found then begin
            FashionPlanTab_GT.SetRange(FashionPlanTab_GT."Plan Type");
            //FashionPlanTab_GT.SETRANGE(FashionPlanTab_GT."Product Group Code");  // beterna CLI 09.12.2018
            FashionPlanTab_GT.SetRange(FashionPlanTab_GT."Item Category Code");
            FashionPlanTab_GT.SetRange(FashionPlanTab_GT.Division);
            FashionPlanTab_GT.MarkedOnly(true);
            FashionPlanTab_GT.Find('-');
        end;
    end;

    [Scope('OnPrem')]
    procedure SetTextValues()
    var
        ItemCat_LT: Record "Item Category";
    begin
        Clear(ItemCatDescription_G);
        if ItemCat_LT.Get("Item Category Code") then
            ItemCatDescription_G := ItemCat_LT.Description;
    end;

    [Scope('OnPrem')]
    procedure BundleAssistEdit(): Boolean
    var
        FashionSetup_LT: Record "Fashion Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField(Bundle);
        if NoSeriesMgt.SelectSeries(FashionSetup_LT.Bundle, xRec."No. Series", "No. Series") then begin
            NoSeriesMgt.SetSeries("No.");
            exit(true);
        end;
    end;

    local procedure ItemCategoryCodeOnAfterValidat()
    begin
        CurrPage.Update();
    end;

    local procedure AverageCostLCYGOnActivate()
    begin
        ItemCostMgt_GC.CalculateAverageCost(Rec, AverageCostLCY_G, AverageCostACY_G);
    end;
}

