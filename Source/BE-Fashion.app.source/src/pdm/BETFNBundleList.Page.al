/// <summary>
/// [pdm]
/// Modules: 
/// </summary>
page 5079318 "BET FN Bundle List"
{
    ApplicationArea = All;
    Caption = 'Bundles';
    CardPageID = "BET FN Bundle Card";
    Editable = false;
    PageType = List;
    SourceTable = Item;
    SourceTableView = WHERE("BET FN Ingredient" = CONST(false),
                            "BET FN Item Type" = CONST(Bundle));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
                field(Season; Rec."BET FN Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Ident Numbers Type"; Rec."BET FN Identification Nos Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                }
                field("Created From Nonstock Item"; Rec."Created From Nonstock Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the bundle was created from a nonstock item.';
                    Visible = false;
                }
                field("Substitutes Exist"; Rec."Substitutes Exist")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if substitutes exist.';
                }
                field("Stockkeeping Unit Exists"; Rec."Stockkeeping Unit Exists")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Stockkeeping Unit exists.';
                    Visible = false;
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM No.';
                }
                field("Routing No."; Rec."Routing No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Routing Number of the item.';
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Unit of Measure.';
                }
                field("Shelf No."; Rec."Shelf No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shelf No.';
                    Visible = false;
                }
                field("Costing Method"; Rec."Costing Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Costing Method.';
                    Visible = false;
                }
                field("Cost is Adjusted"; Rec."Cost is Adjusted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the costs are adjusted.';
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Standard Cost.';
                    Visible = false;
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost.';
                }
                field("Last Direct Cost"; Rec."Last Direct Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Direct Cost.';
                    Visible = false;
                }
                field("Price/Profit Calculation"; Rec."Price/Profit Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price/Profit Calculation.';
                    Visible = false;
                }
                field("Profit %"; Rec."Profit %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Profit %.';
                    Visible = false;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Inventory Posting Group"; Rec."Inventory Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Posting Group.';
                    Visible = false;
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Product Posting Group.';
                    Visible = false;
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Product Posting Group.';
                    Visible = false;
                }
                field("Item Disc. Group"; Rec."Item Disc. Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Discount Group.';
                    Visible = false;
                }
                field("<Vendor No._2>"; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("<Vendor Item No._2>"; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff No.';
                    Visible = false;
                }
                field("Search Description"; Rec."Search Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Search Description.';
                }
                field("Overhead Rate"; Rec."Overhead Rate")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Overhead Rate.';
                    Visible = false;
                }
                field("Indirect Cost %"; Rec."Indirect Cost %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Indirect Cost %.';
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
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
        area(navigation)
        {
            group("&Item")
            {
                Caption = '&Item';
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
                        Tooltip = '&Phys. Inventory Ledger Entries';
                        Image = PhysicalInventoryLedger;
                        RunObject = Page "Phys. Inventory Ledger Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("&Value Entries")
                    {
                        ApplicationArea = All;
                        Caption = '&Value Entries';
                        Tooltip = '&Value Entries';
                        Image = ValueLedger;
                        RunObject = Page "Value Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("Item &Tracking Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Item &Tracking Entries';
                        Tooltip = 'Item &Tracking Entries';
                        Image = ItemTrackingLedger;

                        trigger OnAction()
                        var
                            ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
                        begin
                            ItemTrackingDocMgt.ShowItemTrackingForEntity(3, Rec."No.", '', '', '');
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
                    action("Application Worksheet")
                    {
                        ApplicationArea = All;
                        Caption = 'Application Worksheet';
                        Tooltip = 'Application Worksheet';
                        Image = ApplicationWorksheet;
                        RunObject = Page "Application Worksheet";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    separator(Action1117300080)
                    {
                    }
                    action("Deducer Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Deducer Entries';
                        Tooltip = 'Deducer Entries';
                        Image = ValueLedger;
                        RunObject = Page "Value Entries";
                        RunPageLink = "Item No." = FIELD("No.");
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
                }
                group(Action1117300076)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Statistics Group';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    action(Statistics)
                    {
                        ApplicationArea = All;
                        Caption = 'Statistics';
                        Tooltip = 'Statistics';
                        Image = Statistics;
                        ShortCutKey = 'F7';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Statistics2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;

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
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Entry Statistics2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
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
                        Tooltip = 'T&urnover';
                        Image = Turnover;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action T&urnover2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = Page "Item Turnover";
                        RunPageLink = "No." = FIELD("No."),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                }
                group("Statistics Group")
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Statistics2)
                    {
                        ApplicationArea = All;
                        Caption = 'Statistics';
                        Tooltip = 'Statistics.';
                        Image = Statistics;
                        ShortCutKey = 'F7';

                        trigger OnAction()
                        var
                            ItemStatistics: Page "Item Statistics";
                        begin
                            ItemStatistics.SetItem(Rec);
                            ItemStatistics.RunModal();
                        end;
                    }
                    action("Entry Statistics2")
                    {
                        ApplicationArea = All;
                        Caption = 'Entry Statistics';
                        Tooltip = 'Entry Statistics.';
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
                    action("T&urnover2")
                    {
                        ApplicationArea = All;
                        Caption = 'Turnover';
                        Tooltip = 'Turnover.';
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
                        ApplicationArea = All;
                        Caption = 'Items b&y Location';
                        Tooltip = 'Items b&y Location';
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
                        ApplicationArea = All;
                        Caption = 'Items b&y colours and sizes';
                        Tooltip = 'Items b&y colours and sizes';
                        Image = ItemTrackingLines;

                        trigger OnAction()
                        var
                            InventoryMatrix_LP: Page "BET FN Inventory Matrix";
                        begin
                            Clear(InventoryMatrix_LP);
                            InventoryMatrix_LP.SetItemNoFilter(Rec."No.");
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
                        ApplicationArea = All;
                        Caption = 'Event';
                        Tooltip = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailabilityFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailabilityFormsMgt_GC.ByEvent());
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
                    action(ItemAvailability)
                    {
                        ApplicationArea = All;
                        Caption = 'ItemAvailability';
                        Tooltip = 'ItemAvailability';
                        Image = ItemVariant;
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
                            ItemAvailabilityFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailabilityFormsMgt_GC.ByBOM());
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
                            Rec.ShowTimelineFromItem(Rec);
                        end;
                    }
                    separator(Action1117300062)
                    {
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
                        Caption = 'Item Availibility Matrix';
                        Tooltip = 'View the availability for an item.';
                        Image = CalculateLines;

                        trigger OnAction()
                        var
                            ItemAvailabilityMatrix_LP: Page "BET FN Item Availability Mtx";
                        begin
                            Clear(ItemAvailabilityMatrix_LP);
                            ItemAvailabilityMatrix_LP.SetItemNoFilter(Rec."No.");
                            ItemAvailabilityMatrix_LP.RunModal();
                        end;
                    }
                }
                separator(Action1117300060)
                {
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
                group("Fashion Details")
                {
                    Caption = 'Fashion Details';
                    Image = ViewDetails;
                    action(EAN)
                    {
                        ApplicationArea = All;
                        Caption = 'EAN';
                        Tooltip = 'EAN';
                        Image = BarCode;
                        RunObject = Page "BET FN EAN List";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("Retail Actions")
                    {
                        ApplicationArea = All;
                        Caption = 'Retail Actions';
                        Tooltip = 'Retail Actions';
                        Image = Action;
                        RunObject = Page "BET FN Retail Actions";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Action);
                    }
                }
                separator(Action1117300054)
                {
                }
                action("&Units of Measure")
                {
                    ApplicationArea = All;
                    Caption = '&Units of Measure';
                    Tooltip = '&Units of Measure';
                    Image = UnitOfMeasure;
                    RunObject = Page "Item Units of Measure";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Item Refe&rences")
                {
                    ApplicationArea = Suite;
                    Caption = 'Item References';
                    Image = Change;
                    RunObject = Page "Item Reference Entries";
                    RunPageLink = "Item No." = FIELD("No.");
                    Scope = Repeater;
                    ToolTip = 'Set up a customer''s or vendor''s own identification of the selected item. Cross-references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
                }
                action("Substituti&ons")
                {
                    ApplicationArea = All;
                    Caption = 'Substituti&ons';
                    Tooltip = 'Substituti&ons';
                    Image = ItemSubstitution;
                    RunObject = Page "Item Substitution Entry";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                }
                action("Nonstoc&k Items")
                {
                    ApplicationArea = All;
                    Caption = 'Nonstoc&k Items';
                    Tooltip = 'Nonstoc&k Items';
                    Image = NonStockItem;
                    RunObject = Page "Catalog Item List";
                }
                separator(Action1117300049)
                {
                }
                action(Translations)
                {
                    ApplicationArea = All;
                    Caption = 'Translations';
                    Tooltip = 'Translations';
                    Image = Translations;
                    RunObject = Page "Item Translations";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("E&xtended Texts")
                {
                    ApplicationArea = All;
                    Caption = 'E&xtended Texts';
                    Tooltip = 'E&xtended Texts';
                    Image = Text;
                    RunObject = Page "Extended Text List";
                    RunPageLink = "Table Name" = CONST(Item),
                                  "No." = FIELD("No.");
                    RunPageView = SORTING("Table Name", "No.", "Language Code", "All Language Codes", "Starting Date", "Ending Date");
                }
            }
            group("Bill of Material")
            {
                Caption = 'Bill of Material';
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
                    action("<Action121>")
                    {
                        ApplicationArea = All;
                        Caption = 'Assembly BOM';
                        Tooltip = 'Assembly BOM';
                        Image = BOM;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Assembly BOM';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = Page "Assembly BOM";
                        RunPageLink = "Parent Item No." = FIELD("No.");
                    }
                    action("Assembly BOM")
                    {
                        ApplicationArea = All;
                        Caption = 'Assembly BOM';
                        Tooltip = 'Assembly BOM.';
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
                        Tooltip = 'Calc. Stan&dard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcItem(Rec."No.", true);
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
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcAssemblyItemPrice(Rec."No.")
                        end;
                    }
                }
                group("Manufa&cturing")
                {
                    Caption = 'Manufa&cturing';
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
                    action(Action1117300036)
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used';
                        Tooltip = 'Where-Used';
                        Image = "Where-Used";
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Where Used 2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;

                        trigger OnAction()
                        var
                            ProdBOMWhereUsed: Page "Prod. BOM Where-Used";
                        begin
                            ProdBOMWhereUsed.SetItem(Rec, WorkDate());
                            ProdBOMWhereUsed.RunModal();
                        end;
                    }
                    action("Where Used 2")
                    {
                        ApplicationArea = All;
                        Caption = 'Where Used';
                        Tooltip = 'Where Used.';
                        Image = "Where-Used";

                        trigger OnAction()
                        var
                            ProdBOMWhereUsed: Page "Prod. BOM Where-Used";
                        begin
                            ProdBOMWhereUsed.SetItem(Rec, WorkDate());
                            ProdBOMWhereUsed.RunModal();
                        end;
                    }
                    action(Action1117300035)
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Stan&dard Cost';
                        Tooltip = 'Calc. Stan&dard Cost';
                        Image = CalculateCost;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Calc. Stan&dard Cost2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcItem(Rec."No.", false);
                        end;
                    }
                    action("Calc. Stan&dard Cost2")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Stan&dard Cost';
                        Tooltip = 'Calc. Stan&dard Cost.';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcItem(Rec."No.", false);
                        end;
                    }
                }
            }
            group("S&ales")
            {
                Caption = 'S&ales';
                Image = Sales;
                action(SalesPriceLists)
                {
                    AccessByPermission = TableData "Sales Price Access" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Prices';
                    Image = Price;
                    Scope = Repeater;
                    ToolTip = 'Set up sales prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.ShowPriceListLines(PriceType::Sale, AmountType::Price);
                    end;
                }
                action(SalesPriceListsDiscounts)
                {
                    AccessByPermission = TableData "Sales Discount Access" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Discounts';
                    Image = LineDiscount;
                    Scope = Repeater;
                    ToolTip = 'Set up sales discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.ShowPriceListLines(PriceType::Sale, AmountType::Discount);
                    end;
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
                group(Documents)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action(Orders)
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Orders';
                        Tooltip = 'Sales Orders';
                        Image = "Order";
                        RunObject = Page "Sales Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action("Return Orders")
                    {
                        ApplicationArea = All;
                        Caption = 'Return Orders';
                        ToolTip = 'Open the list of ongoing return orders.';
                        Image = ReturnOrder;
                        RunObject = Page "Sales Return Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                        Visible = false;
                    }
                    separator(Action1117300027)
                    {
                    }
                    action("Whs. Shipments")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Shipments';
                        ToolTip = 'View the list of ongoing warehouse shipments.';
                        Image = NewWarehouseShipment;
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
                        ApplicationArea = All;
                        Caption = 'Posted Whs. Shipments';
                        Tooltip = 'Posted Whs. Shipments';
                        Image = PostedShipment;
                        RunObject = Page "Posted Whse. Shipment Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Sales Shipments")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Shipments';
                        Tooltip = 'Sales Shipments';
                        Image = SalesShipment;
                        RunObject = Page "Posted Sales Shipment Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                    }
                    action("Posted Invoices")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        Tooltip = 'Posted Invoices';
                        Image = PostedTaxInvoice;
                        RunObject = Page "Posted Sales Invoice Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                    }
                    action("Posted Credit Memos")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        Tooltip = 'Posted Credit Memos';
                        Image = PostedCreditMemo;
                        RunObject = Page "Posted Sales Credit Memo Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                    }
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
                    Tooltip = 'Ven&dors';
                    Image = Vendor;
                    RunObject = Page "Item Vendor Catalog";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(PurchPriceLists)
                {
                    AccessByPermission = TableData "Purchase Price Access" = R;
                    ApplicationArea = Suite;
                    Caption = 'Purchase Prices';
                    Image = Price;
                    Scope = Repeater;
                    ToolTip = 'Set up purchase prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';

                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.ShowPriceListLines(PriceType::Purchase, AmountType::Price);
                    end;
                }
                action(PurchPriceListsDiscounts)
                {
                    AccessByPermission = TableData "Purchase Price Access" = R;
                    ApplicationArea = Suite;
                    Caption = 'Purchase Discounts';
                    Image = LineDiscount;
                    Scope = Repeater;
                    ToolTip = 'Set up purchase discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';

                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.ShowPriceListLines(PriceType::Purchase, AmountType::Discount);
                    end;
                }
                action("Pla&nned Delivery Dates")
                {
                    ApplicationArea = All;
                    Caption = 'Pla&nned Delivery Dates';
                    Tooltip = 'Pla&nned Delivery Dates';
                    Image = CalendarWorkcenter;
                    Visible = false;

                    trigger OnAction()
                    var
                        FashionSetup_LT: Record "BET FN Fashion Setup";
                        ProdPlan_LT: Record "BET FN Product Planning";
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
                group(Action1117300015)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Documents Group';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    action(Action1117300014)
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Orders';
                        Tooltip = 'Purchase Orders';
                        Image = Document;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Orders';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = Page "Purchase Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action(Action1117300013)
                    {
                        ApplicationArea = All;
                        Caption = 'Return Orders';
                        ToolTip = 'Open the list of ongoing return orders.';
                        Image = ReturnOrder;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Return Orders2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = Page "Purchase Return Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                }
                group("Documents Group")
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action("Purchase Orders")
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Orders';
                        Tooltip = 'Purchase Orders.';
                        Image = Document;
                        RunObject = Page "Purchase Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action("Return Orders2")
                    {
                        ApplicationArea = All;
                        Caption = 'Return Orders';
                        ToolTip = 'Return Orders.';
                        Image = ReturnOrder;
                        RunObject = Page "Purchase Return Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                        Visible = false;
                    }
                }
                group(Action1117300012)
                {
                    Caption = 'Posted Documents';
                    Image = PostBatch;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Posted Documents Group';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    action(Action1117300009)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        Tooltip = 'Posted Invoices';
                        Image = Invoice;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Posted Invoices2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = Page "Posted Purchase Invoice Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.", "Variant Code");
                    }
                    action(Action1117300007)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        Tooltip = 'Posted Credit Memos';
                        Image = CreditMemo;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Posted Credit Memos2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = Page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                    }
                }
                group("Posted Documents Group")
                {
                    Caption = 'Posted Documents';
                    Image = PostBatch;
                    action("Purchase Receipts")
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Receipts';
                        Tooltip = 'Purchase Receipts';
                        Image = Receipt;
                        RunObject = Page "Posted Purchase Receipt Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                    }
                    action("Posted Invoices2")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        Tooltip = 'Posted Invoices.';
                        Image = Invoice;
                        RunObject = Page "Posted Purchase Invoice Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.", "Variant Code");
                    }
                    action("Posted Credit Memos2")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        Tooltip = 'Posted Credit Memos.';
                        Image = CreditMemo;
                        RunObject = Page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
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
                    ApplicationArea = All;
                    Caption = 'Create &Bundles';
                    Tooltip = 'Create &Bundles';
                    Image = New;
                    RunObject = Page "BET FN Bundle Line";
                    RunPageLink = "Bundle No." = FIELD("No.");
                    RunPageView = SORTING("Bundle No.", "Item No.", "Line No.");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Create &Bundles_Promoted"; "Create &Bundles")
                {
                }
                actionref(Statistics_Promoted; Statistics)
                {
                }
                actionref("Items b&y colours and sizes_Promoted"; "Items b&y colours and sizes")
                {
                }
                actionref("Item Availibilitymatrix_Promoted"; "Item Availibilitymatrix")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Item', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref("Item Refe&rences_Promoted"; "Item Refe&rences")
                {
                }
            }
            group(Category_Category5)
            {
                Caption = 'History', Comment = 'Generated from the PromotedActionCategories property index 4.';
            }
            group(Category_Category6)
            {
                Caption = 'Special Prices & Discounts', Comment = 'Generated from the PromotedActionCategories property index 5.';
            }
            group(Category_Category7)
            {
                Caption = 'Request Approval', Comment = 'Generated from the PromotedActionCategories property index 6.';
            }
            group(Category_Category8)
            {
                Caption = 'Periodic Activities', Comment = 'Generated from the PromotedActionCategories property index 7.';
            }
            group(Category_Category9)
            {
                Caption = 'Inventory', Comment = 'Generated from the PromotedActionCategories property index 8.';
            }
            group(Category_Category10)
            {
                Caption = 'Attributes', Comment = 'Generated from the PromotedActionCategories property index 9.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShowDim_FN();
    end;

    var
        CalculateStandardCost_GC: Codeunit "Calculate Standard Cost";
        ItemAvailabilityFormsMgt_GC: Codeunit "Item Availability Forms Mgt";
        DimCaption_G: array[10] of Text[30];

    procedure GetSelectionFilter(): Code[80]
    var
        Item: Record Item;
        FirstItem: Code[30];
        LastItem: Code[30];
        SelectionFilter: Code[250];
        ItemCount: Integer;
        More: Boolean;
    begin
        CurrPage.SetSelectionFilter(Item);
        ItemCount := Item.Count();
        if ItemCount > 0 then begin
            Item.Find('-');
            while ItemCount > 0 do begin
                ItemCount := ItemCount - 1;
                Item.MarkedOnly(false);
                FirstItem := Item."No.";
                LastItem := FirstItem;
                More := (ItemCount > 0);
                while More do
                    if Item.Next() = 0 then
                        More := false
                    else
                        if not Item.Mark() then
                            More := false
                        else begin
                            LastItem := Item."No.";
                            ItemCount := ItemCount - 1;
                            if ItemCount = 0 then
                                More := false;
                        end;
                if SelectionFilter <> '' then
                    SelectionFilter := SelectionFilter + '|';
                if FirstItem = LastItem then
                    SelectionFilter := SelectionFilter + FirstItem
                else
                    SelectionFilter := SelectionFilter + FirstItem + '..' + LastItem;
                if ItemCount > 0 then begin
                    Item.MarkedOnly(true);
                    Item.Next();
                end;
            end;
        end;
        exit(SelectionFilter);
    end;

    procedure SetSelection(var Item: Record Item)
    begin
        CurrPage.SetSelectionFilter(Item);
    end;

    procedure ShowDim_FN()
    var
        FashionSetup: Record "BET FN Fashion Setup";
        Dim_LT: Record "BET FN Fashion Dimensions";
    begin
        FashionSetup.Reset();
        FashionSetup.Get();
        if FashionSetup.FDim1 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim1);
            if Dim_LT.Name <> '' then
                DimCaption_G[1] := '12,' + Dim_LT.Name + ',1'
            else
                DimCaption_G[1] := '12,' + FashionSetup.FDim1 + ',1'
        end else
            DimCaption_G[1] := '12,' + 'Dimension 1' + ',1';

        if FashionSetup.FDim2 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim2);
            if Dim_LT.Name <> '' then
                DimCaption_G[2] := '12,' + Dim_LT.Name + ',1'
            else
                DimCaption_G[2] := '12,' + FashionSetup.FDim2 + ',1'
        end else
            DimCaption_G[2] := '12,' + 'Dimension 2' + ',1';

        if FashionSetup.FDim3 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim3);
            if Dim_LT.Name <> '' then
                DimCaption_G[3] := '12,' + Dim_LT.Name + ',1'
            else
                DimCaption_G[3] := '12,' + FashionSetup.FDim3 + ',1'
        end else
            DimCaption_G[3] := '12,' + 'Dimension 3' + ',1';

        if FashionSetup.FDim4 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim4);
            if Dim_LT.Name <> '' then
                DimCaption_G[4] := '12,' + Dim_LT.Name + ',1'
            else
                DimCaption_G[4] := '12,' + FashionSetup.FDim4 + ',1'
        end else
            DimCaption_G[4] := '12,' + 'Dimension 4' + ',1';

        if FashionSetup.FDim5 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim5);
            if Dim_LT.Name <> '' then
                DimCaption_G[5] := '12,' + Dim_LT.Name + ',1'
            else
                DimCaption_G[5] := '12,' + FashionSetup.FDim5 + ',1'
        end else
            DimCaption_G[5] := '12,' + 'Dimension 5' + ',1';

        if FashionSetup.FDim6 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim6);
            if Dim_LT.Name <> '' then
                DimCaption_G[6] := '12,' + Dim_LT.Name + ',1'
            else
                DimCaption_G[6] := '12,' + FashionSetup.FDim6 + ',1'
        end else
            DimCaption_G[6] := '12,' + 'Dimension 6' + ',1';

        if FashionSetup.FDim7 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim7);
            if Dim_LT.Name <> '' then
                DimCaption_G[7] := '12,' + Dim_LT.Name + ',1'
            else
                DimCaption_G[7] := '12,' + FashionSetup.FDim7 + ',1'
        end else
            DimCaption_G[7] := '12,' + 'Dimension 7' + ',1';

        if FashionSetup.FDim8 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim8);
            if Dim_LT.Name <> '' then
                DimCaption_G[8] := '12,' + Dim_LT.Name + ',1'
            else
                DimCaption_G[8] := '12,' + FashionSetup.FDim8 + ',1'
        end else
            DimCaption_G[8] := '12,' + 'Dimension 8' + ',1';

        if FashionSetup.FDim9 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim9);
            if Dim_LT.Name <> '' then
                DimCaption_G[9] := '12,' + Dim_LT.Name + ',1'
            else
                DimCaption_G[9] := '12,' + FashionSetup.FDim9 + ',1'
        end else
            DimCaption_G[9] := '12,' + 'Dimension 9' + ',1';

        if FashionSetup.FDim10 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim10);
            if Dim_LT.Name <> '' then
                DimCaption_G[10] := '12,' + Dim_LT.Name + ',1'
            else
                DimCaption_G[10] := '12,' + FashionSetup.FDim10 + ',1'
        end else
            DimCaption_G[10] := '12,' + 'Dimension 10' + ',1';
    end;

    procedure FashionGetSelectionFilter(var Item_PT: Record Item)
    begin
        CurrPage.SetSelectionFilter(Item_PT);
    end;
}

