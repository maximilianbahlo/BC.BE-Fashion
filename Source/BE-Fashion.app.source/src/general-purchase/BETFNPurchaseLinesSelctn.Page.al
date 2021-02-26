/// <summary>
/// 
/// 
/// Modules: [general-purchase]
/// </summary>
page 5232542 "BET FN Purchase Lines Selctn"
{
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV DAN 22.11.16 Anpassung Source Type auf WE-Kopf, damit AVIS-Buchung nicht auf Fehler läuft
    // beterna MTH 20.11.17 - Optimierung SetValuesFromWhseReceiptLine
    //                      - Aufruf von Bestellung zum Holen von Anfrage-Zeilen (aus Schortmann)

    ApplicationArea = All;
    Caption = 'Purchase Lines Selection';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "Purchase Line";
    UsageCategory = ReportsAndAnalysis;

    layout
    {
        area(content)
        {
            group("Purch. Order Lines")
            {
                Caption = 'Purch. Order Lines';
                field(VendorFilter; VendorNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Filter.';
                    Caption = 'Vendor Filter';
                    Editable = VendorFilterEditable;
                    TableRelation = Vendor;

                    trigger OnValidate()
                    begin
                        VendorNoFilterGOnAfterValidate();
                    end;
                }
                field(CurrencyFilter; CurrencyFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Filter.';
                    Caption = 'Currency Filter';
                    Editable = CurrencyFilterEditable;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Currency_LT: Record Currency;
                    begin
                        CurrencyFilter_G := '';
                        Currency_LT.Reset();
                        if Page.RunModal(0, Currency_LT) = Action::LookupOK then
                            CurrencyFilter_G := Currency_LT.Code;
                    end;

                    trigger OnValidate()
                    begin
                        CurrencyFilterGOnAfterValidate();
                    end;
                }
                field("Document No. Filter"; DocumentNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No. Filter.';
                    Caption = 'Doc. No. Filter';
                    TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));

                    trigger OnValidate()
                    begin
                        DocumentNoFilterGOnAfterValida();
                    end;
                }
                field("Vendor Order No. Filter"; VendorOrderNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No. Filter.';
                    Caption = 'Vendor Order No. Filter';
                    TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));

                    trigger OnValidate()
                    begin
                        VendorOrderNoFilterGOnAfterVal();
                    end;
                }
                field("Order Date Filter"; OrderDateFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date Filter.';
                    Caption = 'Order Date Filter';

                    trigger OnValidate()
                    begin
                        OrderDateFilterGOnAfterValidat();
                    end;
                }
                field("Excepted Receipt Date 1 Filter"; ExceptedReceiptDate1Filter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Excepted Receipt Date Filter.';
                    Caption = 'Receipt Date Filter';

                    trigger OnValidate()
                    begin
                        ExceptedReceiptDate1FilterGOnA();
                    end;
                }
                field(LocationFilter; LocationFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                    Caption = 'Location Filter';
                    Editable = LocationFilterEditable;
                    TableRelation = Location WHERE("Use As In-Transit" = CONST(false),
                                                    "BET FN Active" = CONST(true));

                    trigger OnValidate()
                    begin
                        LocationFilterGOnAfterValidate();
                    end;
                }
                field("Item Category Filter"; ItemCategoryFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Filter.';
                    Caption = 'Item Category Filter';
                    TableRelation = "Item Category";

                    trigger OnValidate()
                    begin
                        ItemCategoryFilterGOnAfterVali();
                    end;
                }
                field("Vendor Item No. Filter"; VendorItemNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No. Filter.';
                    Caption = 'Vendor Item Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Item_GT.Reset();
                        Item_GT.SetFilter("BET FN Identification Nos Type", '<>%1', Item_GT."BET FN Identification Nos Type"::Default);

                        if Page.RunModal(Page::"BET FN Fashion Items By Vendor", Item_GT) = Action::LookupOK then
                            VendorItemNoFilter_G := Item_GT."Vendor Item No.";

                        SetRecFilters();
                    end;

                    trigger OnValidate()
                    begin
                        VendorItemNoFilterGOnAfterVali();
                    end;
                }
                field("Colour Filter"; ColourFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Filter.';
                    Caption = 'Colour Filter';
                    TableRelation = "BET FN Vendor Colour"."Vendor Colour Code";

                    trigger OnValidate()
                    begin
                        ColourFilterGOnAfterValidate();
                    end;
                }
                field("Size Filter"; SizeFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Filter.';
                    Caption = 'Size Filter';
                    TableRelation = "BET FN Sizes Total";

                    trigger OnValidate()
                    begin
                        SizeFilterGOnAfterValidate();
                    end;
                }
                field(PosOut; PositiveOutstQuantities_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if only positive outstanding quantities are shown.';
                    Caption = 'Show positive oust. qties. only';
                    Editable = PosOutEditable;

                    trigger OnValidate()
                    begin
                        PositiveOutstQuantitiesGOnAfte();
                    end;
                }
            }
            label(FilterAnzeige)
            {
                ApplicationArea = All;
                CaptionClass = Format(FilterText_G);
                Editable = false;
                MultiLine = true;
                Style = Strong;
                StyleExpr = FilterAnzeigeEmphasize;
            }
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Style = Attention;
                    StyleExpr = "Document No.Attention";
                }
                field(Status; Rec."BET FN Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                    Visible = false;
                }
                field("Vendor Order No."; Rec."BET FN Vendor Order No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No.';
                    Visible = false;
                }
                field("Whse. Outstanding Qty. (Base)"; Rec."Whse. Outstanding Qty. (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whse. Outstanding Qty. (Base).';
                    Caption = 'Whse. Outstanding Qty. (Base)';
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                    Caption = 'Buy-from Vendor No.';
                }
                field(Brand; Rec."BET FN Brand")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                    Style = Attention;
                    StyleExpr = BrandAttention;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Caption = 'No.';
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Caption = 'Vendor Item No.';
                    Style = Strong;
                    StyleExpr = "Vendor Item No.Emphasize";
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Caption = 'Item Category Code';
                    Style = Strong;
                    StyleExpr = "Item Category CodeEmphasize";
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."BET FN Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                    BlankZero = true;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Caption = 'Location Code';
                    Visible = true;
                }
                field("Location Name"; LocationName_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                    Caption = 'Location Name';
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Direct Unit Cost.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                    Style = Attention;
                    StyleExpr = "Expected Receipt DateAttention";
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                action("Show Document")
                {
                    ApplicationArea = All;
                    Caption = 'Show Document';
                    Tooltip = 'Show Document';
                    Image = View;
                    ShortCutKey = 'Shift+F7';

                    trigger OnAction()
                    var
                        PurchaseHeader_LT: Record "Purchase Header";
                    begin
                        PurchaseHeader_LT.Get(Rec."Document Type", Rec."Document No.");
                        case Rec."Document Type" of
                            Rec."Document Type"::Quote:
                                Page.Run(Page::"Purchase Quote", PurchaseHeader_LT);
                            Rec."Document Type"::Order:
                                Page.Run(Page::"Purchase Order", PurchaseHeader_LT);
                            Rec."Document Type"::Invoice:
                                Page.Run(Page::"Purchase Invoice", PurchaseHeader_LT);
                            Rec."Document Type"::"Return Order":
                                Page.Run(Page::"Purchase Return Order", PurchaseHeader_LT);
                            Rec."Document Type"::"Credit Memo":
                                Page.Run(Page::"Purchase Credit Memo", PurchaseHeader_LT);
                            Rec."Document Type"::"Blanket Order":
                                Page.Run(Page::"Blanket Purchase Order", PurchaseHeader_LT);
                        end;
                    end;
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action(Statistic)
                {
                    ApplicationArea = All;
                    Caption = 'Statistic';
                    Tooltip = 'Statistic';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F7';

                    trigger OnAction()
                    var
                        PurchaseLine_LT: Record "Purchase Line";
                        PurchaseLinesStatistic_LP: Page "BET FN Purchase Lines Stats";
                    begin
                        PurchaseLine_LT.CopyFilters(Rec);
                        if PurchaseLinesStatistic_LP.CalculateTotals(PurchaseLine_LT) then
                            PurchaseLinesStatistic_LP.Run();
                    end;
                }
            }
            action("&Reset Filter")
            {
                ApplicationArea = All;
                Caption = '&Reset Filter';
                Tooltip = 'Reset Filter';
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    ResetLines();
                end;
            }
            action("&Activate Filter")
            {
                ApplicationArea = All;
                Caption = '&Activate Filter';
                Tooltip = 'Activate Filter';
                Image = FilterLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    SetRecFilters();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShowAdditionalValues();

        IsBold_G := IsBold(Rec);
        DocumentNoOnFormat();
        BrandOnFormat();
        VendorItemNoOnFormat();
        ItemCategoryCodeOnFormat();
        DescriptionOnFormat();
        ExpectedReceiptDateOnFormat();
        FilterTextGOnFormat();
    end;

    trigger OnInit()
    begin
        CurrencyFilterEditable := true;
        PosOutEditable := true;
        LocationFilterEditable := true;
        VendorFilterEditable := true;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Clear(ShortcutDimCode);
    end;

    trigger OnOpenPage()
    begin
        if not ValuesSet_G then
            ClearFilters();
        SetRecFilters();

        if IsCalledFromWhseReceipt_G then begin
            VendorFilterEditable := false;
            LocationFilterEditable := false;
            PosOutEditable := false;
            CurrencyFilterEditable := false;
        end;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = Action::LookupOK then
            LookupOKOnPush();
    end;

    var
        ReceiptHd_GT: Record "Warehouse Receipt Header";
        WhsRecLine_GT: Record "Warehouse Receipt Line";
        PurchaseHeader_GT: Record "Purchase Header";
        Item_GT: Record Item;
        WhseActivityCreate_GC: Codeunit "Whse.-Create Source Document";
        ShortcutDimCode: array[8] of Code[20];
        DocumentNoFilter_G: Text[250];
        VendorOrderNoFilter_G: Text[250];
        VendorNoFilter_G: Text[250];
        OrderDateFilter_G: Text[250];
        ExceptedReceiptDate1Filter_G: Text[250];
        VendorItemNoFilter_G: Text[250];
        VendorItemFormFilter_G: Text[250];
        ColourFilter_G: Text[250];
        SizeFilter_G: Text[250];
        LocationFilter_G: Text[250];
        ItemCategoryFilter_G: Text[250];
        FilterText_G: Text[1024];
        LocationName_G: Text[50];
        PositiveOutstQuantities_G: Boolean;
        ValuesSet_G: Boolean;
        IsCalledFromWhseReceipt_G: Boolean;
        IsCalledFromPurchaseOrder_G: Boolean;
        IsBold_G: Boolean;
        CurrencyFilter_G: Text[30];
        NoFilterActiveTxt: Label 'No Filter activ.';
        [InDataSet]
        VendorFilterEditable: Boolean;
        [InDataSet]
        LocationFilterEditable: Boolean;
        [InDataSet]
        PosOutEditable: Boolean;
        [InDataSet]
        CurrencyFilterEditable: Boolean;
        [InDataSet]
        "Document No.Attention": Boolean;
        [InDataSet]
        BrandAttention: Boolean;
        [InDataSet]
        "Vendor Item No.Emphasize": Boolean;
        [InDataSet]
        "Item Category CodeEmphasize": Boolean;
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        "Expected Receipt DateAttention": Boolean;
        [InDataSet]
        FilterAnzeigeAttention: Boolean;
        [InDataSet]
        FilterAnzeigeEmphasize: Boolean;

    [Scope('OnPrem')]
    procedure IsForeColourRed(Date_P: Date): Boolean
    begin
        exit(Date_P <= WorkDate());
    end;

    [Scope('OnPrem')]
    procedure IsForeColourBlue(Date_P: Date): Boolean
    begin
        exit(Date_P <= WorkDate() + 10);
    end;

    [Scope('OnPrem')]
    procedure SetRecFilters()
    begin
        Rec.Reset();
        Rec.SetCurrentKey("Buy-from Vendor No.", "Vendor Item No.", "Location Code", "Document Type", Type);

        if VendorNoFilter_G <> '' then
            Rec.SetFilter("Buy-from Vendor No.", VendorNoFilter_G)
        else
            Rec.SetRange("Buy-from Vendor No.");

        if LocationFilter_G <> '' then begin
            Rec.SetFilter("Location Code", LocationFilter_G);
            LocationFilter_G := Rec.GetFilter("Location Code");
        end else
            Rec.SetRange("Location Code");

        Rec.SetRange("Document Type", Rec."Document Type"::Order);
        if DocumentNoFilter_G <> '' then
            Rec.SetFilter("Document No.", DocumentNoFilter_G)
        else
            Rec.SetRange("Document No.");

        if PositiveOutstQuantities_G then
            Rec.SetFilter("Outstanding Quantity", '>0')
        else
            Rec.SetRange("Outstanding Quantity");

        if VendorOrderNoFilter_G <> '' then begin
            Rec.SetFilter("BET FN Vendor Order No", VendorOrderNoFilter_G);
            VendorOrderNoFilter_G := Rec.GetFilter("BET FN Vendor Order No");
        end else
            Rec.SetRange("BET FN Vendor Order No");

        if OrderDateFilter_G <> '' then begin
            Rec.SetFilter("Order Date", OrderDateFilter_G);
            OrderDateFilter_G := Rec.GetFilter("Order Date");
        end else
            Rec.SetRange("Order Date");

        if ExceptedReceiptDate1Filter_G <> '' then begin
            Rec.SetFilter("Expected Receipt Date", ExceptedReceiptDate1Filter_G);
            ExceptedReceiptDate1Filter_G := Rec.GetFilter("Expected Receipt Date");
        end else
            Rec.SetRange("Expected Receipt Date");

        if VendorItemNoFilter_G <> '' then begin
            Rec.SetFilter("Vendor Item No.", VendorItemNoFilter_G);
            VendorItemNoFilter_G := Rec.GetFilter("Vendor Item No.");
        end else
            Rec.SetRange("Vendor Item No.");

        if ColourFilter_G <> '' then begin
            Rec.SetFilter("BET FN Colour", ColourFilter_G);
            ColourFilter_G := Rec.GetFilter("BET FN Colour");
        end else
            Rec.SetRange("BET FN Colour");

        if SizeFilter_G <> '' then begin
            Rec.SetFilter("BET FN Size", SizeFilter_G);
            SizeFilter_G := Rec.GetFilter("BET FN Size");
        end else
            Rec.SetRange("BET FN Size");

        if ItemCategoryFilter_G <> '' then begin
            Rec.SetFilter("Item Category Code", ItemCategoryFilter_G);
            ItemCategoryFilter_G := Rec.GetFilter("Item Category Code");
        end else
            Rec.SetRange("Item Category Code");

        //beterna MTH 20.11.17...
        if IsCalledFromPurchaseOrder_G then begin
            Rec.SetRange("BET FN Size", '');
            Rec.SetRange("Document Type", Rec."Document Type"::Quote);
        end else
            Rec.SetRange("Document Type");
        //...beterna MTH 20.11.17
        FilterText_G := Rec.GetFilters();

        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure ResetLines()
    begin
        FilterText_G := NoFilterActiveTxt;
        Rec.Reset();
        Rec.SetCurrentKey("Buy-from Vendor No.", "Vendor Item No.", "Location Code", "Document Type", Type);
        if VendorNoFilter_G <> '' then begin
            Rec.SetFilter("Buy-from Vendor No.", VendorNoFilter_G);
            VendorNoFilter_G := Rec.GetFilter("Buy-from Vendor No.");
        end else
            Rec.SetRange("Buy-from Vendor No.");
        if LocationFilter_G <> '' then begin
            Rec.SetFilter("Location Code", LocationFilter_G);
            LocationFilter_G := Rec.GetFilter("Location Code");
        end else
            Rec.SetRange("Location Code");
        Rec.SetRange("Document Type", Rec."Document Type"::Order);
        if DocumentNoFilter_G <> '' then
            Rec.SetFilter("Document No.", DocumentNoFilter_G)
        else
            Rec.SetRange("Document No.");
        if PositiveOutstQuantities_G then
            Rec.SetFilter("Outstanding Quantity", '>0')
        else
            Rec.SetRange("Outstanding Quantity");

        if VendorItemNoFilter_G <> '' then begin
            Rec.SetFilter("Vendor Item No.", VendorItemNoFilter_G);
            VendorItemNoFilter_G := Rec.GetFilter("Vendor Item No.");
        end else
            Rec.SetRange("Vendor Item No.");

        //beterna MTH 20.11.17...
        if IsCalledFromPurchaseOrder_G then begin
            Rec.SetRange("BET FN Size", '');
            Rec.SetRange("Document Type", Rec."Document Type"::Quote);
        end;
        //...beterna MTH 20.11.17

        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure ClearFilters()
    begin
        DocumentNoFilter_G := '';
        VendorNoFilter_G := '';
        OrderDateFilter_G := '';
        ExceptedReceiptDate1Filter_G := '';
        VendorItemNoFilter_G := '';
        VendorItemFormFilter_G := '';
        ColourFilter_G := '';
        SizeFilter_G := '';
        PositiveOutstQuantities_G := false;
        LocationFilter_G := '';
        ItemCategoryFilter_G := '';
        CurrencyFilter_G := '';
    end;

    [Scope('OnPrem')]
    procedure ShowAdditionalValues()
    var
        Location_LT: Record Location;
    begin
        LocationName_G := '';

        if Location_LT.Get(Rec."Location Code") then
            LocationName_G := Location_LT.Name;
    end;

    [Scope('OnPrem')]
    procedure SetValuesFromWhseReceipt(WhseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        ClearFilters();
        WhseReceiptHeader_PT.TestField(WhseReceiptHeader_PT."BET FN Vendor No");
        WhseReceiptHeader_PT.TestField(WhseReceiptHeader_PT."Location Code");
        VendorNoFilter_G := WhseReceiptHeader_PT."BET FN Vendor No";
        LocationFilter_G := WhseReceiptHeader_PT."Location Code";
        if WhseReceiptHeader_PT."BET FN Currency Code" <> '' then
            CurrencyFilter_G := WhseReceiptHeader_PT."BET FN Currency Code"
        else
            CurrencyFilter_G := '';

        PositiveOutstQuantities_G := true;
        ValuesSet_G := true;
        IsCalledFromWhseReceipt_G := true;
        ReceiptHd_GT.Get(WhseReceiptHeader_PT."No.");
    end;

    [Scope('OnPrem')]
    procedure SetValuesFromWhseReceiptLine(WhseReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        WhseReceiptHeader_LT: Record "Warehouse Receipt Header";
    begin
        WhseReceiptHeader_LT.Get(WhseReceiptLine_PT."No.");

        SetValuesFromWhseReceipt(WhseReceiptHeader_LT);

        WhsRecLine_GT := WhseReceiptLine_PT;
        if (WhseReceiptLine_PT."BET FN Vendor Item No" = '') or (WhseReceiptLine_PT."Source No." <> '') then
            VendorItemNoFilter_G := ''
        else
            VendorItemNoFilter_G := WhseReceiptLine_PT."BET FN Vendor Item No" + '*';
    end;

    [Scope('OnPrem')]
    procedure SetValuesFromPurchaseOrder(PurchaseHeader_PT: Record "Purchase Header")
    begin
        ClearFilters();
        PurchaseHeader_PT.TestField("Buy-from Vendor No.");
        PurchaseHeader_PT.TestField("Location Code");
        VendorNoFilter_G := PurchaseHeader_PT."Buy-from Vendor No.";
        LocationFilter_G := PurchaseHeader_PT."Location Code";
        if PurchaseHeader_PT."Currency Code" <> '' then
            CurrencyFilter_G := PurchaseHeader_PT."Currency Code"
        else
            CurrencyFilter_G := '';

        PositiveOutstQuantities_G := true;
        ValuesSet_G := true;
        IsCalledFromPurchaseOrder_G := true;
        PurchaseHeader_GT.Get(PurchaseHeader_PT."Document Type", PurchaseHeader_PT."No.");
    end;

    [Scope('OnPrem')]
    procedure SetValuesFromPurchaseOrderLine(PurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseHeader_LT: Record "Purchase Header";
    begin

        PurchaseHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");

        SetValuesFromPurchaseOrder(PurchaseHeader_LT);

        if (PurchaseLine_PT."Vendor Item No." = '') then
            VendorItemNoFilter_G := ''
        else
            VendorItemNoFilter_G := PurchaseLine_PT."Vendor Item No.";
    end;

    [Scope('OnPrem')]
    procedure IsBold(var PurchLine_PT: Record "Purchase Line"): Boolean
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        PurchLine_LT.SetPosition(PurchLine_PT.GetPosition());
        exit((PurchLine_LT.Next(-1) = 0) or (PurchLine_PT."No." <> PurchLine_LT."No.") or
          (PurchLine_PT."BET FN Lot Code" <> PurchLine_LT."BET FN Lot Code"));
    end;

    [Scope('OnPrem')]
    procedure CreateReceiptLines(var PuchLines2_PT: Record "Purchase Line")
    var
        WhsReceiptLine_LT: Record "Warehouse Receipt Line";
        WhseRequest_LT: Record "Warehouse Request";
        i: Integer;
        j: Integer;
        TransferredToWHSReceiptMsg: Label 'From %1 selected lines was transfered %2 lines to warehouse receipt.', Comment = '%1, %2';
    begin
        if WhsReceiptLine_LT.Get(WhsRecLine_GT."No.", WhsRecLine_GT."Line No.") and
          (WhsReceiptLine_LT."Source No." = '')
        then
            WhsReceiptLine_LT.Delete();

        i := 0;
        j := 0;
        if PuchLines2_PT.FindSet(true, false) then begin
            repeat
                PuchLines2_PT.TestField(PuchLines2_PT."Buy-from Vendor No.", ReceiptHd_GT."BET FN Vendor No");
                i := i + 1;
                if WhseRequest_LT.Get(WhseRequest_LT.Type::Inbound, PuchLines2_PT."Location Code",
                    Database::"Purchase Line", PuchLines2_PT."Document Type", PuchLines2_PT."Document No.") and
                    (WhseRequest_LT."Document Status" = WhseRequest_LT."Document Status"::Released) and
                    not WhseRequest_LT."Completely Handled"
                then
                    if WhseActivityCreate_GC.CheckIfPurchLine2ReceiptLine(PuchLines2_PT) then begin
                        WhseActivityCreate_GC.PurchLine2ReceiptLine(ReceiptHd_GT, PuchLines2_PT);
                        j := j + 1;

                        //BEDAV DAN 22.11.16 ..
                        if ReceiptHd_GT."BET FN Source Type" = 0 then begin
                            ReceiptHd_GT."BET FN Source Type" := Database::"Purchase Line";
                            ReceiptHd_GT.Modify();
                        end else
                            ReceiptHd_GT.TestField("BET FN Source Type", Database::"Purchase Line");
                        //.. BEDAV DAN 22.11.16
                    end;
            until PuchLines2_PT.Next() = 0;
            Message(TransferredToWHSReceiptMsg, i, j);
        end;
    end;

    local procedure DocumentNoFilterGOnAfterValida()
    begin
        SetRecFilters();
    end;

    local procedure VendorNoFilterGOnAfterValidate()
    begin
        SetRecFilters();
    end;

    local procedure OrderDateFilterGOnAfterValidat()
    begin
        SetRecFilters();
    end;

    local procedure ExceptedReceiptDate1FilterGOnA()
    begin
        SetRecFilters();
    end;

    local procedure VendorItemNoFilterGOnAfterVali()
    begin
        SetRecFilters();
    end;

    local procedure ColourFilterGOnAfterValidate()
    begin
        SetRecFilters();
    end;

    local procedure SizeFilterGOnAfterValidate()
    begin
        SetRecFilters();
    end;

    local procedure LocationFilterGOnAfterValidate()
    begin
        SetRecFilters();
    end;

    local procedure ItemCategoryFilterGOnAfterVali()
    begin
        SetRecFilters();
    end;

    local procedure PositiveOutstQuantitiesGOnAfte()
    begin
        SetRecFilters();
    end;

    local procedure VendorOrderNoFilterGOnAfterVal()
    begin
        SetRecFilters();
    end;

    local procedure CurrencyFilterGOnAfterValidate()
    begin
        SetRecFilters();
    end;

    local procedure LookupOKOnPush()
    begin
        CurrPage.SetSelectionFilter(Rec);

        if IsCalledFromWhseReceipt_G then
            CreateReceiptLines(Rec);

        //beterna MTH 20.11.17...
        if IsCalledFromPurchaseOrder_G then
            CreatePurchOrderLines(Rec);
        //...beterna MTH 20.11.17
    end;

    local procedure DocumentNoOnFormat()
    var
        PurchHead_LT: Record "Purchase Header";
    begin
        if PurchHead_LT.Get(Rec."Document Type", Rec."Document No.") then
            if PurchHead_LT.Status = PurchHead_LT.Status::Open then
                "Document No.Attention" := true
    end;

    local procedure BrandOnFormat()
    var
        BrandsAssi_LT: Record "BET FN Brands Assigned";
    begin
        BrandsAssi_LT.Reset();
        BrandsAssi_LT.SetRange(BrandsAssi_LT."Vendor No.", Rec."Buy-from Vendor No.");
        BrandsAssi_LT.SetRange(BrandsAssi_LT."Brand Code", Rec."BET FN Brand");
        if BrandsAssi_LT.IsEmpty() then
            BrandAttention := true
        else
            BrandAttention := false;
    end;

    local procedure VendorItemNoOnFormat()
    begin
        "Vendor Item No.Emphasize" := IsBold_G;
    end;

    local procedure ItemCategoryCodeOnFormat()
    begin
        "Item Category CodeEmphasize" := IsBold_G;
    end;

    local procedure DescriptionOnFormat()
    begin
        DescriptionEmphasize := IsBold_G;
    end;

    local procedure ExpectedReceiptDateOnFormat()
    begin
        if IsForeColourRed(Rec."Expected Receipt Date") then
            "Expected Receipt DateAttention" := true
        else
            if IsForeColourBlue(Rec."Expected Receipt Date") then;
    end;

    local procedure FilterTextGOnFormat()
    begin
        if FilterText_G = NoFilterActiveTxt then begin
            FilterAnzeigeAttention := true;
            FilterAnzeigeEmphasize := true;
        end else begin
            FilterAnzeigeAttention := false;
            FilterAnzeigeEmphasize := false;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreatePurchOrderLines(var PurchaseLine_PT: Record "Purchase Line")
    var
        Item_LT: Record Item;
        PurchaseLine_LT: Record "Purchase Line";
        i_L: Integer;
        j_L: Integer;
        NewLine_L: Integer;
        SelectedLinesTransferedMsg: Label 'From %1 selected lines was transferred %2 lines to warehouse receipt.', Comment = '%1 %2';
    begin
        //beterna MTH 15.02.17 aus SM

        i_L := 0;
        j_L := 0;
        if PurchaseLine_PT.FindSet(true, false) then begin
            repeat
                i_L := i_L + 1;
                PurchaseLine_PT.TestField("Buy-from Vendor No.", PurchaseHeader_GT."Buy-from Vendor No.");
                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_GT."No.");
                PurchaseLine_LT.SetRange("Buy-from Vendor No.", PurchaseLine_PT."Buy-from Vendor No.");
                PurchaseLine_LT.SetRange("Vendor Item No.", PurchaseLine_PT."Vendor Item No.");
                PurchaseLine_LT.SetRange("BET FN Size", '');
                PurchaseLine_LT.SetRange("BET FN Source Type", Database::"Purchase Line");
                PurchaseLine_LT.SetRange("BET FN Source No", PurchaseLine_PT."BET FN Source No");
                if not PurchaseLine_LT.FindSet(true, false) then begin
                    j_L := j_L + 1;
                    PurchaseLine_LT.Reset();
                    PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
                    PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_GT."No.");
                    if PurchaseLine_LT.FindLast() then
                        NewLine_L := PurchaseLine_LT."Line No."
                    else
                        NewLine_L := 0;

                    PurchaseLine_LT.Init();
                    PurchaseLine_LT.TransferFields(PurchaseLine_PT);
                    PurchaseLine_LT."Document Type" := PurchaseLine_LT."Document Type"::Order;
                    PurchaseLine_LT."Document No." := PurchaseHeader_GT."No.";
                    PurchaseLine_LT."Line No." := NewLine_L + 10000;
                    PurchaseLine_LT."Quantity Received" := 0;
                    PurchaseLine_LT."Quantity Invoiced" := 0;
                    PurchaseLine_LT."Qty. Received (Base)" := 0;
                    PurchaseLine_LT."Qty. Invoiced (Base)" := 0;

                    Item_LT.Reset();
                    Item_LT.SetCurrentKey(Item_LT."Vendor Item No.");
                    Item_LT.SetRange("Vendor Item No.", PurchaseLine_PT."Vendor Item No.");
                    Item_LT.SetRange("Vendor No.", PurchaseLine_PT."Buy-from Vendor No.");
                    if Item_LT.Find('-') then
                        PurchaseLine_LT.Validate("No.", Item_LT."No.");

                    PurchaseLine_LT."Vendor Item No." := PurchaseLine_PT."Vendor Item No.";
                    PurchaseLine_LT."BET FN Source Type" := Database::"Purchase Line";
                    PurchaseLine_LT."BET FN Source Subtype" := PurchaseLine_PT."Document Type".AsInteger();
                    PurchaseLine_LT."BET FN Source No" := PurchaseLine_PT."Document No.";
                    PurchaseLine_LT."BET FN Source Line No" := PurchaseLine_PT."BET FN Source Line No";
                    PurchaseLine_LT.Insert(true);
                end else begin                         // mehrere Farben ... leer für Neuanlage Artikel
                    PurchaseLine_LT."BET FN Colour" := '';
                    PurchaseLine_LT.Validate(Quantity, 0);
                    PurchaseLine_LT.Modify();
                end;
            until PurchaseLine_PT.Next() = 0;
            Message(SelectedLinesTransferedMsg, i_L, j_L);
        end;
    end;
}

