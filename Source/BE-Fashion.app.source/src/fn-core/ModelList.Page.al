page 5138689 "Model List"
{
    // Fashion TB (Textbausteine)
    // BEDAV DAN 15.04.2014 Anpassung für FDOC
    // BEDAV LT 02.03.16 Lagerplatzinhalte
    // BEDAV DAN 11.11.16 Bild umgestellt auf Page Item Picture Part
    // beterna DAN 27.07.17 #896 Überarbeitung FN-Dokumentverwaltung - Anzeige Artikel- oder Farbbild
    // beterna KWE 26.07.2019 - Create &EAN Numbers.OnAction() ItemFunctions_LC verwendet
    // beterna SKe 24.02.2020 "Attachment Preview Part", auskommentiert -> Client stürzt in AL ab

    Caption = 'Model List';
    CardPageID = "Model Card";
    Editable = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Model,Item,Export';
    SourceTable = Item;
    SourceTableView = WHERE(Ingredient = CONST(false),
                            "Item Type" = CONST(Production));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                FreezeColumn = Description;
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("No. 2"; "No. 2")
                {
                    Visible = false;
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                    Visible = false;
                }
                field(Brand; Brand)
                {
                }
                field("Brand Description"; "Brand Description")
                {
                }
                field(Collection; Collection)
                {
                }
                field("Collection Description"; "Collection Description")
                {
                }
                field("Model Status"; "Model Status")
                {
                    Visible = false;
                }
                field("Division Description"; "Division Description")
                {
                }
                field(Division; Division)
                {
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                }
                field("Main Waregroup Description"; "Main Waregroup Description")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Item Category Description"; "Item Category Description")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field(Season; Season)
                {
                }
                field("Routing No."; "Routing No.")
                {
                    Visible = false;
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                }
                field("Costing Method"; "Costing Method")
                {
                    Visible = false;
                }
                field("Cost is Adjusted"; "Cost is Adjusted")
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
                field("Tariff No."; "Tariff No.")
                {
                }
                field("Country/Region of Origin Code"; "Country/Region of Origin Code")
                {
                }
                field("Country/Region Purchased Code"; "Country/Region Purchased Code")
                {
                }
                field("Gross Weight"; "Gross Weight")
                {
                }
                field("Net Weight"; "Net Weight")
                {
                }
                field("Production BOM No."; "Production BOM No.")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control1901181707; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("No.");
                // Visible = (NOT ShowColourPicture_G);
            }
            // part(AttachmentPreviewPart; "Attachment Preview Part")
            // {
            //     Caption = 'Preview';
            //     Provider = Control1905559407;
            //     SubPageLink = "Item Filter" = FIELD("Item No."),
            //                   "Colour Filter" = FIELD("Colour Code");
            //     Visible = ShowColourPicture_G;
            // }
            part(Control1905559407; "Model Assigned Colours FactBox")
            {
                SubPageLink = "Item No." = FIELD("No.");
                Visible = true;
            }
            part(Control1905559507; "Model Variants FactBox")
            {
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part("Quality Checks"; "Quality Check Overview Factbox")
            {
                Caption = 'Quality Checks';
                SubPageLink = "Item No." = FIELD("No.");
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
            group(Model)
            {
                Caption = 'Model';
                action(ExtDocsNew)
                {
                    Caption = 'External Documents';
                    Image = NewSparkle;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = ExtDocsNewVisible_G;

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
                action(ExtDocs)
                {
                    Caption = 'External Documents';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = ExtDocsVisible_G;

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
                action(ProcessChainNew)
                {
                    Caption = 'Process Chain';
                    Image = NewSparkle;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = ProcessChainNewVisible_G;

                    trigger OnAction()
                    var
                        ProcessChainHeader_LT: Record "Process Chain Header";
                    begin
                        ProcessChainHeader_LT.Reset();
                        ProcessChainHeader_LT.SetCurrentKey("Item No.");
                        ProcessChainHeader_LT.SetRange("Item No.", "No.");
                        if not ProcessChainHeader_LT.FindFirst() then begin
                            ProcessChainHeader_LT.Init();
                            ProcessChainHeader_LT."No." := '';
                            ProcessChainHeader_LT."Item No." := "No.";
                            ProcessChainHeader_LT.Insert(true);
                        end;
                        Commit();
                        Page.RunModal(Page::"Process Chain List", ProcessChainHeader_LT);
                    end;
                }
                action(ProcessChain)
                {
                    Caption = 'Process Chain';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Process Chain List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    Visible = ProcessChainVisible_G;
                }
                action(PropertiesNew)
                {
                    Caption = 'Properties';
                    Image = NewSparkle;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Model Property";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Line No.");
                    Visible = PropertiesNewVisible_G;
                }
                action(Properties)
                {
                    Caption = 'Properties';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Model Property";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Line No.");
                    Visible = PropertiesVisible_G;
                }
                action(MaterialNew)
                {
                    Caption = 'Main Material';
                    Image = NewSparkle;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = MaterialNewVisible_G;

                    trigger OnAction()
                    begin
                        TestField("Main Material");
                    end;
                }
                action(Material)
                {
                    Caption = 'Main Material';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Material Card";
                    RunPageLink = Code = FIELD("Main Material");
                    Visible = MaterialVisible_G;
                }
                group("Colour Matrix")
                {
                    Caption = 'Colour Matrix';
                    Image = Category;
                    action(ColourPosNew)
                    {
                        Caption = 'Colour Positions';
                        Image = NewSparkle;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "Colour Position";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Colour Position");
                        Visible = ColourPosnewVisible_G;
                    }
                    action(ColourPos)
                    {
                        Caption = 'Colour Positions';
                        Image = Approve;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "Colour Position";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Colour Position");
                        Visible = ColourPosVisible_G;
                    }
                    action(ColourMatrixNew)
                    {
                        Caption = 'Colour Matrix';
                        Image = NewSparkle;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "Colour Position Matrix";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Colour, "Line No.");
                        Visible = ColourMatrixNewVisible_G;
                    }
                    action(ColourMatrix)
                    {
                        Caption = 'Colour Matrix';
                        Image = Approve;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "Colour Position Matrix";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Colour, "Line No.");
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
                        Image = NewSparkle;
                        Promoted = true;
                        PromotedCategory = Category4;
                        Visible = AdmScaleDesignNewVisible_G;

                        trigger OnAction()
                        var
                            AdmScale_LT: Record "Admeasurement Scale";
                            SizeRunsAssi_LT: Record "Size Runs Assigned";
                        begin
                            SizeRunsAssi_LT.Reset();
                            SizeRunsAssi_LT.SetCurrentKey("Item No.");
                            SizeRunsAssi_LT.SetRange("Item No.", "No.");
                            if not SizeRunsAssi_LT.IsEmpty() then;

                            AdmScale_LT.Reset();
                            AdmScale_LT.SetRange("Item No.", "No.");
                            if AdmScale_LT.IsEmpty() then
                                AdmScale_LT.CreateAdmeasurement(Rec);
                        end;
                    }
                    action(AdmScaleDesign)
                    {
                        Caption = 'Design';
                        Image = Approve;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "Admeasurement Scale List";
                        RunPageLink = "Item No." = FIELD("No.");
                        Visible = AdmScaleDesignVisible_G;
                    }
                    action(AdmScaleMonitoringNew)
                    {
                        Caption = 'Monitoring';
                        Image = NewSparkle;
                        Promoted = true;
                        PromotedCategory = Category4;
                        Visible = AdmScaleMonitoringNewVisible_G;

                        trigger OnAction()
                        var
                            AdmeasProdDevelopm_LT: Record "Admeas. Prod. Development";
                        begin
                            AdmeasProdDevelopm_LT.CreateAdmeasurement(Rec);
                        end;
                    }
                    action(AdmScaleMonitoring)
                    {
                        Caption = 'Monitoring';
                        Image = Approve;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "Admeas. Prod. Development List";
                        RunPageLink = "Item No." = FIELD("No.");
                        Visible = AdmScaleMonitoringVisible_G;
                    }
                }
                action(CalcNew)
                {
                    Caption = 'Calculation';
                    Image = NewSparkle;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = CalcNewVisible_G;

                    trigger OnAction()
                    var
                        CalcHead_LT: Record "Calculation Header";
                    begin
                        CalcHead_LT.Reset();
                        CalcHead_LT.SetCurrentKey("Item No.", Season);
                        CalcHead_LT.SetRange("Item No.", "No.");
                        if not CalcHead_LT.IsEmpty() then
                            exit;

                        CalcHead_LT.Reset();
                        CalcHead_LT.Init();
                        CalcHead_LT.Season := Season;
                        CalcHead_LT."Item No." := "No.";
                        CalcHead_LT.Insert(true);
                    end;
                }
                action(Calc)
                {
                    Caption = '&Calculation';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Calculation List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", Season);
                    Visible = CalcVisible_G;
                }
                action("Show Picture")
                {
                    Caption = 'Show Picture';
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Model Picture";
                    RunPageLink = "No." = FIELD("No.");
                }
                action(AdvancedTexts)
                {
                    Caption = 'Advanced Texts';
                    Image = Text;
                    Promoted = true;
                    PromotedCategory = Category4;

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
            group(Item)
            {
                Caption = 'Item';
                action("Item Card")
                {
                    Caption = 'Item Card';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("No.");
                }
                group(Entries)
                {
                    Caption = 'Entries';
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
                    action("Warehouse Entries")
                    {
                        Caption = 'Warehouse Entries';
                        Image = Warehouse;
                        RunObject = Page "Warehouse Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Location Code", "Variant Code", "Bin Type Code", "Unit of Measure Code", "Lot No.", "Serial No.", Dedicated);
                    }
                    action("Stock Value Entry")
                    {
                        Caption = 'Stock Value Entry';
                        Image = CostLedger;
                        RunObject = Page "Stock Value Entries";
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
                    action("Deducer Entries")
                    {
                        Caption = 'Deducer Entries';
                        Image = EntriesList;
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
                }
                group(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Action1117300024)
                    {
                        Caption = 'Statistics';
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
                            ItemsByLocation: Page "Items by Location";
                        begin
                            ItemsByLocation.SetRecord(Rec);
                            ItemsByLocation.Run();
                        end;
                    }
                    action("Items b&y colours and sizes")
                    {
                        Caption = 'Items b&y colours and sizes';
                        Image = ItemTrackingLines;
                        RunObject = Page "Inventory Matrix";
                        RunPageLink = "Item No. Filter" = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Size Run", Colour);
                    }
                }
                group("&Item Availability by")
                {
                    Caption = '&Item Availability by';
                    Image = AvailableToPromise;
                    action("<Action5>")
                    {
                        Caption = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailFormsMgt_GC.ByEvent());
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
                    action("BOM Level")
                    {
                        Caption = 'BOM Level';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailFormsMgt_GC.ByBOM());
                        end;
                    }
                    action(Timeline)
                    {
                        Caption = 'Timeline';

                        trigger OnAction()
                        begin
                            ShowTimelineFromItem(Rec);
                        end;
                    }
                    separator(Action1117300029)
                    {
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
                        Image = ItemAvailability;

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
                action("&Bin Contents")
                {
                    Caption = '&Bin Contents';
                    Image = BinContent;
                    RunObject = Page "Item Bin Contents";
                    RunPageLink = "Item No." = FIELD("No."),
                                  "Unit of Measure Code" = FIELD("Base Unit of Measure");
                    RunPageView = SORTING("Item No.");
                    Visible = false;
                }
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Item),
                                  "No." = FIELD("No.");
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    RunObject = Page "Default Dimensions";
                    RunPageLink = "Table ID" = CONST(27),
                                  "No." = FIELD("No.");
                    ShortCutKey = 'Shift+Ctrl+D';
                    Visible = false;
                }
                action("&Picture")
                {
                    Caption = '&Picture';
                    RunObject = Page "Item Picture";
                    RunPageLink = "No." = FIELD("No."),
                                  "Date Filter" = FIELD("Date Filter"),
                                  "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                  "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                  "Location Filter" = FIELD("Location Filter"),
                                  "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                  "Variant Filter" = FIELD("Variant Filter");
                    Visible = false;
                }
                group("Item Details")
                {
                    Caption = 'Item Details';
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
                    action(Lots)
                    {
                        Caption = 'Lots';
                        RunObject = Page "Lot List";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Lot Code");
                    }
                    action("Ident Nos.")
                    {
                        Caption = 'Ident Nos.';
                        Image = SerialNo;
                        RunObject = Page "Ident Numbers List";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action(EAN)
                    {
                        Caption = 'EAN';
                        Image = BarCode;
                        RunObject = Page "EAN List";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("&Oversizes")
                    {
                        Caption = '&Oversizes';
                        Image = Segment;
                        RunObject = Page "Item Oversizes";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Size Run", Size);
                    }
                    action("Retail Actions")
                    {
                        Caption = 'Retail Actions';
                        RunObject = Page "Retail Actions";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Action);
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
                    action("&Keep in Stock Quantities")
                    {
                        Caption = '&Keep in Stock Quantities';
                        Image = SKU;
                        RunObject = Page "Keep in Stock Quantity List";
                        RunPageLink = "Variant Code" = FIELD("No.");
                        RunPageView = SORTING("Variant Code", "Item No.", "Location Code");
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
                    action(Action5079203)
                    {
                        Caption = '&Bin Contents';
                        Image = BinContent;
                        RunObject = Page "Bin Content";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                }
                action(Translations)
                {
                    Caption = 'Translations';
                    Image = Translations;
                    RunObject = Page "Item Translations";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                group("Assembly List")
                {
                    Caption = 'Assembly List';
                    Image = BOM;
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
                        RunObject = Page "Where-Used List";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.");
                    }
                }
                action(Identifiers)
                {
                    Caption = 'Identifiers';
                    Image = BarCode;
                    RunObject = Page "Item Identifiers";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Variant Code", "Unit of Measure Code");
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
                    Promoted = true;
                    PromotedCategory = Category5;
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
                action("Sales Bonus")
                {
                    Caption = 'Sales Bonus';
                    Image = ContractPayment;
                    RunObject = Page "Sales Bonus Item";
                    RunPageLink = Type = CONST(Item),
                                  Code = FIELD("No.");
                    RunPageView = SORTING(Type, Code)
                                  WHERE(Type = CONST(Item));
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
                    }
                }
            }
            group("&Purchases")
            {
                Caption = '&Purchases';
                action("Ven&dors")
                {
                    Caption = 'Ven&dors';
                    Image = Vendor;
                    RunObject = Page "Item Vendor Catalog";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Action1117300087)
                {
                    Caption = 'Prices';
                    Image = SalesPrices;
                    RunObject = Page "Purchase Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Action1117300088)
                {
                    Caption = 'Line Discounts';
                    Image = LineDiscount;
                    RunObject = Page "Purchase Line Discounts";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Pla&nned Delivery Dates")
                {
                    Caption = 'Pla&nned Delivery Dates';
                    Image = ChangeDate;

                    trigger OnAction()
                    var
                        FashionSetup_LT: Record "Fashion Setup";
                        NoProductPlanDefinedErr: Label 'No Product Plan defined for Season %1.', Comment = '%1';
                    begin
                        FashionSetup_LT.Get();
                        FashionSetup_LT.TestField("Current Purchase Season");
                        if not ProdPlan_GT.PlanExistsForItem(Rec, ProdPlan_GT) then
                            Error(NoProductPlanDefinedErr, FashionSetup_LT."Current Purchase Season")
                        else
                            Page.RunModal(0, ProdPlan_GT);
                    end;
                }
                group(Action1117300091)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action(Action1117300092)
                    {
                        Caption = 'Orders';
                        Image = Document;
                        RunObject = Page "Purchase Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action(Action1117300093)
                    {
                        Caption = 'Return Orders';
                        Image = ReturnOrder;
                        RunObject = Page "Purchase Return Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action(Advices)
                    {
                        Caption = 'Advices';
                        Image = ViewDocumentLine;
                        RunObject = Page "Advice Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);
                    }
                    action("Quality Check Documents")
                    {
                        Caption = 'Quality Check Documents';
                        Image = Documents;
                        RunObject = Page "Quality Checks";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                }
                group("Posted Documents")
                {
                    Caption = 'Posted Documents';
                    Image = PostDocument;
                    action(Shipments)
                    {
                        Caption = 'Shipments';
                        RunObject = Page "Posted Purchase Receipt Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.", "Qty. Rcd. Not Invoiced", "Posting Date");
                    }
                    action("Posted Invoices")
                    {
                        Caption = 'Posted Invoices';
                        RunObject = Page "Posted Purchase Invoice Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.", "Variant Code");
                    }
                    action("Posted Credit Memos")
                    {
                        Caption = 'Posted Credit Memos';
                        RunObject = Page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING("No.", Colour, "Size Run", Size, "Posting Date");
                    }
                    action("Posted Advices")
                    {
                        Caption = 'Posted Advices';
                        Image = ViewDocumentLine;
                        RunObject = Page "Posted Advice Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);
                    }
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("C&opy Item")
                {
                    Caption = 'C&opy Item';
                    Image = ItemSubstitution;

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
                action("Create &Variants")
                {
                    Caption = 'Create &Variants';
                    Image = ItemVariant;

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
                action("Create &Lot's")
                {
                    Caption = 'Create &Lot''s';
                    Image = NewLotProperties;

                    trigger OnAction()
                    var
                        LotMgt_LC: Codeunit "Lot Mgt.";
                    begin
                        // BEDAV USC 24.05.16...
                        LotMgt_LC.CreateLot(Rec);
                        // ...BEDAV USC 24.05.16
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        // // beterna DAN 27.07.17..
        // CalcFields("No. of Colours");
        // ShowColourPicture_G := "No. of Colours" <> 0;
        // // ..beterna DAN 27.07.17
    end;

    trigger OnAfterGetRecord()
    begin
        ShowDim_FN();
        SetActionsVisible(Rec);
    end;

    trigger OnOpenPage()
    begin
        // CurrPage.AttachmentPreviewPart.Page.SetFlowFilterMode(true); // beterna DAN 27.07.17
    end;

    var
        ProdPlan_GT: Record "Product Planning";
        ItemAvailFormsMgt_GC: Codeunit "Item Availability Forms Mgt";
        DimCaption_G: array[10] of Text[30];
        [InDataSet]
        ExtDocsNewVisible_G: Boolean;
        [InDataSet]
        ExtDocsVisible_G: Boolean;
        [InDataSet]
        ProcessChainNewVisible_G: Boolean;
        [InDataSet]
        ProcessChainVisible_G: Boolean;
        [InDataSet]
        PropertiesNewVisible_G: Boolean;
        [InDataSet]
        PropertiesVisible_G: Boolean;
        [InDataSet]
        MaterialNewVisible_G: Boolean;
        [InDataSet]
        MaterialVisible_G: Boolean;
        [InDataSet]
        ColourPosNewVisible_G: Boolean;
        [InDataSet]
        ColourPosVisible_G: Boolean;
        [InDataSet]
        ColourMatrixNewVisible_G: Boolean;
        [InDataSet]
        ColourMatrixVisible_G: Boolean;
        [InDataSet]
        AdmScaleDesignNewVisible_G: Boolean;
        [InDataSet]
        AdmScaleDesignVisible_G: Boolean;
        [InDataSet]
        AdmScaleMonitoringNewVisible_G: Boolean;
        [InDataSet]
        AdmScaleMonitoringVisible_G: Boolean;
        [InDataSet]
        CalcNewVisible_G: Boolean;
        [InDataSet]
        CalcVisible_G: Boolean;
        [InDataSet]
        RoutingNewVisible_G: Boolean;
        [InDataSet]
        RoutingVisible_G: Boolean;
        [InDataSet]
        BOMNewVisible_G: Boolean;
        [InDataSet]
        BOMVisible_G: Boolean;
    // ShowColourPicture_G: Boolean;

    [Scope('OnPrem')]
    procedure GetSelectionFilter(): Code[80]
    var
        Item_LT: Record Item;
        FirstItem: Code[30];
        LastItem: Code[30];
        SelectionFilter: Code[250];
        ItemCount: Integer;
        More: Boolean;
    begin
        CurrPage.SetSelectionFilter(Item_LT);
        ItemCount := Item_LT.Count();
        if ItemCount > 0 then begin
            Item_LT.Find('-');
            while ItemCount > 0 do begin
                ItemCount := ItemCount - 1;
                Item_LT.MarkedOnly(false);
                FirstItem := Item_LT."No.";
                LastItem := FirstItem;
                More := (ItemCount > 0);
                while More do
                    if Item_LT.Next() = 0 then
                        More := false
                    else
                        if not Item_LT.Mark() then
                            More := false
                        else begin
                            LastItem := Item_LT."No.";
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
                    Item_LT.MarkedOnly(true);
                    Item_LT.Next();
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

    [Scope('OnPrem')]
    procedure SetActionsVisible(Item_PT: Record Item)
    var
        ProcessChainHeader_LT: Record "Process Chain Header";
        ModelProperty_LT: Record "Model Property";
        ColourPosition_LT: Record "Colour Position";
        ColourPositionMatrix_LT: Record "Colour Position Matrix";
        AdmeasurementScale_LT: Record "Admeasurement Scale";
        AdmeasProdDevelopm_LT: Record "Admeas. Prod. Development";
        CalcHead_LT: Record "Calculation Header";
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
        RecRef_LRR: RecordRef;
    begin
        // Fashion FDOC...
        RecRef_LRR.GetTable(Rec);
        if FashionDocumentMgt_LC.CheckHasDocument(RecRef_LRR) then begin
            ExtDocsNewVisible_G := false;
            ExtDocsVisible_G := true;
        end else begin
            ExtDocsNewVisible_G := true;
            ExtDocsVisible_G := false;
        end;
        // ..Fashion FDOC

        // Lieferkette
        ProcessChainHeader_LT.Reset();
        ProcessChainHeader_LT.SetCurrentKey("Item No.");
        ProcessChainHeader_LT.SetRange("Item No.", "No.");
        if ProcessChainHeader_LT.IsEmpty() then begin
            ProcessChainNewVisible_G := true;
            ProcessChainVisible_G := false;
        end else begin
            ProcessChainNewVisible_G := false;
            ProcessChainVisible_G := true;
        end;


        // Eigenschaften
        ModelProperty_LT.Reset();
        ModelProperty_LT.SetCurrentKey("Item No.", "Line No.");
        ModelProperty_LT.SetRange("Item No.", Item_PT."No.");
        if ModelProperty_LT.IsEmpty() then begin
            PropertiesNewVisible_G := true;
            PropertiesVisible_G := false;
        end else begin
            PropertiesNewVisible_G := false;
            PropertiesVisible_G := true;
        end;

        // Material
        if Item_PT."Main Material" = '' then begin
            MaterialNewVisible_G := true;
            MaterialVisible_G := false;
        end else begin
            MaterialNewVisible_G := false;
            MaterialVisible_G := true;
        end;

        // Farbpositionen
        ColourPosition_LT.Reset();
        ColourPosition_LT.SetCurrentKey("Item No.", "Colour Position");
        ColourPosition_LT.SetRange("Item No.", Item_PT."No.");
        if ColourPosition_LT.IsEmpty() then begin
            ColourPosNewVisible_G := true;
            ColourPosVisible_G := false;
        end else begin
            ColourPosNewVisible_G := false;
            ColourPosVisible_G := true;
        end;

        // Farbmatrix
        ColourPositionMatrix_LT.Reset();
        ColourPositionMatrix_LT.SetCurrentKey("Item No.", Colour, "Line No.");
        ColourPositionMatrix_LT.SetRange("Item No.", Item_PT."No.");
        if ColourPositionMatrix_LT.IsEmpty() then begin
            ColourMatrixNewVisible_G := true;
            ColourMatrixVisible_G := false;
        end else begin
            ColourMatrixNewVisible_G := false;
            ColourMatrixVisible_G := true;
        end;

        // Entwurf Maßtabelle
        AdmeasurementScale_LT.Reset();
        AdmeasurementScale_LT.SetRange("Item No.", Item_PT."No.");
        if AdmeasurementScale_LT.IsEmpty() then begin
            AdmScaleDesignNewVisible_G := true;
            AdmScaleDesignVisible_G := false;
        end else begin
            AdmScaleDesignNewVisible_G := false;
            AdmScaleDesignVisible_G := true;
        end;

        // Produktüberwachung Maßtabelle
        AdmeasProdDevelopm_LT.Reset();
        AdmeasProdDevelopm_LT.SetRange("Item No.", Item_PT."No.");
        if AdmeasProdDevelopm_LT.IsEmpty() then begin
            AdmScaleMonitoringNewVisible_G := true;
            AdmScaleMonitoringVisible_G := false;
        end else begin
            AdmScaleMonitoringNewVisible_G := false;
            AdmScaleMonitoringVisible_G := true;
        end;

        // Kalkulation
        CalcHead_LT.Reset();
        CalcHead_LT.SetRange("Item No.", Item_PT."No.");
        if CalcHead_LT.IsEmpty() then begin
            CalcNewVisible_G := true;
            CalcVisible_G := false;
        end else begin
            CalcNewVisible_G := false;
            CalcVisible_G := true;
        end;

        // Arbeitsplan
        if Item_PT."Routing No." = '' then begin
            RoutingNewVisible_G := true;
            RoutingVisible_G := false;
        end else begin
            RoutingNewVisible_G := false;
            RoutingVisible_G := true;
        end;

        // Stückliste
        if Item_PT."Production BOM No." = '' then begin
            BOMNewVisible_G := true;
            BOMVisible_G := false;
        end else begin
            BOMNewVisible_G := false;
            BOMVisible_G := true;
        end;
    end;
}

