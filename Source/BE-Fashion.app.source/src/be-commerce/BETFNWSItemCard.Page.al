/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407558 "BET FN WS Item Card"
{
    // [be-commerce]
    // beterna KWE 26.07.2019 - Create &EAN Numbers.OnAction() ItemFunctions_LC verwendet

    Caption = 'Webshop Item Card';
    PageType = Card;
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

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit() then
                            CurrPage.Update();
                    end;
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
                    Importance = Promoted;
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
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Main Waregroup"; Rec."BET FN Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                }
                field(Division; Rec."BET FN Division")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                }
                field(Season; Rec."BET FN Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field(Brand; Rec."BET FN Brand")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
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
                field("Webshop Item"; Rec."BET FN WS Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Item.';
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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Language Code 1.';
                        Caption = 'Language 1';
                        TableRelation = Language.Code WHERE("BET FN WS Description Language" = CONST(true));

                        trigger OnValidate()
                        begin
                            SetLanguageCode(FromLanguage_G::Language1);
                        end;
                    }
                    field("Webshop Channel 1"; WebshopChannel1_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Webshop Channel 1.';
                        Caption = 'Channel 1';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            WebshopChannel_LT: Record "BET FN WS Channel";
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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Meta Title.';
                        Caption = 'Meta Title';
                        Editable = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            TableTranslation_LT: Record "BET FN Table Translation";
                        begin
                            Clear(TableTranslation_LT);
                            TableTranslation_LT.SetRange("Table ID", Database::Item);
                            TableTranslation_LT.SetRange(Code, WebshopChannel1_G);
                            TableTranslation_LT.SetRange("Code 2", Rec."No.");
                            TableTranslation_LT.SetRange("Language Code", LanguageCode1_G);
                            TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Meta Title");
                            Page.RunModal(0, TableTranslation_LT);

                            CurrPage.Update();
                        end;
                    }
                    field("DescriptionBLOB_G[7]"; DescriptionBLOB_G[7])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DescriptionBLOB_G[7].';
                        Caption = 'Short Description';
                        Editable = false;

                        trigger OnAssistEdit()
                        var
                            WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                        begin
                            WebshopTextMgt_LC.EditText(Rec, '', LanguageCode1_G, 6, WebshopChannel1_G);    // Type  6 --> Kurzbeschreibung
                        end;
                    }
                    field("DescriptionBLOB_G[8]"; DescriptionBLOB_G[8])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DescriptionBLOB_G[8].';
                        Caption = 'Long Description';
                        Editable = false;

                        trigger OnAssistEdit()
                        var
                            WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                        begin
                            WebshopTextMgt_LC.EditText(Rec, '', LanguageCode1_G, 7, WebshopChannel1_G);    // Type = 7 --> Langbeschreibung
                        end;
                    }
                }
            }
            group("Description (Additional Language)")
            {
                Caption = 'Description (Additional Language)';
                group(Control5079219)
                {
                    ShowCaption = false;
                    field("Language Code 2"; LanguageCode2_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Language Code 2.';
                        Caption = 'Language 2';
                        TableRelation = Language.Code WHERE("BET FN WS Description Language" = CONST(true));

                        trigger OnValidate()
                        begin
                            SetLanguageCode(FromLanguage_G::Language2);
                        end;
                    }
                    field("Webshop Channel 2"; WebshopChannel2_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Webshop Channel 2.';
                        Caption = 'Channel 2';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            WebshopChannel_LT: Record "BET FN WS Channel";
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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Meta Title 2.';
                        Caption = 'Meta Title';
                        Editable = false;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            TableTranslation_LT: Record "BET FN Table Translation";
                        begin
                            Clear(TableTranslation_LT);
                            TableTranslation_LT.SetRange("Table ID", Database::Item);
                            TableTranslation_LT.SetRange(Code, WebshopChannel2_G);
                            TableTranslation_LT.SetRange("Code 2", Rec."No.");
                            TableTranslation_LT.SetRange("Language Code", LanguageCode2_G);
                            TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Meta Title");
                            Page.RunModal(0, TableTranslation_LT);

                            CurrPage.Update();
                        end;
                    }
                    field("DescriptionBLOB2_G[7]"; DescriptionBLOB2_G[7])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DescriptionBLOB2_G[7].';
                        Caption = 'Short Description';
                        Editable = false;

                        trigger OnAssistEdit()
                        var
                            WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                        begin
                            WebshopTextMgt_LC.EditText(Rec, '', LanguageCode2_G, 6, WebshopChannel2_G);    // Type = 0 --> Kurzbeschreibung
                        end;
                    }
                    field("DescriptionBLOB2_G[8]"; DescriptionBLOB2_G[8])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        Caption = 'Long Description';
                        Editable = false;

                        trigger OnAssistEdit()
                        var
                            WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                        begin
                            WebshopTextMgt_LC.EditText(Rec, '', LanguageCode2_G, 7, WebshopChannel2_G);    // Type = 1 --> Langbeschreibung
                        end;
                    }
                }
            }
            part(Categories; "BET FN WS Cats Assgd Subp")
            {
                ApplicationArea = All;
                Caption = 'Webshop Categories';
                SubPageLink = "Item No." = FIELD("No.");
            }
            part("Dynamic Attributes"; "BET FN Dyn Attrs Assgd Subp")
            {
                ApplicationArea = All;
                Caption = 'Dynamic Attributes';
                SubPageLink = "Item No." = FIELD("No."),
                              "Variant Code" = CONST('');
            }
            part("Free Text Attributes"; "BET FN Free Text Attrs Assgd")
            {
                ApplicationArea = All;
                Caption = 'Free Text Attributes';
                SubPageLink = "Item No." = FIELD("No.");
            }
            part("Cross Selling"; "BET FN Cross Sellg Items Subp")
            {
                ApplicationArea = All;
                Caption = 'Cross Selling';
                SubPageLink = "Item No." = FIELD("No.");
            }
            part("Colours Assigned"; "BET FN WS Colours Assgd Subp")
            {
                ApplicationArea = All;
                Caption = 'Colours Assigned';
                SubPageLink = "Item No." = FIELD("No.");
                SubPageView = SORTING("Item No.", "Colour Code");
            }
        }
        area(factboxes)
        {
            part(Control5079207; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control5079206; "BET FN Fashion Item Dtl Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control5079205; "BET FN Assgd Wshg Lbls FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("No.");
            }
            systempart(Control5079203; Links)
            {
                ApplicationArea = All;
                Visible = true;
            }
            systempart(Control5079201; Notes)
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
                    Tooltip = 'Stockkeepin&g Units';
                    Image = SKU;
                    RunObject = Page "Stockkeeping Unit List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    Visible = false;
                }
                action("&Bin Contents")
                {
                    ApplicationArea = All;
                    Caption = '&Bin Contents';
                    Tooltip = '&Bin Contents';
                    Image = BinContent;
                    RunObject = Page "Item Bin Contents";
                    RunPageLink = "Item No." = FIELD("No.");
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
            }
            group(History)
            {
                Caption = 'History';
                Image = History;
                group("E&ntries")
                {
                    Caption = 'E&ntries';
                    Image = Entries;
                    action("Item Events with Error")
                    {
                        ApplicationArea = All;
                        Caption = 'Error Report';
                        Tooltip = 'Show all errors that occured during the release process.';
                        Image = EntriesList;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page "BET FN Item Event Journal";
                        RunPageLink = "Item No." = FIELD("No."),
                                      Error = CONST(true),
                                      Checked = CONST(false);
                    }
                    action("Ledger E&ntries")
                    {
                        ApplicationArea = All;
                        Caption = 'Ledger E&ntries';
                        Tooltip = 'Ledger E&ntries';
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
                        Tooltip = '&Reservation Entries';
                        Image = ReservationLedger;
                        RunObject = Page "Reservation Entries";
                        RunPageLink = "Reservation Status" = CONST(Reservation),
                                      "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Reservation Status");
                        Visible = false;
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
                        Visible = false;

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
                        Caption = '&Warehouse Entries';
                        Tooltip = '&Warehouse Entries';
                        Image = BinLedger;
                        RunObject = Page "Warehouse Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
                        Visible = false;
                    }
                    action("Application Worksheet")
                    {
                        ApplicationArea = All;
                        Caption = 'Application Worksheet';
                        Tooltip = 'Application Worksheet';
                        Image = ApplicationWorksheet;
                        RunObject = Page "Application Worksheet";
                        RunPageLink = "Item No." = FIELD("No.");
                        Visible = false;
                    }
                    action("Deducer Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Deducer Entries';
                        Tooltip = 'Deducer Entries';
                        Image = ValueLedger;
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
                    action("Correction Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Correction Entries';
                        Tooltip = 'Correction Entries';
                        Image = EntriesList;
                        RunObject = Page "BET FN Correction Entry Item";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Correction Done");
                    }
                    action("NOS Sales Entry to Replenish")
                    {
                        ApplicationArea = All;
                        Caption = 'NOS Sales Entry to Replenish';
                        Tooltip = 'NOS Sales Entry to Replenish';
                        Image = EntriesList;
                        RunObject = Page "BET FN NOS Sales Ent To Rplnsh";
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
                        ApplicationArea = All;
                        Caption = 'Statistics';
                        Tooltip = 'Statistics';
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
                        Promoted = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        var
                            InventoryMatrix_LP: Page "BET FN Inventory Matrix";
                        begin
                            Clear(InventoryMatrix_LP);
                            InventoryMatrix_LP.SetItemNoFilter(Rec."No.");
                            InventoryMatrix_LP.SetSkipSales(true);
                            InventoryMatrix_LP.SetSkipPurchases(true);
                            InventoryMatrix_LP.SetOnlyItemWithInv(true);

                            InventoryMatrix_LP.RunModal();
                        end;
                    }
                }
            }
            group("Item Assigned")
            {
                Caption = 'Item';
                Image = ViewDetails;
                action("Webshop Item Selection")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Item Selection';
                    Tooltip = 'Webshop Item Selection';
                    Image = ItemLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN WS Item Selections";
                    RunPageLink = "Source Code 1" = FIELD("No.");
                }
                action(Colours)
                {
                    ApplicationArea = All;
                    Caption = 'Colours';
                    Tooltip = 'Colours';
                    Image = Category;
                    RunObject = Page "BET FN WS Colours Assigned";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Season Colour")
                {
                    ApplicationArea = All;
                    Caption = 'Season Colours';
                    Tooltip = 'Season Colours';
                    Image = Category;
                    RunObject = Page "BET FN Season Colours";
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
                    Visible = false;
                }
                action("Ident Nos.")
                {
                    ApplicationArea = All;
                    Caption = 'Ident Nos.';
                    Tooltip = 'Ident Nos.';
                    Image = SuggestNumber;
                    RunObject = Page "BET FN Identification Nos Lt";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    Visible = false;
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
                action(Oversizes)
                {
                    ApplicationArea = All;
                    Caption = 'Oversizes';
                    Tooltip = 'Oversizes';
                    Image = Segment;
                    RunObject = Page "BET FN Item Oversizes";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Size Run", Size);
                    Visible = false;
                }
                action("Keep in Stock Quantities")
                {
                    ApplicationArea = All;
                    Caption = 'Keep in Stock Quantities';
                    Tooltip = 'Keep in Stock Quantities';
                    Image = ShowSelected;
                    RunObject = Page "BET FN Keep In Stock Qty Lt";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Starting Date");
                }
                action("Retail Actions")
                {
                    ApplicationArea = All;
                    Caption = 'Retail Actions';
                    Tooltip = 'Retail Actions';
                    Image = "Action";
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
                    Visible = false;
                }
                action("Nonstoc&k Items")
                {
                    ApplicationArea = All;
                    Caption = 'Nonstoc&k Items';
                    Tooltip = 'Nonstock Items';
                    Image = NonStockItem;
                    RunObject = Page "Catalog Item List";
                    Visible = false;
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
                action("Ser&vice Items")
                {
                    ApplicationArea = All;
                    Caption = 'Ser&vice Items';
                    Tooltip = 'Ser&vice Items';
                    Image = ServiceItem;
                    RunObject = Page "Service Items";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    Visible = false;
                }
                action("Troubleshooting Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Troubleshooting Setup';
                    Tooltip = 'Troubleshooting Setup';
                    Image = Troubleshoot;
                    RunObject = Page "Troubleshooting Setup";
                    RunPageLink = Type = CONST(Item),
                                  "No." = FIELD("No.");
                    Visible = false;
                }
                action(Troubleshooting)
                {
                    ApplicationArea = All;
                    Caption = 'Troubleshooting';
                    Tooltip = 'Troubleshooting';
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
                    ApplicationArea = All;
                    Caption = 'External Documents';
                    Tooltip = 'Open the list of attached external documents.';
                    Image = Text;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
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
                    ApplicationArea = All;
                    Caption = 'Washing Labels';
                    Tooltip = 'Washing Labels';
                    Image = Links;
                    RunObject = Page "BET FN Assigned Washing Labels";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                group("R&esource")
                {
                    Caption = 'R&esource';
                    Image = Resource;
                    Visible = false;
                    action("Resource Skills")
                    {
                        ApplicationArea = All;
                        Caption = 'Resource Skills';
                        Tooltip = 'Resource Skills';
                        Image = ResourceSkills;
                        RunObject = Page "Resource Skills";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        Visible = false;
                    }
                    action("Skilled Resources")
                    {
                        ApplicationArea = All;
                        Caption = 'Skilled Resources';
                        Tooltip = 'Skilled Resources';
                        Image = ResourceSkills;

                        trigger OnAction()
                        var
                            ResourceSkill: Record "Resource Skill";
                        begin
                            Clear(SkilledResourceList_GP);
                            SkilledResourceList_GP.Initialize(ResourceSkill.Type::Item, Rec."No.", Rec.Description);
                            SkilledResourceList_GP.RunModal();
                        end;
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
            group("Assembly/Production")
            {
                Caption = 'Assembly/Production';
                Image = Production;
                Visible = false;
                action(Structure)
                {
                    ApplicationArea = All;
                    Caption = 'Structure';
                    Tooltip = 'Structure';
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
                    Tooltip = 'Cost Shares';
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
                        ApplicationArea = All;
                        Caption = 'Assembly BOM';
                        Tooltip = 'Assembly BOM';
                        Image = BOM;
                        RunObject = Page "Assembly BOM";
                        RunPageLink = "Parent Item No." = FIELD("No.");
                    }
                    action("Where-Used")
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used';
                        Tooltip = 'Where-Used';
                        Image = Track;
                        RunObject = Page "Where-Used List";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.");
                    }
                    action("Calc. Stan&dard Cost")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Stan&dard Cost';
                        Tooltip = 'Calc. Standard Cost';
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
                        Tooltip = 'Calc. Unit Price';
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
                        Tooltip = 'Production BOM';
                        Image = BOM;
                        RunObject = Page "Production BOM";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action(Action5079289)
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used';
                        Tooltip = 'Where-Used';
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
                        ApplicationArea = All;
                        Caption = 'Calc. Stan&dard Cost';
                        Tooltip = 'Calc. Standard Cost';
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
                Caption = 'S&ales';
                Image = Sales;
                action(Prices)
                {
                    ApplicationArea = All;
                    Caption = 'Sales Prices';
                    Image = SalesPrices;
                    RunObject = Page "Sales Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    Visible = not ExtendedPriceEnabled;
                    ToolTip = 'Set up sales prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                    ObsoleteTag = '17.0';
                }
                action("Line Discounts")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Discounts';
                    Image = LineDiscount;
                    RunObject = Page "Sales Line Discounts";
                    RunPageLink = Type = CONST(Item),
                                  Code = FIELD("No.");
                    RunPageView = SORTING(Type, Code);
                    Visible = not ExtendedPriceEnabled;
                    ToolTip = 'Set up sales discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                    ObsoleteTag = '17.0';
                }
                action("Prepa&yment Percentages")
                {
                    ApplicationArea = All;
                    Caption = 'Prepa&yment Percentages';
                    Tooltip = 'Prepa&yment Percentages';
                    Image = PrepaymentPercentages;
                    RunObject = Page "Sales Prepayment Percentages";
                    RunPageLink = "Item No." = FIELD("No.");
                    Visible = false;
                }
                action("Sales Bonus")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus';
                    Tooltip = 'Sales Bonus';
                    Image = TeamSales;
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
                    action("Whs. Shipments")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Shipments';
                        ToolTip = 'View the list of ongoing warehouse shipments.';
                        Image = NewWarehouseShipment;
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
                        ApplicationArea = All;
                        Caption = 'Posted Whs. Shipments';
                        Tooltip = 'Posted Whs. Shipments';
                        Image = PostedShipment;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Posted Whse. Shipment Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Sales Shipments")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Shipments';
                        Tooltip = 'Sales Shipments';
                        Image = Shipment;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Posted Sales Shipment Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action("Posted Invoices")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        Tooltip = 'Posted Invoices';
                        Image = Invoice;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Posted Sales Invoice Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action("Posted Credit Memos")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        Tooltip = 'Posted Credit Memos';
                        Image = PostedCreditMemo;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Page "Posted Sales Credit Memo Lines";
                        RunPageLink = "No." = FIELD("No.");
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
                action(Action5079271)
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Prices';
                    Image = Price;
                    RunObject = Page "Purchase Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    Visible = not ExtendedPriceEnabled;
                    ToolTip = 'Set up purchase prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                    ObsoleteTag = '17.0';
                }
                action(Action5079270)
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Discounts';
                    Image = LineDiscount;
                    RunObject = Page "Purchase Line Discounts";
                    RunPageLink = "Item No." = FIELD("No.");
                    Visible = not ExtendedPriceEnabled;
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
                action(Action5079269)
                {
                    ApplicationArea = All;
                    Caption = 'Prepa&yment Percentages';
                    Tooltip = 'Prepa&yment Percentages';
                    Image = PrepaymentPercentages;
                    RunObject = Page "Purchase Prepmt. Percentages";
                    RunPageLink = "Item No." = FIELD("No.");
                    Visible = false;
                }
                action("Pla&nned Delivery Dates")
                {
                    ApplicationArea = All;
                    Caption = 'Pla&nned Delivery Dates';
                    Tooltip = 'Pla&nned Delivery Dates';
                    Image = CalendarWorkcenter;
                    Visible = false;

                    trigger OnAction()
                    var
                        FashionSetup_LT: Record "BET FN Fashion Setup";
                        ProdPlan_LT: Record "BET FN Product Planning";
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
                        ApplicationArea = All;
                        Caption = 'Purchase Orders';
                        Tooltip = 'Purchase Orders';
                        Image = Document;
                        RunObject = Page "Purchase Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action(Action5079265)
                    {
                        ApplicationArea = All;
                        Caption = 'Return Orders';
                        ToolTip = 'Open the list of ongoing return orders.';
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
                        Visible = false;
                    }
                }
                group(Action5079263)
                {
                    Caption = 'Posted Documents';
                    Image = PostBatch;
                    action("Purchase Receipts")
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Receipts';
                        Tooltip = 'Purchase Receipts';
                        Image = ShipmentLines;
                        RunObject = Page "Posted Purchase Receipt Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action(Action5079261)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        Tooltip = 'Posted Invoices';
                        Image = PostedVendorBill;
                        RunObject = Page "Posted Purchase Invoice Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action(Action5079260)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        Tooltip = 'Posted Credit Memos';
                        Image = Check;
                        RunObject = Page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                }
            }
            group(Webshop)
            {
                Caption = 'Webshop';
                Image = Sales;
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'WS Availability';
                    Tooltip = 'WS Availability';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN WS Availabilities";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action(Price)
                {
                    ApplicationArea = All;
                    Tooltip = 'WS Sales Prices';
                    Image = SalesPrices;
                    RunObject = Page "BET FN WS Daily Sales Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Change Queue unsent")
                {
                    ApplicationArea = All;
                    Caption = 'Change Queue unsent';
                    Tooltip = 'Change Queue unsent';
                    Image = Start;
                    RunObject = Page "BET FN WS Change Queue";
                    RunPageLink = "Table ID" = FILTER(27 | 70917),
                                  Code = FIELD("No."),
                                  Skip = CONST(false),
                                  "No. of HTTP Requests" = CONST(0);
                }
                action("Change Queue sent")
                {
                    ApplicationArea = All;
                    Caption = 'Change Queue sent';
                    Tooltip = 'Change Queue sent';
                    Image = Start;
                    Promoted = true;
                    RunObject = Page "BET FN WS Change Queue";
                    RunPageLink = "Table ID" = FILTER(27 | 70917),
                                  Code = FIELD("No."),
                                  Skip = CONST(false),
                                  "No. of HTTP Requests" = Filter('>0');
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Release")
                {
                    ApplicationArea = All;
                    Caption = 'Release';
                    Tooltip = 'Start releasing the item for the webshop';
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ReleaseWebshopMgt_LC: Codeunit "BET FN WS Release Mgt";
                    begin
                        Clear(ReleaseWebshopMgt_LC);
                        ReleaseWebshopMgt_LC.CheckSingleItem(Rec, true);
                    end;
                }
                action("Copy Webshop Properties to Item Selection")
                {
                    ApplicationArea = All;
                    Caption = 'Copy Webshop Properties';
                    Tooltip = 'Copy Webshop Properties to Item Selection';
                    Image = Copy;

                    trigger OnAction()
                    var
                        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
                    begin
                        Clear(WebshopMgt_LC);
                        WebshopMgt_LC.StartCopyFromItem(Rec);
                    end;
                }
                action("&Create Stockkeeping Unit")
                {
                    ApplicationArea = All;
                    Caption = '&Create Stockkeeping Unit';
                    Tooltip = 'Create Stockkeeping Unit';
                    Image = CreateSKU;
                    Visible = false;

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
                    ApplicationArea = All;
                    Caption = 'Apply Template';
                    Tooltip = 'Apply Template';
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
                action("Create &EAN-Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Create EAN-Codes';
                    Tooltip = 'Create EAN-Codes';
                    Image = BarCode;

                    trigger OnAction()
                    var
                        ItemFunctions_LC: Codeunit "BET FN Item Functions";
                        CreateEanCardQst: Label 'Create EAN-Codes now?';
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
                    Tooltip = 'Create &Lot''s';
                    Image = NewLotProperties;
                    Visible = false;

                    trigger OnAction()
                    var
                        LotMgt_LC: Codeunit "BET FN Lot Mgt";
                    begin
                        // BEDAV THK 14.04.16...
                        LotMgt_LC.CreateLot(Rec);
                        // ...BEDAV THK 14.04.16
                    end;
                }
                action("Start Item Correction")
                {
                    ApplicationArea = All;
                    Caption = 'Start Item Correction';
                    Tooltip = 'Start Item Correction';
                    Image = Start;

                    trigger OnAction()
                    var
                        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
                    begin
                        Clear(CorrectionMgtItem_LC);
                        CorrectionMgtItem_LC.StartItemCorrection(Rec."No.", true);
                    end;
                }
            }
            group("XML Exports")
            {
                action(Item)
                {
                    ApplicationArea = All;
                    Caption = 'Item';
                    Tooltip = 'Item';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
                        ItemExport_LX: XMLport "BET FN Item Export";
                    begin
                        Clear(WebshopItemSelection_LT);
                        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
                        WebshopItemSelection_LT.SetRange("Source Code 1", Rec."No.");
                        ItemExport_LX.SetTableView(WebshopItemSelection_LT);
                        ItemExport_LX.Run();
                    end;
                }
                action("Items")
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    Tooltip = 'Items';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
                        ItemListExport_LX: XMLport "BET FN Item List Export";
                    begin
                        Clear(WebshopItemSelection_LT);
                        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
                        WebshopItemSelection_LT.SetRange("Source Code 1", Rec."No.");
                        ItemListExport_LX.SetTableView(WebshopItemSelection_LT);
                        ItemListExport_LX.Run();
                    end;
                }
                action("Export Inventory")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory';
                    Tooltip = 'Inventory';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
                        InventoryExport_LX: XMLport "BET FN Inventory Export";
                    begin
                        Clear(WebshopItemSelection_LT);
                        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
                        WebshopItemSelection_LT.SetRange("Source Code 1", Rec."No.");
                        InventoryExport_LX.SetTableView(WebshopItemSelection_LT);
                        InventoryExport_LX.Run();
                    end;
                }
                action("Export Sales Prices")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Prices';
                    Tooltip = 'Sales Prices';
                    Image = XMLFile;

                    trigger OnAction()
                    var
                        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
                        PriceExport_LX: XMLport "BET FN Price Export";
                    begin
                        Clear(WebshopItemSelection_LT);
                        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
                        WebshopItemSelection_LT.SetRange("Source Code 1", Rec."No.");
                        PriceExport_LX.SetTableView(WebshopItemSelection_LT);
                        PriceExport_LX.Run();
                    end;
                }
            }
            action("Requisition Worksheet")
            {
                ApplicationArea = All;
                Caption = 'Requisition Worksheet';
                Tooltip = 'Requisition Worksheet';
                Image = Worksheet;
                RunObject = Page "Req. Worksheet";
                Visible = false;
            }
            action("Item Journal")
            {
                ApplicationArea = All;
                Caption = 'Item Journal';
                Tooltip = 'Item Journal';
                Image = Journals;
                RunObject = Page "Item Journal";
            }
            action("Item Reclassification Journal")
            {
                ApplicationArea = All;
                Caption = 'Item Reclassification Journal';
                Tooltip = 'Item Reclassification Journal';
                Image = Journals;
                RunObject = Page "Item Reclass. Journal";
            }
            action("Item Tracing")
            {
                ApplicationArea = All;
                Caption = 'Item Tracing';
                Tooltip = 'Item Tracing';
                Image = ItemTracing;
                RunObject = Page "Item Tracing";
                Visible = false;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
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
        Rec."BET FN Ingredient" := false;
    end;

    trigger OnOpenPage()
    var
        WebshopSetup_LT: Record "BET FN WS Setup";
        ItemReferenceMgt: Codeunit "Item Reference Management";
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

        ItemReferenceVisible := ItemReferenceMgt.IsEnabled();

        ExtendedPriceEnabled := PriceCalculationMgt.IsExtendedPriceCalculationEnabled();
    end;

    var
        CalculateStandardCost_GC: Codeunit "Calculate Standard Cost";
        SkilledResourceList_GP: Page "Skilled Resource List";
        [InDataSet]

        DampenerPeriodEnable_G: Boolean;
        [InDataSet]
        DampenerQtyEnable_G: Boolean;
        ExistDescription2_G: array[10] of Boolean;
        ExistDescription_G: array[10] of Boolean;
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
        [InDataSet]
        IncludeInventoryEnable_G: Boolean;
        [InDataSet]
        ItemReferenceVisible: Boolean;
        [InDataSet]
        LotAccumulationPeriodEnable_G: Boolean;
        [InDataSet]
        MaximumInventoryEnable_G: Boolean;
        [InDataSet]
        MaximumOrderQtyEnable_G: Boolean;
        [InDataSet]
        MinimumOrderQtyEnable_G: Boolean;
        [InDataSet]
        OrderMultipleEnable_G: Boolean;
        [InDataSet]
        OverflowLevelEnable_G: Boolean;
        [InDataSet]
        ReorderPointEnable_G: Boolean;
        [InDataSet]
        ReorderQtyEnable_G: Boolean;
        [InDataSet]
        ReschedulingPeriodEnable_G: Boolean;
        [InDataSet]
        SafetyLeadTimeEnable_G: Boolean;
        [InDataSet]
        SafetyStockQtyEnable_G: Boolean;
        [InDataSet]
        StandardCostEnable_G: Boolean;
        [InDataSet]
        TimeBucketEnable_G: Boolean;
        [InDataSet]
        UnitCostEnable_G: Boolean;
        LanguageCode1_G: Code[10];
        LanguageCode2_G: Code[10];
        WebshopChannel1_G: Code[10];
        WebshopChannel2_G: Code[10];
        FromLanguage_G: Option Language1,Language2;
        DimCaption_G: array[10] of Text[30];
        MetaTitle2_G: Text[50];
        MetaTitle_G: Text[50];
        DescriptionBLOB2_G: array[10] of Text[1024];
        DescriptionBLOB_G: array[10] of Text[1024];
        ExtendedPriceEnabled: Boolean;
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
        SalesPriceListsText: Text;
        PurchPriceListsText: Text;
        CreateNewTxt: Label 'Create New...';
        ViewExistingTxt: Label 'View Existing Prices and Discounts...';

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
        PlanningGetParam_LC.SetUpPlanningControls(Rec."Reordering Policy".AsInteger(), Rec."Include Inventory",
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

    procedure EnableCostingControls()
    begin
        StandardCostEnable_G := Rec."Costing Method" = "Costing Method"::Standard;
        UnitCostEnable_G := Rec."Costing Method" <> "Costing Method"::Standard;
    end;

    procedure ShowDim_FN()
    var
        FashionDefDim_LT: Record "BET FN Fashion Default Dim";
        DimEdit_L: array[10] of Boolean;
    begin
        FashionDefDim_LT.FashDimCaptions(DimCaption_G);
        FashionDefDim_LT.FashDimNeedInput(Database::"Item Category", Rec."Item Category Code", DimEdit_L);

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

    procedure SetLanguageCode(FromLanguage_P: Option Language1,Language2)
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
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

    procedure ValidateWebshopChannel1()
    begin
        SetLanguageCode(FromLanguage_G::Language1);
    end;

    procedure ValidateWebshopChannel2()
    begin
        SetLanguageCode(FromLanguage_G::Language2);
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

