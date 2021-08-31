/// <summary>
/// 
/// 
/// Modules: [ingredient]
/// </summary>
page 5138672 "BET FN Ingredient Card"
{
    // [fashion-documents]
    // 
    // BEDAV LT 20.04.15 No.2
    // BEDAV SF 27.04.15 Felder ein/aus etc.
    // BEDAV USC 18.09.15 - OptionCaptionML bei Feld "Replenishment System" auf Default zurückgesetzt (Sharepoint Fehler ID 543)
    // BEDAV USC 26.10.15 - Fkt. "Kopiere von Artikel" entfernt (ID 567)
    // BEDAV USC 01.06.16 - div. Anpassungen und Code-Optimierungen
    // beterna MTH 11.09.18 KBS div. Felder eingeblendet
    // beterna CLI 09.12.2018 Feld "Product Group Code" im Zuge Upgrade BC 130 CU1 gelöscht
    // beterna KWE 26.07.2019 - "No.".OnAssistEdit() ItemFunctions_LC verwendet

    Caption = 'Ingredient Card';
    PageType = Card;
    PopulateAllFields = true;
    RefreshOnActivate = true;
    SourceTable = Item;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Importance = Promoted;
                    Style = Strong;
                    StyleExpr = true;

                    trigger OnAssistEdit()
                    var
                        ItemFunctions_LC: Codeunit "BET FN Item Functions";
                    begin
                        if ItemFunctions_LC.AssistEditIngredients_FN(Rec, xRec) then
                            CurrPage.Update();
                    end;
                }
                field("No. 2"; Rec."No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. 2.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemCat_LT: Record "Item Category";
                    begin
                        ItemCat_LT.Reset();
                        ItemCat_LT.SetRange("BET FN Ingredient", true);
                        if Rec."Item Category Code" <> '' then
                            ItemCat_LT.SetRange(Code, Rec."Item Category Code");
                        if Page.RunModal(0, ItemCat_LT) = Action::LookupOK then begin
                            Rec."BET FN Division" := ItemCat_LT."BET FN Division";
                            Rec.Validate("Item Category Code", ItemCat_LT.Code);
                        end;
                    end;
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Product Posting Group.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field("Description 3"; Rec."BET FN Description 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 3.';
                }
                field("Search Description"; Rec."Search Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Search Description.';
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Unit of Measure.';
                }
                field(Width; Rec."BET FN Width")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Width.';
                    Editable = false;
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
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is Blocked.';
                }
                field(Control5079351; Rec.Inventory)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
                }
                field("Qty. on Purch. Order"; Rec."Qty. on Purch. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity in purchase orders.';
                }
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Costing Method"; Rec."Costing Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Costing Method.';
                    Importance = Promoted;
                }
                field("Average Cost LCY"; AverageCostLCY)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Average Cost (LCY).';
                    AutoFormatType = 2;
                    Caption = 'Average Cost (LCY)';
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        Codeunit.Run(Codeunit::"Show Avg. Calc. - Item", Rec);
                    end;
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Standard Cost.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost.';
                }
                field("Overhead Rate"; Rec."Overhead Rate")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Overhead Rate.';
                }
                field("Indirect Cost %"; Rec."Indirect Cost %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Indirect Cost %.';
                }
                field("Last Direct Cost"; Rec."Last Direct Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Direct Cost.';
                }
                field("Price/Profit Calculation"; Rec."Price/Profit Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price/Profit Calculation.';
                }
                field("Profit %"; Rec."Profit %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Profit %.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Label Price (LCY)"; Rec."BET FN Label Price LCY")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Label Price (LCY).';
                }
                field("<Gen. Prod. Posting Group_2>"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Product Posting Group.';
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Product Posting Group.';
                }
                field("Inventory Posting Group"; Rec."Inventory Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Posting Group.';
                    Editable = true;
                }
                field("Net Invoiced Qty."; Rec."Net Invoiced Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Invoiced Quantity.';
                }
                field("Allow Invoice Disc."; Rec."Allow Invoice Disc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allow Invoice Discount.';
                }
                field("Item Disc. Group"; Rec."Item Disc. Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Discount. Group.';
                }
                field("Sales Unit of Measure"; Rec."Sales Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Unit of Measure.';
                }
                field("Price Includes VAT"; Rec."Price Includes VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the price includes VAT.';
                }
            }
            group(Replenishment)
            {
                Caption = 'Replenishment';
                field("Replenishment System"; Rec."Replenishment System")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Replenishment System.';
                    Importance = Promoted;
                }
                group(Purchase)
                {
                    Caption = 'Purchase';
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
                    field("Purch. Unit of Measure"; Rec."Purch. Unit of Measure")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Unit of Measure of purchases.';
                    }
                    field("Lead Time Calculation"; Rec."Lead Time Calculation")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lead Time Calculation.';
                    }
                    field("<Item Category Code_2>"; Rec."Item Category Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Category Code.';
                        Editable = false;
                    }
                    field(Ingredient; Rec."BET FN Ingredient")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the item is an ingredient.';
                    }
                }
                group(Production)
                {
                    Caption = 'Production';
                    field("Manufacturing Policy"; Rec."Manufacturing Policy")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Manufacturing Policy.';
                        Importance = Promoted;
                    }
                    field("Routing No."; Rec."Routing No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Routing Number of the item.';
                    }
                    field("Production BOM No."; Rec."Production BOM No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Production BOM No.';
                    }
                    field("Providing Unit of Measure"; Rec."BET FN Providing Unit Of Meas")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Providing Unit of Measure.';
                        Editable = Rec."BET FN Ingredient";
                    }
                    field("Rounding Precision"; Rec."Rounding Precision")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Rounding Precision.';
                    }
                    field("Flushing Method"; Rec."Flushing Method")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Flushing Method.';
                    }
                    field("Scrap %"; Rec."Scrap %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Scrap %.';
                    }
                    field("Lot Size"; Rec."Lot Size")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lot Size.';
                    }
                    field("VAT Bus. Posting Gr. (Price)"; Rec."VAT Bus. Posting Gr. (Price)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the VAT Business Posting Group (Price).';
                    }
                }
            }
            group(Planning)
            {
                Caption = 'Planning';
                field("Reordering Policy"; Rec."Reordering Policy")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reordering Policy.';
                    Importance = Promoted;
                }
                field("Include Inventory"; Rec."Include Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if inventory is included.';
                }
                field(Reserve; Rec.Reserve)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reserve Method.';
                }
                field("Order Tracking Policy"; Rec."Order Tracking Policy")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Tracking Policy.';
                }
                field("Stockkeeping Unit Exists"; Rec."Stockkeeping Unit Exists")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Stockkeeping Unit exists.';
                }
                field(Critical; Rec.Critical)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is included in availability calculations to promise a shipment date for its parent item.';
                }
                field("Safety Lead Time"; Rec."Safety Lead Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Safety Lead Time.';
                }
                field("Safety Stock Quantity"; Rec."Safety Stock Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Safety Stock Quantity.';
                }
                field("Reorder Point"; Rec."Reorder Point")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reorder Point.';
                }
                field("Reorder Quantity"; Rec."Reorder Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reorder Quantity.';
                }
                field("Maximum Inventory"; Rec."Maximum Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Maximum Inventory.';
                }
                field("Minimum Order Quantity"; Rec."Minimum Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Minimum Order Quantity.';
                }
                field("Maximum Order Quantity"; Rec."Maximum Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Maximum Order Quantity.';
                }
                field("Order Multiple"; Rec."Order Multiple")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the multiple order value.';
                }
            }
            group("Foreign Trade")
            {
                Caption = 'Foreign Trade';
                field("Tariff No."; Rec."Tariff No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff No.';
                }
                field("Country/Region of Origin Code"; Rec."Country/Region of Origin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region of Origin Code.';
                }
            }
            group("Item Tracking")
            {
                Caption = 'Item Tracking';
                field("Item Tracking Code"; Rec."Item Tracking Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Tracking Code.';
                }
                field("Serial Nos."; Rec."Serial Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial number-series.';
                }
                field("Lot Nos."; Rec."Lot Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot number-series.';
                }
                field("Expiration Calculation"; Rec."Expiration Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expiration Calculation.';
                }
                field("<Ident Numbers Type_2>"; Rec."BET FN Identification Nos Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                }
                field("<Ingredient_2>"; Rec."BET FN Ingredient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is an ingredient.';
                }
                field("Item Type"; Rec."BET FN Item Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Type.';
                }
                field("Model Status"; Rec."BET FN Model Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Model Status.';
                }
            }
            group(Warehouse)
            {
                Caption = 'Warehouse';
                field("Special Equipment Code"; Rec."Special Equipment Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Special Equipment Code.';
                }
                field("Put-away Template Code"; Rec."Put-away Template Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Put-away Template Code.';
                }
                field("Put-away Unit of Measure Code"; Rec."Put-away Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Put-away Unit of Measure Code.';
                }
                field("Phys Invt Counting Period Code"; Rec."Phys Invt Counting Period Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Physical Inventory Counting Period Code.';
                }
                field("Last Phys. Invt. Date"; Rec."Last Phys. Invt. Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Physical Inventory Date.';
                }
                field("Last Counting Period Update"; Rec."Last Counting Period Update")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Counting Period Update.';
                }
                field("Identifier Code"; Rec."Identifier Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Identifier Code.';
                }
                field("Use Cross-Docking"; Rec."Use Cross-Docking")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if cross-docking is used.';
                }
                field("Warehouse Value"; Rec."BET FN Warehouse Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Value.';
                }
            }
        }
        area(factboxes)
        {
            part(Control5079227; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
                SubPageView = SORTING("No.");
            }
            part("Assigned Colours"; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                Caption = 'Assigned Colours';
                SubPageLink = "Item No." = FIELD("No.");
                Visible = true;
            }
            part("Assigned Variants"; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                Caption = 'Assigned Variants';
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            systempart(Control5079224; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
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
                    Tooltip = 'Stockkeeping Units';
                    Image = SKU;
                    RunObject = Page "Stockkeeping Unit List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action("&Bin Contents")
                {
                    ApplicationArea = All;
                    Caption = '&Bin Contents';
                    Tooltip = 'Bin Contents';
                    Image = BinContent;
                    RunObject = Page "Item Bin Contents";
                    RunPageLink = "Item No." = FIELD("No."),
                                  "Unit of Measure Code" = FIELD("Base Unit of Measure");
                    RunPageView = SORTING("Item No.");
                }
                action("Co&mments")
                {
                    ApplicationArea = All;
                    Caption = 'Co&mments';
                    Tooltip = 'Comments';
                    Image = ViewComments;
                    RunObject = Page "Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Item),
                                  "No." = FIELD("No.");
                }
                group("E&ntries")
                {
                    Caption = 'E&ntries';
                    Image = Entries;
                    action("Ledger E&ntries")
                    {
                        ApplicationArea = All;
                        Caption = 'Ledger E&ntries';
                        Tooltip = 'Ledger Entries';
                        Image = ItemLedger;
                        RunObject = Page "Item Ledger Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                        ShortCutKey = 'Ctrl+F7';
                    }
                    action("&Reservation Entries")
                    {
                        ApplicationArea = All;
                        Caption = '&Reservation Entries';
                        Tooltip = 'Reservation Entries';
                        Image = ReservationLedger;
                        RunObject = Page "Reservation Entries";
                        RunPageLink = "Reservation Status" = CONST(Reservation),
                                      "Item No." = FIELD("No.");
                        RunPageView = SORTING("Reservation Status", "Item No.", "Variant Code", "Location Code");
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
                            ItemTrackingDocMgt.ShowItemTrackingForEntity(3, Rec."No.", '', '', '');
                        end;
                    }
                }
                group(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Action5079245)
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
                group(Inventory)
                {
                    Caption = 'Inventory';
                    Image = Inventory;
                    action("Items b&y Location")
                    {
                        ApplicationArea = All;
                        Caption = 'Items b&y Location';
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
                        Caption = 'Items b&y colours and sizes';
                        Tooltip = 'Items by colours and sizes';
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
                    action("Advanced Inventory Information")
                    {
                        ApplicationArea = All;
                        Caption = 'Advanced Inventory Information';
                        Tooltip = 'Advanced Inventory Information';
                        Image = ItemTracing;
                        Promoted = true;
                        PromotedCategory = Process;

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
                    Caption = '&Item Availability by';
                    Image = AvailableToPromise;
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
                        Tooltip = 'Show Item Availability by Item Variant';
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
                    action("Item Availibilitymatrix")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Availibility Matrix';
                        Tooltip = 'View the availability for an item.';
                        Image = CalculateLines;
                        Promoted = true;
                        PromotedCategory = Process;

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
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Size Runs")
                    {
                        ApplicationArea = All;
                        Caption = 'Size Runs';
                        Tooltip = 'Size Runs';
                        Image = ShowMatrix;
                        RunObject = Page "BET FN Assigned Size Runs";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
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
                    action(Dimensions)
                    {
                        ApplicationArea = All;
                        Caption = 'Dimensions';
                        Tooltip = 'Dimensions';
                        Image = Dimensions;
                        RunObject = Page "Default Dimensions";
                        RunPageLink = "Table ID" = CONST(27),
                                      "No." = FIELD("No.");
                        ShortCutKey = 'Shift+Ctrl+D';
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
                    action("Keep in Stock Quantities")
                    {
                        ApplicationArea = All;
                        Caption = 'Keep in Stock Quantities';
                        Tooltip = 'Keep in Stock Quantities';
                        Image = SKU;
                        RunObject = Page "BET FN Keep In Stock Qty Lt";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Starting Date");
                    }
                    action("&Units of Measure")
                    {
                        ApplicationArea = All;
                        Caption = '&Units of Measure';
                        Tooltip = 'Units of Measure';
                        Image = UnitOfMeasure;
                        RunObject = Page "Item Units of Measure";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Va&riants")
                    {
                        ApplicationArea = All;
                        Caption = 'Va&riants';
                        Tooltip = 'Item Variants';
                        Image = ItemVariant;
                        RunObject = Page "Item Variants";
                        RunPageLink = "Item No." = FIELD("No.");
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
                    action("Item Re&ferences")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Re&ferences';
                        Visible = ItemReferenceVisible;
                        Image = Change;
                        RunObject = Page "Item Reference Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        ToolTip = 'Set up a customer''s or vendor''s own identification of the item. Item references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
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
                    action("Nonstoc&k Items")
                    {
                        ApplicationArea = All;
                        Caption = 'Nonstoc&k Items';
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
                        RunPageLink = "Item No." = FIELD("No.");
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
                            // Fashion TB
                            RecordRef_LRR.GetTable(Rec);
                            AdvancedTextMgt_LC.EditAdvancedText(RecordRef_LRR, true);
                        end;
                    }
                    action("&External Documents")
                    {
                        ApplicationArea = All;
                        Caption = '&External Documents';
                        Tooltip = 'Open the list of attached external documents.';
                        Image = ExternalDocument;
                        Promoted = true;
                        PromotedCategory = Process;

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
                        RunPageLink = "Parent Item No." = FIELD("No.");
                    }
                    action("Where-Used List")
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used List';
                        Tooltip = 'Where-Used List';
                        Image = Track;
                        RunObject = Page "Where-Used List";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.");
                    }
                }
                group("Manufa&cturing")
                {
                    Caption = 'Manufa&cturing';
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
                        Caption = 'Calc. Stan&dard Cost';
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
                action(Prices)
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Prices';
                    ToolTip = 'Set up purchase prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    Image = ResourcePrice;
                    Visible = not ExtendedPriceEnabled;
                    RunObject = Page "Purchase Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                    ObsoleteTag = '17.0';
                }
                action("Line Discounts")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Discounts';
                    Image = LineDiscount;
                    Visible = not ExtendedPriceEnabled;
                    RunObject = Page "Purchase Line Discounts";
                    RunPageLink = "Item No." = FIELD("No.");
                    ToolTip = 'Set up purchase discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                    ObsoleteTag = '17.0';
                }
                action(PurchPriceLists)
                {
                    AccessByPermission = TableData "Purchase Price Access" = R;
                    ApplicationArea = Suite;
                    Caption = 'Purchase Prices';
                    Image = Price;
                    Visible = ExtendedPriceEnabled;
                    ToolTip = 'Set up purchase prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';

                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin

                        Rec.ShowPriceListLines(PriceType::Purchase, AmountType::Price);
                        UpdateSpecialPriceListsTxt(PriceType::Purchase);
                    end;
                }
                action(PurchPriceListsDiscounts)
                {
                    AccessByPermission = TableData "Purchase Discount Access" = R;
                    ApplicationArea = Suite;
                    Caption = 'Purchase Discounts';
                    Image = LineDiscount;
                    Visible = ExtendedPriceEnabled;
                    ToolTip = 'Set up purchase discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';

                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.ShowPriceListLines(PriceType::Purchase, AmountType::Discount);
                        UpdateSpecialPriceListsTxt(PriceType::Purchase);
                    end;
                }
                action(Orders)
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    Tooltip = 'Purchase Orders';
                    Image = Document;
                    RunObject = Page "Purchase Orders";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                    RunPageView = SORTING("Document Type", Type, "No.");
                }
                action(Shipments)
                {
                    ApplicationArea = All;
                    Caption = 'Shipments';
                    Tooltip = 'Shipments';
                    Image = ShipmentLines;
                    RunObject = Page "Posted Purchase Receipt Lines";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                }
                action(Invoices)
                {
                    ApplicationArea = All;
                    Caption = 'Invoices';
                    Tooltip = 'Invoices';
                    Image = PostedVendorBill;
                    RunObject = Page "Posted Purchase Invoice Lines";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                }
                action("Return Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Return Orders';
                    ToolTip = 'Open the list of ongoing return orders.';
                    Image = ReturnOrder;
                    RunObject = Page "Purchase Return Orders";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                    RunPageView = SORTING("Document Type", Type, "No.");
                    Visible = false;
                }
                action("Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Credit Memos';
                    Tooltip = 'Credit Memos';
                    Image = PostedCreditMemo;
                    RunObject = Page "Posted Purchase Cr. Memo Lines";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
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
                        Item.SetRange("No.", Rec."No.");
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
                action("Create &Variants")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Variants';
                    Tooltip = 'Create Item Variants';
                    Image = ItemVariant;
                    Promoted = true;
                    PromotedCategory = Process;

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
    }

    trigger OnAfterGetRecord()
    begin
        ItemCostMgt.CalculateAverageCost(Rec, AverageCostLCY, AverageCostACY);
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."BET FN Ingredient" := true;
        Rec."BET FN Item Type" := Rec."BET FN Item Type"::Purchase;
        Rec."BET FN Model Status" := Rec."BET FN Model Status"::Sale;
    end;

    trigger OnOpenPage()
    var
        ItemReferenceMgt: Codeunit "Item Reference Management";
    begin
        Rec.FilterGroup(2);
        Rec.SetRange("BET FN Ingredient", true);
        Rec.FilterGroup(0);
        ItemReferenceVisible := ItemReferenceMgt.IsEnabled();

        // [price-calculation]
        ExtendedPriceEnabled := PriceCalculationMgt.IsExtendedPriceCalculationEnabled();
    end;

    var
        CalculateStdCost: Codeunit "Calculate Standard Cost";
        ItemCostMgt: Codeunit ItemCostManagement;
        [InDataSet]
        ItemReferenceVisible: Boolean;
        AverageCostACY: Decimal;
        AverageCostLCY: Decimal;
        ExtendedPriceEnabled: Boolean;
        CreateNewTxt: Label 'Create New...';
        ViewExistingTxt: Label 'View Existing Prices and Discounts...';
        PurchPriceListsText: Text;
        SalesPriceListsText: Text;
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";

    local procedure AverageCostLCYOnActivate()
    begin
        ItemCostMgt.CalculateAverageCost(Rec, AverageCostLCY, AverageCostACY);
    end;

    local procedure UpdateSpecialPriceListsTxt(PriceType: Enum "Price Type")
    begin
        if PriceType in [PriceType::Any, PriceType::Sale] then
            SalesPriceListsText := GetPriceActionText(PriceType::Sale);
        if PriceType in [PriceType::Any, PriceType::Purchase] then
            PurchPriceListsText := GetPriceActionText(PriceType::Purchase);
    end;

    local procedure GetPriceActionText(PriceType: Enum "Price Type"): Text
    var
        PriceListLine: Record "Price List Line";
        PriceAssetList: Codeunit "Price Asset List";
        PriceUXManagement: Codeunit "Price UX Management";
        AssetType: Enum "Price Asset Type";
        AmountType: Enum "Price Amount Type";
    begin
        PriceAssetList.Add(AssetType::Item, Rec."No.");
        PriceUXManagement.SetPriceListLineFilters(PriceListLine, PriceAssetList, PriceType, AmountType::Any);
        if PriceListLine.IsEmpty then
            exit(CreateNewTxt);
        exit(ViewExistingTxt);
    end;
}

