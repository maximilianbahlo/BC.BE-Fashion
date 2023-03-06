/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138689 "BET FN Model List"
{
    // Fashion TB (Textbausteine)
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]
    // BEDAV LT 02.03.16 Lagerplatzinhalte
    // BEDAV DAN 11.11.16 Bild umgestellt auf Page Item Picture Part
    // beterna DAN 27.07.17 #896 Überarbeitung FN-Dokumentverwaltung - Anzeige Artikel- oder Farbbild
    // beterna KWE 26.07.2019 - Create &EAN Numbers.OnAction() ItemFunctions_LC verwendet

    ApplicationArea = All;
    Caption = 'Models';
    CardPageID = "BET FN Model Card";
    Editable = false;
    PageType = List;
    SourceTable = Item;
    SourceTableView = WHERE("BET FN Ingredient" = CONST(false),
                            "BET FN Item Type" = CONST(Production));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                FreezeColumn = Description;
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
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field(Brand; Rec."BET FN Brand")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field("Brand Description"; Rec."BET FN Brand Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand Description.';
                }
                field(Collection; Rec."BET FN Collection")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection.';
                }
                field("Collection Description"; Rec."BET FN Collection Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection Description.';
                }
                field("Model Status"; Rec."BET FN Model Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Model Status.';
                    Visible = false;
                }
                field("Division Description"; Rec."BET FN Division Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division Description.';
                    Visible = DivisionVisible;
                }
                field(Division; Rec."BET FN Division")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."BET FN Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
                }
                field("Main Waregroup Description"; Rec."BET FN Main Waregroup Desc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup Description.';
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Item Category Description"; Rec."BET FN Item Category Desc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Description.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."BET FN Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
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
                field("Routing No."; Rec."Routing No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Routing Number of the item.';
                    Visible = false;
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the base unit used to measure the item, such as piece, box, or pallet. The base unit of measure also serves as the conversion basis for alternate units of measure.';
                }
                field("Costing Method"; Rec."Costing Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies how the item''s cost flow is recorded and whether an actual or budgeted value is capitalized and used in the cost calculation.';
                    Visible = false;
                }
                field("Cost is Adjusted"; Rec."Cost is Adjusted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the item''s unit cost has been adjusted, either automatically or manually.';
                }
                field("Inventory Posting Group"; Rec."Inventory Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies links between business transactions made for the item and an inventory account in the general ledger, to group amounts for that item type.';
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
                field("Tariff No."; Rec."Tariff No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff No.';
                }
                field("Country/Region of Origin Code"; Rec."Country/Region of Origin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the code of the Country/Region of Origin.';
                }
                field("Country/Region Purchased Code"; Rec."Country/Region Purchased Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the code of the Country/Region where the item was purchased.';
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Weight.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Weight.';
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM No.';
                }
            }
        }
        area(factboxes)
        {
            // part(Control1901181707; "Item Picture Part")
            // {
            //    ApplicationArea = All;
            //     SubPageLink = "No." = FIELD("No.");                
            // }
            part(Control1905559407; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("No.");
                Visible = true;
            }
            part(Control1905559507; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part("Quality Checks"; "BET FN Quality Check Ovv FactB")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                SubPageLink = "Item No." = FIELD("No.");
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
        area(navigation)
        {
            group(Model)
            {
                Caption = 'Model';
                action(BETFNExtDocsNew)
                {
                    ApplicationArea = All;
                    Caption = 'External Documents';
                    Tooltip = 'Open the list of attached external documents.';
                    Image = NewSparkle;
                    Visible = ExtDocsNewVisible_G;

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
                action(BETFNExtDocs)
                {
                    ApplicationArea = All;
                    Caption = 'External Documents';
                    Tooltip = 'Open the list of attached external documents.';
                    Image = Approve;
                    Visible = ExtDocsVisible_G;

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
                action(ProcessChainNew)
                {
                    ApplicationArea = All;
                    Caption = 'Process Chain';
                    Tooltip = 'Process Chain';
                    Image = NewSparkle;
                    Visible = ProcessChainNewVisible_G;

                    trigger OnAction()
                    var
                        ProcessChainHeader_LT: Record "BET FN Process Chain Header";
                    begin
                        ProcessChainHeader_LT.Reset();
                        ProcessChainHeader_LT.SetCurrentKey("Item No.");
                        ProcessChainHeader_LT.SetRange("Item No.", Rec."No.");
                        if not ProcessChainHeader_LT.FindFirst() then begin
                            ProcessChainHeader_LT.Init();
                            ProcessChainHeader_LT."No." := '';
                            ProcessChainHeader_LT."Item No." := Rec."No.";
                            ProcessChainHeader_LT.Insert(true);
                        end;
                        Commit();
                        Page.RunModal(Page::"BET FN Process Chain List", ProcessChainHeader_LT);
                    end;
                }
                action(ProcessChain)
                {
                    ApplicationArea = All;
                    Caption = 'Process Chain';
                    Tooltip = 'Process Chain';
                    Image = Approve;
                    RunObject = Page "BET FN Process Chain List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    Visible = ProcessChainVisible_G;
                }
                action(PropertiesNew)
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    Tooltip = 'Properties';
                    Image = NewSparkle;
                    RunObject = Page "BET FN Model Property";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Line No.");
                    Visible = PropertiesNewVisible_G;
                }
                action(Properties)
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    Tooltip = 'Properties';
                    Image = Approve;
                    RunObject = Page "BET FN Model Property";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Line No.");
                    Visible = PropertiesVisible_G;
                }
                action(MaterialNew)
                {
                    ApplicationArea = All;
                    Caption = 'Main Material';
                    Tooltip = 'Main Material';
                    Image = NewSparkle;
                    Visible = MaterialNewVisible_G;

                    trigger OnAction()
                    begin
                        Rec.TestField("BET FN Main Material");
                    end;
                }
                action(Material)
                {
                    ApplicationArea = All;
                    Caption = 'Main Material';
                    Tooltip = 'Main Material';
                    Image = Approve;
                    RunObject = Page "BET FN Material Card";
                    RunPageLink = Code = FIELD("BET FN Main Material");
                    Visible = MaterialVisible_G;
                }
                group("Colour Matrix")
                {
                    Caption = 'Colour Matrix';
                    Image = Category;
                    action(ColourPosNew)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Positions';
                        Tooltip = 'Colour Positions';
                        Image = NewSparkle;
                        RunObject = Page "BET FN Colour Position";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Colour Position");
                        Visible = ColourPosnewVisible_G;
                    }
                    action(ColourPos)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Positions';
                        Tooltip = 'Colour Positions';
                        Image = Approve;
                        RunObject = Page "BET FN Colour Position";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Colour Position");
                        Visible = ColourPosVisible_G;
                    }
                    action(ColourMatrixNew)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Matrix';
                        Tooltip = 'Colour Matrix';
                        Image = NewSparkle;
                        RunObject = Page "BET FN Colour Position Matrix";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Colour, "Line No.");
                        Visible = ColourMatrixNewVisible_G;
                    }
                    action(ColourMatrix)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Matrix';
                        Tooltip = 'Colour Matrix';
                        Image = Approve;
                        RunObject = Page "BET FN Colour Position Matrix";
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
                        ApplicationArea = All;
                        Caption = 'Design';
                        Tooltip = 'Design';
                        Image = NewSparkle;
                        Visible = AdmScaleDesignNewVisible_G;

                        trigger OnAction()
                        var
                            AdmScale_LT: Record "BET FN Admeasurement Scale";
                            SizeRunsAssi_LT: Record "BET FN Size Runs Assigned";
                        begin
                            SizeRunsAssi_LT.Reset();
                            SizeRunsAssi_LT.SetCurrentKey("Item No.");
                            SizeRunsAssi_LT.SetRange("Item No.", Rec."No.");
                            if not SizeRunsAssi_LT.IsEmpty() then;

                            AdmScale_LT.Reset();
                            AdmScale_LT.SetRange("Item No.", Rec."No.");
                            if AdmScale_LT.IsEmpty() then
                                AdmScale_LT.CreateAdmeasurement(Rec);
                        end;
                    }
                    action(AdmScaleDesign)
                    {
                        ApplicationArea = All;
                        Caption = 'Design';
                        Tooltip = 'Design';
                        Image = Approve;
                        RunObject = Page "BET FN Admeasurement Scale Lt";
                        RunPageLink = "Item No." = FIELD("No.");
                        Visible = AdmScaleDesignVisible_G;
                    }
                    action(AdmScaleMonitoringNew)
                    {
                        ApplicationArea = All;
                        Caption = 'Monitoring';
                        Tooltip = 'Monitoring';
                        Image = NewSparkle;
                        Visible = AdmScaleMonitoringNewVisible_G;

                        trigger OnAction()
                        var
                            AdmeasProdDevelopm_LT: Record "BET FN Admeas Prod Dvlpmt";
                        begin
                            AdmeasProdDevelopm_LT.CreateAdmeasurement(Rec);
                        end;
                    }
                    action(AdmScaleMonitoring)
                    {
                        ApplicationArea = All;
                        Caption = 'Monitoring';
                        Tooltip = 'Monitoring';
                        Image = Approve;
                        RunObject = Page "BET FN Admeas Prod Dvlpmt Lt";
                        RunPageLink = "Item No." = FIELD("No.");
                        Visible = AdmScaleMonitoringVisible_G;
                    }
                }
                action(CalcNew)
                {
                    ApplicationArea = All;
                    Caption = 'Calculation';
                    Tooltip = 'Calculation';
                    Image = NewSparkle;
                    Visible = CalcNewVisible_G;

                    trigger OnAction()
                    var
                        CalcHead_LT: Record "BET FN Calculation Header";
                    begin
                        CalcHead_LT.Reset();
                        CalcHead_LT.SetCurrentKey("Item No.", Season);
                        CalcHead_LT.SetRange("Item No.", Rec."No.");
                        if not CalcHead_LT.IsEmpty() then
                            exit;

                        CalcHead_LT.Reset();
                        CalcHead_LT.Init();
                        CalcHead_LT.Season := Rec."BET FN Season";
                        CalcHead_LT."Item No." := Rec."No.";
                        CalcHead_LT.Insert(true);
                    end;
                }
                action(Calc)
                {
                    ApplicationArea = All;
                    Caption = '&Calculation';
                    Tooltip = '&Calculation';
                    Image = Approve;
                    RunObject = Page "BET FN Calculation List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", Season);
                    Visible = CalcVisible_G;
                }
                action("Show Picture")
                {
                    ApplicationArea = All;
                    Caption = 'Show Picture';
                    Tooltip = 'Show Picture';
                    Image = Picture;
                    RunObject = Page "BET FN Model Picture";
                    RunPageLink = "No." = FIELD("No.");
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#15365 Pending removal - action will be removed in future.';
                    ObsoleteTag = '21.1';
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
            }
            group(Item)
            {
                Caption = 'Item';
                action("Item Card")
                {
                    ApplicationArea = All;
                    Caption = 'Item Card';
                    Tooltip = 'Item Card';
                    Image = ViewPage;
                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("No.");
                }
                group(Entries)
                {
                    Caption = 'Entries';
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
                    action("Warehouse Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Entries';
                        Tooltip = 'Warehouse Entries';
                        Image = Warehouse;
                        RunObject = Page "Warehouse Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Location Code", "Variant Code", "Bin Type Code", "Unit of Measure Code", "Lot No.", "Serial No.", Dedicated);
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
                            ItemTrackingDocMgt.ShowItemTrackingForEntity(3, Rec."No.", '', '', '');
                        end;
                    }
                    action("Deducer Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Deducer Entries';
                        Tooltip = 'Deducer Entries';
                        Image = EntriesList;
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
                }
                group(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Action1117300024)
                    {
                        ApplicationArea = All;
                        Caption = 'Statistics';
                        Tooltip = 'Statistics';
                        Image = Statistics;
                        ShortCutKey = 'F7';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Item Statistics';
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
                    action("Item Statistics")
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
                        RunObject = Page "BET FN Inventory Matrix";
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
                        ApplicationArea = All;
                        Caption = 'Event';
                        Tooltip = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailFormsMgt_GC.ByEvent());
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
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailFormsMgt_GC.ByBOM());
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
                    separator(Action1117300029)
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
                        Image = ItemAvailability;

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
                    Visible = false;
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
                    Visible = false;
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
                    Visible = false;
                }
                group("Item Details")
                {
                    Caption = 'Item Details';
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
                    action(Lots)
                    {
                        ApplicationArea = All;
                        Caption = 'Lots';
                        Tooltip = 'Lots';
                        Image = Lot;
                        RunObject = Page "BET FN Lot List";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Lot Code");
                    }
                    action("Ident Nos.")
                    {
                        ApplicationArea = All;
                        Caption = 'Ident Nos.';
                        Tooltip = 'Ident Nos.';
                        Image = SerialNo;
                        RunObject = Page "BET FN Identification Nos Lt";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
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
                    action("&Oversizes")
                    {
                        ApplicationArea = All;
                        Caption = '&Oversizes';
                        Tooltip = 'Oversizes';
                        Image = Segment;
                        RunObject = Page "BET FN Item Oversizes";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Size Run", Size);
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
                    action("&Keep in Stock Quantities")
                    {
                        ApplicationArea = All;
                        Caption = '&Keep in Stock Quantities';
                        Tooltip = 'Keep in Stock Quantities';
                        Image = SKU;
                        RunObject = Page "BET FN Keep In Stock Qty Lt";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Variant Code", "Item No.", "Location Code");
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
                    action(Action5079203)
                    {
                        ApplicationArea = All;
                        Caption = '&Bin Contents';
                        Tooltip = 'Bin Contents';
                        Image = BinContent;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Bin Contents';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = Page "Bin Content";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Bin Contents")
                    {
                        ApplicationArea = All;
                        Caption = 'Bin Contents';
                        Tooltip = 'Bin Contents.';
                        Image = BinContent;
                        RunObject = Page "Bin Content";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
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
                group("Assembly List")
                {
                    Caption = 'Assembly List';
                    Image = BOM;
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
                        Image = "Where-Used";
                        RunObject = Page "Where-Used List";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.");
                    }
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
                action("Sales Bonus")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus';
                    Tooltip = 'Sales Bonus';
                    Image = ContractPayment;
                    RunObject = Page "BET FN Sales Bonus Item";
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
                    }
                }
            }
            group("&Purchases")
            {
                Caption = '&Purchases';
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
                    Tooltip = 'Planned Delivery Dates';
                    Image = ChangeDate;

                    trigger OnAction()
                    var
                        FashionSetup_LT: Record "BET FN Fashion Setup";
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
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Documents Group';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    action(Action1117300092)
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
                    action(Action1117300093)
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
                        ToolTip = 'Return orders.';
                        Image = ReturnOrder;
                        RunObject = Page "Purchase Return Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action(Advices)
                    {
                        ApplicationArea = All;
                        Caption = 'Advices';
                        Tooltip = 'Advices';
                        Image = ViewDocumentLine;
                        RunObject = Page "BET FN Advice Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);
                    }
                    action("Quality Check Documents")
                    {
                        ApplicationArea = All;
                        Caption = 'Quality Checks';
                        Tooltip = 'Quality Checks';
                        Image = Documents;
                        RunObject = Page "BET FN Quality Checksum";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                }
                group("Posted Documents")
                {
                    Caption = 'Posted Documents';
                    Image = PostDocument;
                    action(Shipments)
                    {
                        ApplicationArea = All;
                        Caption = 'Shipments';
                        Tooltip = 'Shipments';
                        Image = Shipment;
                        RunObject = Page "Posted Purchase Receipt Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action("Posted Invoices")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        Tooltip = 'Posted Invoices';
                        Image = PostedTaxInvoice;
                        RunObject = Page "Posted Purchase Invoice Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.", "Variant Code");
                    }
                    action("Posted Credit Memos")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        Tooltip = 'Posted Credit Memos';
                        Image = PostedCreditMemo;
                        RunObject = Page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action("Posted Advices")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Advices';
                        Tooltip = 'Posted Advices';
                        Image = ViewDocumentLine;
                        RunObject = Page "BET FN Posted Advice Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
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
                action("Create &Variants")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Variants';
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
                action("Create &Lot's")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Lot''s';
                    Tooltip = 'Create Lot''s';
                    Image = NewLotProperties;

                    trigger OnAction()
                    var
                        LotMgt_LC: Codeunit "BET FN Lot Mgt";
                    begin
                        // BEDAV USC 24.05.16...
                        LotMgt_LC.CreateLot(Rec);
                        // ...BEDAV USC 24.05.16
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
                actionref(ProcessChainNew_Promoted; ProcessChainNew)
                {
                }
                actionref(ProcessChain_Promoted; ProcessChain)
                {
                }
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
                actionref(Calc_Promoted; Calc)
                {
                }
                actionref("Show Picture_Promoted"; "Show Picture")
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

    trigger OnAfterGetCurrRecord()
    begin
    end;

    trigger OnAfterGetRecord()
    begin
        ShowDim_FN();
        SetActionsVisible(Rec);
    end;

    protected var
        ProdPlan_GT: Record "BET FN Product Planning";
        ItemAvailFormsMgt_GC: Codeunit "Item Availability Forms Mgt";
        [InDataSet]
        AdmScaleDesignNewVisible_G: Boolean;
        [InDataSet]
        AdmScaleDesignVisible_G: Boolean;
        [InDataSet]
        AdmScaleMonitoringNewVisible_G: Boolean;
        [InDataSet]
        AdmScaleMonitoringVisible_G: Boolean;
        [InDataSet]
        BOMNewVisible_G: Boolean;
        [InDataSet]
        BOMVisible_G: Boolean;
        [InDataSet]
        CalcNewVisible_G: Boolean;
        [InDataSet]
        CalcVisible_G: Boolean;
        [InDataSet]
        ColourMatrixNewVisible_G: Boolean;
        [InDataSet]
        ColourMatrixVisible_G: Boolean;
        [InDataSet]
        ColourPosNewVisible_G: Boolean;
        [InDataSet]
        ColourPosVisible_G: Boolean;
        [InDataSet]
        ExtDocsNewVisible_G: Boolean;
        [InDataSet]
        ExtDocsVisible_G: Boolean;
        [InDataSet]
        MaterialNewVisible_G: Boolean;
        [InDataSet]
        MaterialVisible_G: Boolean;
        [InDataSet]
        ProcessChainNewVisible_G: Boolean;
        [InDataSet]
        ProcessChainVisible_G: Boolean;
        [InDataSet]
        PropertiesNewVisible_G: Boolean;
        [InDataSet]
        PropertiesVisible_G: Boolean;
        [InDataSet]
        RoutingNewVisible_G: Boolean;
        [InDataSet]
        RoutingVisible_G: Boolean;
        DimCaption_G: array[10] of Text[30];

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        // [licensing]
        CheckLicence();

        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Model List");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Model List");
    end;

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

    procedure SetActionsVisible(Item_PT: Record Item)
    var
        ProcessChainHeader_LT: Record "BET FN Process Chain Header";
        ModelProperty_LT: Record "BET FN Model Property";
        ColourPosition_LT: Record "BET FN Colour Position";
        ColourPositionMatrix_LT: Record "BET FN Colour Position Matrix";
        AdmeasurementScale_LT: Record "BET FN Admeasurement Scale";
        AdmeasProdDevelopm_LT: Record "BET FN Admeas Prod Dvlpmt";
        CalcHead_LT: Record "BET FN Calculation Header";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_LRR: RecordRef;
    begin
        // [fashion-documents]...
        RecRef_LRR.GetTable(Rec);
        if FashionDocumentMgt_LC.HasDocument(RecRef_LRR) then begin
            ExtDocsNewVisible_G := false;
            ExtDocsVisible_G := true;
        end else begin
            ExtDocsNewVisible_G := true;
            ExtDocsVisible_G := false;
        end;
        // ..[fashion-documents]

        // Lieferkette
        ProcessChainHeader_LT.Reset();
        ProcessChainHeader_LT.SetCurrentKey("Item No.");
        ProcessChainHeader_LT.SetRange("Item No.", Rec."No.");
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
        if Item_PT."BET FN Main Material" = '' then begin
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

    /// <summary>
    /// Check if BE-Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    var
        MainWaregroupVisible: Boolean;
        DivisionVisible: Boolean;
}

