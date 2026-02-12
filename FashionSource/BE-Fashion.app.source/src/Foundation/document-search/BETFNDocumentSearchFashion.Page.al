/// <summary>
/// [document-search]
/// Modules: 
/// </summary>
page 5407525 "BET FN Document Search Fashion"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#40039 Pending removal - Reason moved to the new Page as ListPlus(will be removed on version 30.2)';
    ObsoleteTag = '27.2';
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'BE-terna Fashion Document Search';
    DataCaptionExpression = DocumentSearchLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Document Search";
    SourceTableTemporary = true;
    Extensible = true;
    Permissions = tabledata "BET FN Advice Header" = r,
                      tabledata "BET FN Document Search" = rid,
                      tabledata "BET FN Package Header Archive" = r,
                      tabledata "BET FN Posted Advice Header" = r,
                      tabledata "Posted Whse. Receipt Header" = r,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Purch. Cr. Memo Hdr." = r,
                      tabledata "Purch. Inv. Header" = r,
                      tabledata "Purch. Rcpt. Header" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Header Archive" = r,
                      tabledata "Return Receipt Header" = r,
                      tabledata "Return Shipment Header" = r,
                      tabledata "Sales Cr.Memo Header" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Header Archive" = r,
                      tabledata "Sales Invoice Header" = r,
                      tabledata "Sales Shipment Header" = r,
                      tabledata "Warehouse Receipt Header" = r,
                      tabledata "Warehouse Shipment Header" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079226)
                {
                    ShowCaption = false;
                    field("Search Area"; SearchArea_G)
                    {
                        ToolTip = 'Specifies whether to search for purchasing documents or sales documents.';
                        Caption = 'Search Area';
                        OptionCaption = 'Sales,Purchase';
                    }
                    field(SearchLevel_Ctrl; SearchLevel_G)
                    {
                        ToolTip = 'Specifies at which document level the search should start.';
                        Caption = 'Starting Level';
                        Editable = SearchArea_G = SearchArea_G::Sales;
                        OptionCaption = ' ,Order,Whse. Shipment,Posted W. Shipment,Invoice,Posted Invoice,Return Order,Posted Return Order,Cr. Memo,Posted Cr. Memo';
                    }
                    field("Document No. Filter"; DocumentNoFilterGlobal)
                    {
                        Caption = 'Document No. Filter';
                        ToolTip = 'Specifies the Document No. Filter.';

                        trigger OnValidate()
                        begin
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Item No. Filter"; ItemNoFilterGlobal)
                    {
                        AssistEdit = true;
                        Caption = 'Item No. Filter';
                        ToolTip = 'Specifies the Item No. Filter.';

                        trigger OnAssistEdit()
                        var
                            ItemSearch_LP: Page "BET FN Items Search";
                        begin
                            Clear(ItemSearch_LP);
                            ItemSearch_LP.RunModal();
                            ItemNoFilterGlobal := ItemSearch_LP.GetSelectedItemNo();
                        end;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemList_LP: Page "Item List";
                        begin
                            ItemList_LP.LookupMode(true);
                            if ItemList_LP.RunModal() = Action::LookupOK then begin
                                ItemNoFilterGlobal := CopyStr(ItemList_LP.GetSelectionFilter(), 1, MaxStrLen(ItemNoFilterGlobal));
                                FilterOnAfterValidate();
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Document Date Filter"; DocumentDateFilterGlobal)
                    {
                        Caption = 'Document Date Filter';
                        ToolTip = 'Specifies the Document Date Filter.';

                        trigger OnValidate()
                        var
                            FilterTokens_LC: Codeunit "Filter Tokens";
                        begin
#pragma warning disable AA0139
                            FilterTokens_LC.MakeDateFilter(DocumentDateFilterGlobal);
#pragma warning restore AA0139
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Season Filter"; SeasonFilterGlobal)
                    {
                        Caption = 'Season Filter';
                        ToolTip = 'Specifies the Season Filter.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Season_LP: Page "BET FN Season";
                        begin
                            Season_LP.LookupMode(true);
                            if Season_LP.RunModal() = Action::LookupOK then begin
                                SeasonFilterGlobal := CopyStr(Season_LP.GetSelectionFilter_FN(), 1, MaxStrLen(SeasonFilterGlobal));
                                FilterOnAfterValidate();
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Location Filter"; LocationFilterGlobal)
                    {
                        Caption = 'Location Filter';
                        ToolTip = 'Specifies the Location Filter.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList_LP: Page "Location List";
                        begin
                            LocationList_LP.LookupMode(true);
                            if LocationList_LP.RunModal() = Action::LookupOK then begin
                                LocationFilterGlobal := CopyStr(LocationList_LP.GetSelectionFilter(), 1, MaxStrLen(LocationFilterGlobal));
                                FilterOnAfterValidate();
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            FilterOnAfterValidate();
                        end;
                    }
                }
                group(Control5079218)
                {
                    ShowCaption = false;
                    field("Customer No. Filter"; CustomerNoFilterGlobal)
                    {
                        Caption = 'Customer No. Filter';
                        ToolTip = 'Specifies the Customer No. Filter.';
                        trigger OnAssistEdit()
                        var
                            CustomerSearch_LP: Page "BET FN Cust Search";
                        begin
                            Clear(CustomerSearch_LP);
                            CustomerSearch_LP.RunModal();
                            CustomerNoFilterGlobal := CustomerSearch_LP.GetSelectedCustomerNo();
                            CurrPage.Update(false);
                        end;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            CustomerList_LP: Page "Customer List";
                        begin
                            CustomerList_LP.LookupMode(true);
                            if CustomerList_LP.RunModal() = Action::LookupOK then begin
                                CustomerNoFilterGlobal := CopyStr(CustomerList_LP.GetSelectionFilter(), 1, MaxStrLen(CustomerNoFilterGlobal));
                                FilterOnAfterValidate();
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Vendor No. Filter"; VendorNoFilterGlobal)
                    {
                        Caption = 'Vendor No. Filter';
                        ToolTip = 'Specifies the Vendor No. Filter.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            VendorList_LP: Page "Vendor List";
                        begin
                            VendorList_LP.LookupMode(true);
                            if VendorList_LP.RunModal() = Action::LookupOK then begin
                                VendorNoFilterGlobal := CopyStr(VendorList_LP.GetSelectionFilter(), 1, MaxStrLen(VendorNoFilterGlobal));
                                FilterOnAfterValidate();
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Vendor Shipment No. Filter"; VendorShipmentNoFilterGlobal)
                    {
                        Caption = 'Vendor Shipment No. Filter';
                        Importance = Additional;
                        ToolTip = 'Specifies the Vendor Shipment No. Filter.';

                        trigger OnValidate()
                        begin
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Vendor Invoice No. Filter"; VendorInvoiceNoFilterGlobal)
                    {
                        Caption = 'Vendor Invoice No. Filter';
                        Importance = Additional;
                        ToolTip = 'Specifies the Vendor Invoice No. Filter.';

                        trigger OnValidate()
                        begin
                            FilterOnAfterValidate();
                        end;
                    }
                    field("External Document No. Filter"; ExternalDocumentNoFilterGlobal)
                    {
                        Caption = 'External Document No. Filter';
                        ToolTip = 'Specifies the External Document No. Filter.';

                        trigger OnValidate()
                        begin
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Incl. Archiv"; InclArchiv_G)
                    {
                        ToolTip = 'Specifies whether the search should also take document archives into account';
                        Caption = 'Include Document Archives';
                    }
                    field("Show Only Originally Root"; ShowOnlyOriginallyRoot_G)
                    {
                        ToolTip = 'Specifies if root search is enabled.';
                        Caption = 'Root search';

                        trigger OnValidate()
                        begin
                            //ShowOnlyOriginallyRootGOnAfterValidate;
                            if ShowOnlyOriginallyRoot_G then
                                Rec.SetRange("Originally Searched", true)
                            else
                                Rec.SetRange("Originally Searched");
                            if not Rec.IsEmpty() then
                                CurrPage.Update(false);
                        end;
                    }
                }
            }

            part(Control5079219; "BET FN Doc.Srch Fash.ListPart")
            {
                Caption = 'Documents';

            }
            repeater(Control5079210)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#40039 Pending removal - Reason: moved to ListPart(will be removed on version) 30.2';
                ObsoleteTag = '27.2';
                Editable = false;
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                ShowCaption = false;
                Visible = false;
                field(Description; Rec.Description)
                {
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Source No."; Rec."Source No.")
                {
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Destination No."; Rec."Destination No.")
                {
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Destination Name"; Rec."Destination Name")
                {
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Editable = false;
                    StyleExpr = Style_G;
                }
            }
            group(Suchkriterien)
            {
                Caption = 'Search Criteria';
                field("Search Option"; SearchOption_G)
                {
                    ToolTip = 'Specifies the Search Option.';
                    Caption = 'Find What';
                    OptionCaption = 'Whole Field,Beginning of Field,Any Part of Field';
                }
                field("Direct Search"; DirectSearch_G)
                {
                    ToolTip = 'Specifies if searching while input is active.';
                    Caption = 'Search While Input';
                }
                field("Max No. Of Entries"; MaxNoOfEntries_G)
                {
                    ToolTip = 'Specifies the maximum number of search results.';
                    BlankZero = true;
                    Caption = 'Max. No. of Search Results';
                }
                field("Respect Tall Small"; RespectTallSmall_G)
                {
                    ToolTip = 'Specifies if a case-sensitive search should be performed.';
                    Caption = 'Match Case';

                    trigger OnValidate()
                    begin
                        if RespectTallSmall_G then
                            ParaTallSmall_G := ''
                        else
                            ParaTallSmall_G := '@';
                    end;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Open Document")
            {
                Caption = 'Open Document';
                ToolTip = 'Open Document';
                Image = ViewOrder;
                ShortcutKey = 'Shift+F7';

                trigger OnAction()
                var
                    SelRec: Record "BET FN Document Search";
                begin
                    SelRec := CurrPage.Control5079219.Page.GetSelected();
                    OpenSourceDocument(SelRec);
                end;
            }
        }
        area(Processing)
        {
            action("&Search")
            {
                Caption = 'Search';
                ToolTip = 'Search';
                Image = Find;
                ShortcutKey = 'F7';

                trigger OnAction()
                begin
                    CallSearch();
                end;
            }
            action("Clear Filter")
            {
                Caption = 'Clear Filters';
                ToolTip = 'Clear Filters';
                Image = ClearFilter;
                ShortcutKey = 'Shift+Ctrl+F9';

                trigger OnAction()
                begin
                    ReleaseFilters();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("&Search_Promoted"; "&Search")
                {
                }
                actionref("Clear Filter_Promoted"; "Clear Filter")
                {
                }
                actionref("Open Document_Promoted"; "Open Document")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Search', Comment = 'Generated from the PromotedActionCategories property index 3.';
            }
            group(Category_Category5)
            {
                Caption = 'Document', Comment = 'Generated from the PromotedActionCategories property index 4.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrPage.Caption(DocumentSearchLbl);

    end;

    trigger OnModifyRecord(): Boolean
    begin
        exit(false);
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
        Rec.DeleteAll();

        Clear(NoOfDocuments_G);
        ParaTallSmall_G := '@';
        SearchOption_G := 2;
        SearchArea_G := SearchArea_G::Sales;
    end;

    var
        BETFNDocumentSearchMgt: Codeunit "BET FN Document Search Mgt.";
        DirectSearch_G: Boolean;
        InclArchiv_G: Boolean;
        RespectTallSmall_G: Boolean;
        ShowOnlyOriginallyRoot_G: Boolean;
        ParaTallSmall_G: Code[10];
        MaxNoOfEntries_G: Integer;
        NoOfDocuments_G: Integer;
        DocumentSearchLbl: Label 'Document Search';
        SearchLevel_G: Option " ","Order","Whse. Shipment","Posted W. Shipment",Invoice,"Posted Invoice","Return Order","Posted Return Order","Cr. Memo","Posted Cr. Memo";
        SearchOption_G: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";
        SearchArea_G: Option Sales,Purchases;
        Style_G: Text;
        ItemNoFilterGlobal: Text;
        SeasonFilterGlobal: Text;
        LocationFilterGlobal: Text;
        CustomerNoFilterGlobal: Text;
        VendorNoFilterGlobal: Text;
        DocumentNoFilterGlobal: Text;
        DocumentDateFilterGlobal: Text;
        ExternalDocumentNoFilterGlobal: Text;
        VendorShipmentNoFilterGlobal: Text;
        VendorInvoiceNoFilterGlobal: Text;

    local procedure ReleaseFilters()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        Clear(DocumentNoFilterGlobal);
        Clear(ItemNoFilterGlobal);
        Clear(DocumentDateFilterGlobal);
        Clear(SeasonFilterGlobal);
        Clear(LocationFilterGlobal);
        Clear(CustomerNoFilterGlobal);
        Clear(VendorNoFilterGlobal);
        Clear(ExternalDocumentNoFilterGlobal);
        Clear(VendorShipmentNoFilterGlobal);
        Clear(VendorInvoiceNoFilterGlobal);
        CurrPage.Control5079219.Page.DeleteTempTable();
        CurrPage.Update(false);
    end;

    local procedure CallSearch()
    begin
        Clear(BETFNDocumentSearchMgt);
        CopyFiltersFromPage();
        BETFNDocumentSearchMgt.SetSearchOptions(SearchOption_G, ParaTallSmall_G, MaxNoOfEntries_G);
        BETFNDocumentSearchMgt.SetInclArchiv(InclArchiv_G);
        Rec."Starting Level" := SearchLevel_G;
        BETFNDocumentSearchMgt.DocumentSearch(Rec, SearchArea_G);
        NoOfDocuments_G := Rec.Count();

        Rec.Reset();
        if Rec.FindFirst() then;
        CurrPage.Control5079219.Page.SetTempSearchTable(Rec);
        CurrPage.Update(false);
    end;

    local procedure OpenSourceDocument(var DocumentSearch_PT: Record "BET FN Document Search")
    var
        AdviceHeader_LT: Record "BET FN Advice Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        PostedAdviceHeader_LT: Record "BET FN Posted Advice Header";
        PostedWhseRcptHeader_LT: Record "Posted Whse. Receipt Header";
        PostedWhseShptHeader_LT: Record "Posted Whse. Shipment Header";
        PurchCrMemoHeader_LT: Record "Purch. Cr. Memo Hdr.";
        PurchInvoiceHeader_LT: Record "Purch. Inv. Header";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchHeader_LT: Record "Purchase Header";
        PurchHeaderArchive_LT: Record "Purchase Header Archive";
        ReturnReceiptHeader_LT: Record "Return Receipt Header";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesShptHeader_LT: Record "Sales Shipment Header";
        WhseRcptHeader_LT: Record "Warehouse Receipt Header";
        WhseShptHeader_LT: Record "Warehouse Shipment Header";
        PageManagement: Codeunit "Page Management";
    begin
        case DocumentSearch_PT."Source Type" of
            //case Rec."Source Type" of
            Database::"Sales Header":
                begin
                    SalesHeader_LT.Reset();
                    if SalesHeader_LT.Get(DocumentSearch_PT."Source Subtype", DocumentSearch_PT."Source No.") then begin
                        SalesHeader_LT.SetRecFilter();
                        case SalesHeader_LT."Document Type" of
                            SalesHeader_LT."Document Type"::Order:
                                PageManagement.PageRun(SalesHeader_LT);
                            SalesHeader_LT."Document Type"::Invoice:
                                PageManagement.PageRun(SalesHeader_LT);
                            SalesHeader_LT."Document Type"::"Credit Memo":
                                PageManagement.PageRun(SalesHeader_LT);
                            SalesHeader_LT."Document Type"::"Return Order":
                                PageManagement.PageRun(SalesHeader_LT);
                        end;
                    end;
                end;
            Database::"Purchase Header":
                begin
                    PurchHeader_LT.Reset();
                    if PurchHeader_LT.Get(DocumentSearch_PT."Source Subtype", DocumentSearch_PT."Source No.") then begin
                        PurchHeader_LT.SetRecFilter();
                        case PurchHeader_LT."Document Type" of
                            PurchHeader_LT."Document Type"::Order:
                                PageManagement.PageRun(PurchHeader_LT);
                            PurchHeader_LT."Document Type"::Invoice:
                                PageManagement.PageRun(PurchHeader_LT);
                            PurchHeader_LT."Document Type"::"Credit Memo":
                                PageManagement.PageRun(PurchHeader_LT);
                            PurchHeader_LT."Document Type"::"Return Order":
                                PageManagement.PageRun(PurchHeader_LT);
                        end;
                    end;
                end;
            Database::"Sales Header Archive":
                begin
                    SalesHeaderArchive_LT.Reset();
                    SalesHeaderArchive_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    SalesHeaderArchive_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    if SalesHeaderArchive_LT.FindFirst() then
                        PageManagement.PageRun(SalesHeaderArchive_LT);
                end;
            Database::"Purchase Header Archive":
                begin
                    PurchHeaderArchive_LT.Reset();
                    PurchHeaderArchive_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    PurchHeaderArchive_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    if PurchHeaderArchive_LT.FindFirst() then
                        PageManagement.PageRun(PurchHeaderArchive_LT);
                end;
            Database::"Sales Invoice Header":
                begin
                    SalesInvoiceHeader_LT.Reset();
                    if SalesInvoiceHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        SalesInvoiceHeader_LT.SetRecFilter();
                        PageManagement.PageRun(SalesInvoiceHeader_LT);
                    end;
                end;
            Database::"Purch. Inv. Header":
                begin
                    PurchInvoiceHeader_LT.Reset();
                    if PurchInvoiceHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PurchInvoiceHeader_LT.SetRecFilter();
                        PageManagement.PageRun(PurchInvoiceHeader_LT);
                    end;
                end;
            Database::"Sales Cr.Memo Header":
                begin
                    SalesCrMemoHeader_LT.Reset();
                    if SalesCrMemoHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        SalesCrMemoHeader_LT.SetRecFilter();
                        PageManagement.PageRun(SalesCrMemoHeader_LT);
                    end;
                end;


            Database::"Return Receipt Header":
                begin
                    ReturnReceiptHeader_LT.Reset();
                    if ReturnReceiptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PackageHeaderArchive_LT.SetRecFilter();
                        PageManagement.PageRun(ReturnReceiptHeader_LT);
                    end;
                end;

            Database::"Purch. Cr. Memo Hdr.":
                begin
                    PurchCrMemoHeader_LT.Reset();
                    if PurchCrMemoHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PurchCrMemoHeader_LT.SetRecFilter();
                        PageManagement.PageRun(PurchCrMemoHeader_LT);
                    end;
                end;

            Database::"Return Shipment Header":
                begin
                    ReturnShipmentHeader_LT.Reset();
                    if ReturnShipmentHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        ReturnShipmentHeader_LT.SetRecFilter();
                        PageManagement.PageRun(ReturnShipmentHeader_LT);
                    end;
                end;

            Database::"Sales Shipment Header":
                begin
                    SalesShptHeader_LT.Reset();
                    if SalesShptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        SalesShptHeader_LT.SetRecFilter();
                        PageManagement.PageRun(SalesShptHeader_LT);
                    end;
                end;
            Database::"Purch. Rcpt. Header":
                begin
                    PurchRcptHeader_LT.Reset();
                    if PurchRcptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PurchRcptHeader_LT.SetRecFilter();
                        PageManagement.PageRun(PurchRcptHeader_LT);
                    end;
                end;
            Database::"Warehouse Shipment Header":
                begin
                    WhseShptHeader_LT.Reset();
                    if WhseShptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        WhseShptHeader_LT.SetRecFilter();
                        PageManagement.PageRun(WhseShptHeader_LT);
                    end;
                end;
            Database::"Warehouse Receipt Header":
                begin
                    WhseRcptHeader_LT.Reset();
                    if WhseRcptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        WhseRcptHeader_LT.SetRecFilter();
                        PageManagement.PageRun(WhseRcptHeader_LT);
                    end;
                end;
            Database::"Posted Whse. Shipment Header":
                begin
                    PostedWhseShptHeader_LT.Reset();
                    if PostedWhseShptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PostedWhseShptHeader_LT.SetRecFilter();
                        PageManagement.PageRun(PostedWhseShptHeader_LT);
                    end;
                end;
            Database::"Posted Whse. Receipt Header":
                begin
                    PostedWhseRcptHeader_LT.Reset();
                    if PostedWhseRcptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PostedWhseRcptHeader_LT.SetRecFilter();
                        PageManagement.PageRun(PostedWhseRcptHeader_LT);
                    end;
                end;
            Database::"BET FN Advice Header":
                begin
                    AdviceHeader_LT.Reset();
                    if AdviceHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        AdviceHeader_LT.SetRecFilter();
                        PageManagement.PageRun(AdviceHeader_LT);
                    end;
                end;
            Database::"BET FN Posted Advice Header":
                begin
                    PostedAdviceHeader_LT.Reset();
                    if PostedAdviceHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PostedAdviceHeader_LT.SetRecFilter();
                        PageManagement.PageRun(PostedAdviceHeader_LT);
                    end;
                end;

            Database::"BET FN Package Header Archive":
                begin
                    PackageHeaderArchive_LT.Reset();
                    if PackageHeaderArchive_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PackageHeaderArchive_LT.SetRecFilter();
                        PageManagement.PageRun(PackageHeaderArchive_LT);
                    end;
                end;

        end;
    end;

    /// <summary>
    /// SetCalledFromExternal.
    /// </summary>
    [Obsolete('#37646: procedure will be removed', '26.5')]
    procedure SetCalledFromExternal()
    begin
        // CalledFromExternal_G := true;
    end;

    /// <summary>
    /// SetItemFilter.
    /// </summary>
    /// <param name="ItemFilter_P">Text[1024].</param>
    [Obsolete('#37646: procedure will be removed', '26.5')]
    procedure SetItemFilter(ItemFilter_P: Text[1024])
    begin
        // ItemFilter_G := ItemFilter_P;
    end;

    /// <summary>
    /// SetCustFilter.
    /// </summary>
    /// <param name="CustFilter_P">Text[1024].</param>
    [Obsolete('#37646: procedure will be removed', '26.5')]
    procedure SetCustFilter(CustFilter_P: Text[1024])
    begin
        // CustFilter_G := CustFilter_P;
    end;

    /// <summary>
    /// SetVendFilter.
    /// </summary>
    /// <param name="VendFilter_P">Text[1024].</param>
    [Obsolete('#37646: procedure will be removed', '26.5')]
    procedure SetVendFilter(VendFilter_P: Text[1024])
    begin
        // VendFilter_G := VendFilter_P
    end;

    /// <summary>
    /// SetSeasonFilter.
    /// </summary>
    /// <param name="SeasonFilter_P">Text[1024].</param>
    [Obsolete('#37646: procedure will be removed', '26.5')]
    procedure SetSeasonFilter(SeasonFilter_P: Text[1024])
    begin
        // SeasonFilter_G := SeasonFilter_P;
    end;

    /// <summary>
    /// SetLocationFilter.
    /// </summary>
    /// <param name="LocationFilter_P">Text[1024].</param>
    [Obsolete('#37646: procedure will be removed', '26.5')]
    procedure SetLocationFilter(LocationFilter_P: Text[1024])
    begin
        // LocationFilter_G := LocationFilter_P;
    end;

    /// <summary>
    /// SetDocNoFilter.
    /// </summary>
    /// <param name="DocNoFilter_P">Text[1024].</param>
    [Obsolete('#37646: procedure will be removed', '26.5')]
    procedure SetDocNoFilter(DocNoFilter_P: Text[1024])
    begin
        // DocNoFilter_G := DocNoFilter_P;
    end;

    /// <summary>
    /// SetSearchArea.
    /// </summary>
    /// <param name="SearchArea_P">Option Sales,Purchases.</param>
    [Obsolete('#37646: procedure will be removed', '26.5')]
    procedure SetSearchArea(SearchArea_P: Option Sales,Purchases)
    begin
        SearchArea_G := SearchArea_P;
    end;

    /// <summary>
    /// FillTempTable.
    /// </summary>
    [Obsolete('#37646: procedure will be removed', '26.5')]
    procedure FillTempTable()
    begin
        //TempDocumentSearchBuffer_GTT.Reset();
        // TempDocumentSearchBuffer_GTT.DeleteAll();

        // if Rec.FindSet() then
        // repeat
        //  TempDocumentSearchBuffer_GTT.Init();
        //  TempDocumentSearchBuffer_GTT := Rec;
        // TempDocumentSearchBuffer_GTT.Insert();
        //  until Rec.Next() = 0;

        // if Rec.FindFirst() then;
    end;

    [Obsolete('#37646: procedure will be removed', '26.5')]
    local procedure SourceNoOnFormat()
    begin
        //CurrPage."Source No.".UPDATEFORECOLOR(GetForeColor());
    end;

    [Obsolete('#37646: procedure will be removed', '26.5')]
    local procedure DestinationNoOnFormat()
    begin
        //CurrPage."Destination No.".UPDATEFORECOLOR(GetForeColor());
    end;

    [Obsolete('#37646: procedure will be removed', '26.5')]
    local procedure DestinationNameOnFormat()
    begin
        //CurrPage."Destination Name".UPDATEFORECOLOR(GetForeColor());
    end;

    /// <summary>
    /// SetFlowFilters.
    /// </summary>
    /// <param name="FieldNo_P">Integer.</param>
    /// <param name="FilterText_P">Text.</param>
    procedure SetFlowFilters(FieldNo_P: Integer; FilterText_P: Text)
    var
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
    begin
        RecRef_LRR.GetTable(Rec);
        FieldRef_LFR := RecRef_LRR.Field(FieldNo_P);
        FieldRef_LFR.SetFilter(FilterText_P);
        RecRef_LRR.SetTable(Rec);
    end;

    [Obsolete('#40039 Pending removal - Reason meved to LisPart(will be removed on version 30.2)', '27.2')]
    local procedure GetForeColor(): Text
    begin
        case Rec."Source Type" of
            Database::"Sales Header",
            Database::"Purchase Header":
                case Rec."Source Subtype" of
                    1:
                        exit('Standard');        //schwarz Auftrag
                    2:
                        exit('Attention');      //rot     ungeb. Rechnung
                    3:
                        exit('Ambiguous');    //gelb    ungeb. Gutschrift
                end;
            Database::"Sales Header Archive",
          Database::"Purchase Header Archive":
                exit('Subordinate');  //grau
            Database::"Sales Invoice Header",
          Database::"Purch. Inv. Header":
                exit('AttentionAccent'); //violett
            Database::"Sales Cr.Memo Header",
          Database::"Purch. Cr. Memo Hdr.":
                exit('Ambiguous');    //orange
            Database::"Sales Shipment Header",
          Database::"Purch. Rcpt. Header":
                exit('Strong');    //dunkelgrün
            Database::"Warehouse Shipment Header",
          Database::"Warehouse Receipt Header":
                exit('Favorable');  //grün
            Database::"Posted Whse. Shipment Header",
          Database::"Posted Whse. Receipt Header":
                exit('Favorable');  //grün
            Database::"BET FN Advice Header":
                exit('StandardAccent'); //blau
            Database::"BET FN Posted Advice Header":
                exit('StrongAccent'); //blau-violett
        end;
    end;

    procedure FilterOnAfterValidate()
    begin
        if DirectSearch_G then
            CallSearch();
    end;

    local procedure CopyFiltersFromPage()
    begin
        SetFlowFilters(Rec.FieldNo("Document No. Filter"), DocumentNoFilterGlobal);
        SetFlowFilters(Rec.FieldNo("Item No. Filter"), ItemNoFilterGlobal);
        SetFlowFilters(Rec.FieldNo("Document Date Filter"), Format(DocumentDateFilterGlobal));
        SetFlowFilters(Rec.FieldNo("Season Filter"), SeasonFilterGlobal);
        SetFlowFilters(Rec.FieldNo("Location Filter"), LocationFilterGlobal);
        SetFlowFilters(Rec.FieldNo("Customer No. Filter"), CustomerNoFilterGlobal);
        SetFlowFilters(Rec.FieldNo("Vendor No. Filter"), VendorNoFilterGlobal);
        SetFlowFilters(Rec.FieldNo("Vendor Shipment No. Filter"), VendorShipmentNoFilterGlobal);
        SetFlowFilters(Rec.FieldNo("Vendor Invoice No. Filter"), VendorInvoiceNoFilterGlobal);
        SetFlowFilters(Rec.FieldNo("External Document No. Filter"), ExternalDocumentNoFilterGlobal);

        OnAfterCopyFiltersFromPage(Rec);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCopyFiltersFromPage(var BETFNDocumentSearch: Record "BET FN Document Search" temporary)
    begin
    end;
}

