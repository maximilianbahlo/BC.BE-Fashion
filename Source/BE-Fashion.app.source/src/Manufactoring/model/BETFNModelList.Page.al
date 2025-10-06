/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138689 "BET FN Model List"
{

    ApplicationArea = All;
    Caption = 'Models';
    CardPageId = "BET FN Model Card";
    Editable = false;
    PageType = List;
    SourceTable = Item;
    SourceTableView = where("BET FN Ingredient" = const(false),
                            "BET FN Item Type" = const(Production));
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Admeas Prod Dvlpmt" = r,
                      tabledata "BET FN Admeasurement Scale" = r,
                      tabledata "BET FN Calculation Header" = ri,
                      tabledata "BET FN Colour Position" = r,
                      tabledata "BET FN Colour Position Matrix" = r,
                      tabledata "BET FN Fashion Dimensions" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Model Property" = r,
#pragma warning disable AL0432
                      tabledata "BET FN Process Chain Header" = ri,
#pragma warning restore AL0432
                      tabledata "BET FN Product Planning" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                FreezeColumn = Description;
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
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
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field(Brand; Rec."BET FN Brand")
                {
                }
                field("Brand Description"; Rec."BET FN Brand Description")
                {
                }
                field(Collection; Rec."BET FN Collection")
                {
                }
                field("Collection Description"; Rec."BET FN Collection Description")
                {
                }
                field("Model Status"; Rec."BET FN Model Status")
                {
                    Visible = false;
                }
                field(Division; Rec."BET FN Division")
                {
                    Visible = DivisionVisible;
                }
                field("Division Description"; Rec."BET FN Division Description")
                {
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."BET FN Main Waregroup")
                {
                    Visible = MainWaregroupVisible;
                }
                field("Main Waregroup Description"; Rec."BET FN Main Waregroup Desc")
                {
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                    Visible = ItemCategoryCodeVisible;
                }
                field("Item Category Description"; Rec."BET FN Item Category Desc")
                {
                    Visible = ItemCategoryCodeVisible;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."BET FN Vendor Name")
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field(Season; Rec."BET FN Season")
                {
                }
                field("Routing No."; Rec."Routing No.")
                {
                    ToolTip = 'Specifies the Routing Number of the item.';
                    Visible = false;
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ToolTip = 'Specifies the base unit used to measure the item, such as piece, box, or pallet. The base unit of measure also serves as the conversion basis for alternate units of measure.';
                }
                field("Costing Method"; Rec."Costing Method")
                {
                    ToolTip = 'Specifies how the item''s cost flow is recorded and whether an actual or budgeted value is capitalized and used in the cost calculation.';
                    Visible = false;
                }
                field("Cost is Adjusted"; Rec."Cost is Adjusted")
                {
                    ToolTip = 'Specifies whether the item''s unit cost has been adjusted, either automatically or manually.';
                }
                field("Inventory Posting Group"; Rec."Inventory Posting Group")
                {
                    ToolTip = 'Specifies links between business transactions made for the item and an inventory account in the general ledger, to group amounts for that item type.';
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
                field("Tariff No."; Rec."Tariff No.")
                {
                    ToolTip = 'Specifies the Tariff No.';
                }
                field("Country/Region of Origin Code"; Rec."Country/Region of Origin Code")
                {
                    ToolTip = 'Specifies the code of the Country/Region of Origin.';
                }
                field("Country/Region Purchased Code"; Rec."Country/Region Purchased Code")
                {
                    ToolTip = 'Specifies the code of the Country/Region where the item was purchased.';
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ToolTip = 'Specifies the Gross Weight.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ToolTip = 'Specifies the Net Weight.';
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ToolTip = 'Specifies the Production BOM No.';
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1905559407; "BET FN Model Assgd Colrs FactB")
            {
                SubPageLink = "Item No." = field("No.");
                Visible = true;
            }
            part(Control1905559507; "BET FN Model Variants FactB")
            {
                SubPageLink = "No." = field("No.");
                Visible = true;
            }
            part("Quality Checks"; "BET FN Quality Check Ovv FactB")
            {
                Caption = 'Quality Checks';
                SubPageLink = "Item No." = field("No.");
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
        area(Navigation)
        {
            group(Model)
            {
                Caption = 'Model';
                action(BETFNExtDocsNew)
                {
                    Caption = 'External Documents';
                    ToolTip = 'Open the list of attached external documents.';
                    Image = NewSparkle;
                    Visible = ExtDocsNewVisible_G;

                    trigger OnAction()
                    var
                        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                        RecordRef: RecordRef;
                    begin
                        // [fashion-documents] 
                        RecordRef.GetTable(Rec);
                        BETFNFashionDocumentMgt.EditDocuments(RecordRef);
                    end;
                }
                action(BETFNExtDocs)
                {
                    Caption = 'External Documents';
                    ToolTip = 'Open the list of attached external documents.';
                    Image = Approve;
                    Visible = ExtDocsVisible_G;

                    trigger OnAction()
                    var
                        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                        RecordRef: RecordRef;
                    begin
                        // [fashion-documents]	
                        RecordRef.GetTable(Rec);
                        BETFNFashionDocumentMgt.EditDocuments(RecordRef);
                    end;
                }
                action(ProcessChainNew)
                {
                    Caption = 'Process Chain';
                    ToolTip = 'Process Chain';
                    Image = NewSparkle;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Removed to  Process Chain';
                    ObsoleteTag = '26.0';


                    trigger OnAction()
                    var
                        BETFNProcessChainHeader: Record "BET FN Process Chain Header";
                    begin
                        BETFNProcessChainHeader.Reset();
                        BETFNProcessChainHeader.SetCurrentKey("Item No.");
                        BETFNProcessChainHeader.SetRange("Item No.", Rec."No.");
                        if not BETFNProcessChainHeader.FindFirst() then begin
                            BETFNProcessChainHeader.Init();
                            BETFNProcessChainHeader."No." := '';
                            BETFNProcessChainHeader."Item No." := Rec."No.";
                            BETFNProcessChainHeader.Insert(true);
                        end;
                        Commit();
                        Page.RunModal(Page::"BET FN Process Chain List", BETFNProcessChainHeader);
                    end;
                }
                action(ProcessChain)
                {
                    Caption = 'Process Chain';
                    ToolTip = 'Process Chain';
                    Image = Approve;
                    RunObject = page "BET FN Process Chain List";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.");
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Removed to  Process Chain';
                    ObsoleteTag = '26.0';

                }
                action(PropertiesNew)
                {
                    Caption = 'Properties';
                    ToolTip = 'Properties';
                    Image = NewSparkle;
                    RunObject = page "BET FN Model Property";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.", "Line No.");
                    Visible = PropertiesNewVisible_G;
                }

                action(Properties)
                {
                    Caption = 'Properties';
                    ToolTip = 'Properties';
                    Image = Approve;
                    RunObject = page "BET FN Model Property";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.", "Line No.");
                    Visible = PropertiesVisible_G;
                }
                action(MaterialNew)
                {
                    Caption = 'Main Material';
                    ToolTip = 'Main Material';
                    Image = NewSparkle;
                    Visible = MaterialNewVisible_G;

                    trigger OnAction()
                    begin
                        Rec.TestField("BET FN Main Material");
                    end;
                }
                action(Material)
                {
                    Caption = 'Main Material';
                    ToolTip = 'Main Material';
                    Image = Approve;
                    RunObject = page "BET FN Material Card";
                    RunPageLink = Code = field("BET FN Main Material");
                    Visible = MaterialVisible_G;
                }
                group("Colour Matrix")
                {
                    Caption = 'Colour Matrix';
                    Image = Category;
                    action(ColourPosNew)
                    {
                        Caption = 'Colour Positions';
                        ToolTip = 'Colour Positions';
                        Image = NewSparkle;
                        RunObject = page "BET FN Colour Position";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Colour Position");
                        Visible = ColourPosNewVisible_G;
                    }
                    action(ColourPos)
                    {
                        Caption = 'Colour Positions';
                        ToolTip = 'Colour Positions';
                        Image = Approve;
                        RunObject = page "BET FN Colour Position";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Colour Position");
                        Visible = ColourPosVisible_G;
                    }
                    action(ColourMatrixNew)
                    {
                        Caption = 'Colour Matrix';
                        ToolTip = 'Colour Matrix';
                        Image = NewSparkle;
                        RunObject = page "BET FN Colour Position Matrix";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", Colour, "Line No.");
                        Visible = ColourMatrixNewVisible_G;
                    }
                    action(ColourMatrix)
                    {
                        Caption = 'Colour Matrix';
                        ToolTip = 'Colour Matrix';
                        Image = Approve;
                        RunObject = page "BET FN Colour Position Matrix";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", Colour, "Line No.");
                        Visible = ColourMatrixVisible_G;
                    }
                }
                group(Admeasurements)
                {
                    Caption = 'Admeasurements';
                    Image = ListPage;
                    action(AdmScaleDesignNew)
                    {
                        Caption = 'Design';
                        ToolTip = 'Design';
                        Image = NewSparkle;
                        Visible = AdmScaleDesignNewVisible_G;

                        trigger OnAction()
                        var
                            BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
                            BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
                        begin
                            BETFNSizeRunsAssigned.Reset();
                            BETFNSizeRunsAssigned.SetCurrentKey("Item No.");
                            BETFNSizeRunsAssigned.SetRange("Item No.", Rec."No.");
                            if not BETFNSizeRunsAssigned.IsEmpty() then;

                            BETFNAdmeasurementScale.Reset();
                            BETFNAdmeasurementScale.SetRange("Item No.", Rec."No.");
                            if BETFNAdmeasurementScale.IsEmpty() then
                                BETFNAdmeasurementScale.CreateAdmeasurement(Rec);
                        end;
                    }
                    action(AdmScaleDesign)
                    {
                        Caption = 'Design';
                        ToolTip = 'Design';
                        Image = Approve;
                        RunObject = page "BET FN Admeasurement Scale Lt";
                        RunPageLink = "Item No." = field("No.");
                        Visible = AdmScaleDesignVisible_G;
                    }
                    action(AdmScaleMonitoringNew)
                    {
                        Caption = 'Monitoring';
                        ToolTip = 'Monitoring';
                        Image = NewSparkle;
                        Visible = AdmScaleMonitoringNewVisible_G;

                        trigger OnAction()
                        var
                            BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt";
                        begin
                            BETFNAdmeasProdDvlpmt.CreateAdmeasurement(Rec);
                        end;
                    }
                    action(AdmScaleMonitoring)
                    {
                        Caption = 'Monitoring';
                        ToolTip = 'Monitoring';
                        Image = Approve;
                        RunObject = page "BET FN Admeas Prod Dvlpmt Lt";
                        RunPageLink = "Item No." = field("No.");
                        Visible = AdmScaleMonitoringVisible_G;
                    }
                }
                action(CalcNew)
                {
                    Caption = 'Calculation';
                    ToolTip = 'Calculation';
                    Image = NewSparkle;
                    Visible = CalcNewVisible_G;

                    trigger OnAction()
                    var
                        BETFNCalculationHeader: Record "BET FN Calculation Header";
                    begin
                        BETFNCalculationHeader.Reset();
                        BETFNCalculationHeader.SetCurrentKey("Item No.", Season);
                        BETFNCalculationHeader.SetRange("Item No.", Rec."No.");
                        if not BETFNCalculationHeader.IsEmpty() then
                            exit;

                        BETFNCalculationHeader.Reset();
                        BETFNCalculationHeader.Init();
                        BETFNCalculationHeader.Season := Rec."BET FN Season";
                        BETFNCalculationHeader."Item No." := Rec."No.";
                        BETFNCalculationHeader.Insert(true);
                    end;
                }
                action(Calc)
                {
                    Caption = 'Calculation';
                    ToolTip = 'Calculation';
                    Image = Approve;
                    RunObject = page "BET FN Calculation List";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.", Season);
                    Visible = CalcVisible_G;
                }
                action("Show Picture")
                {
                    Caption = 'Show Picture';
                    ToolTip = 'Show Picture';
                    Image = Picture;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#15365 Pending removal - action will be removed in future.';
                    ObsoleteTag = '24.0';

                    trigger OnAction()
                    begin
                        ;
                    end;
                }
                action(AdvancedTexts)
                {
                    Caption = 'Advanced Texts';
                    ToolTip = 'Advanced Texts';
                    Image = Text;

                    trigger OnAction()
                    var
                        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
                        RecordRef: RecordRef;
                    begin
                        RecordRef.GetTable(Rec);
                        BETFNAdvancedTextMgt.EditAdvancedText(RecordRef, true);
                    end;
                }
            }
            group(Item)
            {
                Caption = 'Item';
                action("Item Card")
                {
                    Caption = 'Item Card';
                    ToolTip = 'Item Card';
                    Image = ViewPage;
                    RunObject = page "Item Card";
                    RunPageLink = "No." = field("No.");
                }
                group(Entries)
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
                    action("Warehouse Entries")
                    {
                        Caption = 'Warehouse Entries';
                        ToolTip = 'Warehouse Entries';
                        Image = Warehouse;
                        RunObject = page "Warehouse Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated, "Package No.", "SIFT Bucket No.");
                    }
                    action("Stock Value Entry")
                    {
                        Caption = 'Stock Value Entry';
                        ToolTip = 'Stock Value Entry';
                        Image = CostLedger;
                        RunObject = page "BET FN Stock Value Entries";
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
                    action("Deducer Entries")
                    {
                        Caption = 'Deducer Entries';
                        ToolTip = 'Deducer Entries';
                        Image = EntriesList;
                        RunObject = page "BET FN Price Mgt Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Entry No.");
                    }
                    action("Sales Bonus Entries")
                    {
                        Caption = 'Sales Bonus Entries';
                        ToolTip = 'Sales Bonus Entries';
                        Image = EntriesList;
                        RunObject = page "BET FN Sales Bonus Entries";
                        RunPageLink = "Item No." = field("No.");
                    }
                }
                group(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;

                    action("Item Statistics")
                    {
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
                            ItemsByLocation: Page "Items by Location";
                        begin
                            ItemsByLocation.SetRecord(Rec);
                            ItemsByLocation.Run();
                        end;
                    }
                    action("Items b&y colours and sizes")
                    {
                        Caption = 'Inventory Matrix';
                        ToolTip = 'Inventory Matrix';
                        Image = ItemTrackingLines;
                        RunObject = page "BET FN Inventory Matrix";
                        RunPageLink = "Item No. Filter" = field("No.");
                        RunPageView = sorting("Item No.", "Size Run", Colour);
                    }
                }
                group("&Item Availability by")
                {
                    Caption = 'Item Availability by';
                    Image = AvailableToPromise;
                    action("<Action5>")
                    {
                        Caption = 'Event';
                        ToolTip = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailabilityFromItem(Rec, "Item Availability Type"::"Event");
                        end;
                    }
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
                    action("BOM Level")
                    {
                        Caption = 'BOM Level';
                        ToolTip = 'BOM Level';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            this.ItemAvailFormsMgt_GC.ShowItemAvailabilityFromItem(Rec, "Item Availability Type"::BOM);
                        end;
                    }
                    separator(Action1117300029)
                    {
                    }
                    action(Calculated)
                    {
                        Caption = 'Calculated';
                        ToolTip = 'Calculated';
                        Image = ItemAvailability;
                        RunObject = page "BET FN Whole Sale Availability";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Colour Code");
                    }
                    action("Item Availibilitymatrix")
                    {
                        Caption = 'Item Availibility Matrix';
                        ToolTip = 'View the availability for an item.';
                        Image = ItemAvailability;

                        trigger OnAction()
                        var
                            BETFNItemAvailabilityMatrix: Page "BET FN Item Availability Mtx";
                        begin
                            Clear(BETFNItemAvailabilityMatrix);
                            BETFNItemAvailabilityMatrix.SetItemNoFilter(Rec."No.");
                            BETFNItemAvailabilityMatrix.RunModal();
                        end;
                    }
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
                    Visible = false;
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
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    ToolTip = 'Dimensions';
                    Image = Dimensions;
                    RunObject = page "Default Dimensions";
                    RunPageLink = "Table ID" = const(27),
                                  "No." = field("No.");
                    ShortcutKey = 'Shift+Ctrl+D';
                    Visible = false;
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
                    Visible = false;
                }
                group("Item Details")
                {
                    Caption = 'Item Details';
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
                    action(Lots)
                    {
                        Caption = 'Lots';
                        ToolTip = 'Lots';
                        Image = Lot;
                        RunObject = page "Item Lot List";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Lot Code");
                    }
                    action("Ident Nos.")
                    {
                        Caption = 'Ident Nos.';
                        ToolTip = 'Ident Nos.';
                        Image = SerialNo;
                        RunObject = page "BET FN Identification Nos Lt";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action(EAN)
                    {
                        Caption = 'EAN';
                        ToolTip = 'EAN';
                        Image = BarCode;
                        RunObject = page "BET FN EAN List";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                        ObsoleteState = Pending;
                        ObsoleteReason = '#38558: replaced by GTIN, switch to the new action immediately.';
                        ObsoleteTag = '26.3';
                        Visible = false;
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
                    action("&Oversizes")
                    {
                        Caption = 'Oversizes';
                        ToolTip = 'Oversizes';
                        Image = Segment;
                        RunObject = page "BET FN Item Oversizes";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Size Run", Size);
                    }
                    action("Retail Actions")
                    {
                        Caption = 'Retail Actions';
                        ToolTip = 'Retail Actions';
                        Image = Action;
                        RunObject = page "BET FN Retail Actions";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", Action);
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
                    action("&Keep in Stock Quantities")
                    {
                        Caption = 'Keep in Stock Quantities';
                        ToolTip = 'Keep in Stock Quantities';
                        Image = SKU;
                        RunObject = page "BET FN Keep In Stock Qty Lt";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Variant Code", "Item No.", "Location Code");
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
                    action("Bin Contents")
                    {
                        Caption = 'Bin Contents';
                        ToolTip = 'Bin Contents.';
                        Image = BinContent;
                        RunObject = page "Bin Content";
                        RunPageLink = "Item No." = field("No.");
                    }
                }
                action(Translations)
                {
                    Caption = 'Translations';
                    ToolTip = 'Translations';
                    Image = Translations;
                    RunObject = page "Item Translations";
                    RunPageLink = "Item No." = field("No.");
                }
                group("Assembly List")
                {
                    Caption = 'Assembly List';
                    Image = BOM;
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
                        Image = "Where-Used";
                        RunObject = page "Where-Used List";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting(Type, "No.");
                    }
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
                    AccessByPermission = tabledata "Sales Discount Access" = R;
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
                action("Sales Bonus")
                {
                    Caption = 'Sales Bonus';
                    ToolTip = 'Sales Bonus';
                    Image = ContractPayment;
                    RunObject = page "BET FN Sales Bonus Item";
                    RunPageLink = Type = const(Item),
                                  Code = field("No.");
                    RunPageView = sorting(Type, Code)
                                  where(Type = const(Item));
                }
                group(Documents)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action(Orders)
                    {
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
                        Caption = 'Return Orders';
                        ToolTip = 'Open the list of ongoing return orders.';
                        Image = ReturnOrder;
                        RunObject = page "Sales Return Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                    }
                }
            }
            group("&Purchases")
            {
                Caption = 'Purchases';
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
                action("Pla&nned Delivery Dates")
                {
                    Caption = 'Planned Delivery Dates';
                    ToolTip = 'Planned Delivery Dates';
                    Image = ChangeDate;

                    trigger OnAction()
                    var
                        BETFNFashionSetup: Record "BET FN Fashion Setup";
                        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                        NoProductPlanDefinedErr: Label 'No Product Plan defined for Season %1.', Comment = '%1';
                    begin
                        BETFNFashionSetup.Get();
                        if BETFNFashionSetup."Current Purchase Season" = '' then
                            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Current Purchase Season"));
                        if not ProdPlan_GT.PlanExistsForItem(Rec, ProdPlan_GT) then
                            Error(NoProductPlanDefinedErr, BETFNFashionSetup."Current Purchase Season")
                        else
                            Page.RunModal(0, ProdPlan_GT);
                    end;
                }
                group("Documents Group")
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action("Purchase Orders")
                    {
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
                        Caption = 'Return Orders';
                        ToolTip = 'Return orders.';
                        Image = ReturnOrder;
                        RunObject = page "Purchase Return Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                    }
                    action(Advices)
                    {
                        Caption = 'Advices';
                        ToolTip = 'Advices';
                        Image = ViewDocumentLine;
                        RunObject = page "BET FN Advice Lines";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);
                    }
                    action("Quality Check Documents")
                    {
                        Caption = 'Quality Checks';
                        ToolTip = 'Quality Checks';
                        Image = Documents;
                        RunObject = page "BET FN Quality Checksum";
                        RunPageLink = "Item No." = field("No.");
                    }
                }
                group("Posted Documents")
                {
                    Caption = 'Posted Documents';
                    Image = PostDocument;
                    action(Shipments)
                    {
                        Caption = 'Shipments';
                        ToolTip = 'Shipments';
                        Image = Shipment;
                        RunObject = page "Posted Purchase Receipt Lines";
                        RunPageLink = "No." = field("No.");
                    }
                    action("Posted Invoices")
                    {
                        Caption = 'Posted Invoices';
                        ToolTip = 'Posted Invoices';
                        Image = PostedTaxInvoice;
                        RunObject = page "Posted Purchase Invoice Lines";
                        RunPageLink = "No." = field("No.");
                        RunPageView = sorting(Type, "No.", "Variant Code");
                    }
                    action("Posted Credit Memos")
                    {
                        Caption = 'Posted Credit Memos';
                        ToolTip = 'Posted Credit Memos';
                        Image = PostedCreditMemo;
                        RunObject = page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = "No." = field("No.");
                    }
                    action("Posted Advices")
                    {
                        Caption = 'Posted Advices';
                        ToolTip = 'Posted Advices';
                        Image = ViewDocumentLine;
                        RunObject = page "BET FN Posted Advice Lines";
                        RunPageLink = "Item No." = field("No.");
                    }
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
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
                action("Create &Variants")
                {
                    Caption = 'Create Variants';
                    ToolTip = 'Create Item Variants';
                    Image = ItemVariant;

                    trigger OnAction()
                    var
                        ItemVariant: Record "Item Variant";
                        BETFNCreateVariantsView: Page "BET FN Create Variants View";
                    begin
                        if Rec."BET FN Identification Nos Type" = Rec."BET FN Identification Nos Type"::Default then begin
                            ItemVariant.Reset();
                            ItemVariant.SetRange(ItemVariant."Item No.", Rec."No.");
                            ItemVariant.FilterGroup(2);
                            Page.RunModal(Page::"Item Variants", ItemVariant);
                        end else begin
                            Clear(BETFNCreateVariantsView);
                            BETFNCreateVariantsView.DefItem(Rec."No.");
                            BETFNCreateVariantsView.RunModal();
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
                    Visible = false;

                    trigger OnAction()
                    var
                        BETFNItemFunctions: Codeunit "BET FN Item Functions";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateEanCardQst: Label 'Create EAN Codes now?';
                    begin
                        if not ConfirmManagement.GetResponse(CreateEanCardQst, false) then
                            exit;
#pragma warning disable AL0432                            
                        BETFNItemFunctions.CreateEANCards_FN(Rec);
#pragma warning restore AL0432
                    end;
                }

                action("Create &GTIN Numbers")
                {
                    ApplicationArea = All;
                    Caption = 'Create GTIN';
                    ToolTip = 'Create GTIN';
                    Image = New;
                    trigger OnAction()
                    var
                        BETFNItemFunctions: Codeunit "BET FN Item Functions";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateGTINCardQst: Label 'Create GTIN Codes now?';
                    begin
                        if not ConfirmManagement.GetResponse(CreateGTINCardQst, false) then
                            exit;

                        BETFNItemFunctions.CreateGTINs(Rec);
                    end;
                }
                action("Create &Lot's")
                {
                    Caption = 'Create Lot''s';
                    ToolTip = 'Create Lot''s';
                    Image = NewLotProperties;

                    trigger OnAction()
                    var
                        BETFNLotMgt: Codeunit "BET FN Lot Mgt";
                    begin
                        BETFNLotMgt.CreateLot(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Model', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref(BETFNExtDocsNew_Promoted; BETFNExtDocsNew)
                {
                }
                actionref(BETFNExtDocs_Promoted; BETFNExtDocs)
                {
                }
#pragma warning disable AL0432

                actionref(ProcessChainNew_Promoted; ProcessChainNew)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Moved to Process Chain';
                    ObsoleteTag = '26.0';
                }
                actionref(ProcessChain_Promoted; ProcessChain)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Moved to Process Chain';
                    ObsoleteTag = '26.0';

                }
#pragma warning restore AL0432
                actionref(PropertiesNew_Promoted; PropertiesNew)
                {
                }
                actionref(Properties_Promoted; Properties)
                {
                }
                actionref(MaterialNew_Promoted; MaterialNew)
                {
                }
                actionref(Material_Promoted; Material)
                {
                }
                actionref(ColourPosNew_Promoted; ColourPosNew)
                {
                }
                actionref(ColourPos_Promoted; ColourPos)
                {
                }
                actionref(ColourMatrixNew_Promoted; ColourMatrixNew)
                {
                }
                actionref(ColourMatrix_Promoted; ColourMatrix)
                {
                }
                actionref(AdmScaleDesignNew_Promoted; AdmScaleDesignNew)
                {
                }
                actionref(AdmScaleDesign_Promoted; AdmScaleDesign)
                {
                }
                actionref(AdmScaleMonitoringNew_Promoted; AdmScaleMonitoringNew)
                {
                }
                actionref(AdmScaleMonitoring_Promoted; AdmScaleMonitoring)
                {
                }
                actionref(CalcNew_Promoted; CalcNew)
                {
                }
#pragma warning disable AL0432
                actionref("Show Picture_Promoted"; "Show Picture")
                {
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.0';
                    ObsoleteReason = 'Action has been obsoleted.';
                }
#pragma warning restore AL0432
                actionref(Calc_Promoted; Calc)
                {
                }
                actionref(AdvancedTexts_Promoted; AdvancedTexts)
                {
                }
            }
            group(Category_Category5)
            {
                Caption = 'Item', Comment = 'Generated from the PromotedActionCategories property index 4.';

                actionref("Item Card_Promoted"; "Item Card")
                {
                }
                actionref("Item Refe&rences_Promoted"; "Item Refe&rences")
                {
                }
            }
            group(Category_Category6)
            {
                Caption = 'Export', Comment = 'Generated from the PromotedActionCategories property index 5.';
            }
        }
    }


    trigger OnAfterGetRecord()
    begin


        SetActionsVisible(Rec);
    end;

    protected var
        ProdPlan_GT: Record "BET FN Product Planning";
        ItemAvailFormsMgt_GC: Codeunit "Item Availability Forms Mgt";
        AdmScaleDesignNewVisible_G: Boolean;
        AdmScaleDesignVisible_G: Boolean;
        AdmScaleMonitoringNewVisible_G: Boolean;
        AdmScaleMonitoringVisible_G: Boolean;
#pragma warning disable AA0137
        [Obsolete('Pending removal. Unused var', '25.1')]
        BOMNewVisible_G: Boolean;
        [Obsolete('Pending removal. Unused var', '25.1')]
        BOMVisible_G: Boolean;
#pragma warning restore AA0137
        CalcNewVisible_G: Boolean;
        CalcVisible_G: Boolean;
        ColourMatrixNewVisible_G: Boolean;
        ColourMatrixVisible_G: Boolean;
        ColourPosNewVisible_G: Boolean;
        ColourPosVisible_G: Boolean;
        ExtDocsNewVisible_G: Boolean;
        ExtDocsVisible_G: Boolean;
        MaterialNewVisible_G: Boolean;
        MaterialVisible_G: Boolean;

        PropertiesNewVisible_G: Boolean;
        PropertiesVisible_G: Boolean;
#pragma warning disable AA0137
        [Obsolete('Pending removal. Unused var', '25.1')]
        RoutingNewVisible_G: Boolean;
        [Obsolete('Pending removal. Unused var', '25.1')]
        RoutingVisible_G: Boolean;
#pragma warning restore AA0137
        [Obsolete('Not Used', '25.2')]
        DimCaption_G: array[10] of Text[30];

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        CheckLicence();

        ItemCategoryCodeVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"BET FN Item Category Card FN");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Model List");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Model List");
    end;

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Code[80].</returns>
    procedure GetSelectionFilter(): Code[80]
    var
        Item_L: Record Item;
        More: Boolean;
        FirstItem: Code[30];
        LastItem: Code[30];
        SelectionFilter: Code[250];
        ItemCount: Integer;
    begin
        SelectionFilter := '';
        CurrPage.SetSelectionFilter(Item_L);
        ItemCount := Item_L.Count();
        if ItemCount > 0 then begin
            Item_L.Find('-');
            while ItemCount > 0 do begin
                ItemCount := ItemCount - 1;
                Item_L.MarkedOnly(false);
                FirstItem := Item_L."No.";
                LastItem := FirstItem;
                More := (ItemCount > 0);
                while More do
                    if Item_L.Next() = 0 then
                        More := false
                    else
                        if not Item_L.Mark() then
                            More := false
                        else begin
                            LastItem := Item_L."No.";
                            ItemCount := ItemCount - 1;
                            if ItemCount = 0 then
                                More := false;
                        end;
                if SelectionFilter <> '' then
                    SelectionFilter := CopyStr(SelectionFilter + '|', 1, MaxStrLen(SelectionFilter));
                if FirstItem = LastItem then
                    SelectionFilter := CopyStr(SelectionFilter + FirstItem, 1, MaxStrLen(SelectionFilter))
                else
                    SelectionFilter := CopyStr(SelectionFilter + FirstItem + '..' + LastItem, 1, MaxStrLen(SelectionFilter));
                if ItemCount > 0 then begin
                    Item_L.MarkedOnly(true);
                    Item_L.Next();
                end;
            end;
        end;
        exit(CopyStr(SelectionFilter, 1, 80));
    end;

    /// <summary>
    /// SetSelection.
    /// </summary>
    /// <param name="Item_P">VAR Record Item.</param>
    procedure SetSelection(var Item_P: Record Item)
    begin
        CurrPage.SetSelectionFilter(Item_P);
    end;

    /// <summary>
    /// ShowDim_FN.
    /// </summary>
    [Obsolete('Not Used', '25.2')]

    procedure ShowDim_FN()
    var
        BETFNFashionDimensions: Record "BET FN Fashion Dimensions";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Reset();
        BETFNFashionSetup.Get();
        if BETFNFashionSetup.FDim1 <> '' then begin
            BETFNFashionDimensions.Get(BETFNFashionSetup.FDim1);
            if BETFNFashionDimensions.Name <> '' then
                DimCaption_G[1] := CopyStr('12,' + BETFNFashionDimensions.Name + ',1', 1, MaxStrLen(DimCaption_G[1]))
            else
                DimCaption_G[1] := '12,' + BETFNFashionSetup.FDim1 + ',1'
        end else
            DimCaption_G[1] := '12,' + 'Dimension 1' + ',1';

        if BETFNFashionSetup.FDim2 <> '' then begin
            BETFNFashionDimensions.Get(BETFNFashionSetup.FDim2);
            if BETFNFashionDimensions.Name <> '' then
                DimCaption_G[2] := CopyStr('12,' + BETFNFashionDimensions.Name + ',1', 1, MaxStrLen(DimCaption_G[2]))
            else
                DimCaption_G[2] := '12,' + BETFNFashionSetup.FDim2 + ',1'
        end else
            DimCaption_G[2] := '12,' + 'Dimension 2' + ',1';

        if BETFNFashionSetup.FDim3 <> '' then begin
            BETFNFashionDimensions.Get(BETFNFashionSetup.FDim3);
            if BETFNFashionDimensions.Name <> '' then
                DimCaption_G[3] := CopyStr('12,' + BETFNFashionDimensions.Name + ',1', 1, MaxStrLen(DimCaption_G[3]))
            else
                DimCaption_G[3] := '12,' + BETFNFashionSetup.FDim3 + ',1'
        end else
            DimCaption_G[3] := '12,' + 'Dimension 3' + ',1';

        if BETFNFashionSetup.FDim4 <> '' then begin
            BETFNFashionDimensions.Get(BETFNFashionSetup.FDim4);
            if BETFNFashionDimensions.Name <> '' then
                DimCaption_G[4] := CopyStr('12,' + BETFNFashionDimensions.Name + ',1', 1, MaxStrLen(DimCaption_G[4]))
            else
                DimCaption_G[4] := '12,' + BETFNFashionSetup.FDim4 + ',1'
        end else
            DimCaption_G[4] := '12,' + 'Dimension 4' + ',1';

        if BETFNFashionSetup.FDim5 <> '' then begin
            BETFNFashionDimensions.Get(BETFNFashionSetup.FDim5);
            if BETFNFashionDimensions.Name <> '' then
                DimCaption_G[5] := CopyStr('12,' + BETFNFashionDimensions.Name + ',1', 1, MaxStrLen(DimCaption_G[5]))
            else
                DimCaption_G[5] := '12,' + BETFNFashionSetup.FDim5 + ',1'
        end else
            DimCaption_G[5] := '12,' + 'Dimension 5' + ',1';

        if BETFNFashionSetup.FDim6 <> '' then begin
            BETFNFashionDimensions.Get(BETFNFashionSetup.FDim6);
            if BETFNFashionDimensions.Name <> '' then
                DimCaption_G[6] := CopyStr('12,' + BETFNFashionDimensions.Name + ',1', 1, MaxStrLen(DimCaption_G[6]))
            else
                DimCaption_G[6] := '12,' + BETFNFashionSetup.FDim6 + ',1'
        end else
            DimCaption_G[6] := '12,' + 'Dimension 6' + ',1';

        if BETFNFashionSetup.FDim7 <> '' then begin
            BETFNFashionDimensions.Get(BETFNFashionSetup.FDim7);
            if BETFNFashionDimensions.Name <> '' then
                DimCaption_G[7] := CopyStr('12,' + BETFNFashionDimensions.Name + ',1', 1, MaxStrLen(DimCaption_G[7]))
            else
                DimCaption_G[7] := '12,' + BETFNFashionSetup.FDim7 + ',1'
        end else
            DimCaption_G[7] := '12,' + 'Dimension 7' + ',1';

        if BETFNFashionSetup.FDim8 <> '' then begin
            BETFNFashionDimensions.Get(BETFNFashionSetup.FDim8);
            if BETFNFashionDimensions.Name <> '' then
                DimCaption_G[8] := CopyStr('12,' + BETFNFashionDimensions.Name + ',1', 1, MaxStrLen(DimCaption_G[8]))
            else
                DimCaption_G[8] := '12,' + BETFNFashionSetup.FDim8 + ',1'
        end else
            DimCaption_G[8] := '12,' + 'Dimension 8' + ',1';

        if BETFNFashionSetup.FDim9 <> '' then begin
            BETFNFashionDimensions.Get(BETFNFashionSetup.FDim9);
            if BETFNFashionDimensions.Name <> '' then
                DimCaption_G[9] := CopyStr('12,' + BETFNFashionDimensions.Name + ',1', 1, MaxStrLen(DimCaption_G[9]))
            else
                DimCaption_G[9] := '12,' + BETFNFashionSetup.FDim9 + ',1'
        end else
            DimCaption_G[9] := '12,' + 'Dimension 9' + ',1';

        if BETFNFashionSetup.FDim10 <> '' then begin
            BETFNFashionDimensions.Get(BETFNFashionSetup.FDim10);
            if BETFNFashionDimensions.Name <> '' then
                DimCaption_G[10] := CopyStr('12,' + BETFNFashionDimensions.Name + ',1', 1, MaxStrLen(DimCaption_G[10]))
            else
                DimCaption_G[10] := '12,' + BETFNFashionSetup.FDim10 + ',1'
        end else
            DimCaption_G[10] := '12,' + 'Dimension 10' + ',1';
    end;

    /// <summary>
    /// FashionGetSelectionFilter.
    /// </summary>
    /// <param name="Item_P">VAR Record Item.</param>
    procedure FashionGetSelectionFilter(var Item_P: Record Item)
    begin
        CurrPage.SetSelectionFilter(Item_P);
    end;

    /// <summary>
    /// SetActionsVisible.
    /// </summary>
    /// <param name="Item_P">Record Item.</param>
    procedure SetActionsVisible(Item_P: Record Item)
    var
        BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt";
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
        BETFNCalculationHeader: Record "BET FN Calculation Header";
        BETFNColourPosition: Record "BET FN Colour Position";
        BETFNColourPositionMatrix: Record "BET FN Colour Position Matrix";
        BETFNModelProperty: Record "BET FN Model Property";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        RecordRef: RecordRef;
    begin
        // [fashion-documents]...
        RecordRef.GetTable(Rec);
        if BETFNFashionDocumentMgt.HasDocument(RecordRef) then begin
            ExtDocsNewVisible_G := false;
            ExtDocsVisible_G := true;
        end else begin
            ExtDocsNewVisible_G := true;
            ExtDocsVisible_G := false;
        end;
        // ..[fashion-documents]

        BETFNModelProperty.Reset();
        BETFNModelProperty.SetCurrentKey("Item No.", "Line No.");
        BETFNModelProperty.SetRange("Item No.", Item_P."No.");
        if BETFNModelProperty.IsEmpty() then begin
            PropertiesNewVisible_G := true;
            PropertiesVisible_G := false;
        end else begin
            PropertiesNewVisible_G := false;
            PropertiesVisible_G := true;
        end;

        if Item_P."BET FN Main Material" = '' then begin
            MaterialNewVisible_G := true;
            MaterialVisible_G := false;
        end else begin
            MaterialNewVisible_G := false;
            MaterialVisible_G := true;
        end;

        BETFNColourPosition.Reset();
        BETFNColourPosition.SetCurrentKey("Item No.", "Colour Position");
        BETFNColourPosition.SetRange("Item No.", Item_P."No.");
        if BETFNColourPosition.IsEmpty() then begin
            ColourPosNewVisible_G := true;
            ColourPosVisible_G := false;
        end else begin
            ColourPosNewVisible_G := false;
            ColourPosVisible_G := true;
        end;

        BETFNColourPositionMatrix.Reset();
        BETFNColourPositionMatrix.SetCurrentKey("Item No.", Colour, "Line No.");
        BETFNColourPositionMatrix.SetRange("Item No.", Item_P."No.");
        if BETFNColourPositionMatrix.IsEmpty() then begin
            ColourMatrixNewVisible_G := true;
            ColourMatrixVisible_G := false;
        end else begin
            ColourMatrixNewVisible_G := false;
            ColourMatrixVisible_G := true;
        end;

        BETFNAdmeasurementScale.Reset();
        BETFNAdmeasurementScale.SetRange("Item No.", Item_P."No.");
        if BETFNAdmeasurementScale.IsEmpty() then begin
            AdmScaleDesignNewVisible_G := true;
            AdmScaleDesignVisible_G := false;
        end else begin
            AdmScaleDesignNewVisible_G := false;
            AdmScaleDesignVisible_G := true;
        end;

        BETFNAdmeasProdDvlpmt.Reset();
        BETFNAdmeasProdDvlpmt.SetRange("Item No.", Item_P."No.");
        if BETFNAdmeasProdDvlpmt.IsEmpty() then begin
            AdmScaleMonitoringNewVisible_G := true;
            AdmScaleMonitoringVisible_G := false;
        end else begin
            AdmScaleMonitoringNewVisible_G := false;
            AdmScaleMonitoringVisible_G := true;
        end;

        BETFNCalculationHeader.Reset();
        BETFNCalculationHeader.SetRange("Item No.", Item_P."No.");
        if BETFNCalculationHeader.IsEmpty() then begin
            CalcNewVisible_G := true;
            CalcVisible_G := false;
        end else begin
            CalcNewVisible_G := false;
            CalcVisible_G := true;
        end;
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
        ItemCategoryCodeVisible: Boolean;

    protected var
        [Obsolete('#37157 Pending removal - not needed anymore (29.0)', '26.0')]
#pragma warning disable AA0137
        ProcessChainNewVisible_G: Boolean;

        [Obsolete('#37157 Pending removal - not needed anymore (29.0)', '26.0')]
        ProcessChainVisible_G: Boolean;
#pragma warning restore AA0137
}

