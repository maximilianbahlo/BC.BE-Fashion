/// <summary>
/// [purch-order-statistic]
/// Modules: 
/// </summary>
page 5232538 "BET FN Purchase Ord Stats Fltr"
{
    Caption = 'Purchase Order Statistic Filt.';
    PageType = Card;
    SourceTable = "BET FN Purchase Order Stats";
    UsageCategory = None;
    ApplicationArea = All;
    ObsoleteState = Pending;
    ObsoleteReason = '#19040 pending removal - Page will be removed in future updates.';
    ObsoleteTag = '23.5';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Document No. Filter"; DocumentNoFilter_G)
                {
                    ToolTip = 'Specifies the Document No. Filter.';
                    Caption = 'Document No. Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PurchaseHeader_LT: Record "Purchase Header";
                    begin
                        PurchaseHeader_LT.Reset();
                        PurchaseHeader_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type"::Order);
                        if Page.RunModal(0, PurchaseHeader_LT) = Action::LookupOK then
                            if DocumentNoFilter_G = '' then
                                DocumentNoFilter_G := PurchaseHeader_LT."No."
                            else
                                DocumentNoFilter_G := CopyStr(DocumentNoFilter_G + '|' + PurchaseHeader_LT."No.", 1, MaxStrLen(DocumentNoFilter_G));

                        Rec.SetFilter("Document No. Filter", DocumentNoFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        DocumentNoFilterGOnAfterValida();
                    end;
                }
                field("Vendor No. Filter"; VendorNoFilter_G)
                {
                    ToolTip = 'Specifies the Vendor No. Filter.';
                    Caption = 'Sell-to Customer No. Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VendorList_LP: Page "Vendor List";
                    begin
                        VendorList_LP.LookupMode(true);
                        if not (VendorList_LP.RunModal() = Action::LookupOK) then
                            exit(false)
                        else
                            Text := VendorList_LP.GetSelectionFilter();
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        VendorNoFilterGOnAfterValidate();
                    end;
                }
                field("Item No. Filter"; ItemNoFilter_G)
                {
                    ToolTip = 'Specifies the Item No. Filter.';
                    Caption = 'Item No. Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList_LP: Page "Item List";
                    begin
                        ItemList_LP.LookupMode(true);
                        if not (ItemList_LP.RunModal() = Action::LookupOK) then
                            exit(false)
                        else
                            Text := ItemList_LP.GetSelectionFilter();
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        ItemNoFilterGOnAfterValidate();
                    end;
                }
                field("Colour Filter"; ColourFilter_G)
                {
                    ToolTip = 'Specifies the Colour Filter.';
                    Caption = 'Colour Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ColoursAssigned_LT: Record "BET FN Colours Assigned";
                    begin
                        ColoursAssigned_LT.Reset();
                        ColoursAssigned_LT.SetFilter("Item No.", Rec.GetFilter("Item No. Filter"));
                        if Page.RunModal(0, ColoursAssigned_LT) = Action::LookupOK then
                            if ColourFilter_G = '' then
                                ColourFilter_G := ColoursAssigned_LT."Colour Code"
                            else
                                ColourFilter_G := CopyStr(ColourFilter_G + '|' + ColoursAssigned_LT."Colour Code", 1, MaxStrLen(ColourFilter_G));

                        Rec.SetFilter("Colour Filter", ColourFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        ColourFilterGOnAfterValidate();
                    end;
                }
                field("Size Run Filter"; SizeRunFilter_G)
                {
                    ToolTip = 'Specifies the Size Run Filter.';
                    Caption = 'Size Run Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
                    begin
                        SizeRunsAssigned_LT.Reset();
                        SizeRunsAssigned_LT.SetCurrentKey("Item No.");
                        SizeRunsAssigned_LT.SetFilter("Item No.", Rec.GetFilter("Item No. Filter"));
                        if Page.RunModal(0, SizeRunsAssigned_LT) = Action::LookupOK then
                            if SizeRunFilter_G = '' then
                                SizeRunFilter_G := SizeRunsAssigned_LT."Size Run"
                            else
                                SizeRunFilter_G := CopyStr(SizeRunFilter_G + '|' + SizeRunsAssigned_LT."Size Run", 1, MaxStrLen(SizeRunFilter_G));

                        Rec.SetFilter("Size Run Filter", SizeRunFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        SizeRunFilterGOnAfterValidate();
                    end;
                }
                field("Location Code Filter"; LocationCodeFilter_G)
                {
                    ToolTip = 'Specifies the Location Code Filter.';
                    Caption = 'Location Code Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList_LP: Page "Location List";
                    begin
                        LocationList_LP.LookupMode(true);
                        if not (LocationList_LP.RunModal() = Action::LookupOK) then
                            exit(false)
                        else
                            Text := LocationList_LP.GetSelectionFilter();
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        LocationCodeFilterGOnAfterVali();
                    end;
                }
                field("Order Type Filter"; OrderTypeFilter_G)
                {
                    ToolTip = 'Specifies the Order Type Filter.';
                    Caption = 'Order Type Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderType_LT: Record "BET FN Order Type";
                    begin
                        OrderType_LT.Reset();
                        OrderType_LT.SetRange(Type, OrderType_LT.Type::Purchase);
                        if Page.RunModal(0, OrderType_LT) = Action::LookupOK then
                            if OrderTypeFilter_G = '' then
                                OrderTypeFilter_G := OrderType_LT.Code
                            else
                                OrderTypeFilter_G := CopyStr(OrderTypeFilter_G + '|' + OrderType_LT.Code, 1, MaxStrLen(OrderTypeFilter_G));

                        Rec.SetFilter("Order Type (var.) Filter", OrderTypeFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        OrderTypeFilterGOnAfterValidat();
                    end;
                }
                field("Order Season Filter"; OrderSeasonFilter_G)
                {
                    ToolTip = 'Specifies the Order Season Filter.';
                    Caption = 'Season Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Season_LT: Record "BET FN Season";
                    begin
                        Season_LT.Reset();
                        if Page.RunModal(0, Season_LT) = Action::LookupOK then
                            if OrderSeasonFilter_G = '' then
                                OrderSeasonFilter_G := Season_LT.Code
                            else
                                OrderSeasonFilter_G := CopyStr(OrderSeasonFilter_G + '|' + Season_LT.Code, 1, MaxStrLen(OrderSeasonFilter_G));

                        Rec.SetFilter("Order Season Filter", OrderSeasonFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        OrderSeasonFilterGOnAfterValid();
                    end;
                }
                field("Brand Filter"; BrandFilter_G)
                {
                    ToolTip = 'Specifies the Brand Filter.';
                    Caption = 'Brand Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Brand_LT: Record "BET FN Brand";
                    begin
                        Brand_LT.Reset();
                        if Page.RunModal(0, Brand_LT) = Action::LookupOK then
                            if BrandFilter_G = '' then
                                BrandFilter_G := Brand_LT.Code
                            else
                                BrandFilter_G := CopyStr(BrandFilter_G + '|' + Brand_LT.Code, 1, MaxStrLen(BrandFilter_G));

                        Rec.SetFilter("Brand Filter", BrandFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        BrandFilterGOnAfterValidate();
                    end;
                }
                field("Exp. Whse. Receipt Date Filter"; ExpWhsReceiptDateFilter_G)
                {
                    ToolTip = 'Specifies the Exp. Whse. Receipt Date Filter.';
                    Caption = 'Exp. Whs. Receipt Date Filter';

                    trigger OnValidate()
                    begin
                        ExpWhsReceiptDateFilterGOnAfte();
                    end;
                }
                field("Status Filter"; StatusFilter_G)
                {
                    ToolTip = 'Specifies the Status Filter.';
                    Caption = 'Status Filter';
                    OptionCaption = ' ,Offen,Freigegeben';

                    trigger OnValidate()
                    begin
                        StatusFilterGOnAfterValidate();
                    end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Calucalate Values")
                {
                    Caption = 'Calucalate Values';
                    ToolTip = 'Calucalate Values';
                    Image = Refresh;
                    ShortcutKey = 'F7';
                    Visible = false;

                    trigger OnAction()
                    var
                        PurchaseOrderStatistic_LP: Page "BET FN Purchase Order Stats";
                    begin
                        Clear(PurchaseOrderStatistic_LP);
                        PurchaseOrderStatistic_LP.CreateLines(Rec);
                        PurchaseOrderStatistic_LP.RunModal();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Calucalate Values_Promoted"; "Calucalate Values")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        TempPurchaseOrderStatistic_LTT: Record "BET FN Purchase Order Stats" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        PurchaseOrderStatistic_LP: Page "BET FN Purchase Order Stats";
        CalculateStatisticsQst: Label 'Do you want to calculate the statistics?\Continue.';
    begin
        if not ConfirmManagement.GetResponse(CalculateStatisticsQst, false) then
            exit;

        if CloseAction in [Action::OK, Action::LookupOK] then begin
            TempPurchaseOrderStatistic_LTT.DeleteAll();
            TempPurchaseOrderStatistic_LTT.CreateLinesWithQuery(Rec, TempPurchaseOrderStatistic_LTT);

            Clear(PurchaseOrderStatistic_LP);
            PurchaseOrderStatistic_LP.CopyTempRec_FN(TempPurchaseOrderStatistic_LTT);
            PurchaseOrderStatistic_LP.RunModal();
        end;
    end;

    var
        OrderSeasonFilter_G: Code[10];
        SizeRunFilter_G: Code[10];
        ColourFilter_G: Code[35];
        BrandFilter_G: Code[50];
        ItemNoFilter_G: Code[50];
        LocationCodeFilter_G: Code[50];
        OrderTypeFilter_G: Code[50];
        VendorNoFilter_G: Code[50];
        DocumentNoFilter_G: Code[100];
        StatusFilter_G: Option " ",Offen,Freigegeben;
        ExpWhsReceiptDateFilter_G: Text[30];

    local procedure LocationCodeFilterGOnAfterVali()
    begin
        Rec.SetFilter("Location Code Filter", LocationCodeFilter_G);
    end;

    local procedure OrderTypeFilterGOnAfterValidat()
    begin
        Rec.SetFilter("Order Type (var.) Filter", OrderTypeFilter_G);
    end;

    local procedure OrderSeasonFilterGOnAfterValid()
    begin
        Rec.SetFilter("Order Season Filter", OrderSeasonFilter_G);
    end;

    local procedure DocumentNoFilterGOnAfterValida()
    begin
        Rec.SetFilter("Document No. Filter", DocumentNoFilter_G);
    end;

    local procedure ItemNoFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Item No. Filter", ItemNoFilter_G);
    end;

    local procedure BrandFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Brand Filter", BrandFilter_G);
    end;

    local procedure VendorNoFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Buy-from Vendor No. Filter", VendorNoFilter_G);
    end;

    local procedure ExpWhsReceiptDateFilterGOnAfte()
    begin
        Rec.SetFilter("Exp. Whs. Receipt Date Filter", ExpWhsReceiptDateFilter_G);
    end;

    local procedure ColourFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Colour Filter", ColourFilter_G);
    end;

    local procedure SizeRunFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Size Run Filter", SizeRunFilter_G);
    end;

    local procedure StatusFilterGOnAfterValidate()
    begin
        if Format(StatusFilter_G) <> ' ' then
            Rec.SetFilter("Status Filter", '%1', StatusFilter_G)
        else
            Rec.SetRange("Status Filter");
    end;
}

