/// <summary>
/// [document-search]
/// Modules: 
/// </summary>
page 5407525 "BET FN Document Search Fashion"
{
    // beterna CLI 07.12.18 Upgrade BC 130 CU1 - Codeunit 1 ersetzt durch Codeunit 41

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'BE-Fashion Document Search';
    DataCaptionExpression = DocumentSearchLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Document Search";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079226)
                {
                    ShowCaption = false;
                    field("Search Area"; SearchArea_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies whether to search for purchasing documents or sales documents.';
                        Caption = 'Search Area';
                        OptionCaption = 'Sales,Purchase';
                    }
                    field(SearchLevel_Ctrl; SearchLevel_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies at which document level the search should start.';
                        Caption = 'Starting Level';
                        Editable = SearchArea_G = SearchArea_G::Sales;
                        OptionCaption = ' ,Order,Whse. Shipment,Posted W. Shipment,Invoice,Posted Invoice,Return Order,Posted Return Order,Cr. Memo,Posted Cr. Memo';
                    }
                    field("Document No. Filter"; TempDocumentSearch_GTT."Document No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document No. Filter.';
                        Caption = 'Document No. Filter';

                        trigger OnValidate()
                        begin
                            SetFlowFilters(Rec.FieldNo("Document No. Filter"), TempDocumentSearch_GTT."Document No. Filter");
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Item No. Filter"; TempDocumentSearch_GTT."Item No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No. Filter.';
                        AssistEdit = true;
                        Caption = 'Item No. Filter';
                        Lookup = true;
                        LookupPageID = "Item List";
                        TableRelation = Item;

                        trigger OnAssistEdit()
                        var
                            ItemSearch_LP: Page "BET FN Item Search";
                        begin
                            Clear(ItemSearch_LP);
                            //TODO ItemSearch_LP.SetCalledFromExternal();
                            ItemSearch_LP.RunModal();
                            TempDocumentSearch_GTT."Item No. Filter" := ItemSearch_LP.GetSelectedItemNo();
                            SetFlowFilters(Rec.FieldNo("Item No. Filter"), TempDocumentSearch_GTT."Item No. Filter");
                        end;

                        trigger OnValidate()
                        begin
                            SetFlowFilters(Rec.FieldNo("Item No. Filter"), TempDocumentSearch_GTT."Item No. Filter");
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Document Date Filter"; TempDocumentSearch_GTT."Document Date Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Date Filter.';
                        Caption = 'Document Date Filter';

                        trigger OnValidate()
                        var
                            FilterTokens_LC: Codeunit "Filter Tokens";
                        begin
                            FilterTokens_LC.MakeDateFilter(TempDocumentSearch_GTT."Document Date Filter"); //HB AxS 09.01.14  // beterna CLI 07.12.18

                            SetFlowFilters(Rec.FieldNo("Document Date Filter"), Format(TempDocumentSearch_GTT."Document Date Filter"));
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Season Filter"; TempDocumentSearch_GTT."Season Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Season Filter.';
                        Caption = 'Season Filter';
                        Lookup = true;
                        LookupPageID = "BET FN Season";
                        TableRelation = "BET FN Season".Code;

                        trigger OnValidate()
                        begin
                            SetFlowFilters(Rec.FieldNo("Season Filter"), TempDocumentSearch_GTT."Season Filter");
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Location Filter"; TempDocumentSearch_GTT."Location Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Location Filter.';
                        Caption = 'Location Filter';
                        Lookup = true;
                        LookupPageID = "Location List";
                        TableRelation = Location;

                        trigger OnValidate()
                        begin
                            SetFlowFilters(Rec.FieldNo("Location Filter"), TempDocumentSearch_GTT."Location Filter");
                            FilterOnAfterValidate();
                        end;
                    }
                }
                group(Control5079218)
                {
                    ShowCaption = false;
                    field("Customer No. Filter"; TempDocumentSearch_GTT."Customer No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Customer No. Filter.';
                        Caption = 'Customer No. Filter';
                        Lookup = true;
                        LookupPageID = "Customer List";
                        TableRelation = Customer;

                        trigger OnAssistEdit()
                        var
                            CustomerSearch_LP: Page "BET FN Customer Search";
                        begin
                            Clear(CustomerSearch_LP);
                            CustomerSearch_LP.RunModal();
                            TempDocumentSearch_GTT."Customer No. Filter" := CustomerSearch_LP.GetSelectedCustomerNo();
                            CurrPage.Update(false);
                        end;

                        trigger OnValidate()
                        begin
                            SetFlowFilters(Rec.FieldNo("Customer No. Filter"), TempDocumentSearch_GTT."Customer No. Filter");
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Vendor No. Filter"; TempDocumentSearch_GTT."Vendor No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor No. Filter.';
                        Caption = 'Vendor No. Filter';
                        Lookup = true;
                        LookupPageID = "Vendor List";
                        TableRelation = Vendor;

                        trigger OnValidate()
                        begin
                            SetFlowFilters(Rec.FieldNo("Vendor No. Filter"), TempDocumentSearch_GTT."Vendor No. Filter");
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Vendor Shipment No. Filter"; TempDocumentSearch_GTT."Vendor Shipment No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Shipment No. Filter.';
                        Caption = 'Vendor Shipment No. Filter';
                        Importance = Additional;

                        trigger OnValidate()
                        begin
                            SetFlowFilters(Rec.FieldNo("Vendor Shipment No. Filter"), TempDocumentSearch_GTT."Vendor Shipment No. Filter");
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Vendor Invoice No. Filter"; TempDocumentSearch_GTT."Vendor Invoice No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Invoice No. Filter.';
                        Caption = 'Vendor Invoice No. Filter';
                        Importance = Additional;

                        trigger OnValidate()
                        begin
                            SetFlowFilters(Rec.FieldNo("Vendor Invoice No. Filter"), TempDocumentSearch_GTT."Vendor Invoice No. Filter");
                            FilterOnAfterValidate();
                        end;
                    }
                    field("External Document No. Filter"; TempDocumentSearch_GTT."External Document No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the External Document No. Filter.';
                        Caption = 'External Document No. Filter';

                        trigger OnValidate()
                        begin
                            SetFlowFilters(Rec.FieldNo("External Document No. Filter"), TempDocumentSearch_GTT."External Document No. Filter");
                            FilterOnAfterValidate();
                        end;
                    }
                    field("Incl. Archiv"; InclArchiv_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies whether the search should also take document archives into account';
                        Caption = 'Include Document Archives';
                    }
                    field("Show Only Originally Root"; ShowOnlyOriginallyRoot_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if root search is enabled.';
                        Caption = 'Root search';

                        trigger OnValidate()
                        begin
                            //ShowOnlyOriginallyRootGOnAfterValidate;
                            //BB FD 31.07.15...
                            if ShowOnlyOriginallyRoot_G then
                                Rec.SetRange("Originally Searched", true)
                            else
                                Rec.SetRange("Originally Searched");
                            if not Rec.IsEmpty() then
                                CurrPage.Update(false);
                            //...BB FD 31.07.15
                        end;
                    }
                }
            }
            repeater(Control5079210)
            {
                Editable = false;
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Destination No."; Rec."Destination No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination No.';
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Destination Name"; Rec."Destination Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination Name.';
                    Editable = false;
                    StyleExpr = Style_G;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                    Editable = false;
                    StyleExpr = Style_G;
                }
            }
            group(Suchkriterien)
            {
                Caption = 'Search Criteria';
                field("Search Option"; SearchOption_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Search Option.';
                    Caption = 'Find &What';
                    OptionCaption = 'Whole Field,Beginning of Field,Any Part of Field';
                }
                field("Direct Search"; DirectSearch_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if searching while input is active.';
                    Caption = 'Search While Input';
                }
                field("Max No. Of Entries"; MaxNoOfEntries_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the maximum number of search results.';
                    BlankZero = true;
                    Caption = 'Max. No. of Search Results';
                }
                field("Respect Tall Small"; RespectTallSmall_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a case-sensitive search should be performed.';
                    Caption = 'Match &Case';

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
        area(navigation)
        {
            action("Open Document")
            {
                ApplicationArea = All;
                Caption = 'Open Document';
                Tooltip = 'Open Document';
                Image = ViewOrder;
                ShortCutKey = 'Shift+F7';

                trigger OnAction()
                begin
                    OpenSourceDocument(Rec);
                end;
            }
        }
        area(processing)
        {
            action("&Search")
            {
                ApplicationArea = All;
                Caption = '&Search';
                Tooltip = '&Search';
                Image = Find;
                ShortCutKey = 'F7';

                trigger OnAction()
                begin
                    CallSearch();
                end;
            }
            action("Clear Filter")
            {
                ApplicationArea = All;
                Caption = 'Clear Filters';
                Tooltip = 'Clear Filters';
                Image = ClearFilter;
                ShortCutKey = 'Shift+Ctrl+F9';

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
        DescriptionIndent := 0;
        TempDocumentSearchBuffer_GTT.Reset();

        CurrPage.Caption(DocumentSearchLbl);

        DescriptionOnFormat();
        SourceNoOnFormat();
        DestinationNoOnFormat();
        DestinationNameOnFormat();


        Style_G := GetForeColor();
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

        if CalledFromExternal_G then begin
            Rec.SetFilter("Item No. Filter", ItemFilter_G);
            Rec.SetFilter("Customer No. Filter", CustFilter_G);
            Rec.SetFilter("Vendor No. Filter", VendFilter_G);
            Rec.SetFilter("Season Filter", SeasonFilter_G);
            Rec.SetFilter("Location Filter", LocationFilter_G);
            Rec.SetFilter("Document No. Filter", DocNoFilter_G);

            CallSearch();
        end;

        SearchArea_G := SearchArea_G::Sales;
    end;

    var
        TempDocumentSearch_GTT: Record "BET FN Document Search" temporary;
        TempDocumentSearchBuffer_GTT: Record "BET FN Document Search" temporary;
        BETFNDocumentSearchMgt: Codeunit "BET FN Document Search Mgt.";
        CalledFromExternal_G: Boolean;
        DirectSearch_G: Boolean;
        InclArchiv_G: Boolean;
        RespectTallSmall_G: Boolean;
        ShowOnlyOriginallyRoot_G: Boolean;
        ParaTallSmall_G: Code[10];
        [InDataSet]
        DescriptionIndent: Integer;
        MaxNoOfEntries_G: Integer;
        NoOfDocuments_G: Integer;
        DocumentSearchLbl: Label 'Document Search';
        SearchLevel_G: Option " ","Order","Whse. Shipment","Posted W. Shipment",Invoice,"Posted Invoice","Return Order","Posted Return Order","Cr. Memo","Posted Cr. Memo";
        SearchOption_G: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";
        SearchArea_G: Option Sales,Purchases;
        Style_G: Text;
        CustFilter_G: Text[1024];
        DocNoFilter_G: Text[1024];
        ItemFilter_G: Text[1024];
        LocationFilter_G: Text[1024];
        SeasonFilter_G: Text[1024];
        VendFilter_G: Text[1024];

    local procedure ReleaseFilters()
    begin
        TempDocumentSearch_GTT.Reset();
        TempDocumentSearch_GTT.DeleteAll();
        TempDocumentSearch_GTT.Init();
        Rec.Reset();
        CurrPage.Update();
    end;

    local procedure CallSearch()
    begin
        Clear(BETFNDocumentSearchMgt);
        BETFNDocumentSearchMgt.SetSearchOptions(SearchOption_G, ParaTallSmall_G, MaxNoOfEntries_G);
        BETFNDocumentSearchMgt.SetInclArchiv(InclArchiv_G);
        Rec."Starting Level" := SearchLevel_G;
        BETFNDocumentSearchMgt.DocumentSearch(Rec, SearchArea_G);
        FillTempTable();
        NoOfDocuments_G := Rec.Count();
        CurrPage.Update(false);
    end;

    local procedure OpenSourceDocument(var DocumentSearch_PT: Record "BET FN Document Search")
    var
        SalesHeader_LT: Record "Sales Header";
        PurchHeader_LT: Record "Purchase Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        PurchHeaderArchive_LT: Record "Purchase Header Archive";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        PurchInvoiceHeader_LT: Record "Purch. Inv. Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        PurchCrMemoHeader_LT: Record "Purch. Cr. Memo Hdr.";
        SalesShptHeader_LT: Record "Sales Shipment Header";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        WhseShptHeader_LT: Record "Warehouse Shipment Header";
        WhseRcptHeader_LT: Record "Warehouse Receipt Header";
        PostedWhseShptHeader_LT: Record "Posted Whse. Shipment Header";
        PostedWhseRcptHeader_LT: Record "Posted Whse. Receipt Header";
        AdviceHeader_LT: Record "BET FN Advice Header";
        PostedAdviceHeader_LT: Record "BET FN Posted Advice Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        ReturnReceiptHeader_LT: Record "Return Receipt Header";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
    begin
        case Rec."Source Type" of
            Database::"Sales Header":
                begin
                    SalesHeader_LT.Reset();
                    if SalesHeader_LT.Get(DocumentSearch_PT."Source Subtype", DocumentSearch_PT."Source No.") then begin
                        SalesHeader_LT.SetRecFilter();
                        case SalesHeader_LT."Document Type" of
                            SalesHeader_LT."Document Type"::Order:
                                Page.Run(Page::"Sales Order", SalesHeader_LT);
                            SalesHeader_LT."Document Type"::Invoice:
                                Page.Run(Page::"Sales Invoice", SalesHeader_LT);
                            SalesHeader_LT."Document Type"::"Credit Memo":
                                Page.Run(Page::"Sales Credit Memo", SalesHeader_LT);
                            SalesHeader_LT."Document Type"::"Return Order":
                                Page.Run(Page::"Sales Return Order", SalesHeader_LT);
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
                                Page.Run(Page::"Purchase Order", PurchHeader_LT);
                            PurchHeader_LT."Document Type"::Invoice:
                                Page.Run(Page::"Purchase Invoice", PurchHeader_LT);
                            PurchHeader_LT."Document Type"::"Credit Memo":
                                Page.Run(Page::"Purchase Credit Memo", PurchHeader_LT);
                            PurchHeader_LT."Document Type"::"Return Order":
                                Page.Run(Page::"Purchase Return Order", PurchHeader_LT);
                        end;
                    end;
                end;
            Database::"Sales Header Archive":
                begin
                    SalesHeaderArchive_LT.Reset();
                    SalesHeaderArchive_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    SalesHeaderArchive_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    if SalesHeaderArchive_LT.FindFirst() then begin
                        Page.Run(0, SalesHeaderArchive_LT);
                    end;
                end;
            Database::"Purchase Header Archive":
                begin
                    PurchHeaderArchive_LT.Reset();
                    PurchHeaderArchive_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    PurchHeaderArchive_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    if PurchHeaderArchive_LT.FindFirst() then begin
                        Page.Run(0, PurchHeaderArchive_LT);
                    end;
                end;
            Database::"Sales Invoice Header":
                begin
                    SalesInvoiceHeader_LT.Reset();
                    if SalesInvoiceHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        SalesInvoiceHeader_LT.SetRecFilter();
                        Page.Run(Page::"Posted Sales Invoice", SalesInvoiceHeader_LT);
                    end;
                end;
            Database::"Purch. Inv. Header":
                begin
                    PurchInvoiceHeader_LT.Reset();
                    if PurchInvoiceHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PurchInvoiceHeader_LT.SetRecFilter();
                        Page.Run(Page::"Posted Purchase Invoice", PurchInvoiceHeader_LT);
                    end;
                end;
            Database::"Sales Cr.Memo Header":
                begin
                    SalesCrMemoHeader_LT.Reset();
                    if SalesCrMemoHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        SalesCrMemoHeader_LT.SetRecFilter();
                        Page.Run(Page::"Posted Sales Credit Memo", SalesCrMemoHeader_LT);
                    end;
                end;


            Database::"Return Receipt Header":
                begin
                    ReturnReceiptHeader_LT.Reset();
                    if ReturnReceiptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PackageHeaderArchive_LT.SetRecFilter();
                        Page.Run(Page::"Posted Return Receipt", ReturnReceiptHeader_LT);
                    end;
                end;

            Database::"Purch. Cr. Memo Hdr.":
                begin
                    PurchCrMemoHeader_LT.Reset();
                    if PurchCrMemoHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PurchCrMemoHeader_LT.SetRecFilter();
                        Page.Run(Page::"Posted Purchase Credit Memo", PurchCrMemoHeader_LT);
                    end;
                end;

            Database::"Return Shipment Header":
                begin
                    ReturnShipmentHeader_LT.Reset();
                    if ReturnShipmentHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        ReturnShipmentHeader_LT.SetRecFilter();
                        Page.Run(Page::"Posted Return Shipment", ReturnShipmentHeader_LT);
                    end;
                end;

            Database::"Sales Shipment Header":
                begin
                    SalesShptHeader_LT.Reset();
                    if SalesShptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        SalesShptHeader_LT.SetRecFilter();
                        Page.Run(Page::"Posted Sales Shipment", SalesShptHeader_LT);
                    end;
                end;
            Database::"Purch. Rcpt. Header":
                begin
                    PurchRcptHeader_LT.Reset();
                    if PurchRcptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PurchRcptHeader_LT.SetRecFilter();
                        Page.Run(Page::"Posted Purchase Receipt", PurchRcptHeader_LT);
                    end;
                end;
            Database::"Warehouse Shipment Header":
                begin
                    WhseShptHeader_LT.Reset();
                    if WhseShptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        WhseShptHeader_LT.SetRecFilter();
                        Page.Run(Page::"Warehouse Shipment", WhseShptHeader_LT);
                    end;
                end;
            Database::"Warehouse Receipt Header":
                begin
                    WhseRcptHeader_LT.Reset();
                    if WhseRcptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        WhseRcptHeader_LT.SetRecFilter();
                        Page.Run(Page::"Warehouse Receipt", WhseRcptHeader_LT);
                    end;
                end;
            Database::"Posted Whse. Shipment Header":
                begin
                    PostedWhseShptHeader_LT.Reset();
                    if PostedWhseShptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PostedWhseShptHeader_LT.SetRecFilter();
                        Page.Run(Page::"Posted Whse. Shipment", PostedWhseShptHeader_LT);
                    end;
                end;
            Database::"Posted Whse. Receipt Header":
                begin
                    PostedWhseRcptHeader_LT.Reset();
                    if PostedWhseRcptHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PostedWhseRcptHeader_LT.SetRecFilter();
                        Page.Run(Page::"Posted Whse. Receipt", PostedWhseRcptHeader_LT);
                    end;
                end;
            Database::"BET FN Advice Header":
                begin
                    AdviceHeader_LT.Reset();
                    if AdviceHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        AdviceHeader_LT.SetRecFilter();
                        Page.Run(Page::"BET FN Advice", AdviceHeader_LT);
                    end;
                end;
            Database::"BET FN Posted Advice Header":
                begin
                    PostedAdviceHeader_LT.Reset();
                    if PostedAdviceHeader_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PostedAdviceHeader_LT.SetRecFilter();
                        Page.Run(Page::"BET FN Posted Advice", PostedAdviceHeader_LT);
                    end;
                end;

            Database::"BET FN Package Header Archive":
                begin
                    PackageHeaderArchive_LT.Reset();
                    if PackageHeaderArchive_LT.Get(DocumentSearch_PT."Source No.") then begin
                        PackageHeaderArchive_LT.SetRecFilter();
                        Page.Run(Page::"BET FN Package Archive", PackageHeaderArchive_LT);
                    end;
                end;

        end;
    end;

    procedure SetCalledFromExternal()
    begin
        CalledFromExternal_G := true;
    end;

    procedure SetItemFilter(ItemFilter_P: Text[1024])
    begin
        ItemFilter_G := ItemFilter_P;
    end;

    procedure SetCustFilter(CustFilter_P: Text[1024])
    begin
        CustFilter_G := CustFilter_P;
    end;

    procedure SetVendFilter(VendFilter_P: Text[1024])
    begin
        VendFilter_G := VendFilter_P
    end;

    procedure SetSeasonFilter(SeasonFilter_P: Text[1024])
    begin
        SeasonFilter_G := SeasonFilter_P;
    end;

    procedure SetLocationFilter(LocationFilter_P: Text[1024])
    begin
        LocationFilter_G := LocationFilter_P;
    end;

    procedure SetDocNoFilter(DocNoFilter_P: Text[1024])
    begin
        DocNoFilter_G := DocNoFilter_P;
    end;

    procedure SetSearchArea(SearchArea_P: Option Sales,Purchases)
    begin
        SearchArea_G := SearchArea_P;
    end;

    procedure FillTempTable()
    begin
        TempDocumentSearchBuffer_GTT.Reset();
        TempDocumentSearchBuffer_GTT.DeleteAll();

        if Rec.FindSet() then begin
            repeat
                TempDocumentSearchBuffer_GTT.Init();
                TempDocumentSearchBuffer_GTT := Rec;
                TempDocumentSearchBuffer_GTT.Insert();
            until Rec.Next() = 0;
        end;

        if Rec.FindFirst() then;
    end;

    local procedure DescriptionOnFormat()
    begin
        DescriptionIndent := Rec.Indentation;
        //CurrPage.Description.UPDATEFORECOLOR(GetForeColor());
    end;

    local procedure SourceNoOnFormat()
    begin
        //CurrPage."Source No.".UPDATEFORECOLOR(GetForeColor());
    end;

    local procedure DestinationNoOnFormat()
    begin
        //CurrPage."Destination No.".UPDATEFORECOLOR(GetForeColor());
    end;

    local procedure DestinationNameOnFormat()
    begin
        //CurrPage."Destination Name".UPDATEFORECOLOR(GetForeColor());
    end;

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

    local procedure GetForeColor(): Text
    begin
        case Rec."Source Type" of
            Database::"Sales Header",
            Database::"Purchase Header":
                begin
                    case Rec."Source Subtype" of
                        1:
                            exit('Standard');        //schwarz Auftrag
                        2:
                            exit('Attention');      //rot     ungeb. Rechnung
                        3:
                            exit('Ambiguous');    //gelb    ungeb. Gutschrift
                    end;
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

    local procedure FilterOnAfterValidate()
    begin
        if DirectSearch_G then
            CallSearch();
    end;
}

