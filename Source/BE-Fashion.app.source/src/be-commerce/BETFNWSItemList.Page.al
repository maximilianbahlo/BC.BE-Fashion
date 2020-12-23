/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407557 "BET FN WS Item List"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Webshop Item List';
    CardPageID = "BET FN WS Item Card";
    Editable = false;
    PageType = List;
    SourceTable = Item;
    PromotedActionCategories = 'New,Process,Report,Item,History,Special Prices & Discounts,Request Approval,Periodic Activities,Inventory,Attributes';

    layout
    {
        area(content)
        {
            repeater(Control5079221)
            {
                FreezeColumn = Description;
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("No. 2"; "No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. 2.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Webshop Item"; "BET FN WS Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is a webshop item.';
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Item Category Description"; "BET FN Item Category Desc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Description.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; "BET FN Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field(Brand; "BET FN Brand")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field(Season; "BET FN Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Tariff No."; "Tariff No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff No.';
                    Visible = false;
                }
                field("Search Description"; "Search Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Search Description.';
                }
                field(Blocked; Blocked)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is blocked.';
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079205; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
            }
            part(Control5079204; "BET FN Fashion Item Dtl Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No."),
                              "Date Filter" = FIELD("Date Filter"),
                              "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = FIELD("Global Dimension 1 Filter"),
                              "Location Filter" = FIELD("Location Filter"),
                              "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                              "Bin Filter" = FIELD("Bin Filter"),
                              "Variant Filter" = FIELD("Variant Filter"),
                              "Lot No. Filter" = FIELD("Lot No. Filter"),
                              "Serial No. Filter" = FIELD("Serial No. Filter");
            }
            systempart(Control5079203; Links)
            {
                ApplicationArea = All;
                Visible = true;
            }
            systempart(Control5079202; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Item Card")
            {
                ApplicationArea = All;
                Caption = 'Item Card';
                Tooltip = 'Item Card';
                Image = ViewPage;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    case "BET FN Item Type" of
                        "BET FN Item Type"::Production:
                            Page.Run(Page::"BET FN Model Card", Rec);
                        else
                            Page.Run(Page::"Item Card", Rec);
                    end;
                end;
            }
            group(Availability)
            {
                Caption = 'Availability';
                Image = Item;
                group(Inventory)
                {
                    Caption = 'Inventory';
                    Image = Inventory;
                }
                action("Items b&y Location")
                {
                    ApplicationArea = All;
                    Caption = 'Items b&y Location';
                    Tooltip = 'Items by Location';
                    Image = ItemAvailbyLoc;

                    trigger OnAction()
                    var
                        ItemsByLocation: Page "Items by Location";
                    begin
                        ItemsByLocation.SetRecord(Rec);
                        ItemsByLocation.Run();
                    end;
                }
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items b&y colours and sizes';
                    Tooltip = 'Items by colours and sizes';
                    Image = ItemTrackingLines;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        InventoryMatrix_LP: Page "BET FN Inventory Matrix";
                    begin
                        Clear(InventoryMatrix_LP);
                        InventoryMatrix_LP.SetItemNoFilter("No.");
                        InventoryMatrix_LP.SetSkipSales(true);
                        InventoryMatrix_LP.SetSkipPurchases(true);
                        InventoryMatrix_LP.SetOnlyItemWithInv(true);

                        InventoryMatrix_LP.RunModal();
                    end;
                }
                group("&Item Availability by")
                {
                    Caption = '&Item Availability by';
                    Image = AvailableToPromise;
                    action("<Action5>")
                    {
                        ApplicationArea = All;
                        Caption = 'Event';
                        Tooltip = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromItem(Rec, ItemAvailFormsMgt.ByEvent());
                        end;
                    }
                    action(Period)
                    {
                        ApplicationArea = All;
                        Caption = 'Period';
                        Tooltip = 'Period';
                        Image = ItemAvailabilitybyPeriod;
                        RunObject = Page "Item Availability by Periods";
                        RunPageLink = "No." = FIELD("No."),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                    action(Variant)
                    {
                        ApplicationArea = All;
                        Caption = 'Variant';
                        Tooltip = 'Variant';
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
                        ApplicationArea = All;
                        Caption = 'Location';
                        Tooltip = 'Location';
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
                        ApplicationArea = All;
                        Caption = 'BOM Level';
                        Tooltip = 'BOM Level';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromItem(Rec, ItemAvailFormsMgt.ByBOM());
                        end;
                    }
                    action(Timeline)
                    {
                        ApplicationArea = All;
                        Caption = 'Timeline';
                        Tooltip = 'Timeline';
                        Image = Timeline;

                        trigger OnAction()
                        begin
                            ShowTimelineFromItem(Rec);
                        end;
                    }
                    action(Calculated)
                    {
                        ApplicationArea = All;
                        Caption = 'Calculated';
                        Tooltip = 'Calculated';
                        Image = ItemAvailability;
                        RunObject = Page "BET FN Whole Sale Availability";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Colour Code");
                    }
                    action("Item Availibilitymatrix")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Availibilitymatrix';
                        Tooltip = 'Item Availibilitymatrix';
                        Image = Reconcile;

                        trigger OnAction()
                        var
                            ItemAvailabilityMatrix_LP: Page "BET FN Item Availability Mtx";
                        begin
                            Clear(ItemAvailabilityMatrix_LP);
                            ItemAvailabilityMatrix_LP.SetItemNoFilter("No.");
                            ItemAvailabilityMatrix_LP.RunModal();
                        end;
                    }
                }
            }
            group("Master Data")
            {
                Caption = 'Master Data';
                Image = DataEntry;
                action("&Units of Measure")
                {
                    ApplicationArea = All;
                    Caption = '&Units of Measure';
                    Tooltip = 'Units of Measure';
                    Image = UnitOfMeasure;
                    RunObject = Page "Item Units of Measure";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                group(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action("Dimensions-Single")
                    {
                        ApplicationArea = All;
                        Caption = 'Dimensions-Single';
                        Tooltip = 'Dimensions-Single';
                        Image = Dimensions;
                        RunObject = Page "Default Dimensions";
                        RunPageLink = "Table ID" = CONST(27),
                                      "No." = FIELD("No.");
                        ShortCutKey = 'Shift+Ctrl+D';
                    }
                    action("Dimensions-&Multiple")
                    {
                        ApplicationArea = All;
                        Caption = 'Dimensions-&Multiple';
                        Tooltip = 'Dimensions-&Multiple';
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            Item: Record Item;
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SetSelectionFilter(Item);
                            DefaultDimMultiple.SetMultiRecord(Item, Item.FieldNo("No."));
                            DefaultDimMultiple.RunModal();
                        end;
                    }
                }
                action("Substituti&ons")
                {
                    ApplicationArea = All;
                    Caption = 'Substituti&ons';
                    Tooltip = 'Substitutions';
                    Image = ItemSubstitution;
                    RunObject = Page "Item Substitution Entry";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                }
                action("Item Refe&rences")
                {
                    ApplicationArea = Suite;
                    Caption = 'Item References';
                    Visible = ItemReferenceVisible;
                    Image = Change;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedOnly = true;
                    RunObject = Page "Item Reference Entries";
                    RunPageLink = "Item No." = FIELD("No.");
                    Scope = Repeater;
                    ToolTip = 'Set up a customer''s or vendor''s own identification of the selected item. Cross-references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
                }
                action(AdvancedTexts)
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Texts';
                    Tooltip = 'Advanced Texts';
                    Image = Text;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                        RecordRef_LRR: RecordRef;
                    begin
                        RecordRef_LRR.GetTable(Rec);
                        AdvancedTextMgt_LC.EditAdvancedText(RecordRef_LRR, true);
                    end;
                }
                action(Translations)
                {
                    ApplicationArea = All;
                    Caption = 'Translations';
                    Tooltip = 'Translations';
                    Image = Translations;
                    RunObject = Page "Item Translations";
                    RunPageLink = "Item No." = FIELD("No."),
                                  "Variant Code" = CONST('');
                }
                action("&Picture")
                {
                    ApplicationArea = All;
                    Caption = '&Picture';
                    Tooltip = 'Picture';
                    Image = Picture;
                    RunObject = Page "BET FN Item Picture Part";
                    RunPageLink = "No." = FIELD("No."),
                                  "Date Filter" = FIELD("Date Filter"),
                                  "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                  "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                  "Location Filter" = FIELD("Location Filter"),
                                  "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                  "Variant Filter" = FIELD("Variant Filter");
                }
                action(Identifiers)
                {
                    ApplicationArea = All;
                    Caption = 'Identifiers';
                    Tooltip = 'Identifiers';
                    Image = BarCode;
                    RunObject = Page "Item Identifiers";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Variant Code", "Unit of Measure Code");
                }
                action("Webshop Item Selection")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Item Selection';
                    Tooltip = 'Webshop Item Selection';
                    Image = ItemLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "BET FN WS Item Selections";
                    RunPageLink = "Source Code 1" = FIELD("No.");
                }
            }
            group("Bill of Material")
            {
                Caption = 'Bill of Material';
                Visible = false;
                action(Structure)
                {
                    ApplicationArea = All;
                    Caption = 'Structure';
                    Tooltip = 'Structure';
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
                    ApplicationArea = All;
                    Caption = 'Cost Shares';
                    Tooltip = 'Cost Shares';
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
                    action("<Action32>")
                    {
                        ApplicationArea = All;
                        Caption = 'Assembly BOM';
                        Tooltip = 'Assembly BOM';
                        Image = BOM;
                        RunObject = Page "Assembly BOM";
                        RunPageLink = "Parent Item No." = FIELD("No.");
                    }
                    action("Where-Used")
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used';
                        Tooltip = 'Where-Used';
                        Image = Track;
                        RunObject = Page "Where-Used List";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.");
                    }
                    action("Calc. Stan&dard Cost")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Stan&dard Cost';
                        Tooltip = 'Calc. Standard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            CalculateStdCost.CalcItem("No.", true);
                        end;
                    }
                    action("Calc. Unit Price")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Unit Price';
                        Tooltip = 'Calc. Unit Price';
                        Image = SuggestItemPrice;

                        trigger OnAction()
                        begin
                            CalculateStdCost.CalcAssemblyItemPrice("No.");
                        end;
                    }
                }
                group("Manuf&acturing")
                {
                    Caption = 'Manuf&acturing';
                    Image = Production;
                    action("Production BOM")
                    {
                        ApplicationArea = All;
                        Caption = 'Production BOM';
                        Tooltip = 'Production BOM';
                        Image = BOM;
                        RunObject = Page "Production BOM";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action(Action5079281)
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used';
                        Tooltip = 'Where-Used';
                        Image = "Where-Used";

                        trigger OnAction()
                        var
                            ProdBOMWhereUsed: Page "Prod. BOM Where-Used";
                        begin
                            ProdBOMWhereUsed.SetItem(Rec, WorkDate());
                            ProdBOMWhereUsed.RunModal();
                        end;
                    }
                    action(Action5079280)
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Stan&dard Cost';
                        Tooltip = 'Calc. Standard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            CalculateStdCost.CalcItem("No.", false);
                        end;
                    }
                }
            }
            group(History)
            {
                Caption = 'History';
                Image = History;
                group("E&ntries")
                {
                    Caption = 'E&ntries';
                    Image = Entries;
                    action("Ledger E&ntries")
                    {
                        ApplicationArea = All;
                        Caption = 'Ledger E&ntries';
                        Tooltip = 'Ledger E&ntries';
                        Image = ItemLedger;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Item Ledger Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                        ShortCutKey = 'Ctrl+F7';
                    }
                    action("&Reservation Entries")
                    {
                        ApplicationArea = All;
                        Caption = '&Reservation Entries';
                        Tooltip = '&Reservation Entries';
                        Image = ReservationLedger;
                        RunObject = Page "Reservation Entries";
                        RunPageLink = "Reservation Status" = CONST(Reservation),
                                      "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Reservation Status");
                    }
                    action("&Phys. Inventory Ledger Entries")
                    {
                        ApplicationArea = All;
                        Caption = '&Phys. Inventory Ledger Entries';
                        Tooltip = 'Phys. Inventory Ledger Entries';
                        Image = PhysicalInventoryLedger;
                        RunObject = Page "Phys. Inventory Ledger Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("&Value Entries")
                    {
                        ApplicationArea = All;
                        Caption = '&Value Entries';
                        Tooltip = 'Value Entries';
                        Image = ValueLedger;
                        RunObject = Page "Value Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("Stock Value Entry")
                    {
                        ApplicationArea = All;
                        Caption = 'Stock Value Entry';
                        Tooltip = 'Stock Value Entry';
                        Image = CostLedger;
                        RunObject = Page "BET FN Stock Value Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("Item &Tracking Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Item &Tracking Entries';
                        Tooltip = 'Item Tracking Entries';
                        Image = ItemTrackingLedger;

                        trigger OnAction()
                        var
                            ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
                        begin
                            ItemTrackingDocMgt.ShowItemTrackingForEntity(3, "No.", '', '', '');
                        end;
                    }
                    action("&Warehouse Entries")
                    {
                        ApplicationArea = All;
                        Caption = '&Warehouse Entries';
                        Tooltip = '&Warehouse Entries';
                        Image = BinLedger;
                        RunObject = Page "Warehouse Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
                    }
                    action("Deducer Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Deducer Entries';
                        Tooltip = 'Deducer Entries';
                        Image = ValueLedger;
                        RunObject = Page "BET FN Price Mgt Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Entry No.");
                    }
                    action("Sales Bonus Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Bonus Entries';
                        Tooltip = 'Sales Bonus Entries';
                        Image = EntriesList;
                        RunObject = Page "BET FN Sales Bonus Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Correction Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Correction Entries';
                        Tooltip = 'Correction Entries';
                        Image = EntriesList;
                        RunObject = Page "BET FN Correction Entry Item";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Correction Done");
                    }
                    action("NOS Sales Entry to Replenish")
                    {
                        ApplicationArea = All;
                        Caption = 'NOS Sales Entry to Replenish';
                        Tooltip = 'NOS Sales Entry to Replenish';
                        Image = EntriesList;
                        RunObject = Page "BET FN NOS Sales Ent To Rplnsh";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                }
                group(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Action5079265)
                    {
                        ApplicationArea = All;
                        Caption = 'Statistics';
                        Tooltip = 'Statistics';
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
                        ApplicationArea = All;
                        Caption = 'Entry Statistics';
                        Tooltip = 'Entry Statistics';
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
                        ApplicationArea = All;
                        Caption = 'T&urnover';
                        Tooltip = 'Turnover';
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
                action("Co&mments")
                {
                    ApplicationArea = All;
                    Caption = 'Co&mments';
                    Tooltip = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Item),
                                  "No." = FIELD("No.");
                }
            }
            group("S&ales")
            {
                Caption = 'S&ales';
                Image = Sales;
                action(Prices)
                {
                    ApplicationArea = All;
                    Caption = 'Prices';
                    Tooltip = 'Prices';
                    Image = SalesPrices;
                    RunObject = Page "Sales Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action("Line Discounts")
                {
                    ApplicationArea = All;
                    Caption = 'Line Discounts';
                    Tooltip = 'Line Discounts';
                    Image = LineDiscount;
                    RunObject = Page "Sales Line Discounts";
                    RunPageLink = Type = CONST(Item),
                                  Code = FIELD("No.");
                    RunPageView = SORTING(Type, Code);
                }
                action("Prepa&yment Percentages")
                {
                    ApplicationArea = All;
                    Caption = 'Prepa&yment Percentages';
                    Tooltip = 'Prepa&yment Percentages';
                    Image = PrepaymentPercentages;
                    RunObject = Page "Sales Prepayment Percentages";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action(Orders)
                {
                    ApplicationArea = All;
                    Caption = 'Orders';
                    Tooltip = 'Orders';
                    Image = Document;
                    RunObject = Page "Sales Orders";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                    RunPageView = SORTING("Document Type", Type, "No.");
                }
                action("Returns Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Returns Orders';
                    Tooltip = 'Returns Orders';
                    Image = ReturnOrder;
                    RunObject = Page "Sales Return Orders";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                    RunPageView = SORTING("Document Type", Type, "No.");
                }
            }
            group("&Purchases")
            {
                Caption = '&Purchases';
                Image = Purchasing;
                action("Ven&dors")
                {
                    ApplicationArea = All;
                    Caption = 'Ven&dors';
                    Tooltip = 'Vendors';
                    Image = Vendor;
                    RunObject = Page "Item Vendor Catalog";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Action5079253)
                {
                    ApplicationArea = All;
                    Caption = 'Prices';
                    Tooltip = 'Prices';
                    Image = ResourcePrice;
                    RunObject = Page "Purchase Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Action5079252)
                {
                    ApplicationArea = All;
                    Caption = 'Line Discounts';
                    Tooltip = 'Line Discounts';
                    Image = LineDiscount;
                    RunObject = Page "Purchase Line Discounts";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Action5079251)
                {
                    ApplicationArea = All;
                    Caption = 'Prepa&yment Percentages';
                    Tooltip = 'Prepa&yment Percentages';
                    Image = PrepaymentPercentages;
                    RunObject = Page "Purchase Prepmt. Percentages";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action(Action5079250)
                {
                    ApplicationArea = All;
                    Caption = 'Orders';
                    Tooltip = 'Orders';
                    Image = Document;
                    RunObject = Page "Purchase Orders";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                    RunPageView = SORTING("Document Type", Type, "No.");
                }
                action("Return Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Return Orders';
                    Tooltip = 'Return Orders';
                    Image = ReturnOrder;
                    RunObject = Page "Purchase Return Orders";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                    RunPageView = SORTING("Document Type", Type, "No.");
                }
                action("Nonstoc&k Items")
                {
                    ApplicationArea = All;
                    Caption = 'Nonstoc&k Items';
                    Tooltip = 'Nonstock Items';
                    Image = NonStockItem;
                    RunObject = Page "Catalog Item List";
                }
            }
            group(Warehouse)
            {
                Caption = 'Warehouse';
                Image = Warehouse;
                action("&Bin Contents")
                {
                    ApplicationArea = All;
                    Caption = '&Bin Contents';
                    Tooltip = '&Bin Contents';
                    Image = BinContent;
                    RunObject = Page "Item Bin Contents";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action("Stockkeepin&g Units")
                {
                    ApplicationArea = All;
                    Caption = 'Stockkeepin&g Units';
                    Tooltip = 'Stockkeepin&g Units';
                    Image = SKU;
                    RunObject = Page "Stockkeeping Unit List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
            }
            group(Service)
            {
                Caption = 'Service';
                Image = ServiceItem;
                Visible = false;
                action("Ser&vice Items")
                {
                    ApplicationArea = All;
                    Caption = 'Ser&vice Items';
                    Tooltip = 'Ser&vice Items';
                    Image = ServiceItem;
                    RunObject = Page "Service Items";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Troubleshooting)
                {
                    ApplicationArea = All;
                    Caption = 'Troubleshooting';
                    Tooltip = 'Troubleshooting';
                    Image = Troubleshoot;

                    trigger OnAction()
                    var
                        TroubleshootingHeader: Record "Troubleshooting Header";
                    begin
                        TroubleshootingHeader.ShowForItem(Rec);
                    end;
                }
                action("Troubleshooting Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Troubleshooting Setup';
                    Tooltip = 'Troubleshooting Setup';
                    Image = Troubleshoot;
                    RunObject = Page "Troubleshooting Setup";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                }
            }
            group(Resources)
            {
                Caption = 'Resources';
                Image = Resource;
                group("R&esource")
                {
                    Caption = 'R&esource';
                    Image = Resource;
                    action("Resource &Skills")
                    {
                        ApplicationArea = All;
                        Caption = 'Resource &Skills';
                        Tooltip = 'Resource &Skills';
                        Image = ResourceSkills;
                        RunObject = Page "Resource Skills";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                    }
                    action("Skilled R&esources")
                    {
                        ApplicationArea = All;
                        Caption = 'Skilled R&esources';
                        Tooltip = 'Skilled R&esources';
                        Image = ResourceSkills;

                        trigger OnAction()
                        var
                            ResourceSkill: Record "Resource Skill";
                        begin
                            Clear(SkilledResourceList);
                            SkilledResourceList.Initialize(ResourceSkill.Type::Item, "No.", Description);
                            SkilledResourceList.RunModal();
                        end;
                    }
                }
            }
            group(Webshop)
            {
                Caption = 'Webshop';
                Image = Sales;
                action(Action5079235)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Tooltip = 'Availability';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN WS Availabilities";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action(Price)
                {
                    ApplicationArea = All;
                    Caption = 'Price';
                    Tooltip = 'Price';
                    Image = SalesPrices;
                    RunObject = Page "BET FN WS Daily Sales Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Copy Webshop Properties to Channel (Item Selection)")
                {
                    ApplicationArea = All;
                    Caption = 'Copy Webshop Properties to Channel (Item Selection)';
                    Tooltip = 'Copy Webshop Properties to Channel (Item Selection)';
                    Image = Copy;
                    Promoted = true;

                    trigger OnAction()
                    var
                        Item_LT: Record Item;
                        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
                    begin
                        Clear(WebshopMgt_LC);
                        CurrPage.SetSelectionFilter(Item_LT);
                        WebshopMgt_LC.CopyWebshopPropertiesFromBatchItemsToChannel(Item_LT);
                    end;
                }
                action(Export)
                {
                    ApplicationArea = All;
                    Caption = 'Export';
                    Tooltip = 'Export';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
                        ItemExport_LX: XMLport "BET FN Item Export";
                    begin
                        Clear(WebshopItemSelection_LT);
                        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
                        WebshopItemSelection_LT.SetRange("Source Code 1", "No.");
                        ItemExport_LX.SetTableView(WebshopItemSelection_LT);
                        ItemExport_LX.Run();
                    end;
                }
                action("Export List")
                {
                    ApplicationArea = All;
                    Caption = 'Export List';
                    Tooltip = 'Export List';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
                        ItemListExport_LX: XMLport "BET FN Item List Export";
                    begin
                        Clear(WebshopItemSelection_LT);
                        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
                        WebshopItemSelection_LT.SetRange("Source Code 1", "No.");
                        ItemListExport_LX.SetTableView(WebshopItemSelection_LT);
                        ItemListExport_LX.Run();
                    end;
                }
                action("Export Inventory")
                {
                    ApplicationArea = All;
                    Caption = 'Export Inventory';
                    Tooltip = 'Export Inventory';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
                        InventoryExport_LX: XMLport "BET FN Inventory Export";
                    begin
                        Clear(WebshopItemSelection_LT);
                        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
                        WebshopItemSelection_LT.SetRange("Source Code 1", "No.");
                        InventoryExport_LX.SetTableView(WebshopItemSelection_LT);
                        InventoryExport_LX.Run();
                    end;
                }
                action(Action5079227)
                {
                    ApplicationArea = All;
                    Caption = 'Export Inventory';
                    Tooltip = 'Export Inventory';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
                        BranchInventoryExport_LX: XMLport "BET FN Branch Inventory Export";
                    begin
                        Clear(WebshopItemSelection_LT);
                        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
                        WebshopItemSelection_LT.SetRange("Source Code 1", "No.");
                        BranchInventoryExport_LX.SetTableView(WebshopItemSelection_LT);
                        BranchInventoryExport_LX.Run();
                    end;
                }
                action("Export Sales Prices")
                {
                    ApplicationArea = All;
                    Caption = 'Export Sales Prices';
                    Tooltip = 'Export Sales Prices';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
                        PriceExport_LX: XMLport "BET FN Price Export";
                    begin
                        Clear(WebshopItemSelection_LT);
                        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
                        WebshopItemSelection_LT.SetRange("Source Code 1", "No.");
                        PriceExport_LX.SetTableView(WebshopItemSelection_LT);
                        PriceExport_LX.Run();
                    end;
                }
                action("&Create Stockkeeping Unit")
                {
                    ApplicationArea = All;
                    Caption = '&Create Stockkeeping Unit';
                    Tooltip = 'Create Stockkeeping Unit';
                    Image = CreateSKU;

                    trigger OnAction()
                    var
                        Item: Record Item;
                    begin
                        Item.SetRange("No.", "No.");
                        Report.RunModal(Report::"Create Stockkeeping Unit", true, false, Item);
                    end;
                }
                action("C&alculate Counting Period")
                {
                    ApplicationArea = All;
                    Caption = 'C&alculate Counting Period';
                    Tooltip = 'Calculate Counting Period';
                    Image = CalculateCalendar;

                    trigger OnAction()
                    var
                        PhysInvtCountMgt: Codeunit "Phys. Invt. Count.-Management";
                    begin
                        PhysInvtCountMgt.UpdateItemPhysInvtCount(Rec);
                    end;
                }
                action(CopyItem)
                {
                    AccessByPermission = TableData Item = I;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Copy Item';
                    Image = Copy;
                    ToolTip = 'Create a copy of the current item.';

                    trigger OnAction()
                    begin
                        Codeunit.Run(Codeunit::"Copy Item", Rec);
                    end;
                }
            }
            action("Sales Prices")
            {
                ApplicationArea = All;
                Caption = 'Sales Prices';
                Tooltip = 'Sales Prices';
                Image = SalesPrices;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Sales Prices";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action("Sales Line Discounts")
            {
                ApplicationArea = All;
                Caption = 'Sales Line Discounts';
                Tooltip = 'Sales Line Discounts';
                Image = SalesLineDisc;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Line Discounts";
                RunPageLink = Type = CONST(Item),
                              Code = FIELD("No.");
                RunPageView = SORTING(Type, Code);
            }
        }
    }

    var
        CalculateStdCost: Codeunit "Calculate Standard Cost";
        ItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
        SkilledResourceList: Page "Skilled Resource List";
        [InDataSet]
        ItemReferenceVisible: Boolean;

    trigger OnOpenPage()
    var
        ItemReferenceMgt: Codeunit "Item Reference Management";
    begin
        ItemReferenceVisible := ItemReferenceMgt.IsEnabled();
    end;

    [Scope('OnPrem')]
    procedure GetSelectionFilter(): Text
    var
        Item: Record Item;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SetSelectionFilter(Item);
        exit(SelectionFilterManagement.GetSelectionFilterForItem(Item));
    end;

    [Scope('OnPrem')]
    procedure SetSelection(var Item: Record Item)
    begin
        CurrPage.SetSelectionFilter(Item);
    end;
}

