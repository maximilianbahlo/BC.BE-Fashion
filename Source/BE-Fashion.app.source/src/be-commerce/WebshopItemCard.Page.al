page 5407558 "Webshop Item Card"
{
    // BE.Commerce
    // beterna KWE 26.07.2019 - Create &EAN Numbers.OnAction() ItemFunctions_LC verwendet

    Caption = 'Webshop Item Card';
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = Item;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
                    Importance = Promoted;
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                }
                field(Division; Division)
                {
                }
                field(Season; Season)
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field(Brand; Brand)
                {
                }
                field("Search Description"; "Search Description")
                {
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                }
                field("Webshop Item"; "Webshop Item")
                {
                }
            }
            group(Control5079230)
            {
                Caption = 'Description';
                group(Control5079229)
                {
                    ShowCaption = false;
                    field("Language Code 1"; LanguageCode1_G)
                    {
                        Caption = 'Language 1';
                        TableRelation = Language.Code WHERE("Webshop Description Language" = CONST(true));

                        trigger OnValidate()
                        begin
                            SetLanguageCode(FromLanguage_G::Language1);
                        end;
                    }
                    field("Webshop Channel 1"; WebshopChannel1_G)
                    {
                        Caption = 'Channel 1';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            WebshopChannel_LT: Record "Webshop Channel";
                        begin
                            if Page.RunModal(0, WebshopChannel_LT) = Action::LookupOK then begin
                                WebshopChannel1_G := WebshopChannel_LT.Code;
                                ValidateWebshopChannel1();
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            ValidateWebshopChannel1();
                        end;
                    }
                    field("Meta Title"; MetaTitle_G)
                    {
                        Caption = 'Meta Title';
                        Editable = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            TableTranslation_LT: Record "Table Translation";
                        begin
                            Clear(TableTranslation_LT);
                            TableTranslation_LT.SetRange("Table ID", Database::Item);
                            TableTranslation_LT.SetRange(Code, WebshopChannel1_G);
                            TableTranslation_LT.SetRange("Code 2", "No.");
                            TableTranslation_LT.SetRange("Language Code", LanguageCode1_G);
                            TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Meta Title");
                            Page.RunModal(0, TableTranslation_LT);

                            CurrPage.Update();
                        end;
                    }
                    field("DescriptionBLOB_G[7]"; DescriptionBLOB_G[7])
                    {
                        Caption = 'Short Description';
                        Editable = false;

                        trigger OnAssistEdit()
                        var
                            WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                        begin
                            WebshopTextMgt_LC.EditText(Rec, '', LanguageCode1_G, 6, WebshopChannel1_G);    // Type  6 --> Kurzbeschreibung
                        end;
                    }
                    field("DescriptionBLOB_G[8]"; DescriptionBLOB_G[8])
                    {
                        Caption = 'Long Description';
                        Editable = false;

                        trigger OnAssistEdit()
                        var
                            WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                        begin
                            WebshopTextMgt_LC.EditText(Rec, '', LanguageCode1_G, 7, WebshopChannel1_G);    // Type = 7 --> Langbeschreibung
                        end;
                    }
                }
            }
            group("Description (Foreign Language)")
            {
                Caption = 'Description (Foreign Language)';
                group(Control5079219)
                {
                    ShowCaption = false;
                    field("Language Code 2"; LanguageCode2_G)
                    {
                        Caption = 'Language 2';
                        TableRelation = Language.Code WHERE("Webshop Description Language" = CONST(true));

                        trigger OnValidate()
                        begin
                            SetLanguageCode(FromLanguage_G::Language2);
                        end;
                    }
                    field("Webshop Channel 2"; WebshopChannel2_G)
                    {
                        Caption = 'Channel 2';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            WebshopChannel_LT: Record "Webshop Channel";
                        begin
                            if Page.RunModal(0, WebshopChannel_LT) = Action::LookupOK then begin
                                WebshopChannel2_G := WebshopChannel_LT.Code;
                                ValidateWebshopChannel2();
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            ValidateWebshopChannel2();
                        end;
                    }
                    field("Meta Title 2"; MetaTitle2_G)
                    {
                        Caption = 'Meta Title';
                        Editable = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            TableTranslation_LT: Record "Table Translation";
                        begin
                            Clear(TableTranslation_LT);
                            TableTranslation_LT.SetRange("Table ID", Database::Item);
                            TableTranslation_LT.SetRange(Code, WebshopChannel2_G);
                            TableTranslation_LT.SetRange("Code 2", "No.");
                            TableTranslation_LT.SetRange("Language Code", LanguageCode2_G);
                            TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Meta Title");
                            Page.RunModal(0, TableTranslation_LT);

                            CurrPage.Update();
                        end;
                    }
                    field("DescriptionBLOB2_G[7]"; DescriptionBLOB2_G[7])
                    {
                        Caption = 'Short Description';
                        Editable = false;

                        trigger OnAssistEdit()
                        var
                            WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                        begin
                            WebshopTextMgt_LC.EditText(Rec, '', LanguageCode2_G, 6, WebshopChannel2_G);    // Type = 0 --> Kurzbeschreibung
                        end;
                    }
                    field("DescriptionBLOB2_G[8]"; DescriptionBLOB2_G[8])
                    {
                        Caption = 'Long Description';
                        Editable = false;

                        trigger OnAssistEdit()
                        var
                            WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                        begin
                            WebshopTextMgt_LC.EditText(Rec, '', LanguageCode2_G, 7, WebshopChannel2_G);    // Type = 1 --> Langbeschreibung
                        end;
                    }
                }
            }
            part(Categories; "Webshop Categories Ass. Sub")
            {
                Caption = 'Webshop Categories';
                SubPageLink = "Item No." = FIELD("No.");
            }
            part("Dynamic Attributes"; "Dynamic Attributes Ass. Sub")
            {
                Caption = 'Dynamic Attributes';
                SubPageLink = "Item No." = FIELD("No."),
                              "Variant Code" = CONST('');
            }
            part("Free Text Attributes"; "Free Text Attributes Assigned")
            {
                Caption = 'Free Text Attributes';
                SubPageLink = "Item No." = FIELD("No.");
            }
            part("Cross Selling"; "Cross Selling Items Sub")
            {
                Caption = 'Cross Selling';
                SubPageLink = "Item No." = FIELD("No.");
            }
            part("Colours Assogned"; "Webshop Assigned Colours Sub")
            {
                Caption = 'Colours Assogned';
                SubPageLink = "Item No." = FIELD("No.");
                SubPageView = SORTING("Item No.", "Colour Code");
            }
        }
        area(factboxes)
        {
            part(Control5079207; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control5079206; "Fashion Item Detail Part")
            {
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control5079205; "Ass. Washing Labels FactBox")
            {
                SubPageLink = "Item No." = FIELD("No.");
            }
            systempart(Control5079203; Links)
            {
                Visible = true;
            }
            systempart(Control5079201; Notes)
            {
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
                    Caption = 'Stockkeepin&g Units';
                    Image = SKU;
                    RunObject = Page "Stockkeeping Unit List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    Visible = false;
                }
                action("&Bin Contents")
                {
                    Caption = '&Bin Contents';
                    Image = BinContent;
                    RunObject = Page "Item Bin Contents";
                    RunPageLink = "Item No." = FIELD("No.");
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
            }
            group(History)
            {
                Caption = 'History';
                Image = History;
                group("E&ntries")
                {
                    Caption = 'E&ntries';
                    Image = Entries;
                    action("Fehlerbericht Variantenfreigabe")
                    {
                        Caption = 'Fehlerbericht Variantenfreigabe';
                        Image = EntriesList;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page "Item Event Journal";
                        RunPageLink = "Item No." = FIELD("No."),
                                      Error = CONST(true),
                                      Checked = CONST(false);
                    }
                    action("Ledger E&ntries")
                    {
                        Caption = 'Ledger E&ntries';
                        Image = ItemLedger;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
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
                        Visible = false;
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
                        Visible = false;

                        trigger OnAction()
                        var
                            ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
                        begin
                            ItemTrackingDocMgt.ShowItemTrackingForMasterData(3, '', "No.", '', '', '', '');
                        end;
                    }
                    action("&Warehouse Entries")
                    {
                        Caption = '&Warehouse Entries';
                        Image = BinLedger;
                        RunObject = Page "Warehouse Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
                        Visible = false;
                    }
                    action("Application Worksheet")
                    {
                        Caption = 'Application Worksheet';
                        Image = ApplicationWorksheet;
                        RunObject = Page "Application Worksheet";
                        RunPageLink = "Item No." = FIELD("No.");
                        Visible = false;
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
                    action("NOS Sales Entry to Replenish")
                    {
                        Caption = 'NOS Sales Entry to Replenish';
                        Image = EntriesList;
                        RunObject = Page "NOS Sales Entry to Replenish";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                }
                group(Action5079337)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    Visible = false;
                    action(Statistics)
                    {
                        Caption = 'Statistics';
                        Image = Statistics;
                        Promoted = true;
                        PromotedCategory = Process;
                        ShortCutKey = 'F7';
                        Visible = false;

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
                        Promoted = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        var
                            InventoryMatrix_LP: Page "Inventory Matrix";
                        begin
                            Clear(InventoryMatrix_LP);
                            InventoryMatrix_LP.SetItemNoFilter("No.");
                            InventoryMatrix_LP.SetSkipSales(true);
                            InventoryMatrix_LP.SetSkipPurchases(true);
                            InventoryMatrix_LP.SetOnlyItemWithInv(true);

                            InventoryMatrix_LP.RunModal();
                        end;
                    }
                }
                action("Changes not sent")
                {
                    Caption = 'Changes not sent';
                    Image = Start;
                    RunObject = Page "Webshop Change Queue";
                    RunPageLink = "Table ID" = FILTER(27 | 70917),
                                  Code = FIELD("No."),
                                  Skip = CONST(false),
                                  "Sent Count" = CONST(0);
                    RunPageView = SORTING("Sent Count", Skip);
                }
                action("Changes sent")
                {
                    Caption = 'Changes sent';
                    Image = Start;

                    trigger OnAction()
                    var
                        WebshopChangeMgt_LC: Codeunit "Webshop Change Mgt.";
                    begin
                        WebshopChangeMgt_LC.ShowRequestsSentFromItem("No.");
                    end;
                }
            }
            group("Fashion Details")
            {
                Caption = 'Fashion Details';
                Image = ViewDetails;
                action("Webshop Item Selection")
                {
                    Caption = 'Webshop Item Selection';
                    Image = ItemLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Webshop Item Selections";
                    RunPageLink = "Source Code 1" = FIELD("No.");
                }
                action(Colours)
                {
                    Caption = 'Colours';
                    Image = Category;
                    RunObject = Page "Assigned Colours Webshop";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Season Colour")
                {
                    Caption = 'Season Colour';
                    Image = Category;
                    RunObject = Page "Season Colour";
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
                    Visible = false;
                }
                action("Ident Nos.")
                {
                    Caption = 'Ident Nos.';
                    Image = SuggestNumber;
                    RunObject = Page "Ident Numbers List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    Visible = false;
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
                action(Oversizes)
                {
                    Caption = 'Oversizes';
                    Image = Segment;
                    RunObject = Page "Item Oversizes";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Size Run", Size);
                    Visible = false;
                }
                action("Keep in Stock Quantities")
                {
                    Caption = 'Keep in Stock Quantities';
                    Image = ShowSelected;
                    RunObject = Page "Keep in Stock Quantity List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Starting Date");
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
                    Visible = false;
                }
                action("Nonstoc&k Items")
                {
                    Caption = 'Nonstoc&k Items';
                    Image = NonStockItem;
                    RunObject = Page "Catalog Item List";
                    Visible = false;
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
                action("Ser&vice Items")
                {
                    Caption = 'Ser&vice Items';
                    Image = ServiceItem;
                    RunObject = Page "Service Items";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    Visible = false;
                }
                action("Troubleshooting Setup")
                {
                    Caption = 'Troubleshooting Setup';
                    Image = Troubleshoot;
                    RunObject = Page "Troubleshooting Setup";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                    Visible = false;
                }
                action(Troubleshooting)
                {
                    Caption = 'Troubleshooting';
                    Image = Troubleshoot;
                    Visible = false;

                    trigger OnAction()
                    var
                        TroubleshootingHeader: Record "Troubleshooting Header";
                    begin
                        TroubleshootingHeader.ShowForItem(Rec);
                    end;
                }
                action("External Documents")
                {
                    Caption = 'External Documents';
                    Image = Text;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                        RecordRef_LRR: RecordRef;
                    begin
                        // Fashion SF 29.07.16...
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                        // ...Fashion SF 29.07.16
                    end;
                }
                action("Washing Labels")
                {
                    Caption = 'Washing Labels';
                    Image = Links;
                    RunObject = Page "Assigned Washing Labels";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                group("R&esource")
                {
                    Caption = 'R&esource';
                    Image = Resource;
                    Visible = false;
                    action("Resource Skills")
                    {
                        Caption = 'Resource Skills';
                        Image = ResourceSkills;
                        RunObject = Page "Resource Skills";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        Visible = false;
                    }
                    action("Skilled Resources")
                    {
                        Caption = 'Skilled Resources';
                        Image = ResourceSkills;

                        trigger OnAction()
                        var
                            ResourceSkill: Record "Resource Skill";
                        begin
                            Clear(SkilledResourceList_GP);
                            SkilledResourceList_GP.Initialize(ResourceSkill.Type::Item, "No.", Description);
                            SkilledResourceList_GP.RunModal();
                        end;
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
            group("Assembly/Production")
            {
                Caption = 'Assembly/Production';
                Image = Production;
                Visible = false;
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
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action(Action5079289)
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
                    action(Action5079288)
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
                    Visible = false;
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
                    action("Whs. Shipments")
                    {
                        Caption = 'Whs. Shipments';
                        Promoted = false;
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
                        Caption = 'Posted Whs. Shipments';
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
                        Image = Shipment;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Posted Sales Shipment Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING("No.", Colour, "Size Run", Size, "Posting Date");
                    }
                    action("Posted Invoices")
                    {
                        Caption = 'Posted Invoices';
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
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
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
                action(Action5079271)
                {
                    Caption = 'Prices';
                    Image = ResourcePrice;
                    RunObject = Page "Purchase Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Action5079270)
                {
                    Caption = 'Line Discounts';
                    Image = LineDiscount;
                    RunObject = Page "Purchase Line Discounts";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action(Action5079269)
                {
                    Caption = 'Prepa&yment Percentages';
                    Image = PrepaymentPercentages;
                    RunObject = Page "Purchase Prepmt. Percentages";
                    RunPageLink = "Item No." = FIELD("No.");
                    Visible = false;
                }
                action("Pla&nned Delivery Dates")
                {
                    Caption = 'Pla&nned Delivery Dates';
                    Image = CalendarWorkcenter;
                    Visible = false;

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
                group(Action5079267)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action(Action5079266)
                    {
                        Caption = 'Orders';
                        Image = Document;
                        RunObject = Page "Purchase Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action(Action5079265)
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
                        Visible = false;
                    }
                }
                group(Action5079263)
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
                    action(Action5079261)
                    {
                        Caption = 'Posted Invoices';
                        Image = PostedVendorBill;
                        RunObject = Page "Posted Purchase Invoice Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.", "Variant Code");
                    }
                    action(Action5079260)
                    {
                        Caption = 'Posted Credit Memos';
                        Image = Check;
                        RunObject = Page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING("No.", Colour, "Size Run", Size, "Posting Date");
                    }
                }
            }
            group(Webshop)
            {
                Caption = 'Webshop';
                Image = Sales;
                action(Availability)
                {
                    Caption = 'Availability';
                    Image = ItemAvailability;
                    RunObject = Page "Webshop Availabilities";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action(Price)
                {
                    Caption = 'Price';
                    Image = SalesPrices;
                    RunObject = Page "Webshop Daily Sales Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Starte Freigabe für Webshop")
                {
                    Caption = 'Starte Freigabe für Webshop';
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ReleaseWebshopMgt_LC: Codeunit "Webshop Release Mgt.";
                    begin
                        Clear(ReleaseWebshopMgt_LC);
                        ReleaseWebshopMgt_LC.CheckSingleItem(Rec, true);
                    end;
                }
                action("Copy Webshop Properties to Item Selection")
                {
                    Caption = 'Copy Webshop Properties to Item Selection';
                    Image = Copy;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        WebshopMgt_LC: Codeunit "Webshop Mgt.";
                    begin
                        Clear(WebshopMgt_LC);
                        WebshopMgt_LC.StartCopyFromItem(Rec);
                    end;
                }
                action("&Create Stockkeeping Unit")
                {
                    Caption = '&Create Stockkeeping Unit';
                    Image = CreateSKU;
                    Visible = false;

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
                    Visible = false;

                    trigger OnAction()
                    var
                        PhysInvtCountMgt: Codeunit "Phys. Invt. Count.-Management";
                    begin
                        PhysInvtCountMgt.UpdateItemPhysInvtCount(Rec);
                    end;
                }
                action("Apply Template")
                {
                    Caption = 'Apply Template';
                    Ellipsis = true;
                    Image = ApplyTemplate;
                    Visible = false;

                    trigger OnAction()
                    var
                        TemplateMgt: Codeunit "Config. Template Management";
                        RecRef: RecordRef;
                    begin
                        RecRef.GetTable(Rec);
                        TemplateMgt.UpdateFromTemplateSelection(RecRef);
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
                action("Create &Lot's")
                {
                    Caption = 'Create &Lot''s';
                    Image = NewLotProperties;
                    Visible = false;

                    trigger OnAction()
                    var
                        LotMgt_LC: Codeunit "Lot Mgt.";
                    begin
                        // BEDAV THK 14.04.16...
                        LotMgt_LC.CreateLot(Rec);
                        // ...BEDAV THK 14.04.16
                    end;
                }
                action("Start Item Correction")
                {
                    Caption = 'Start Item Correction';
                    Image = Start;

                    trigger OnAction()
                    var
                        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
                    begin
                        Clear(CorrectionMgtItem_LC);
                        CorrectionMgtItem_LC.StartItemCorrection("No.", true);
                    end;
                }
            }
            action("Requisition Worksheet")
            {
                Caption = 'Requisition Worksheet';
                Image = Worksheet;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Req. Worksheet";
                Visible = false;
            }
            action("Item Journal")
            {
                Caption = 'Item Journal';
                Image = Journals;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Item Journal";
            }
            action("Item Reclassification Journal")
            {
                Caption = 'Item Reclassification Journal';
                Image = Journals;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Item Reclass. Journal";
            }
            action("Item Tracing")
            {
                Caption = 'Item Tracing';
                Image = ItemTracing;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Item Tracing";
                Visible = false;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopTextMgt_LC.GetFirstLanguageChannelFromItem(Rec, LanguageCode1_G, WebshopChannel1_G);

        WebshopTextMgt_LC.GetFirstLanguageChannelFromItem(Rec, LanguageCode2_G, WebshopChannel2_G);

        SetLanguageCode(FromLanguage_G::Language1);
        SetLanguageCode(FromLanguage_G::Language2);
    end;

    trigger OnAfterGetRecord()
    begin
        EnablePlanningControls();
        EnableCostingControls();
        ShowDim_FN();
    end;

    trigger OnInit()
    begin
        UnitCostEnable_G := true;
        StandardCostEnable_G := true;
        OverflowLevelEnable_G := true;
        DampenerQtyEnable_G := true;
        DampenerPeriodEnable_G := true;
        LotAccumulationPeriodEnable_G := true;
        ReschedulingPeriodEnable_G := true;
        IncludeInventoryEnable_G := true;
        OrderMultipleEnable_G := true;
        MaximumOrderQtyEnable_G := true;
        MinimumOrderQtyEnable_G := true;
        MaximumInventoryEnable_G := true;
        ReorderQtyEnable_G := true;
        ReorderPointEnable_G := true;
        SafetyStockQtyEnable_G := true;
        SafetyLeadTimeEnable_G := true;
        TimeBucketEnable_G := true;
        FDim1Editable_G := true;
        FDim2Editable_G := true;
        FDim3Editable_G := true;
        FDim4Editable_G := true;
        FDim5Editable_G := true;
        FDim6Editable_G := true;
        FDim7Editable_G := true;
        FDim8Editable_G := true;
        FDim9Editable_G := true;
        FDim10Editable_G := true;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        EnablePlanningControls();
        EnableCostingControls();
        Ingredient := false;
    end;

    trigger OnOpenPage()
    var
        WebshopSetup_LT: Record "Webshop Setup";
        DeuLbl: Label 'DEU';
        EnuLbl: Label 'ENU';
    begin
        WebshopSetup_LT.Get();
        if WebshopSetup_LT."Default Webshop Language 1" <> '' then
            LanguageCode1_G := WebshopSetup_LT."Default Webshop Language 1"
        else
            LanguageCode1_G := DeuLbl;

        if WebshopSetup_LT."Default Webshop Language 2" <> '' then
            LanguageCode2_G := WebshopSetup_LT."Default Webshop Language 2"
        else
            LanguageCode2_G := EnuLbl;
    end;

    var
        CalculateStandardCost_GC: Codeunit "Calculate Standard Cost";
        SkilledResourceList_GP: Page "Skilled Resource List";
        EditNewItemQst: Label 'Do you want to edit the new item?';
        [InDataSet]
        TimeBucketEnable_G: Boolean;
        [InDataSet]
        SafetyLeadTimeEnable_G: Boolean;
        [InDataSet]
        SafetyStockQtyEnable_G: Boolean;
        [InDataSet]
        ReorderPointEnable_G: Boolean;
        [InDataSet]
        ReorderQtyEnable_G: Boolean;
        [InDataSet]
        MaximumInventoryEnable_G: Boolean;
        [InDataSet]
        MinimumOrderQtyEnable_G: Boolean;
        [InDataSet]
        MaximumOrderQtyEnable_G: Boolean;
        [InDataSet]
        OrderMultipleEnable_G: Boolean;
        [InDataSet]
        IncludeInventoryEnable_G: Boolean;
        [InDataSet]
        ReschedulingPeriodEnable_G: Boolean;
        [InDataSet]
        LotAccumulationPeriodEnable_G: Boolean;
        [InDataSet]
        DampenerPeriodEnable_G: Boolean;
        [InDataSet]
        DampenerQtyEnable_G: Boolean;
        [InDataSet]
        OverflowLevelEnable_G: Boolean;
        [InDataSet]
        StandardCostEnable_G: Boolean;
        [InDataSet]
        UnitCostEnable_G: Boolean;
        DimCaption_G: array[10] of Text[30];
        [InDataSet]
        FDim1Editable_G: Boolean;
        [InDataSet]
        FDim2Editable_G: Boolean;
        [InDataSet]
        FDim3Editable_G: Boolean;
        [InDataSet]
        FDim4Editable_G: Boolean;
        [InDataSet]
        FDim5Editable_G: Boolean;
        [InDataSet]
        FDim6Editable_G: Boolean;
        [InDataSet]
        FDim7Editable_G: Boolean;
        [InDataSet]
        FDim8Editable_G: Boolean;
        [InDataSet]
        FDim9Editable_G: Boolean;
        [InDataSet]
        FDim10Editable_G: Boolean;
        LanguageCode1_G: Code[10];
        LanguageCode2_G: Code[10];
        DescriptionBLOB_G: array[10] of Text[1024];
        DescriptionBLOB2_G: array[10] of Text[1024];
        ExistDescription_G: array[10] of Boolean;
        ExistDescription2_G: array[10] of Boolean;
        FromLanguage_G: Option Language1,Language2;
        MetaTitle_G: Text[50];
        MetaTitle2_G: Text[50];
        WebshopChannel1_G: Code[10];
        WebshopChannel2_G: Code[10];

    [Scope('OnPrem')]
    procedure EnablePlanningControls()
    var
        PlanningGetParam_LC: Codeunit "Planning-Get Parameters";
        TimeBucketEnabled_L: Boolean;
        SafetyLeadTimeEnabled_L: Boolean;
        SafetyStockQtyEnabled_L: Boolean;
        ReorderPointEnabled_L: Boolean;
        ReorderQtyEnabled_L: Boolean;
        MaximumInventoryEnabled_L: Boolean;
        MinimumOrderQtyEnabled_L: Boolean;
        MaximumOrderQtyEnabled_L: Boolean;
        OrderMultipleEnabled_L: Boolean;
        IncludeInventoryEnabled_L: Boolean;
        ReschedulingPeriodEnabled_L: Boolean;
        LotAccumulationPeriodEnabled_L: Boolean;
        DampenerPeriodEnabled_L: Boolean;
        DampenerQtyEnabled_L: Boolean;
        OverflowLevelEnabled_L: Boolean;
    begin
        PlanningGetParam_LC.SetUpPlanningControls("Reordering Policy", "Include Inventory",
          TimeBucketEnabled_L, SafetyLeadTimeEnabled_L, SafetyStockQtyEnabled_L,
          ReorderPointEnabled_L, ReorderQtyEnabled_L, MaximumInventoryEnabled_L,
          MinimumOrderQtyEnabled_L, MaximumOrderQtyEnabled_L, OrderMultipleEnabled_L, IncludeInventoryEnabled_L,
          ReschedulingPeriodEnabled_L, LotAccumulationPeriodEnabled_L,
          DampenerPeriodEnabled_L, DampenerQtyEnabled_L, OverflowLevelEnabled_L);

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

    [Scope('OnPrem')]
    procedure EnableCostingControls()
    begin
        StandardCostEnable_G := "Costing Method" = "Costing Method"::Standard;
        UnitCostEnable_G := "Costing Method" <> "Costing Method"::Standard;
    end;

    [Scope('OnPrem')]
    procedure ShowDim_FN()
    var
        FashionDefDim_LT: Record "Fashion Default Dimension";
        DimEdit_L: array[10] of Boolean;
    begin
        FashionDefDim_LT.FashDimCaptions(DimCaption_G);
        FashionDefDim_LT.FashDimNeedInput(Database::"Item Category", "Item Category Code", DimEdit_L);

        FDim1Editable_G := DimEdit_L[1];
        FDim2Editable_G := DimEdit_L[2];
        FDim3Editable_G := DimEdit_L[3];
        FDim4Editable_G := DimEdit_L[4];
        FDim5Editable_G := DimEdit_L[5];
        FDim6Editable_G := DimEdit_L[6];
        FDim7Editable_G := DimEdit_L[7];
        FDim8Editable_G := DimEdit_L[8];
        FDim9Editable_G := DimEdit_L[9];
        FDim10Editable_G := DimEdit_L[10];
    end;

    [Scope('OnPrem')]
    procedure SetLanguageCode(FromLanguage_P: Option Language1,Language2)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
    begin
        Clear(WebshopMgt_LC);
        if WebshopChannel1_G = '' then
            WebshopChannel1_G := WebshopMgt_LC.GetDefaulltWebshopChannel();

        if WebshopChannel2_G = '' then
            WebshopChannel2_G := WebshopMgt_LC.GetDefaulltWebshopChannel();

        case FromLanguage_P of
            FromLanguage_P::Language1:
                begin
                    WebshopTextMgt_LC.FillTextArrays(DescriptionBLOB_G, ExistDescription_G, Rec, '', LanguageCode1_G, WebshopChannel1_G);
                    MetaTitle_G := WebshopTextMgt_LC.GetMetaTitle(Rec, LanguageCode1_G, WebshopChannel1_G);
                end;
            FromLanguage_P::Language2:
                begin
                    WebshopTextMgt_LC.FillTextArrays(DescriptionBLOB2_G, ExistDescription2_G, Rec, '', LanguageCode2_G, WebshopChannel2_G);
                    MetaTitle2_G := WebshopTextMgt_LC.GetMetaTitle(Rec, LanguageCode2_G, WebshopChannel2_G);
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure ValidateWebshopChannel1()
    begin
        SetLanguageCode(FromLanguage_G::Language1);
    end;

    [Scope('OnPrem')]
    procedure ValidateWebshopChannel2()
    begin
        SetLanguageCode(FromLanguage_G::Language2);
    end;
}

