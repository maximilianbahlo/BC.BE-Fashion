/// <summary>
/// 
/// 
/// Modules: [pdm]
/// </summary>
page 5079217 "BET FN Bundle Card"
{
    // BEDAV USC 18.09.15 - OptionCaptionML bei Feld "Replenishment System" auf Default zurückgesetzt (Sharepoint Fehler ID 543)
    // beterna CLI 09.12.2018 Code im Zuge Upgrade BC 130 CU1 auskommentiert

    UsageCategory = None;
    Caption = 'Bundle';
    DataCaptionFields = "No.", Description;
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = Item;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if BundleAssistEdit() then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field(Division; Rec."BET FN Division")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Division.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Category Code.';

                    trigger OnValidate()
                    begin
                        ItemCategoryCodeOnAfterValidat();
                    end;
                }
                field("Ident Numbers Type"; Rec."BET FN Identification Nos Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ident Numbers Type.';
                }
                field(Season; Rec."BET FN Season")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Season.';
                }
                field("Search Description"; Rec."Search Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Search Description.';
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Base Unit of Measure.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the item is blocked.';
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the last modification date.';
                }
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Costing Method"; Rec."Costing Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Costing Method.';
                }
                field("Cost is Adjusted"; Rec."Cost is Adjusted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the costs are adjusted.';
                }
                field("Average Cost LCY"; AverageCostLCY_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Average Cost (LCY).';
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
                    ToolTip = 'Specifies the Standard Cost.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Unit Cost.';
                }
                field("Overhead Rate"; Rec."Overhead Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Overhead Rate.';
                }
                field("Indirect Cost %"; Rec."Indirect Cost %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Indirect Cost %.';
                }
                field("Last Direct Cost"; Rec."Last Direct Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Direct Cost.';
                }
                field("Price/Profit Calculation"; Rec."Price/Profit Calculation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Price/Profit Calculation.';
                }
                field("Profit %"; Rec."Profit %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Profit %.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Label Price (LCY)"; Rec."BET FN Label Price LCY")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Label Price (LCY).';
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the General Product Posting Group.';
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the VAT Product Posting Group.';
                }
                field("Inventory Posting Group"; Rec."Inventory Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Inventory Posting Group.';
                }
                field("Net Invoiced Qty."; Rec."Net Invoiced Qty.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Net Invoiced Qty.';
                }
                field("Allow Invoice Disc."; Rec."Allow Invoice Disc.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the if invoice discount is allowed.';
                }
                field("Item Disc. Group"; Rec."Item Disc. Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Discount Group.';
                }
                field("Sales Unit of Measure"; Rec."Sales Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sales Unit of Measure.';
                }
                field("Price Includes VAT"; Rec."Price Includes VAT")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the price includes VAT.';
                }
            }
            group(Replenishment)
            {
                Caption = 'Replenishment';
                field("Replenishment System"; Rec."Replenishment System")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Replenishment System.';
                }
                group(Purchase)
                {
                    Caption = 'Purchase';
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Vendor No.';
                    }
                    field("Vendor Item No."; Rec."Vendor Item No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Vendor Item No.';
                    }
                    field("Purch. Unit of Measure"; Rec."Purch. Unit of Measure")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Unit of Measure of purchases.';
                    }
                    field("Lead Time Calculation"; Rec."Lead Time Calculation")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Lead Time Calculation.';
                    }
                    field("Purchase Type"; Rec."BET FN Purchase Type")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Purchase Type.';
                    }
                    field("Sales Zone"; Rec."BET FN Sales Zone")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Sales Zone.';
                    }
                }
                group(Control230)
                {
                    Caption = 'Production';
                    field("Manufacturing Policy"; Rec."Manufacturing Policy")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Manufacturing Policy.';
                    }
                    field("Routing No."; Rec."Routing No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Routing Number of the item.';
                    }
                    field("Production BOM No."; Rec."Production BOM No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Production BOM No.';
                    }
                    field("Rounding Precision"; Rec."Rounding Precision")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Rounding Precision.';
                    }
                    field("Flushing Method"; Rec."Flushing Method")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Flushing Method.';
                    }
                    field("Scrap %"; Rec."Scrap %")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Scrap %.';
                    }
                    field("Lot Size"; Rec."Lot Size")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Lot Size.';
                    }
                }
            }
            group(Planning)
            {
                Caption = 'Planning';
                field("Reordering Policy"; Rec."Reordering Policy")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Reordering Policy.';

                    trigger OnValidate()
                    begin
                        EnablePlanningControls();
                    end;
                }
                field("Include Inventory Enable"; IncludeInventoryEnable_G)
                {
                    ApplicationArea = All;
                    Caption = 'Include Inventory';
                    ToolTip = 'Specifies if inventory is included.';
                    Enabled = IncludeInventoryEnable_G;

                    trigger OnValidate()
                    begin
                        EnablePlanningControls();
                    end;
                }
                field(Reserve; Rec.Reserve)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Reserve.';
                }
                field("Order Tracking Policy"; Rec."Order Tracking Policy")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Order Tracking Policy.';
                }
                field("Stockkeeping Unit Exists"; Rec."Stockkeeping Unit Exists")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if a Stockkeeping Unit exists.';
                }
                field(Critical; Rec.Critical)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the item is included in availability calculations to promise a shipment date for its parent item.';
                }
                field("Safety Lead Time"; Rec."Safety Lead Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Safety Lead Time.';
                    Enabled = SafetyLeadTimeEnable_G;
                }
                field("Safety Stock Quantity"; Rec."Safety Stock Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Safety Stock Quantity.';
                    Enabled = SafetyStockQtyEnable_G;
                }
                field("Reorder Point"; Rec."Reorder Point")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Reorder Point.';
                    Enabled = ReorderPointEnable_G;
                }
                field("Reorder Quantity"; Rec."Reorder Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Reorder Quantity.';
                    Enabled = ReorderQtyEnable_G;
                }
                field("Maximum Inventory"; Rec."Maximum Inventory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Maximum Inventory.';
                    Enabled = MaximumInventoryEnable_G;
                }
                field("Minimum Order Quantity"; Rec."Minimum Order Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Minimum Order Quantity.';
                    Enabled = MinimumOrderQtyEnable_G;
                }
                field("Maximum Order Quantity"; Rec."Maximum Order Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Maximum Order Quantity.';
                    Enabled = MaximumOrderQtyEnable_G;
                }
                field("Order Multiple"; Rec."Order Multiple")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Order Multiple.';
                    Enabled = OrderMultipleEnable_G;
                }
            }
            group("Foreign Trade")
            {
                Caption = 'Foreign Trade';
                field("Tariff No."; Rec."Tariff No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Tariff No.';
                }
                field("Country/Region of Origin Code"; Rec."Country/Region of Origin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Country/Region of Origin Code.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Net Weight.';
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Gross Weight.';
                }
            }
            group("Item Tracking")
            {
                Caption = 'Item Tracking';
                field("Item Tracking Code"; Rec."Item Tracking Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Tracking Code.';
                }
                field("Serial Nos."; Rec."Serial Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Serial number-series.';
                }
                field("Lot Nos."; Rec."Lot Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Lot number-series.';
                }
                field("Expiration Calculation"; Rec."Expiration Calculation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Expiration Calculation.';
                }
            }
            group(Warehouse)
            {
                Caption = 'Warehouse';
                field("Special Equipment Code"; Rec."Special Equipment Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Special Equipment Code.';
                }
                field("Put-away Template Code"; Rec."Put-away Template Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Put-away Template Code.';
                }
                field("Put-away Unit of Measure Code"; Rec."Put-away Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Put-away Unit of Measure Code.';
                }
                field("Phys Invt Counting Period Code"; Rec."Phys Invt Counting Period Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Physical Inventory Counting Period Code.';
                }
                field("Last Phys. Invt. Date"; Rec."Last Phys. Invt. Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Physical Inventory Date.';
                }
                field("Last Counting Period Update"; Rec."Last Counting Period Update")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Counting Period Update.';
                }
                field("Identifier Code"; Rec."Identifier Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Identifier Code.';
                }
                field("Use Cross-Docking"; Rec."Use Cross-Docking")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if cross-docking is used.';
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Global Dimension 1 Code.';
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Global Dimension 2 Code.';
                }
                field("Set Item"; Rec."BET FN Set Item")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the item is a set item.';
                }
                field(Ingredient; Rec."BET FN Ingredient")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the items are ingredients.';
                }
                field("Item Type"; Rec."BET FN Item Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Type.';
                }
                field("Model Status"; Rec."BET FN Model Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Model Status.';
                }
                field(FDim1; Rec."BET FN FDim1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Fashion Dimension 1.';
                    CaptionClass = DimCaption_G[1];
                }
                field(FDim2; Rec."BET FN FDim2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Fashion Dimension 2.';
                    CaptionClass = DimCaption_G[2];
                }
                field(FDim3; Rec."BET FN FDim3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Fashion Dimension 3.';
                    CaptionClass = DimCaption_G[3];
                }
                field(FDim4; Rec."BET FN FDim4")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Fashion Dimension 4.';
                    CaptionClass = DimCaption_G[4];
                }
                field(FDim5; Rec."BET FN FDim5")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Fashion Dimension 5.';
                    CaptionClass = DimCaption_G[5];
                }
                field(FDim6; Rec."BET FN FDim6")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Fashion Dimension 6.';
                    CaptionClass = DimCaption_G[6];
                }
                field(FDim7; Rec."BET FN FDim7")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Fashion Dimension 7.';
                    CaptionClass = DimCaption_G[7];
                }
                field(FDim8; Rec."BET FN FDim8")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Fashion Dimension 8.';
                    CaptionClass = DimCaption_G[8];
                }
                field(FDim9; Rec."BET FN FDim9")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Fashion Dimension 9.';
                    CaptionClass = DimCaption_G[9];
                }
                field(FDim10; Rec."BET FN FDim10")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Fashion Dimension 10.';
                    CaptionClass = DimCaption_G[10];
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1902175407; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
                Visible = true;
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
        area(Navigation)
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
                    RunObject = page "Stockkeeping Unit List";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.");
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
                        RunObject = page "Item Ledger Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                        ShortcutKey = 'Ctrl+F7';
                    }
                    action("&Reservation Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Reservation Entries';
                        ToolTip = 'Reservation Entries';
                        Image = ReservationLedger;
                        RunObject = page "Reservation Entries";
                        RunPageLink = "Reservation Status" = const(Reservation),
                                      "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Variant Code", "Location Code", "Reservation Status");
                    }
                    action("&Phys. Inventory Ledger Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Phys. Inventory Ledger Entries';
                        ToolTip = 'Phys. Inventory Ledger Entries';
                        Image = PhysicalInventoryLedger;
                        RunObject = page "Phys. Inventory Ledger Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action("&Value Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Value Entries';
                        ToolTip = 'Value Entries';
                        Image = ValueLedger;
                        RunObject = page "Value Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action("Item &Tracking Entries")
                    {
                        ApplicationArea = All;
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
                    action("&Warehouse Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Entries';
                        ToolTip = 'Warehouse Entries';
                        Image = BinLedger;
                        RunObject = page "Warehouse Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
                    }
                    action("Application Worksheet")
                    {
                        ApplicationArea = All;
                        Caption = 'Application Worksheet';
                        ToolTip = 'Application Worksheet';
                        Image = ApplicationWorksheet;
                        RunObject = page "Application Worksheet";
                        RunPageLink = "Item No." = field("No.");
                    }
                    separator(Action1117300024)
                    {
                    }
                    action("Deducer Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Deducer Entries';
                        ToolTip = 'Deducer Entries';
                        Image = ValueLedger;
                        RunObject = page "BET FN Price Mgt Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Entry No.");
                    }
                    action("Sales Bonus Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Bonus Entries';
                        ToolTip = 'Sales Bonus Entries';
                        Image = EntriesList;
                        RunObject = page "BET FN Sales Bonus Entries";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Correction Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Correction Entries';
                        ToolTip = 'Correction Entries';
                        Image = EntriesList;
                        RunObject = page "BET FN Correction Entry Item";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Correction Done");
                    }
                }
                group(Action1117300016)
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
                        ToolTip = 'Statistics';
                        Image = Statistics;
                        ShortcutKey = 'F7';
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
                        ToolTip = 'Entry Statistics';
                        Image = EntryStatistics;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Entry Statistics2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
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
                        ApplicationArea = All;
                        Caption = 'Turnover';
                        ToolTip = 'Turnover';
                        Image = Turnover;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action T&urnover2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = page "Item Turnover";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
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
                        ToolTip = 'Statistics.';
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
                    action("Entry Statistics2")
                    {
                        ApplicationArea = All;
                        Caption = 'Entry Statistics';
                        ToolTip = 'Entry Statistics.';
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
                    action("T&urnover2")
                    {
                        ApplicationArea = All;
                        Caption = 'Turnover';
                        ToolTip = 'Turnover.';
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
                        ApplicationArea = All;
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
                        ApplicationArea = All;
                        Caption = 'Items by colours and sizes';
                        ToolTip = 'Items by colours and sizes';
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
                }
                group("&Item Availability by")
                {
                    Caption = 'Item Availability by';
                    Image = AvailableToPromise;
                    action("<Action110>")
                    {
                        ApplicationArea = All;
                        Caption = 'Event';
                        ToolTip = 'Event';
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
                    action("Item Variant")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Variant';
                        ToolTip = 'Item Variant';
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
                        ApplicationArea = All;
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
                    action("BOM Level")
                    {
                        ApplicationArea = All;
                        Caption = 'BOM Level';
                        ToolTip = 'BOM Level';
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
                        ToolTip = 'Timeline';
                        Image = Timeline;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#28322 - Pending removal - action will be removed in the future';
                        ObsoleteTag = '23.0';
                        Visible = false;

                        trigger OnAction()
                        begin
                            Rec.ShowTimelineFromItem(Rec);
                        end;
                    }
                    action(Calculated)
                    {
                        ApplicationArea = All;
                        Caption = 'Calculated';
                        ToolTip = 'Calculated';
                        Image = ItemAvailability;
                        RunObject = page "BET FN Whole Sale Availability";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Colour Code");
                    }
                    action("Item Availibilitymatrix")
                    {
                        ApplicationArea = All;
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
                action("Co&mments")
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                    ToolTip = 'Comments';
                    Image = ViewComments;
                    RunObject = page "Comment Sheet";
                    RunPageLink = "Table Name" = const(Item),
                                  "No." = field("No.");
                }
                group("Fashion Details")
                {
                    Caption = 'Fashion Details';
                    Image = ViewDetails;
                    action(EAN)
                    {
                        ApplicationArea = All;
                        Caption = 'EAN';
                        ToolTip = 'EAN';
                        Image = BarCode;
                        RunObject = page "BET FN EAN List";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action("Retail Actions")
                    {
                        ApplicationArea = All;
                        Caption = 'Retail Actions';
                        ToolTip = 'Retail Actions';
                        Image = "Action";
                        RunObject = page "BET FN Retail Actions";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", Action);
                    }
                }
                action("&Units of Measure")
                {
                    ApplicationArea = All;
                    Caption = 'Units of Measure';
                    ToolTip = 'Units of Measure';
                    Image = UnitOfMeasure;
                    RunObject = page "Item Units of Measure";
                    RunPageLink = "Item No." = field("No.");
                }
                action("Item Re&ferences")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Item References';
                    Image = Change;
                    RunObject = page "Item Reference Entries";
                    RunPageLink = "Item No." = field("No.");
                    ToolTip = 'Set up a customer''s or vendor''s own identification of the item. Item references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
                }
                action("Substituti&ons")
                {
                    ApplicationArea = All;
                    Caption = 'Substitutions';
                    ToolTip = 'Substitutions';
                    Image = ItemSubstitution;
                    RunObject = page "Item Substitution Entry";
                    RunPageLink = Type = const(Item),
                                  "No." = field("No.");
                }
                action("Nonstoc&k Items")
                {
                    ApplicationArea = All;
                    Caption = 'Nonstock Items';
                    ToolTip = 'Nonstock Items';
                    Image = NonStockItem;
                    RunObject = page "Catalog Item List";
                }
                action(Translations)
                {
                    ApplicationArea = All;
                    Caption = 'Translations';
                    ToolTip = 'Translations';
                    Image = Translations;
                    RunObject = page "Item Translations";
                    RunPageLink = "Item No." = field("No.");
                }
                action(AdvancedTexts)
                {
                    ApplicationArea = All;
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
            }
            group("Assembly/Production")
            {
                Caption = 'Assembly/Production';
                Image = Production;
                action(Structure)
                {
                    ApplicationArea = All;
                    Caption = 'Structure';
                    ToolTip = 'Structure';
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
                    ToolTip = 'Cost Shares';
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
                    Caption = 'Assembly';
                    Image = AssemblyBOM;
                    action(AssemblyBOM)
                    {
                        ApplicationArea = All;
                        Caption = 'Assembly BOM';
                        ToolTip = 'Assembly BOM';
                        Image = BOM;
                        RunObject = page "Assembly BOM";
                        RunPageLink = "Parent Item No." = field("No.");
                    }
                    action("Where-Used")
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used';
                        ToolTip = 'Where-Used';
                        Image = Track;
                        RunObject = page "Where-Used List";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting(Type, "No.");
                    }
                    action("Calc. Stan&dard Cost")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Standard Cost';
                        ToolTip = 'Calc. Standard Cost';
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
                        ToolTip = 'Calc. Unit Price';
                        Image = SuggestItemPrice;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcAssemblyItemPrice(Rec."No.")
                        end;
                    }
                }
                group(Production)
                {
                    Caption = 'Production';
                    Image = Production;
                    action("Production BOM")
                    {
                        ApplicationArea = All;
                        Caption = 'Production BOM';
                        ToolTip = 'Production BOM';
                        Image = BOM;
                        RunObject = page "Production BOM";
                        RunPageLink = "No." = field("No.");
                    }
                    action(Action1117300078)
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used';
                        ToolTip = 'Where-Used';
                        Image = "Where-Used";
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Where Used';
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
                        ToolTip = 'Where Used.';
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
                        ApplicationArea = All;
                        Caption = 'Calc. Standard Cost';
                        ToolTip = 'Calc. Standard Cost';
                        Image = CalculateCost;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Calc. Stan&dard Cost 2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcItem(Rec."No.", false);
                        end;
                    }
                    action("Calc. Stan&dard Cost 2")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Standard Cost';
                        ToolTip = 'Calc. Standard Cost.';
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
                Caption = 'Sales';
                Image = Sales;
                action(SalesPriceLists)
                {
                    AccessByPermission = tabledata "Sales Price Access" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Prices';
                    Image = Price;
                    ToolTip = 'Set up sales prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.ShowPriceListLines(PriceType::Sale, AmountType::Price);
                        UpdateSpecialPriceListsTxt(PriceType::Sale);
                    end;
                }
                action(SalesPriceListsDiscounts)
                {
                    AccessByPermission = tabledata "Sales Discount Access" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Discounts';
                    Image = LineDiscount;
                    ToolTip = 'Set up sales discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.ShowPriceListLines(PriceType::Sale, AmountType::Discount);
                        UpdateSpecialPriceListsTxt(PriceType::Sale);
                    end;
                }
                action("Prepa&yment Percentages")
                {
                    ApplicationArea = All;
                    Caption = 'Prepayment Percentages';
                    ToolTip = 'Prepayment Percentages';
                    Image = PrepaymentPercentages;
                    RunObject = page "Sales Prepayment Percentages";
                    RunPageLink = "Item No." = field("No.");
                }
                group(Documents)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action(Orders)
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Orders';
                        ToolTip = 'Sales Orders';
                        Image = "Order";
                        RunObject = page "Sales Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                    }
                    action("Return Orders")
                    {
                        ApplicationArea = All;
                        Caption = 'Return Orders';
                        ToolTip = 'Open the list of ongoing return orders.';
                        Image = ReturnOrder;
                        RunObject = page "Sales Return Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                        Visible = false;
                    }
                    separator(Action1117300099)
                    {
                    }
                    action("Whs. Shipments")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Shipments';
                        ToolTip = 'View the list of ongoing warehouse shipments.';
                        Image = ShipmentLines;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = page "Whse. Shipment Lines";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Location Code", "Variant Code", "Due Date");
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
                        ToolTip = 'Posted Whs. Shipments';
                        Image = PostedShipment;
                        RunObject = page "Posted Whse. Shipment Lines";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Sales Shipments")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Shipments';
                        ToolTip = 'Sales Shipments';
                        Image = PostedShipment;
                        RunObject = page "Posted Sales Shipment Lines";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                    }
                    action("Posted Invoices")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        ToolTip = 'Posted Invoices';
                        Image = PostedTaxInvoice;
                        RunObject = page "Posted Sales Invoice Lines";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                    }
                    action("Posted Credit Memos")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        ToolTip = 'Posted Credit Memos';
                        Image = PostedCreditMemo;
                        RunObject = page "Posted Sales Credit Memo Lines";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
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
                    AccessByPermission = tabledata "Purchase Discount Access" = R;
                    ApplicationArea = Suite;
                    Caption = 'Purchase Discounts';
                    Image = LineDiscount;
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
                action("Pla&nned Delivery Dates")
                {
                    ApplicationArea = All;
                    Caption = 'Planned Delivery Dates';
                    ToolTip = 'Planned Delivery Dates';
                    Image = CalendarWorkcenter;
                    Visible = false;

                    trigger OnAction()
                    var
                        FashionSetup_LT: Record "BET FN Fashion Setup";
                        ProdPlan_LT: Record "BET FN Product Planning";
                        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                        NoProductPlanDefinedErr: Label 'No Product Plan defined for Season %1.', Comment = '%1';
                    begin
                        FashionSetup_LT.Get();
                        if FashionSetup_LT."Current Purchase Season" = '' then
                            BETFNHelpersSetup.TestFashionSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Current Purchase Season"));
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
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Documents Group';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    action(Action1117300111)
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Orders';
                        ToolTip = 'Purchase Orders';
                        Image = Document;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Orders';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = page "Purchase Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                    }
                    action(Action1117300110)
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
                        RunObject = page "Purchase Return Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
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
                        ToolTip = 'Purchase Orders.';
                        Image = Document;
                        RunObject = page "Purchase Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                    }
                    action("Return Orders2")
                    {
                        ApplicationArea = All;
                        Caption = 'Return Orders';
                        ToolTip = 'Return Orders.';
                        Image = ReturnOrder;
                        RunObject = page "Purchase Return Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                        Visible = false;
                    }
                }
                group(Action1117300108)
                {
                    Caption = 'Posted Documents';
                    Image = PostBatch;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Posted Documents Group';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    action(Action1117300103)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        ToolTip = 'Posted Invoices';
                        Image = Invoice;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Posted Invoices2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = page "Posted Purchase Invoice Lines";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting(Type, "No.", "Variant Code");
                    }
                    action(Action1117300006)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        ToolTip = 'Posted Credit Memos';
                        Image = CreditMemo;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Posted Credit Memos2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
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
                        ToolTip = 'Purchase Receipts';
                        RunObject = page "Posted Purchase Receipt Lines";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        Image = Receipt;
                    }
                    action("Posted Invoices2")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        ToolTip = 'Posted Invoices.';
                        Image = Invoice;
                        RunObject = page "Posted Purchase Invoice Lines";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting(Type, "No.", "Variant Code");
                    }
                    action("Posted Credit Memos2")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        ToolTip = 'Posted Credit Memos.';
                        Image = CreditMemo;
                        RunObject = page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                    }
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Create &Bundles")
                {
                    ApplicationArea = All;
                    Caption = 'Create Bundles';
                    ToolTip = 'Create Bundles';
                    Image = New;
                    RunObject = page "BET FN Bundle Line";
                    RunPageLink = "Bundle No." = field("No.");
                    RunPageView = sorting("Bundle No.", "Item No.", "Line No.");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Create &Bundles_Promoted"; "Create &Bundles")
                {
                }
#pragma warning disable AL0432
                actionref(Statistics_Promoted; Statistics)
                {
                }
#pragma warning restore AL0432
                actionref("Items b&y colours and sizes_Promoted"; "Items b&y colours and sizes")
                {
                }
                actionref("Item Availibilitymatrix_Promoted"; "Item Availibilitymatrix")
                {
                }
                actionref(AdvancedTexts_Promoted; AdvancedTexts)
                {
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
        Rec."BET FN Ingredient" := false;
        Rec."BET FN Item Type" := Rec."BET FN Item Type"::Bundle;
        Rec."BET FN Model Status" := Rec."BET FN Model Status"::Sale;
        Rec."BET FN Identification Nos Type" := 0;
    end;

    trigger OnOpenPage()
    begin
        Rec.FilterGroup(2);
        Rec.SetRange("BET FN Ingredient", false);
        Rec.SetRange("BET FN Item Type", Rec."BET FN Item Type"::Bundle);
        Rec.FilterGroup(0);
    end;

    var
        FashionPlanTab_GT: Record "BET FN Product Planning";
        CalculateStandardCost_GC: Codeunit "Calculate Standard Cost";
        ItemAvailabilityFormsMgt_GC: Codeunit "Item Availability Forms Mgt";
        ItemCostMgt_GC: Codeunit ItemCostManagement;
        DampenerPeriodEnable_G: Boolean;
        DampenerQtyEnable_G: Boolean;
        IncludeInventoryEnable_G: Boolean;
        LotAccumulationPeriodEnable_G: Boolean;
        MaximumInventoryEnable_G: Boolean;
        MaximumOrderQtyEnable_G: Boolean;
        MinimumOrderQtyEnable_G: Boolean;
        OrderMultipleEnable_G: Boolean;
        OverflowLevelEnable_G: Boolean;
        ReorderPointEnable_G: Boolean;
        ReorderQtyEnable_G: Boolean;
        ReschedulingPeriodEnable_G: Boolean;
        SafetyLeadTimeEnable_G: Boolean;
        SafetyStockQtyEnable_G: Boolean;
        TimeBucketEnable_G: Boolean;
        DimCaption_G: array[10] of Code[30];
        AverageCostACY_G: Decimal;
        AverageCostLCY_G: Decimal;
        CreateNewTxt: Label 'Create New...';
        ViewExistingTxt: Label 'View Existing Prices and Discounts...';
        PurchPriceListsText: Text;
        SalesPriceListsText: Text;
        DimName_G: array[10] of Text[50];
        ItemCatDescription_G: Text[50];

    procedure EnablePlanningControls()
    var
        PlanningParameters: Record "Planning Parameters";
        PlanningGetParam_LC: Codeunit "Planning-Get Parameters";
        DampenerPeriodEnabled_L: Boolean;
        DampenerQtyEnabled_L: Boolean;
        IncludeInventoryEnabled_L: Boolean;
        LotAccumulationPeriodEnabled_L: Boolean;
        MaximumInventoryEnabled_L: Boolean;
        MaximumOrderQtyEnabled_L: Boolean;
        MinimumOrderQtyEnabled_L: Boolean;
        OrderMultipleEnabled_L: Boolean;
        OverflowLevelEnabled_L: Boolean;
        ReorderPointEnabled_L: Boolean;
        ReorderQtyEnabled_L: Boolean;
        ReschedulingPeriodEnabled_L: Boolean;
        SafetyLeadTimeEnabled_L: Boolean;
        SafetyStockQtyEnabled_L: Boolean;
        TimeBucketEnabled_L: Boolean;
    begin
        PlanningParameters."Reordering Policy" := Rec."Reordering Policy";
        PlanningParameters."Include Inventory" := Rec."Include Inventory";
        PlanningParameters."Time Bucket Enabled" := TimeBucketEnabled_L;
        PlanningParameters."Safety Lead Time Enabled" := SafetyLeadTimeEnabled_L;
        PlanningParameters."Safety Stock Qty Enabled" := SafetyStockQtyEnabled_L;
        PlanningParameters."Reorder Point Enabled" := ReorderPointEnabled_L;
        PlanningParameters."Reorder Quantity Enabled" := ReorderQtyEnabled_L;
        PlanningParameters."Maximum Inventory Enabled" := MaximumInventoryEnabled_L;
        PlanningParameters."Minimum Order Qty Enabled" := MinimumOrderQtyEnabled_L;
        PlanningParameters."Maximum Order Qty Enabled" := MaximumOrderQtyEnabled_L;
        PlanningParameters."Order Multiple Enabled" := OrderMultipleEnabled_L;
        PlanningParameters."Include Inventory Enabled" := IncludeInventoryEnabled_L;
        PlanningParameters."Rescheduling Period Enabled" := ReschedulingPeriodEnabled_L;
        PlanningParameters."Lot Accum. Period Enabled" := LotAccumulationPeriodEnabled_L;
        PlanningParameters."Dampener Period Enabled" := DampenerPeriodEnabled_L;
        PlanningParameters."Dampener Quantity Enabled" := DampenerQtyEnabled_L;
        PlanningParameters."Overflow Level Enabled" := OverflowLevelEnabled_L;
        PlanningGetParam_LC.SetPlanningParameters(PlanningParameters);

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

    procedure ShowDim()
    var
        FashionSetup: Record "BET FN Fashion Setup";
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
        if Rec."BET FN FDim1" <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim1, Rec."BET FN FDim1");
            DimName_G[1] := DimValue_LT.Name;
        end else
            DimName_G[1] := '';

        if Rec."BET FN FDim2" <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim2, Rec."BET FN FDim2");
            DimName_G[2] := DimValue_LT.Name;
        end else
            DimName_G[2] := '';

        if Rec."BET FN FDim3" <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim3, Rec."BET FN FDim3");
            DimName_G[3] := DimValue_LT.Name;
        end else
            DimName_G[3] := '';

        if Rec."BET FN FDim4" <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim4, Rec."BET FN FDim4");
            DimName_G[4] := DimValue_LT.Name;
        end else
            DimName_G[4] := '';

        if Rec."BET FN FDim5" <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim5, Rec."BET FN FDim5");
            DimName_G[5] := DimValue_LT.Name;
        end else
            DimName_G[5] := '';

        if Rec."BET FN FDim6" <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim6, Rec."BET FN FDim6");
            DimName_G[6] := DimValue_LT.Name;
        end else
            DimName_G[6] := '';

        if Rec."BET FN FDim7" <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim7, Rec."BET FN FDim7");
            DimName_G[7] := DimValue_LT.Name;
        end else
            DimName_G[7] := '';

        if Rec."BET FN FDim8" <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim8, Rec."BET FN FDim8");
            DimName_G[8] := DimValue_LT.Name;
        end else
            DimName_G[8] := '';

        if Rec."BET FN FDim9" <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim9, Rec."BET FN FDim9");
            DimName_G[9] := DimValue_LT.Name;
        end else
            DimName_G[9] := '';

        if Rec."BET FN FDim10" <> '' then begin
            DimValue_LT.Get(FashionSetup.FDim10, Rec."BET FN FDim10");
            DimName_G[10] := DimValue_LT.Name;
        end else
            DimName_G[10] := '';
        // ...Dim Werte holen
    end;

    procedure FashionFindPlan(ItemNo: Code[20]; ColourCodeText: Text[250]; VendorNo: Code[20]; ProdGroupCode: Code[10]; DivisCode: Code[10]; ItemCatCode: Code[10]; SaisCode: Code[10]) Found: Boolean
    var
        DivisTab: Record "BET FN Division";
        SaisTab: Record "BET FN Season";
        ItemTab: Record Item;
        ItemCatTab: Record "Item Category";
        VendTab: Record Vendor;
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
            //  if (ProdGroupCode <>'') and (ItemCatCode<>'') then begin
            //    ItemCatTab.Get(ItemCatCode);
            //    ProdGroupTab.Get(ItemCatCode,ProdGroupCode);
            //    FashionPlanTab_GT.SetRange("Plan Type",FashionPlanTab_GT."Plan Type"::"Product Group");
            //    FashionPlanTab_GT.SetRange("Product Group Code",ProdGroupCode);
            //    FashionPlanTab_GT.SetRange("Item Category Code",ItemCatCode);
            //    if FashionPlanTab_GT.Find('-') then begin
            //      Found := true;
            //      repeat
            //        FashionPlanTab_GT.MARK(true);
            //      until FashionPlanTab_GT.Next() = 0;
            //    end;
            //    FashionPlanTab_GT.SetRange("Product Group Code");
            //    FashionPlanTab_GT.SetRange("Item Category Code");
            //  end;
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
            //FashionPlanTab_GT.SetRange(FashionPlanTab_GT."Product Group Code");  // beterna CLI 09.12.2018
            FashionPlanTab_GT.SetRange(FashionPlanTab_GT."Item Category Code");
            FashionPlanTab_GT.SetRange(FashionPlanTab_GT.Division);
            FashionPlanTab_GT.MarkedOnly(true);
            FashionPlanTab_GT.Find('-');
        end;
    end;

    procedure SetTextValues()
    var
        ItemCat_LT: Record "Item Category";
    begin
        Clear(ItemCatDescription_G);
        if ItemCat_LT.Get(Rec."Item Category Code") then
            ItemCatDescription_G := ItemCat_LT.Description;
    end;

    procedure BundleAssistEdit(): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Bundle" = '' then
            BETFNHelpersSetup.TestFashionSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Bundle"));
        if NoSeriesMgt.SelectSeries(FashionSetup_LT.Bundle, xRec."No. Series", Rec."No. Series") then begin
            NoSeriesMgt.SetSeries(Rec."No.");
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
        AmountType: Enum "Price Amount Type";
        AssetType: Enum "Price Asset Type";
    begin
        PriceAssetList.Add(AssetType::Item, Rec."No.");
        PriceUXManagement.SetPriceListLineFilters(PriceListLine, PriceAssetList, PriceType, AmountType::Any);
        if PriceListLine.IsEmpty() then
            exit(CreateNewTxt);
        exit(ViewExistingTxt);
    end;
}

