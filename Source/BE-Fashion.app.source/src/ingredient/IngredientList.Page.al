page 5232585 "Ingredient List"
{
    // BEDAV SF 27.04.15 Felder ein/aus etc.
    // BEDAV USC 26.10.15 - Fkt. "Kopiere von Artikel" entfernt (ID 567)
    // beterna CLI 09.12.2018 SourceTableView im Zuge Upgrade BC 130 CU1 angepasst
    // beterna KWE 26.07.2019 - Create &EAN Numbers.OnAction() ItemFunctions_LC verwendet

    Caption = 'Ingredient List';
    CardPageID = "Ingredient Card";
    Editable = false;
    PageType = List;
    SourceTable = Item;
    SourceTableView = SORTING(Ingredient, "Item Category Code")
                      WHERE(Ingredient = CONST(true));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("No. 2"; "No. 2")
                {
                }
                field(Description; Description)
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field(Season; Season)
                {
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                }
                field("Created From Nonstock Item"; "Created From Nonstock Item")
                {
                    Visible = false;
                }
                field("Substitutes Exist"; "Substitutes Exist")
                {
                }
                field("Stockkeeping Unit Exists"; "Stockkeeping Unit Exists")
                {
                    Visible = false;
                }
                field("Production BOM No."; "Production BOM No.")
                {
                }
                field("Routing No."; "Routing No.")
                {
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                }
                field("Shelf No."; "Shelf No.")
                {
                    Visible = false;
                }
                field("Costing Method"; "Costing Method")
                {
                    Visible = false;
                }
                field("Cost is Adjusted"; "Cost is Adjusted")
                {
                }
                field("Standard Cost"; "Standard Cost")
                {
                    Visible = false;
                }
                field("Unit Cost"; "Unit Cost")
                {
                }
                field("Last Direct Cost"; "Last Direct Cost")
                {
                    Visible = false;
                }
                field("Price/Profit Calculation"; "Price/Profit Calculation")
                {
                    Visible = false;
                }
                field("Profit %"; "Profit %")
                {
                    Visible = false;
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Inventory Posting Group"; "Inventory Posting Group")
                {
                    Visible = false;
                }
                field("Gen. Prod. Posting Group"; "Gen. Prod. Posting Group")
                {
                    Visible = false;
                }
                field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                {
                    Visible = false;
                }
                field("Item Disc. Group"; "Item Disc. Group")
                {
                    Visible = false;
                }
                field(VendorNo; "Vendor No.")
                {
                }
                field(VendorItemNo; "Vendor Item No.")
                {
                    Visible = false;
                }
                field("Tariff No."; "Tariff No.")
                {
                    Visible = false;
                }
                field("Search Description"; "Search Description")
                {
                }
                field("Overhead Rate"; "Overhead Rate")
                {
                    Visible = false;
                }
                field("Indirect Cost %"; "Indirect Cost %")
                {
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control50001; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("No.");
                SubPageView = SORTING("No.");
            }
            part(Control5079262; "Model Assigned Colours FactBox")
            {
                SubPageLink = "Item No." = FIELD("No.");
                Visible = true;
            }
            part(Control5079260; "Model Variants FactBox")
            {
                SubPageLink = "No." = FIELD("No.");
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
                action("&Bin Contents")
                {
                    Caption = '&Bin Contents';
                    Image = BinContent;
                    RunObject = Page "Item Bin Contents";
                    RunPageLink = "Item No." = FIELD("No."),
                                  "Unit of Measure Code" = FIELD("Base Unit of Measure");
                    RunPageView = SORTING("Item No.");
                }
                action("Co&mments")
                {
                    Caption = 'Co&mments';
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
                        RunPageView = SORTING("Reservation Status", "Item No.", "Variant Code", "Location Code");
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
                            ItemTrackingDocMgt.ShowItemTrackingForMasterData(0, '', "No.", '', '', '', '');
                        end;
                    }
                }
                group(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Action5079247)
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

                        trigger OnAction()
                        var
                            InventoryMatrix_LP: Page "Inventory Matrix";
                        begin
                            Clear(InventoryMatrix_LP);
                            InventoryMatrix_LP.SetItemNoFilter("No.");
                            InventoryMatrix_LP.RunModal();
                        end;
                    }
                    action("Advanced Inventory Information")
                    {
                        Caption = 'Advanced Inventory Information';
                        Image = ItemTracing;
                        Promoted = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        var
                            AdvancedInventoryInformation_LP: Page "Advanced InventoryInformation";
                        begin
                            Clear(AdvancedInventoryInformation_LP);
                            AdvancedInventoryInformation_LP.SetItemFilter("No.");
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
                    action(Variant)
                    {
                        Caption = 'Variant';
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
                group("Fashion Details")
                {
                    Caption = 'Fashion Details';
                    Image = ViewDetails;
                    action(Colours)
                    {
                        Caption = 'Colours';
                        Image = Category;
                        RunObject = Page "Assigned Colours";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Size Runs")
                    {
                        Caption = 'Size Runs';
                        Image = ShowMatrix;
                        RunObject = Page "Assigned Size Runs";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action(EAN)
                    {
                        Caption = 'EAN';
                        Image = BarCode;
                        RunObject = Page "EAN List";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action(Dimensions)
                    {
                        Caption = 'Dimensions';
                        Image = Dimensions;
                        RunObject = Page "Default Dimensions";
                        RunPageLink = "Table ID" = CONST(27),
                                      "No." = FIELD("No.");
                        ShortCutKey = 'Shift+Ctrl+D';
                    }
                    action("&Picture")
                    {
                        Caption = '&Picture';
                        Image = Picture;
                        RunObject = Page "Item Picture";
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
                        Caption = 'Keep in Stock Quantities';
                        Image = SKU;
                        RunObject = Page "Keep in Stock Quantity List";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Starting Date");
                    }
                    action("&Units of Measure")
                    {
                        Caption = '&Units of Measure';
                        Image = UnitOfMeasure;
                        RunObject = Page "Item Units of Measure";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Va&riants")
                    {
                        Caption = 'Va&riants';
                        Image = ItemVariant;
                        RunObject = Page "Item Variants";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action(Identifiers)
                    {
                        Caption = 'Identifiers';
                        Image = BarCode;
                        RunObject = Page "Item Identifiers";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Variant Code", "Unit of Measure Code");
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
                    action("&External Documents")
                    {
                        Caption = '&External Documents';
                        Image = ExternalDocument;
                        Promoted = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        var
                            FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                            RecordRef_LRR: RecordRef;
                        begin
                            // Fashion FDOC ...
                            RecordRef_LRR.GetTable(Rec);
                            FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                            // ...Fashion FDOC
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
                        Image = BOM;
                        RunObject = Page "Assembly BOM";
                        RunPageLink = "Parent Item No." = FIELD("No.");
                    }
                    action("Where-Used List")
                    {
                        Caption = 'Where-Used List';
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
                        Caption = 'Where-Used';
                        Image = "Where-Used";

                        trigger OnAction()
                        var
                            CompUsage_LR: Report "Component Usage";
                        begin
                            Clear(CompUsage_LR);
                            CompUsage_LR.GetUsage("No.");
                            CompUsage_LR.RunModal();
                        end;
                    }
                    action("Calc. Stan&dard Cost")
                    {
                        Caption = 'Calc. Stan&dard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            CalculateStdCost.CalcItem("No.", false);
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
                    Caption = 'Ven&dors';
                    Image = Vendor;
                    RunObject = Page "Item Vendor Catalog";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Prices)
                {
                    Caption = 'Prices';
                    Image = ResourcePrice;
                    RunObject = Page "Purchase Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action("Line Discounts")
                {
                    Caption = 'Line Discounts';
                    Image = LineDiscount;
                    RunObject = Page "Purchase Line Discounts";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action(Orders)
                {
                    Caption = 'Orders';
                    Image = Document;
                    RunObject = Page "Purchase Orders";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                    RunPageView = SORTING("Document Type", Type, "No.");
                }
                action(Shipments)
                {
                    Caption = 'Shipments';
                    Image = ShipmentLines;
                    RunObject = Page "Posted Purchase Receipt Lines";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                }
                action(Invoices)
                {
                    Caption = 'Invoices';
                    Image = PostedVendorBill;
                    RunObject = Page "Posted Purchase Invoice Lines";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                }
                action("Return Orders")
                {
                    Caption = 'Return Orders';
                    Image = ReturnOrder;
                    RunObject = Page "Purchase Return Orders";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                    RunPageView = SORTING("Document Type", Type, "No.");
                    Visible = false;
                }
                action("Credit Memos")
                {
                    Caption = 'Credit Memos';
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
                    Caption = '&Create Stockkeeping Unit';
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
                    Caption = 'C&alculate Counting Period';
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
                    Caption = 'Create &Variants';
                    Image = ItemVariant;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ItemVar_LT: Record "Item Variant";
                        CreateVariantsView_LP: Page "Create Variants View";
                    begin
                        if "Ident Numbers Type" = "Ident Numbers Type"::Default then begin
                            ItemVar_LT.Reset();
                            ItemVar_LT.SetRange(ItemVar_LT."Item No.", "No.");
                            ItemVar_LT.FilterGroup(2);
                            Page.RunModal(Page::"Item Variants", ItemVar_LT);
                        end else begin
                            Clear(CreateVariantsView_LP);
                            CreateVariantsView_LP.DefItem("No.");
                            CreateVariantsView_LP.RunModal();
                        end;
                    end;
                }
                action("Create &EAN Numbers")
                {
                    Caption = 'Create &EAN Numbers';
                    Image = BarCode;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ItemFunctions_LC: Codeunit "Item Functions";
                        CreateEanCardQst: Label 'Create EAN Card now?';
                    begin
                        if not Confirm(CreateEanCardQst, false) then
                            exit;
                        ItemFunctions_LC.CreateEANCards_FN(Rec);
                    end;
                }
                action("C&opy Item")
                {
                    Caption = 'C&opy Item';
                    Image = ItemSubstitution;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ReturnItem: Record Item;
                        CopyItem: Report "Item Copy";
                        EditNewItemQst: Label 'Do you want to edit the new item?';
                    begin
                        CopyItem.ItemDef(Rec);
                        CopyItem.RunModal();
                        if CopyItem.ItemReturn(ReturnItem) then
                            if Confirm(EditNewItemQst, true) then
                                Rec := ReturnItem;
                    end;
                }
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

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure SetSelection(var Item: Record Item)
    begin
        CurrPage.SetSelectionFilter(Item);
    end;

    [Scope('OnPrem')]
    procedure ShowDim_FN()
    var
        FashionSetup: Record "Fashion Setup";
        Dim_LT: Record "Fashion Dimensions";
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

    [Scope('OnPrem')]
    procedure FashionGetSelectionFilter(var Item_PT: Record Item)
    begin
        CurrPage.SetSelectionFilter(Item_PT);
    end;
}

