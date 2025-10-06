/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
page 5232585 "BET FN Ingredient List"
{
    ApplicationArea = All;
    Caption = 'Ingredient List';
    CardPageId = "BET FN Ingredient Card";
    Editable = false;
    PageType = List;
    SourceTable = Item;
    SourceTableView = where("BET FN Ingredient" = const(true));
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Dimensions" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("No. 2"; Rec."No. 2")
                {
                    ToolTip = 'Specifies the No. 2.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field(Season; Rec."BET FN Season")
                {
                }
                field("Ident Numbers Type"; Rec."BET FN Identification Nos Type")
                {
                }
                field("Created From Nonstock Item"; Rec."Created From Nonstock Item")
                {
                    ToolTip = 'Specifies if the ingredient was created from a nonstock Item.';
                    Visible = false;
                }
                field("Substitutes Exist"; Rec."Substitutes Exist")
                {
                    ToolTip = 'Specifies if a substitutes exists.';
                }
                field("Stockkeeping Unit Exists"; Rec."Stockkeeping Unit Exists")
                {
                    ToolTip = 'Specifies if a Stockkeeping Unit exists.';
                    Visible = false;
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ToolTip = 'Specifies the Production BOM No.';
                }
                field("Routing No."; Rec."Routing No.")
                {
                    ToolTip = 'Specifies the Routing Number of the item.';
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ToolTip = 'Specifies the Base Unit of Measure.';
                }
                field("Shelf No."; Rec."Shelf No.")
                {
                    ToolTip = 'Specifies the Shelf No.';
                    Visible = false;
                }
                field("Costing Method"; Rec."Costing Method")
                {
                    ToolTip = 'Specifies the Costing Method.';
                    Visible = false;
                }
                field("Cost is Adjusted"; Rec."Cost is Adjusted")
                {
                    ToolTip = 'Specifies if the costs are adjusted.';
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ToolTip = 'Specifies the Standard Cost.';
                    Visible = false;
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ToolTip = 'Specifies the Unit Cost.';
                }
                field("Last Direct Cost"; Rec."Last Direct Cost")
                {
                    ToolTip = 'Specifies the Last Direct Cost.';
                    Visible = false;
                }
                field("Price/Profit Calculation"; Rec."Price/Profit Calculation")
                {
                    ToolTip = 'Specifies the Price/Profit Calculation.';
                    Visible = false;
                }
                field("Profit %"; Rec."Profit %")
                {
                    ToolTip = 'Specifies the Profit %.';
                    Visible = false;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Inventory Posting Group"; Rec."Inventory Posting Group")
                {
                    ToolTip = 'Specifies the Inventory Posting Group.';
                    Visible = false;
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ToolTip = 'Specifies the General Product Posting Group.';
                    Visible = false;
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ToolTip = 'Specifies the VAT Product Posting Group.';
                    Visible = false;
                }
                field("Item Disc. Group"; Rec."Item Disc. Group")
                {
                    ToolTip = 'Specifies the Item Discount Group.';
                    Visible = false;
                }
                field(VendorNo; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field(VendorItemNo; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                    ToolTip = 'Specifies the Tariff No.';
                    Visible = false;
                }
                field("Search Description"; Rec."Search Description")
                {
                    ToolTip = 'Specifies the Search Description.';
                }
                field("Overhead Rate"; Rec."Overhead Rate")
                {
                    ToolTip = 'Specifies the Overhead Rate.';
                    Visible = false;
                }
                field("Indirect Cost %"; Rec."Indirect Cost %")
                {
                    ToolTip = 'Specifies the Indirect Cost %.';
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control50001; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("No.");
                SubPageView = sorting("No.");
            }
            part(Control5079262; "BET FN Model Assgd Colrs FactB")
            {
                SubPageLink = "Item No." = field("No.");
                Visible = true;
            }
            part(Control5079260; "BET FN Model Variants FactB")
            {
                SubPageLink = "No." = field("No.");
                Visible = true;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Item")
            {
                Caption = 'Item';
                action("Stockkeepin&g Units")
                {
                    Caption = 'Stockkeeping Units';
                    ToolTip = 'Stockkeeping Units';
                    Image = SKU;
                    RunObject = page "Stockkeeping Unit List";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.");
                }
                action("&Bin Contents")
                {
                    Caption = 'Bin Contents';
                    ToolTip = 'Bin Contents';
                    Image = BinContent;
                    RunObject = page "Bin Content";
                    RunPageLink = "Item No." = field("No."),
                                  "Unit of Measure Code" = field("Base Unit of Measure");
                    RunPageView = sorting("Item No.");
                }
                action("Co&mments")
                {
                    Caption = 'Comments';
                    ToolTip = 'Comments';
                    Image = ViewComments;
                    RunObject = page "Comment Sheet";
                    RunPageLink = "Table Name" = const(Item),
                                  "No." = field("No.");
                }
                group("E&ntries")
                {
                    Caption = 'Entries';
                    Image = Entries;
                    action("Ledger E&ntries")
                    {
                        Caption = 'Ledger Entries';
                        ToolTip = 'Ledger Entries';
                        Image = ItemLedger;
                        RunObject = page "Item Ledger Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                        ShortcutKey = 'Ctrl+F7';
                    }
                    action("&Reservation Entries")
                    {
                        Caption = 'Reservation Entries';
                        ToolTip = 'Reservation Entries';
                        Image = ReservationLedger;
                        RunObject = page "Reservation Entries";
                        RunPageLink = "Reservation Status" = const(Reservation),
                                      "Item No." = field("No.");
                        RunPageView = sorting("Reservation Status", "Item No.", "Variant Code", "Location Code");
                    }
                    action("&Phys. Inventory Ledger Entries")
                    {
                        Caption = 'Phys. Inventory Ledger Entries';
                        ToolTip = 'Phys. Inventory Ledger Entries';
                        Image = PhysicalInventoryLedger;
                        RunObject = page "Phys. Inventory Ledger Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action("&Value Entries")
                    {
                        Caption = 'Value Entries';
                        ToolTip = 'Value Entries';
                        Image = ValueLedger;
                        RunObject = page "Value Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action("Item &Tracking Entries")
                    {
                        Caption = 'Item Tracking Entries';
                        ToolTip = 'Item Tracking Entries';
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

                    action("Item Statistics")
                    {
                        Caption = 'Statistics';
                        ToolTip = 'Statistics';
                        Image = Statistics;
                        ShortcutKey = 'F7';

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
                        ToolTip = 'Entry Statistics';
                        Image = EntryStatistics;
                        RunObject = page "Item Entry Statistics";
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
                        Caption = 'Turnover';
                        ToolTip = 'Turnover';
                        Image = Turnover;
                        RunObject = page "Item Turnover";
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
                        Caption = 'Items by Location';
                        ToolTip = 'Items by Location';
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
                        Caption = 'Inventory Matrix';
                        ToolTip = 'Inventory Matrix';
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
                        Caption = 'Advanced Inventory Information';
                        ToolTip = 'Advanced Inventory Information';
                        Image = ItemTracing;

                        trigger OnAction()
                        var
                            AdvancedInventoryInformation_LP: Page "BET FN Advanced Invt Info";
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
                        Caption = 'Period';
                        ToolTip = 'Period';
                        Image = ItemAvailabilitybyPeriod;
                        RunObject = page "Item Availability by Periods";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
                    }
                    action("Variant")
                    {
                        Caption = 'Variant';
                        ToolTip = 'Variant';
                        Image = ItemAvailability;
                        RunObject = page "Item Availability by Variant";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
                    }
                    action(Location)
                    {
                        Caption = 'Location';
                        ToolTip = 'Location';
                        Image = ItemAvailbyLoc;
                        RunObject = page "Item Availability by Location";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
                    }
                    action("Item Availibilitymatrix")
                    {
                        Caption = 'Item Availibility Matrix';
                        ToolTip = 'View the availability for an item.';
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
                        Caption = 'Colours';
                        ToolTip = 'Colours';
                        Image = Category;
                        RunObject = page "BET FN Assigned Colours";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Size Runs")
                    {
                        Caption = 'Size Runs';
                        ToolTip = 'Size Runs';
                        Image = ShowMatrix;
                        RunObject = page "BET FN Assigned Size Runs";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action(EAN)
                    {
                        Caption = 'EAN';
                        ToolTip = 'EAN';
                        Image = BarCode;
                        RunObject = page "BET FN EAN List";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#38558: replaced by GTIN, switch to the new field immediately.';
                        ObsoleteTag = '26.3';
                    }
                    action(GTIN)
                    {
                        Caption = 'GTIN', Locked = true;
                        ToolTip = 'GTIN', Locked = true;
                        Image = BarCode;
                        RunObject = page "Item References";
                        RunPageLink = "Item No." = field("No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN");
                        RunPageView = sorting("Item No.");
                    }
                    action(Dimensions)
                    {
                        Caption = 'Dimensions';
                        ToolTip = 'Dimensions';
                        Image = Dimensions;
                        RunObject = page "Default Dimensions";
                        RunPageLink = "Table ID" = const(27),
                                      "No." = field("No.");
                        ShortcutKey = 'Shift+Ctrl+D';
                    }
                    action("&Picture")
                    {
                        Caption = 'Picture';
                        ToolTip = 'Picture';
                        Image = Picture;
                        RunObject = page "BET FN Item Picture Part";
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
                        Caption = 'Keep in Stock Quantities';
                        ToolTip = 'Keep in Stock Quantities';
                        Image = SKU;
                        RunObject = page "BET FN Keep In Stock Qty Lt";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Variant Code", "Location Code", "Starting Date");
                    }
                    action("&Units of Measure")
                    {
                        Caption = 'Units of Measure';
                        ToolTip = 'Units of Measure';
                        Image = UnitOfMeasure;
                        RunObject = page "Item Units of Measure";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Va&riants")
                    {
                        Caption = 'Variants';
                        ToolTip = 'Item Variants';
                        Image = ItemVariant;
                        RunObject = page "Item Variants";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action(Identifiers)
                    {
                        Caption = 'Identifiers';
                        ToolTip = 'Identifiers';
                        Image = BarCode;
                        RunObject = page "Item Identifiers";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Variant Code", "Unit of Measure Code");
                    }
                    action("Item Refe&rences")
                    {
                        ApplicationArea = Suite;
                        Caption = 'Item References';
                        Image = Change;
                        RunObject = page "Item Reference Entries";
                        RunPageLink = "Item No." = field("No.");
                        Scope = Repeater;
                        ToolTip = 'Set up a customer''s or vendor''s own identification of the selected item. Cross-references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
                    }
                    action("Substituti&ons")
                    {
                        Caption = 'Substitutions';
                        ToolTip = 'Substitutions';
                        Image = ItemSubstitution;
                        RunObject = page "Item Substitution Entry";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                    }
                    action("Nonstoc&k Items")
                    {
                        Caption = 'Nonstock Items';
                        ToolTip = 'Nonstock Items';
                        Image = NonStockItem;
                        RunObject = page "Catalog Item List";
                    }
                    action(Translations)
                    {
                        Caption = 'Translations';
                        ToolTip = 'Translations';
                        Image = Translations;
                        RunObject = page "Item Translations";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action(AdvancedTexts)
                    {
                        Caption = 'Advanced Texts';
                        ToolTip = 'Advanced Texts';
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
                        Caption = 'External Documents';
                        ToolTip = 'External Documents';
                        Image = ExternalDocument;

                        trigger OnAction()
                        var
                            FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                            RecordRef_LRR: RecordRef;
                        begin
                            // [fashion-documents]
                            RecordRef_LRR.GetTable(Rec);
                            FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                        end;
                    }
                }
                group("Assembly List")
                {
                    Caption = 'Assembly List';
                    Image = AssemblyBOM;
                    action("Bill of Materials")
                    {
                        Caption = 'Bill of Materials';
                        ToolTip = 'Bill of Materials';
                        Image = BOM;
                        RunObject = page "Assembly BOM";
                        RunPageLink = "Parent Item No." = field("No.");
                    }
                    action("Where-Used List")
                    {
                        Caption = 'Where-Used List';
                        ToolTip = 'Where-Used List';
                        Image = Track;
                        RunObject = page "Where-Used List";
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
                        Caption = 'Where-Used';
                        ToolTip = 'Where-Used';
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
                        Caption = 'Calc. Standard Cost';
                        ToolTip = 'Calc. Standard Cost';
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
                    Caption = 'Vendors';
                    ToolTip = 'Vendors';
                    Image = Vendor;
                    RunObject = page "Item Vendor Catalog";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.");
                }
                action(PurchPriceLists)
                {
                    AccessByPermission = tabledata "Purchase Price Access" = R;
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
                    AccessByPermission = tabledata "Purchase Price Access" = R;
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
                    Caption = 'Purchase Orders';
                    ToolTip = 'Purchase Orders';
                    Image = Document;
                    RunObject = page "Purchase Orders";
                    RunPageLink = Type = const(Item),
                                  "No." = field("No.");
                    RunPageView = sorting("Document Type", Type, "No.");
                }
                action(Shipments)
                {
                    Caption = 'Shipments';
                    ToolTip = 'Shipments';
                    Image = ShipmentLines;
                    RunObject = page "Posted Purchase Receipt Lines";
                    RunPageLink = Type = const(Item),
                                  "No." = field("No.");
                }
                action(Invoices)
                {
                    Caption = 'Invoices';
                    ToolTip = 'Invoices';
                    Image = PostedVendorBill;
                    RunObject = page "Posted Purchase Invoice Lines";
                    RunPageLink = Type = const(Item),
                                  "No." = field("No.");
                }
                action("Return Orders")
                {
                    Caption = 'Return Orders';
                    ToolTip = 'Open the list of ongoing return orders.';
                    Image = ReturnOrder;
                    RunObject = page "Purchase Return Orders";
                    RunPageLink = Type = const(Item),
                                  "No." = field("No.");
                    RunPageView = sorting("Document Type", Type, "No.");
                    Visible = false;
                }
                action("Credit Memos")
                {
                    Caption = 'Credit Memos';
                    ToolTip = 'Credit Memos';
                    Image = PostedCreditMemo;
                    RunObject = page "Posted Purchase Cr. Memo Lines";
                    RunPageLink = Type = const(Item),
                                  "No." = field("No.");
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
                action("&Create Stockkeeping Unit")
                {
                    Caption = 'Create Stockkeeping Unit';
                    ToolTip = 'Create Stockkeeping Unit';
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
                    Caption = 'Calculate Counting Period';
                    ToolTip = 'Calculate Counting Period';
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
                    Caption = 'Create Variants';
                    ToolTip = 'Create Item Variants';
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
                    Caption = 'Create EAN Codes';
                    ToolTip = 'Create EAN Codes';
                    Image = BarCode;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by Create GTIN Numbers, switch to the new action immediately.';
                    ObsoleteTag = '26.3';
                    trigger OnAction()
                    var
                        ItemFunctions_LC: Codeunit "BET FN Item Functions";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateEanCardQst: Label 'Create EAN Codes now?';
                    begin
                        if not ConfirmManagement.GetResponse(CreateEanCardQst, false) then
                            exit;
#pragma warning disable AL0432                            
                        ItemFunctions_LC.CreateEANCards_FN(Rec);
#pragma warning restore AL0432
                    end;
                }
                action("Create &GTIN Numbers")
                {
                    Caption = 'Create GTIN Codes';
                    ToolTip = 'Create GTIN Codes';
                    Image = BarCode;

                    trigger OnAction()
                    var
                        ItemFunctions_LC: Codeunit "BET FN Item Functions";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateEanCardQst: Label 'Create GTIN Codes now?';
                    begin
                        if not ConfirmManagement.GetResponse(CreateEanCardQst, false) then
                            exit;

                        ItemFunctions_LC.CreateGTINs(Rec);
                    end;
                }
                action(CopyItem)
                {
                    AccessByPermission = tabledata Item = I;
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
#pragma warning disable AL0432
                actionref("Create &EAN Numbers_Promoted"; "Create &EAN Numbers")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by Create GTIN Numbers_Promoted, switch to the new action immediately.';
                    ObsoleteTag = '26.3';
                }
#pragma warning restore AL0432
                actionref("Create &GTIN Numbers_Promoted"; "Create &GTIN Numbers")
                {
                }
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
    var
        CalculateStdCost: Codeunit "Calculate Standard Cost";

        DimCaption_G: array[10] of Text[30];

    procedure GetSelectionFilter(): Code[250]
    var
        Item: Record Item;
        More: Boolean;
        FirstItem: Code[30];
        LastItem: Code[30];
        SelectionFilter: Code[250];
        ItemCount: Integer;
    begin
        SelectionFilter := '';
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
                    SelectionFilter := CopyStr(SelectionFilter + '|', 1, 250);
                if FirstItem = LastItem then
                    SelectionFilter := CopyStr(SelectionFilter + FirstItem, 1, 250)
                else
                    SelectionFilter := CopyStr(SelectionFilter + FirstItem + '..' + LastItem, 1, 250);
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

    [Obsolete('Not Used.', '25.2')]
    procedure ShowDim_FN()
    var
        Dim_LT: Record "BET FN Fashion Dimensions";
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Reset();
        FashionSetup.Get();
        if FashionSetup.FDim1 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim1);
            if Dim_LT.Name <> '' then
                DimCaption_G[1] := CopyStr('12,' + Dim_LT.Name + ',1', 1, 30)
            else
                DimCaption_G[1] := '12,' + FashionSetup.FDim1 + ',1'
        end else
            DimCaption_G[1] := '12,' + 'Dimension 1' + ',1';

        if FashionSetup.FDim2 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim2);
            if Dim_LT.Name <> '' then
                DimCaption_G[2] := CopyStr('12,' + Dim_LT.Name + ',1', 1, 30)
            else
                DimCaption_G[2] := '12,' + FashionSetup.FDim2 + ',1'
        end else
            DimCaption_G[2] := '12,' + 'Dimension 2' + ',1';

        if FashionSetup.FDim3 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim3);
            if Dim_LT.Name <> '' then
                DimCaption_G[3] := CopyStr('12,' + Dim_LT.Name + ',1', 1, 30)
            else
                DimCaption_G[3] := '12,' + FashionSetup.FDim3 + ',1'
        end else
            DimCaption_G[3] := '12,' + 'Dimension 3' + ',1';

        if FashionSetup.FDim4 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim4);
            if Dim_LT.Name <> '' then
                DimCaption_G[4] := CopyStr('12,' + Dim_LT.Name + ',1', 1, 30)
            else
                DimCaption_G[4] := '12,' + FashionSetup.FDim4 + ',1'
        end else
            DimCaption_G[4] := '12,' + 'Dimension 4' + ',1';

        if FashionSetup.FDim5 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim5);
            if Dim_LT.Name <> '' then
                DimCaption_G[5] := CopyStr('12,' + Dim_LT.Name + ',1', 1, 30)
            else
                DimCaption_G[5] := '12,' + FashionSetup.FDim5 + ',1'
        end else
            DimCaption_G[5] := '12,' + 'Dimension 5' + ',1';

        if FashionSetup.FDim6 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim6);
            if Dim_LT.Name <> '' then
                DimCaption_G[6] := CopyStr('12,' + Dim_LT.Name + ',1', 1, 30)
            else
                DimCaption_G[6] := '12,' + FashionSetup.FDim6 + ',1'
        end else
            DimCaption_G[6] := '12,' + 'Dimension 6' + ',1';

        if FashionSetup.FDim7 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim7);
            if Dim_LT.Name <> '' then
                DimCaption_G[7] := CopyStr('12,' + Dim_LT.Name + ',1', 1, 30)
            else
                DimCaption_G[7] := '12,' + FashionSetup.FDim7 + ',1'
        end else
            DimCaption_G[7] := '12,' + 'Dimension 7' + ',1';

        if FashionSetup.FDim8 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim8);
            if Dim_LT.Name <> '' then
                DimCaption_G[8] := CopyStr('12,' + Dim_LT.Name + ',1', 1, 30)
            else
                DimCaption_G[8] := '12,' + FashionSetup.FDim8 + ',1'
        end else
            DimCaption_G[8] := '12,' + 'Dimension 8' + ',1';

        if FashionSetup.FDim9 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim9);
            if Dim_LT.Name <> '' then
                DimCaption_G[9] := CopyStr('12,' + Dim_LT.Name + ',1', 1, 30)
            else
                DimCaption_G[9] := '12,' + FashionSetup.FDim9 + ',1'
        end else
            DimCaption_G[9] := '12,' + 'Dimension 9' + ',1';

        if FashionSetup.FDim10 <> '' then begin
            Dim_LT.Get(FashionSetup.FDim10);
            if Dim_LT.Name <> '' then
                DimCaption_G[10] := CopyStr('12,' + Dim_LT.Name + ',1', 1, 30)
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

