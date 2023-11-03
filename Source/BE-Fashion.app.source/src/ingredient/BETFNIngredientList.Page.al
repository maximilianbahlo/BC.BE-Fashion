/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
page 5232585 "BET FN Ingredient List"
{
    // BEDAV SF 27.04.15 Felder ein/aus etc.
    // BEDAV USC 26.10.15 - Fkt. "Kopiere von Artikel" entfernt (ID 567)
    // beterna CLI 09.12.2018 SourceTableView im Zuge Upgrade BC 130 CU1 angepasst
    // beterna KWE 26.07.2019 - Create &EAN Numbers.OnAction() ItemFunctions_LC verwendet

    ApplicationArea = All;
    Caption = 'Ingredient List';
    CardPageID = "BET FN Ingredient Card";
    Editable = false;
    PageType = List;
    SourceTable = Item;
    SourceTableView = where("BET FN Ingredient" = const(true));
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
                field("No. 2"; Rec."No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. 2.';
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
                    Tooltip = 'Specifies if the ingredient was created from a nonstock Item.';
                    Visible = false;
                }
                field("Substitutes Exist"; Rec."Substitutes Exist")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a substitutes exists.';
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
                field(VendorNo; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field(VendorItemNo; Rec."Vendor Item No.")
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
            part(Control50001; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
                SubPageView = sorting("No.");
            }
            part(Control5079262; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = field("No.");
                Visible = true;
            }
            part(Control5079260; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
                Visible = true;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Item")
            {
                Caption = 'Item';
                action("Stockkeepin&g Units")
                {
                    ApplicationArea = All;
                    Caption = 'Stockkeeping Units';
                    ToolTip = 'Stockkeeping Units';
                    Image = SKU;
                    RunObject = Page "Stockkeeping Unit List";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.");
                }
                action("&Bin Contents")
                {
                    ApplicationArea = All;
                    Caption = 'Bin Contents';
                    ToolTip = 'Bin Contents';
                    Image = BinContent;
                    RunObject = Page "Bin Content";
                    RunPageLink = "Item No." = field("No."),
                                  "Unit of Measure Code" = field("Base Unit of Measure");
                    RunPageView = sorting("Item No.");
                }
                action("Co&mments")
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                    ToolTip = 'Comments';
                    Image = ViewComments;
                    RunObject = Page "Comment Sheet";
                    RunPageLink = "Table Name" = const(Item),
                                  "No." = field("No.");
                }
                group("E&ntries")
                {
                    Caption = 'Entries';
                    Image = Entries;
                    action("Ledger E&ntries")
                    {
                        ApplicationArea = All;
                        Caption = 'Ledger Entries';
                        ToolTip = 'Ledger Entries';
                        Image = ItemLedger;
                        RunObject = Page "Item Ledger Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                        ShortCutKey = 'Ctrl+F7';
                    }
                    action("&Reservation Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Reservation Entries';
                        ToolTip = 'Reservation Entries';
                        Image = ReservationLedger;
                        RunObject = Page "Reservation Entries";
                        RunPageLink = "Reservation Status" = const(Reservation),
                                      "Item No." = field("No.");
                        RunPageView = sorting("Reservation Status", "Item No.", "Variant Code", "Location Code");
                    }
                    action("&Phys. Inventory Ledger Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Phys. Inventory Ledger Entries';
                        Tooltip = 'Phys. Inventory Ledger Entries';
                        Image = PhysicalInventoryLedger;
                        RunObject = Page "Phys. Inventory Ledger Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action("&Value Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Value Entries';
                        Tooltip = 'Value Entries';
                        Image = ValueLedger;
                        RunObject = Page "Value Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action("Item &Tracking Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Tracking Entries';
                        Tooltip = 'Item Tracking Entries';
                        Image = ItemTrackingLedger;

                        trigger OnAction()
                        var
                            ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
                        begin
                            ItemTrackingDocMgt.ShowItemTrackingForEntity(3, Rec."No.", '', '', '');
                        end;
                    }
                }
                group(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Action5079247)
                    {
                        ApplicationArea = All;
                        Caption = 'Statistics';
                        Tooltip = 'Statistics';
                        Image = Statistics;
                        ShortCutKey = 'F7';
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#22611 Pending removal - action will be replaced by new action Item Statistics';
                        ObsoleteTag = '21.3';

                        trigger OnAction()
                        var
                            ItemStatistics: Page "Item Statistics";
                        begin
                            ItemStatistics.SetItem(Rec);
                            ItemStatistics.RunModal();
                        end;
                    }
                    action("Item Statistics")
                    {
                        ApplicationArea = All;
                        Caption = 'Statistics';
                        Tooltip = 'Statistics';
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
                    action("Entry Statistics")
                    {
                        ApplicationArea = All;
                        Caption = 'Entry Statistics';
                        Tooltip = 'Entry Statistics';
                        Image = EntryStatistics;
                        RunObject = Page "Item Entry Statistics";
                        RunPageLink = "No." = field("No."),
                                      "Date Filter" = field("Date Filter"),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
                    }
                    action("T&urnover")
                    {
                        ApplicationArea = All;
                        Caption = 'Turnover';
                        Tooltip = 'Turnover';
                        Image = Turnover;
                        RunObject = Page "Item Turnover";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
                    }
                }
                group(Inventory)
                {
                    Caption = 'Inventory';
                    Image = Inventory;
                    action("Items b&y Location")
                    {
                        ApplicationArea = All;
                        Caption = 'Items by Location';
                        Tooltip = 'Items by Location';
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
                        Caption = 'Items by colours and sizes';
                        Tooltip = 'Items by colours and sizes';
                        Image = ItemTrackingLines;

                        trigger OnAction()
                        var
                            InventoryMatrix_LP: Page "BET FN Inventory Matrix";
                        begin
                            Clear(InventoryMatrix_LP);
                            InventoryMatrix_LP.SetItemFilter(Rec."No.");
                            InventoryMatrix_LP.RunModal();
                        end;
                    }
                    action("Advanced Inventory Information")
                    {
                        ApplicationArea = All;
                        Caption = 'Advanced Inventory Information';
                        Tooltip = 'Advanced Inventory Information';
                        Image = ItemTracing;

                        trigger OnAction()
                        var
                            AdvancedInventoryInformation_LP: Page "BET FN Advanced Inventory Info";
                        begin
                            Clear(AdvancedInventoryInformation_LP);
                            AdvancedInventoryInformation_LP.SetItemFilter(Rec."No.");
                            AdvancedInventoryInformation_LP.Run();
                        end;
                    }
                }
                group("&Item Availability by")
                {
                    Caption = 'Item Availability by';
                    Image = AvailableToPromise;
                    action(Period)
                    {
                        ApplicationArea = All;
                        Caption = 'Period';
                        Tooltip = 'Period';
                        Image = ItemAvailabilitybyPeriod;
                        RunObject = Page "Item Availability by Periods";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
                    }
                    action(Variant)
                    {
                        ApplicationArea = All;
                        Caption = 'Variant';
                        Tooltip = 'Variant';
                        Image = ItemAvailability;
                        RunObject = Page "Item Availability by Variant";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                    action(Location)
                    {
                        ApplicationArea = All;
                        Caption = 'Location';
                        Tooltip = 'Location';
                        Image = ItemAvailbyLoc;
                        RunObject = Page "Item Availability by Location";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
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
                group("Fashion Details")
                {
                    Caption = 'Fashion Details';
                    Image = ViewDetails;
                    action(Colours)
                    {
                        ApplicationArea = All;
                        Caption = 'Colours';
                        Tooltip = 'Colours';
                        Image = Category;
                        RunObject = Page "BET FN Assigned Colours";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Size Runs")
                    {
                        ApplicationArea = All;
                        Caption = 'Size Runs';
                        Tooltip = 'Size Runs';
                        Image = ShowMatrix;
                        RunObject = Page "BET FN Assigned Size Runs";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action(EAN)
                    {
                        ApplicationArea = All;
                        Caption = 'EAN';
                        Tooltip = 'EAN';
                        Image = BarCode;
                        RunObject = Page "BET FN EAN List";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action(Dimensions)
                    {
                        ApplicationArea = All;
                        Caption = 'Dimensions';
                        Tooltip = 'Dimensions';
                        Image = Dimensions;
                        RunObject = Page "Default Dimensions";
                        RunPageLink = "Table ID" = const(27),
                                      "No." = field("No.");
                        ShortCutKey = 'Shift+Ctrl+D';
                    }
                    action("&Picture")
                    {
                        ApplicationArea = All;
                        Caption = 'Picture';
                        Tooltip = 'Picture';
                        Image = Picture;
                        RunObject = Page "BET FN Item Picture Part";
                        RunPageLink = "No." = field("No."),
                                      "Date Filter" = field("Date Filter"),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
                    }
                    action("Keep in Stock Quantities")
                    {
                        ApplicationArea = All;
                        Caption = 'Keep in Stock Quantities';
                        Tooltip = 'Keep in Stock Quantities';
                        Image = SKU;
                        RunObject = Page "BET FN Keep In Stock Qty Lt";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Variant Code", "Location Code", "Starting Date");
                    }
                    action("&Units of Measure")
                    {
                        ApplicationArea = All;
                        Caption = 'Units of Measure';
                        Tooltip = 'Units of Measure';
                        Image = UnitOfMeasure;
                        RunObject = Page "Item Units of Measure";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Va&riants")
                    {
                        ApplicationArea = All;
                        Caption = 'Variants';
                        Tooltip = 'Item Variants';
                        Image = ItemVariant;
                        RunObject = Page "Item Variants";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action(Identifiers)
                    {
                        ApplicationArea = All;
                        Caption = 'Identifiers';
                        Tooltip = 'Identifiers';
                        Image = BarCode;
                        RunObject = Page "Item Identifiers";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Variant Code", "Unit of Measure Code");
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
                        Caption = 'Substitutions';
                        Tooltip = 'Substitutions';
                        Image = ItemSubstitution;
                        RunObject = Page "Item Substitution Entry";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                    }
                    action("Nonstoc&k Items")
                    {
                        ApplicationArea = All;
                        Caption = 'Nonstock Items';
                        Tooltip = 'Nonstock Items';
                        Image = NonStockItem;
                        RunObject = Page "Catalog Item List";
                    }
                    action(Translations)
                    {
                        ApplicationArea = All;
                        Caption = 'Translations';
                        Tooltip = 'Translations';
                        Image = Translations;
                        RunObject = Page "Item Translations";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action(AdvancedTexts)
                    {
                        ApplicationArea = All;
                        Caption = 'Advanced Texts';
                        Tooltip = 'Advanced Texts';
                        Image = Text;

                        trigger OnAction()
                        var
                            AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                            RecordRef_LRR: RecordRef;
                        begin
                            // Fashion TB
                            RecordRef_LRR.GetTable(Rec);
                            AdvancedTextMgt_LC.EditAdvancedText(RecordRef_LRR, true);
                        end;
                    }
                    action("&External Documents")
                    {
                        ApplicationArea = All;
                        Caption = 'External Documents';
                        ToolTip = 'External Documents';
                        Image = ExternalDocument;

                        trigger OnAction()
                        var
                            FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                            RecordRef_LRR: RecordRef;
                        begin
                            // [fashion-documents] ...
                            RecordRef_LRR.GetTable(Rec);
                            FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                            // ...[fashion-documents]
                        end;
                    }
                }
                group("Assembly List")
                {
                    Caption = 'Assembly List';
                    Image = AssemblyBOM;
                    action("Bill of Materials")
                    {
                        ApplicationArea = All;
                        Caption = 'Bill of Materials';
                        Tooltip = 'Bill of Materials';
                        Image = BOM;
                        RunObject = Page "Assembly BOM";
                        RunPageLink = "Parent Item No." = field("No.");
                    }
                    action("Where-Used List")
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used List';
                        Tooltip = 'Where-Used List';
                        Image = Track;
                        RunObject = Page "Where-Used List";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting(Type, "No.");
                    }
                }
                group("Manufa&cturing")
                {
                    Caption = 'Manufacturing';
                    Image = Production;
                    action("Where-Used")
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used';
                        Tooltip = 'Where-Used';
                        Image = "Where-Used";

                        trigger OnAction()
                        var
                            CompUsage_LR: Report "BET FN Component Usage";
                        begin
                            Clear(CompUsage_LR);
                            CompUsage_LR.GetUsage(Rec."No.");
                            CompUsage_LR.RunModal();
                        end;
                    }
                    action("Calc. Stan&dard Cost")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Standard Cost';
                        Tooltip = 'Calc. Standard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            CalculateStdCost.CalcItem(Rec."No.", false);
                        end;
                    }
                }
            }
            group("&Purchases")
            {
                Caption = 'Purchases';
                Image = Purchasing;
                action("Ven&dors")
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    Image = Vendor;
                    RunObject = Page "Item Vendor Catalog";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.");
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
                action(Orders)
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    Tooltip = 'Purchase Orders';
                    Image = Document;
                    RunObject = Page "Purchase Orders";
                    RunPageLink = Type = const(Item),
                                  "No." = field("No.");
                    RunPageView = sorting("Document Type", Type, "No.");
                }
                action(Shipments)
                {
                    ApplicationArea = All;
                    Caption = 'Shipments';
                    Tooltip = 'Shipments';
                    Image = ShipmentLines;
                    RunObject = Page "Posted Purchase Receipt Lines";
                    RunPageLink = Type = const(Item),
                                  "No." = field("No.");
                }
                action(Invoices)
                {
                    ApplicationArea = All;
                    Caption = 'Invoices';
                    Tooltip = 'Invoices';
                    Image = PostedVendorBill;
                    RunObject = Page "Posted Purchase Invoice Lines";
                    RunPageLink = Type = const(Item),
                                  "No." = field("No.");
                }
                action("Return Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Return Orders';
                    ToolTip = 'Open the list of ongoing return orders.';
                    Image = ReturnOrder;
                    RunObject = Page "Purchase Return Orders";
                    RunPageLink = Type = const(Item),
                                  "No." = field("No.");
                    RunPageView = sorting("Document Type", Type, "No.");
                    Visible = false;
                }
                action("Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Credit Memos';
                    Tooltip = 'Credit Memos';
                    Image = PostedCreditMemo;
                    RunObject = Page "Posted Purchase Cr. Memo Lines";
                    RunPageLink = Type = const(Item),
                                  "No." = FIELD("No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
                action("&Create Stockkeeping Unit")
                {
                    ApplicationArea = All;
                    Caption = 'Create Stockkeeping Unit';
                    Tooltip = 'Create Stockkeeping Unit';
                    Image = CreateSKU;

                    trigger OnAction()
                    var
                        Item: Record Item;
                    begin
                        Item.SetRange("No.", Rec."No.");
                        Report.RunModal(Report::"Create Stockkeeping Unit", true, false, Item);
                    end;
                }
                action("C&alculate Counting Period")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Counting Period';
                    Tooltip = 'Calculate Counting Period';
                    Image = CalculateCalendar;

                    trigger OnAction()
                    var
                        PhysInvtCountMgt: Codeunit "Phys. Invt. Count.-Management";
                    begin
                        PhysInvtCountMgt.UpdateItemPhysInvtCount(Rec);
                    end;
                }
                action("Create &Variants")
                {
                    ApplicationArea = All;
                    Caption = 'Create Variants';
                    Tooltip = 'Create Item Variants';
                    Image = ItemVariant;

                    trigger OnAction()
                    var
                        ItemVar_LT: Record "Item Variant";
                        CreateVariantsView_LP: Page "BET FN Create Variants View";
                    begin
                        if Rec."BET FN Identification Nos Type" = Rec."BET FN Identification Nos Type"::Default then begin
                            ItemVar_LT.Reset();
                            ItemVar_LT.SetRange(ItemVar_LT."Item No.", Rec."No.");
                            ItemVar_LT.FilterGroup(2);
                            Page.RunModal(Page::"Item Variants", ItemVar_LT);
                        end else begin
                            Clear(CreateVariantsView_LP);
                            CreateVariantsView_LP.DefItem(Rec."No.");
                            CreateVariantsView_LP.RunModal();
                        end;
                    end;
                }
                action("Create &EAN Numbers")
                {
                    ApplicationArea = All;
                    Caption = 'Create EAN Codes';
                    Tooltip = 'Create EAN Codes';
                    Image = BarCode;

                    trigger OnAction()
                    var
                        ItemFunctions_LC: Codeunit "BET FN Item Functions";
                        CreateEanCardQst: Label 'Create EAN Codes now?';
                    begin
                        if not Confirm(CreateEanCardQst, false) then
                            exit;
                        ItemFunctions_LC.CreateEANCards_FN(Rec);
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
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Create &Variants_Promoted"; "Create &Variants")
                {
                }
                actionref("Create &EAN Numbers_Promoted"; "Create &EAN Numbers")
                {
                }
#pragma warning disable AL0432
                actionref(Action5079247_Promoted; Action5079247)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22611 Pending removal - action will be replaced by new action Item Statistics';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("Item Statistics_Promoted"; "Item Statistics")
                {
                }
                actionref("Advanced Inventory Information_Promoted"; "Advanced Inventory Information")
                {
                }
                actionref("Item Availibilitymatrix_Promoted"; "Item Availibilitymatrix")
                {
                }
                actionref(AdvancedTexts_Promoted; AdvancedTexts)
                {
                }
                actionref("&External Documents_Promoted"; "&External Documents")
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
        CalculateStdCost: Codeunit "Calculate Standard Cost";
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

