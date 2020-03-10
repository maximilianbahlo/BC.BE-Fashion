page 5138671 "Model Card"
{
    // Fashion TB (Textbausteine)
    // Fashion PK
    // 
    // BEDAV USC 29.08.13 Filtergroup und Filter im OnOpenPage-Trigger entfernt
    // BEDAV BSF 31.03.2014 - neue Action "VK-Preisliste ausgeben"
    // BEDAV DAN 15.04.2014 Anpassung für FDOC
    // BEDAV USC 03.07.2014 neue Action - RelatedInformation - Pflegesymbole
    // BEDAV USC 18.09.15 - OptionCaptionML bei Feld "Replenishment System" auf Default zurückgesetzt (Sharepoint Fehler ID 543)
    // BEDAV USC 18.09.15 - fehlende Images für ActionButtons ergänzt (Sharepoint Fehler ID 542)
    // BEDAV LT 02.03.16 Lagerplatzinhalte
    // BEDAV USC 24.05.16 Anpassung Action Create Lots
    // BEDAV DAN 11.11.16 Bild umgestellt auf Page Item Picture Part
    // BEDAV FD 31.01.17 #646 CaptionClass von Feld verwenden
    // BEDAV YB 23.02.17 - Fashion Cloud
    // beterna YB 04.04.17 Fashion Cloud Objekte und Variablen eingefügt
    // beterna YB 07.04.17 Action Fashion Cloud Info eingefügt
    // beterna YB 10.04.17 Steuerungsvariable für Fashion Cloud Daten
    // beterna FD 26.06.17  - #865 Modellkarte aufräumen/restrukturieren
    // beterna DAN 27.07.17 #896 Überarbeitung FN-Dokumentverwaltung - Anzeige Artikel- oder Farbbild
    // beterna MTH 11.09.18 KBS div. Felder eingeblendet
    // beterna KWE 26.07.2019 - Create &EAN Numbers.OnAction() ItemFunctions_LC verwendet
    // beterna SKe 24.02.2020 "Attachment Preview Part", "Item Picture Part" auskommentiert -> Client stürzt in AL ab

    Caption = 'Model Card';
    DataCaptionFields = "No.", Description;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Model,Item,Export';
    RefreshOnActivate = true;
    SourceTable = Item;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079244)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                        Importance = Promoted;

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit() then
                                CurrPage.Update();
                        end;
                    }
                    field("No. 2"; "No. 2")
                    {
                    }
                    field(Description; Description)
                    {
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                    field("Description 2"; "Description 2")
                    {
                        ColumnSpan = 2;
                    }
                    field("Item Type"; "Item Type")
                    {
                    }
                }
                group(Control5079245)
                {
                    ShowCaption = false;
                    field("Search Description"; "Search Description")
                    {
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                }
                field(Blocked; Blocked)
                {
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    Importance = Promoted;
                }
            }
            group(Waregroups)
            {
                Caption = 'Waregroups';
                group(Division)
                {
                    Caption = 'Division';
                    field(Control5079233; Division)
                    {
                    }
                    field("Division Description"; "Division Description")
                    {
                        Importance = Promoted;
                    }
                }
                group("Main Waregroup")
                {
                    Caption = 'Main Waregroup';
                    field(Control5079230; "Main Waregroup")
                    {
                    }
                    field("Main Waregroup Description"; "Main Waregroup Description")
                    {
                        Importance = Promoted;
                    }
                }
                group("Item Category")
                {
                    Caption = 'Item Category';
                    field("Item Category Code"; "Item Category Code")
                    {
                    }
                    field("Item Category Description"; "Item Category Description")
                    {
                        Importance = Promoted;
                    }
                }
            }
            group("Main Properties")
            {
                Caption = 'Main Properties';
                field(Season; Season)
                {
                    Importance = Promoted;
                }
                field(Collection; Collection)
                {
                }
                field("Collection Description"; "Collection Description")
                {
                    Importance = Promoted;
                }
                field("Main Material"; "Main Material")
                {
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                }
                field("Target Group"; "Target Group")
                {
                }
                field("Price Level"; "Price Level")
                {
                }
                field("Set Item"; "Set Item")
                {
                }
                field(Ingredient; Ingredient)
                {
                }
                field("Model Status"; "Model Status")
                {
                    Importance = Promoted;
                }
                group(Brand)
                {
                    Caption = 'Brand';
                    field(Control5079214; Brand)
                    {
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                    field("Brand Description"; "Brand Description")
                    {
                    }
                }
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Costing Method"; "Costing Method")
                {
                    Importance = Promoted;
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                    Importance = Promoted;
                }
                field("Sales Unit of Measure"; "Sales Unit of Measure")
                {
                }
                field("Purch. Unit of Measure"; "Purch. Unit of Measure")
                {
                }
            }
            group(Replenishment)
            {
                Caption = 'Replenishment';
                field("Replenishment System"; "Replenishment System")
                {
                    Importance = Promoted;
                }
                field("Replenishment by"; "Replenishment by")
                {
                }
                field("NOS Order Limit Quantity"; "NOS Order Limit Quantity")
                {
                }
                field("NOS Pick Quantity"; "NOS Pick Quantity")
                {
                }
                field("Depository Item"; "Depository Item")
                {
                }
                group(Control5079262)
                {
                    Caption = 'Production';
                    field("Production BOM No."; "Production BOM No.")
                    {
                    }
                    field("Providing Unit of Measure"; "Providing Unit of Measure")
                    {
                        Editable = Ingredient;
                    }
                }
                group(Vendor)
                {
                    Caption = 'Vendor';
                    field("Vendor No."; "Vendor No.")
                    {
                        ColumnSpan = 1;
                    }
                    field("Vendor Name"; "Vendor Name")
                    {
                        Caption = 'Vendor Name';
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                    field("Vendor Item No."; "Vendor Item No.")
                    {
                        ColumnSpan = 3;
                        Importance = Promoted;
                    }
                }
            }
            group("Foreign Trade")
            {
                Caption = 'Foreign Trade';
                field("Tariff No."; "Tariff No.")
                {
                    Importance = Promoted;
                }
                field("Country/Region of Origin Code"; "Country/Region of Origin Code")
                {
                    Importance = Promoted;
                }
                field("Country/Region Purchased Code"; "Country/Region Purchased Code")
                {
                }
                field("Net Weight"; "Net Weight")
                {
                    Importance = Promoted;
                }
                field("Gross Weight"; "Gross Weight")
                {
                    Importance = Promoted;
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                group(Control1117300043)
                {
                    ShowCaption = false;
                    field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                    {
                    }
                    field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                    {
                    }
                }
                group(Control1117300044)
                {
                    ShowCaption = false;
                    field(FDim1; FDim1)
                    {
                        Editable = FDim1Editable;
                    }
                    field("FDim1 Description"; "FDim1 Description")
                    {
                    }
                    field(FDim2; FDim2)
                    {
                        Editable = FDim2Editable;
                    }
                    field("FDim2 Description"; "FDim2 Description")
                    {
                    }
                    field(FDim3; FDim3)
                    {
                        Editable = FDim3Editable;
                    }
                    field("FDim3 Description"; "FDim3 Description")
                    {
                    }
                    field(FDim4; FDim4)
                    {
                        Editable = FDim4Editable;
                    }
                    field("FDim4 Description"; "FDim4 Description")
                    {
                    }
                    field(FDim5; FDim5)
                    {
                        Editable = FDim5Editable;
                    }
                    field("FDim5 Description"; "FDim5 Description")
                    {
                    }
                    field(FDim6; FDim6)
                    {
                        Editable = FDim6Editable;
                    }
                    field("FDim6 Description"; "FDim6 Description")
                    {
                    }
                    field(FDim7; FDim7)
                    {
                        Editable = FDim7Editable;
                    }
                    field("FDim7 Description"; "FDim7 Description")
                    {
                    }
                    field(FDim8; FDim8)
                    {
                        Editable = FDim8Editable;
                    }
                    field("FDim8 Description"; "FDim8 Description")
                    {
                    }
                    field(FDim9; FDim9)
                    {
                        Editable = FDim9Editable;
                    }
                    field("FDim9 Description"; "FDim9 Description")
                    {
                    }
                    field(FDim10; FDim10)
                    {
                        Editable = FDim10Editable;
                    }
                    field("FDim10 Description"; "FDim10 Description")
                    {
                    }
                }
            }
        }
        area(factboxes)
        {
            part(Control1117300138; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("No.");
                SubPageView = SORTING("No.");
                // Visible = (NOT ShowColourPicture_G);
            }
            // part(AttachmentPreviewPart; "Attachment Preview Part")
            // {
            //     Caption = 'Preview';
            //     Provider = Control1117300010;
            //     SubPageLink = "Item Filter" = FIELD("Item No."),
            //                   "Colour Filter" = FIELD("Colour Code");
            //     Visible = ShowColourPicture_G;
            // }
            part(Control1901181707; "Model Variants FactBox")
            {
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control1117300010; "Model Assigned Colours FactBox")
            {
                SubPageLink = "Item No." = FIELD("No.");
            }
            part(Control1117300018; "Ass. Washing Labels FactBox")
            {
                SubPageLink = "Item No." = FIELD("No.");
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
            group("&Model")
            {
                Caption = '&Model';
                action(ExtDocsNew)
                {
                    Caption = '&External Documents';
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
                    Caption = '&External Documents';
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
                    Caption = '&Properties';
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
                    Caption = '&Properties';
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
                    Caption = '&Main Material';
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
                    Caption = '&Main Material';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Material Card";
                    RunPageLink = Code = FIELD("Main Material");
                    Visible = MaterialVisible_G;
                }
                group("Colour Matri&x")
                {
                    Caption = 'Colour Matri&x';
                    Image = Category;
                    action(ColourPosNew)
                    {
                        Caption = 'Colour &Positions';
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
                        Caption = 'Colour &Positions';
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
                        Caption = 'Colour Matri&x';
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
                        Caption = 'Colour Matri&x';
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
                    Image = Column;
                    action(AdmScaleDesignNew)
                    {
                        Caption = '&Design';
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
                        Caption = '&Design';
                        Image = Approve;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "Admeasurement Scale List";
                        RunPageLink = "Item No." = FIELD("No.");
                        Visible = AdmScaleDesignVisible_G;
                    }
                    action(AdmScaleMonitoringNew)
                    {
                        Caption = '&Monitoring';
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
                        Caption = '&Monitoring';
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
                    Caption = '&Calculation';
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
            }
            group("&Item")
            {
                Caption = '&Item';
                action("&Item Card")
                {
                    Caption = '&Item Card';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("No.");
                }
                action("Show Picture")
                {
                    Caption = 'Show Picture';
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Model Picture";
                    RunPageLink = "No." = FIELD("No.");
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
                        RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Reservation Status");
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
                            ItemTrackingDocMgt.ShowItemTrackingForMasterData(3, '', "No.", '', '', '', '');
                        end;
                    }
                    action("Application Worksheet")
                    {
                        Caption = 'Application Worksheet';
                        Image = ApplicationWorksheet;
                        RunObject = Page "Application Worksheet";
                    }
                    action("Deducer Entries")
                    {
                        Caption = 'Deducer Entries';
                        Image = ValueLedger;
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
                    action("Correction Entries")
                    {
                        Caption = 'Correction Entries';
                        Image = EntriesList;
                        RunObject = Page "Correction Entry Item";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Correction Done");
                    }
                }
                group(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Action1117300147)
                    {
                        Caption = 'Statistics';
                        Image = Statistics;
                        Promoted = true;
                        PromotedCategory = Category5;
                        ShortCutKey = 'F7';

                        trigger OnAction()
                        var
                            ItemStatistics_LP: Page "Item Statistics";
                        begin
                            ItemStatistics_LP.SetItem(Rec);
                            ItemStatistics_LP.RunModal();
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
                    action("Items by Location")
                    {
                        Caption = 'Items by Location';
                        Image = ItemAvailbyLoc;

                        trigger OnAction()
                        var
                            ItemsByLocation: Page "Items by Location";
                        begin
                            ItemsByLocation.SetRecord(Rec);
                            ItemsByLocation.Run();
                        end;
                    }
                    action("Items by colours and sizes")
                    {
                        Caption = 'Items by colours and sizes';
                        Image = ItemTrackingLines;
                        Promoted = true;
                        PromotedCategory = Category5;
                        RunObject = Page "Inventory Matrix";
                        RunPageLink = "Item No. Filter" = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Size Run", Colour);
                    }
                    action("Advanced Inventory Information")
                    {
                        Caption = 'Advanced Inventory Information';
                        Image = ItemTracing;
                        Promoted = true;
                        PromotedCategory = Category5;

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
                group("Item Availability by")
                {
                    Caption = 'Item Availability by';
                    Image = AvailableToPromise;
                    action("<Action110>")
                    {
                        Caption = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailabilityFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailabilityFormsMgt_GC.ByEvent());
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
                    action("Item Variant")
                    {
                        Caption = 'Item Variant';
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
                            ItemAvailabilityFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailabilityFormsMgt_GC.ByBOM());
                        end;
                    }
                    action(Timeline)
                    {
                        Caption = 'Timeline';
                        Image = Timeline;

                        trigger OnAction()
                        begin
                            ShowTimelineFromItem(Rec);
                        end;
                    }
                    action(Calculated)
                    {
                        Caption = 'Calculated';
                        Image = ItemAvailability;
                        Promoted = true;
                        PromotedCategory = Category5;
                        RunObject = Page "Whole Sale Availability";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Colour Code");
                    }
                    action("<Item Availibility Matrix>")
                    {
                        Caption = 'Item Availibility Matrix';
                        Image = CalculateLines;
                        Promoted = true;
                        PromotedCategory = Category5;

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
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Item),
                                  "No." = FIELD("No.");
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
                        Image = Lot;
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
                        Image = "Action";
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
                    action("Washing Labels")
                    {
                        Caption = 'Washing Labels';
                        Image = Picture;
                        RunObject = Page "Assigned Washing Labels";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("&Keep in Stock Quantities")
                    {
                        Caption = '&Keep in Stock Quantities';
                        Image = SKU;
                        RunObject = Page "Keep in Stock Quantity List";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Starting Date");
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
                    action("&Bin Contents")
                    {
                        Caption = '&Bin Contents';
                        Image = BinContent;
                        RunObject = Page "Bin Content";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action(AdvancedTexts)
                    {
                        Caption = 'Advanced Texts';
                        Image = Text;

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
                group(Montage)
                {
                    Caption = 'Montage';
                    Image = AssemblyOrder;
                    action("Assembly Header")
                    {
                        Caption = 'Assembly Header';
                        Image = AssemblyOrder;
                        RunObject = Page "Assembly Orders";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Variant Code", "Location Code", Status, "Due Date", Colour);
                    }
                    action("Assembly Lines")
                    {
                        Caption = 'Assembly Lines';
                        Image = AssemblyOrder;
                        RunObject = Page "Assembly Lines";
                        RunPageLink = "No." = FIELD("No."),
                                      Type = CONST(Item);
                        RunPageView = SORTING(Type, "No.");
                    }
                }
                action(Translations)
                {
                    Caption = 'Translations';
                    Image = Translations;
                    RunObject = Page "Item Translations";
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
            }
            group("Assembly/Production")
            {
                Caption = 'Assembly/Production';
                Image = Production;
                action(Structure)
                {
                    Caption = 'Structure';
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
                    Caption = 'Cost Shares';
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
                    action(AssemblyBOM)
                    {
                        Caption = 'Assembly BOM';
                        Image = BOM;
                        RunObject = Page "Assembly BOM";
                        RunPageLink = "Parent Item No." = FIELD("No.");
                    }
                    action("Where-Used")
                    {
                        Caption = 'Where-Used';
                        Image = Track;
                        RunObject = Page "Where-Used List";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.");
                    }
                    action("Calc. Stan&dard Cost")
                    {
                        Caption = 'Calc. Stan&dard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcItem("No.", true);
                        end;
                    }
                    action("Calc. Unit Price")
                    {
                        Caption = 'Calc. Unit Price';
                        Image = SuggestItemPrice;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcAssemblyItemPrice("No.")
                        end;
                    }
                }
                group(Production)
                {
                    Caption = 'Production';
                    Image = Production;
                    action("Production BOM")
                    {
                        Caption = 'Production BOM';
                        Image = BOM;
                        RunObject = Page "Production BOM";
                        RunPageLink = "No." = FIELD("Production BOM No.");
                    }
                    action(Action1117300014)
                    {
                        Caption = 'Where-Used';
                        Image = "Where-Used";

                        trigger OnAction()
                        var
                            ProdBOMWhereUsed: Page "Prod. BOM Where-Used";
                        begin
                            ProdBOMWhereUsed.SetItem(Rec, WorkDate());
                            ProdBOMWhereUsed.RunModal();
                        end;
                    }
                    action(Action1117300012)
                    {
                        Caption = 'Calc. Stan&dard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcItem("No.", false);
                        end;
                    }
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
                    RunObject = Page "Sales Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action("Export Sales Price List")
                {
                    Caption = 'Export Sales Price List';
                    Image = Export;
                    RunObject = Report "Sales Price List Export";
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
                action("Prepa&yment Percentages")
                {
                    Caption = 'Prepa&yment Percentages';
                    Image = PrepaymentPercentages;
                    RunObject = Page "Sales Prepayment Percentages";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Sales Bonus")
                {
                    Caption = 'Sales Bonus';
                    Image = TeamSales;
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
                    separator(Action1117300108)
                    {
                    }
                    action("Whs. Shipments")
                    {
                        Caption = 'Whs. Shipments';
                        Image = ShipmentLines;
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
                        Caption = 'Posted Whs. Shipments';
                        Image = PostedShipment;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Posted Whse. Shipment Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("Sales Shipments")
                    {
                        Caption = 'Sales Shipments';
                        Image = PostedShipment;
                        RunObject = Page "Posted Sales Shipment Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING("No.", Colour, "Size Run", Size, "Posting Date");
                    }
                    action("Posted Invoices")
                    {
                        Caption = 'Posted Invoices';
                        Image = PostedTaxInvoice;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Posted Sales Invoice Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING("No.", "Variant Code", "Bill-to Customer No.", Type);
                    }
                    action("Posted Credit Memos")
                    {
                        Caption = 'Posted Credit Memos';
                        Image = PostedCreditMemo;
                        RunObject = Page "Posted Sales Credit Memo Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING("No.", Colour, "Size Run", Size, "Posting Date");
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
                action(Action1117300091)
                {
                    Caption = 'Prices';
                    Image = ResourcePrice;
                    RunObject = Page "Purchase Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Action1117300090)
                {
                    Caption = 'Line Discounts';
                    Image = LineDiscount;
                    RunObject = Page "Purchase Line Discounts";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action(Action1117300089)
                {
                    Caption = 'Prepa&yment Percentages';
                    Image = PrepaymentPercentages;
                    RunObject = Page "Purchase Prepmt. Percentages";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Pla&nned Delivery Dates")
                {
                    Caption = 'Pla&nned Delivery Dates';
                    Image = CalendarWorkcenter;

                    trigger OnAction()
                    var
                        FashionSetup_LT: Record "Fashion Setup";
                        ProdPlan_LT: Record "Product Planning";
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
                group(Action1117300083)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action(Action1117300082)
                    {
                        Caption = 'Orders';
                        Image = Document;
                        RunObject = Page "Purchase Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action(Action1117300081)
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
                group(Action1117300073)
                {
                    Caption = 'Posted Documents';
                    Image = PostBatch;
                    action("Purchase Receipts")
                    {
                        Caption = 'Purchase Receipts';
                        Image = ShipmentLines;
                        RunObject = Page "Posted Purchase Receipt Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.", "Qty. Rcd. Not Invoiced", "Posting Date");
                    }
                    action(Action1117300071)
                    {
                        Caption = 'Posted Invoices';
                        Image = PostedVendorBill;
                        RunObject = Page "Posted Purchase Invoice Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.", "Variant Code");
                    }
                    action(Action1117300070)
                    {
                        Caption = 'Posted Credit Memos';
                        Image = PostedCreditMemo;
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
                Image = "Action";
                action("C&opy Item")
                {
                    Caption = 'C&opy Item';
                    Image = ItemSubstitution;
                    Promoted = true;
                    PromotedCategory = Category5;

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
                separator(Action1140088)
                {
                }
                action("Create &Variants")
                {
                    Caption = 'Create &Variants';
                    Image = ItemVariant;
                    Promoted = true;
                    PromotedCategory = Category5;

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
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category5;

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
                action("Create &Lots")
                {
                    Caption = 'Create &Lots';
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
        ItemCostMgt_GC.CalculateAverageCost(Rec, AverageCostLCY_G, AverageCostACY_G);
        EnablePlanningControls();

        ShowDim();
        SetActionsVisible(Rec);
    end;

    trigger OnInit()
    begin
        IncludeInventoryEnable := true;
        OrderMultipleEnable := true;
        MaximumOrderQtyEnable := true;
        MinimumOrderQtyEnable := true;
        MaximumInventoryEnable := true;
        ReorderQtyEnable := true;
        ReorderPointEnable := true;
        SafetyStockQtyEnable := true;
        SafetyLeadTimeEnable := true;
        FDim10Editable := true;
        FDim9Editable := true;
        FDim8Editable := true;
        FDim7Editable := true;
        FDim6Editable := true;
        FDim5Editable := true;
        FDim4Editable := true;
        FDim3Editable := true;
        FDim2Editable := true;
        FDim1Editable := true;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Ingredient := false;
        "Item Type" := "Item Type"::Production;
    end;

    trigger OnOpenPage()
    begin
        // CurrPage.AttachmentPreviewPart.Page.SetFlowFilterMode(true); // beterna DAN 27.07.17
    end;

    var
        CalculateStandardCost_GC: Codeunit "Calculate Standard Cost";
        ItemCostMgt_GC: Codeunit ItemCostManagement;
        ItemAvailabilityFormsMgt_GC: Codeunit "Item Availability Forms Mgt";
        AverageCostACY_G: Decimal;
        AverageCostLCY_G: Decimal;
        [InDataSet]
        TimeBucketEnable: Boolean;
        [InDataSet]
        SafetyLeadTimeEnable: Boolean;
        [InDataSet]
        SafetyStockQtyEnable: Boolean;
        [InDataSet]
        ReorderPointEnable: Boolean;
        [InDataSet]
        ReorderQtyEnable: Boolean;
        [InDataSet]
        MaximumInventoryEnable: Boolean;
        [InDataSet]
        MinimumOrderQtyEnable: Boolean;
        [InDataSet]
        MaximumOrderQtyEnable: Boolean;
        [InDataSet]
        OrderMultipleEnable: Boolean;
        [InDataSet]
        IncludeInventoryEnable: Boolean;
        [InDataSet]
        ReschedulingPeriodEnable: Boolean;
        [InDataSet]
        LotAccumulationPeriodEnable: Boolean;
        [InDataSet]
        DampenerPeriodEnable: Boolean;
        [InDataSet]
        DampenerQtyEnable: Boolean;
        [InDataSet]
        OverflowLevelEnable: Boolean;
        [InDataSet]
        FDim1Editable: Boolean;
        [InDataSet]
        FDim2Editable: Boolean;
        [InDataSet]
        FDim3Editable: Boolean;
        [InDataSet]
        FDim4Editable: Boolean;
        [InDataSet]
        FDim5Editable: Boolean;
        [InDataSet]
        FDim6Editable: Boolean;
        [InDataSet]
        FDim7Editable: Boolean;
        [InDataSet]
        FDim8Editable: Boolean;
        [InDataSet]
        FDim9Editable: Boolean;
        [InDataSet]
        FDim10Editable: Boolean;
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
        DimCaption_G: array[10] of Text[30];
        // ShowColourPicture_G: Boolean;

    [Scope('OnPrem')]
    procedure EnablePlanningControls()
    var
        PlanningGetParam: Codeunit "Planning-Get Parameters";
        TimeBucketEnabled: Boolean;
        SafetyLeadTimeEnabled: Boolean;
        SafetyStockQtyEnabled: Boolean;
        ReorderPointEnabled: Boolean;
        ReorderQtyEnabled: Boolean;
        MaximumInventoryEnabled: Boolean;
        MinimumOrderQtyEnabled: Boolean;
        MaximumOrderQtyEnabled: Boolean;
        OrderMultipleEnabled: Boolean;
        IncludeInventoryEnabled: Boolean;
        ReschedulingPeriodEnabled: Boolean;
        LotAccumulationPeriodEnabled: Boolean;
        DampenerPeriodEnabled: Boolean;
        DampenerQtyEnabled: Boolean;
        OverflowLevelEnabled: Boolean;
    begin
        PlanningGetParam.SetUpPlanningControls("Reordering Policy", "Include Inventory",
          TimeBucketEnabled, SafetyLeadTimeEnabled, SafetyStockQtyEnabled,
          ReorderPointEnabled, ReorderQtyEnabled, MaximumInventoryEnabled,
          MinimumOrderQtyEnabled, MaximumOrderQtyEnabled, OrderMultipleEnabled, IncludeInventoryEnabled,
          ReschedulingPeriodEnabled, LotAccumulationPeriodEnabled,
          DampenerPeriodEnabled, DampenerQtyEnabled, OverflowLevelEnabled);

        TimeBucketEnable := TimeBucketEnabled;
        SafetyLeadTimeEnable := SafetyLeadTimeEnabled;
        SafetyStockQtyEnable := SafetyStockQtyEnabled;
        ReorderPointEnable := ReorderPointEnabled;
        ReorderQtyEnable := ReorderQtyEnabled;
        MaximumInventoryEnable := MaximumInventoryEnabled;
        MinimumOrderQtyEnable := MinimumOrderQtyEnabled;
        MaximumOrderQtyEnable := MaximumOrderQtyEnabled;
        OrderMultipleEnable := OrderMultipleEnabled;
        IncludeInventoryEnable := IncludeInventoryEnabled;
        ReschedulingPeriodEnable := ReschedulingPeriodEnabled;
        LotAccumulationPeriodEnable := LotAccumulationPeriodEnabled;
        DampenerPeriodEnable := DampenerPeriodEnabled;
        DampenerQtyEnable := DampenerQtyEnabled;
        OverflowLevelEnable := OverflowLevelEnabled;
    end;

    [Scope('OnPrem')]
    procedure ShowDim()
    var
        FashionDefDim_LT: Record "Fashion Default Dimension";
        DimEdit_L: array[10] of Boolean;
    begin
        FashionDefDim_LT.FashDimCaptions(DimCaption_G); //BEDAV FD 31.01.17 über CaptionClass des Tabellenfelds
        FashionDefDim_LT.FashDimNeedInput(Database::"Item Category", "Item Category Code", DimEdit_L);

        FDim1Editable := DimEdit_L[1];
        FDim2Editable := DimEdit_L[2];
        FDim3Editable := DimEdit_L[3];
        FDim4Editable := DimEdit_L[4];
        FDim5Editable := DimEdit_L[5];
        FDim6Editable := DimEdit_L[6];
        FDim7Editable := DimEdit_L[7];
        FDim8Editable := DimEdit_L[8];
        FDim9Editable := DimEdit_L[9];
        FDim10Editable := DimEdit_L[10];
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
        // FDOC..
        RecRef_LRR.GetTable(Rec);
        if FashionDocumentMgt_LC.CheckHasDocument(RecRef_LRR) then begin
            ExtDocsNewVisible_G := false;
            ExtDocsVisible_G := true;
        end else begin
            ExtDocsNewVisible_G := true;
            ExtDocsVisible_G := false;
        end;
        // ..FDOC

        // Lieferkette/Prozesskette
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

