/// <summary>
/// [sales-order-statistic]
/// Modules: 
/// </summary>
page 5232540 "BET FN Sales Order Stats Fltr"
{

    ApplicationArea = All;
    Caption = 'Order Statistic Filter';
    PageType = Card;
    SourceTable = "BET FN Sales Order Statistic";
    UsageCategory = ReportsAndAnalysis;
    Extensible = true;
    Permissions = tabledata "BET FN Agent" = r,
                      tabledata "BET FN Brand" = r,
                      tabledata "BET FN Cancel Reason" = r,
                      tabledata "BET FN Order Type" = r,
                      tabledata "BET FN Sales Order Statistic" = rd,
                      tabledata "BET FN Season" = r,
                      tabledata "Sales Header" = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#39647 Pending removal - whole module obsolete(will be removed in Version 29)';
    ObsoleteTag = '26.5';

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
                        SalesHeader: Record "Sales Header";
                    begin
                        SalesHeader.Reset();
                        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
                        if Page.RunModal(0, SalesHeader) = Action::LookupOK then
                            if DocumentNoFilter_G = '' then
                                DocumentNoFilter_G := SalesHeader."No."
                            else
                                DocumentNoFilter_G := CopyStr(DocumentNoFilter_G + '|' + SalesHeader."No.", 1, MaxStrLen(DocumentNoFilter_G));

                        Rec.SetFilter("Document No. Filter", DocumentNoFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        DocumentNoFilterGOnAfterValida();
                    end;
                }
                field("Customer No. Filter"; CustomerNoFilter)
                {
                    ToolTip = 'Specifies the Customer No. Filter.';
                    Caption = 'Sell-to Customer No. Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        CustomerList_LP: Page "Customer List";
                    begin
                        CustomerList_LP.LookupMode(true);
                        if not (CustomerList_LP.RunModal() = Action::LookupOK) then
                            exit(false)
                        else
                            Text := CustomerList_LP.GetSelectionFilter();
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        CustomerNoFilterGOnAfterValida();
                    end;
                }
                field("Item No. Filter"; ItemNoFilter)
                {
                    ToolTip = 'Specifies the Item No. Filter.';
                    Caption = 'Item No. Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList: Page "Item List";
                    begin
                        ItemList.LookupMode(true);
                        if not (ItemList.RunModal() = Action::LookupOK) then
                            exit(false)
                        else
                            Text := ItemList.GetSelectionFilter();
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        ItemNoFilterGOnAfterValidate();
                    end;
                }
                field("Location Code Filter"; LocationCodeFilter)
                {
                    ToolTip = 'Specifies the Location Code Filter.';
                    Caption = 'Location Code Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList: Page "Location List";
                    begin
                        LocationList.LookupMode(true);
                        if not (LocationList.RunModal() = Action::LookupOK) then
                            exit(false)
                        else
                            Text := LocationList.GetSelectionFilter();
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        LocationCodeFilterGOnAfterVali();
                    end;
                }
                field("Order Type Filter"; OrderTypeFilter)
                {
                    ToolTip = 'Specifies the Order Type Filter.';
                    Caption = 'Order Type Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderType_LT: Record "BET FN Order Type";
                    begin
                        OrderType_LT.Reset();
                        OrderType_LT.SetRange(Type, OrderType_LT.Type::Sale);
                        if Page.RunModal(0, OrderType_LT) = Action::LookupOK then
                            if OrderTypeFilter = '' then
                                OrderTypeFilter := OrderType_LT.Code
                            else
                                OrderTypeFilter := CopyStr(OrderTypeFilter + '|' + OrderType_LT.Code, 1, MaxStrLen(OrderTypeFilter));

                        Rec.SetFilter("Order Type (var.) Filter", OrderTypeFilter);
                    end;

                    trigger OnValidate()
                    begin
                        OrderTypeFilterGOnAfterValidat();
                    end;
                }
                field("Order Season Filter"; OrderSeasonFilter_G)
                {
                    ToolTip = 'Specifies the Order Season Filter.';
                    Caption = 'Order Season Filter';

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
                field("Agent Filter"; AgentFilter_G)
                {
                    ToolTip = 'Specifies the Agent Filter.';
                    Caption = 'Agent Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Agent_LT: Record "BET FN Agent";
                    begin
                        Agent_LT.Reset();
                        if Page.RunModal(0, Agent_LT) = Action::LookupOK then
                            if AgentFilter_G = '' then
                                AgentFilter_G := Agent_LT.Code
                            else
                                AgentFilter_G := CopyStr(AgentFilter_G + '|' + Agent_LT.Code, 1, MaxStrLen(AgentFilter_G));

                        Rec.SetFilter("Agent Filter", AgentFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        AgentFilterGOnAfterValidate();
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
                field("Whse. Shipment Date Filter"; WhsShipmentDateFilter_G)
                {
                    ToolTip = 'Specifies the Whse. Shipment Date Filter.';
                    Caption = 'Whs. Shipment Date Filter';

                    trigger OnValidate()
                    begin
                        WhsShipmentDateFilterGOnAfterV();
                    end;
                }
                field("Latest Whse. Shipment Date Filter"; LatestWhsShipmentDateFilter_G)
                {
                    ToolTip = 'Specifies the Latest Whse. Shipment Date Filter.';
                    Caption = 'LatestWhs. Shipment DateFilter';

                    trigger OnValidate()
                    begin
                        LatestWhsShipmentDateFilterGOn();
                    end;
                }
                field("Cancel Reason Filter"; CancelReasonFilter_G)
                {
                    ToolTip = 'Specifies the Cancel Reason Filter.';
                    Caption = 'Cancel Reason Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        CancelReason_LT: Record "BET FN Cancel Reason";
                    begin
                        CancelReason_LT.Reset();
                        if Page.RunModal(0, CancelReason_LT) = Action::LookupOK then
                            if CancelReasonFilter_G = '' then
                                CancelReasonFilter_G := CancelReason_LT.Code
                            else
                                CancelReasonFilter_G := CopyStr(CancelReasonFilter_G + '|' + CancelReason_LT.Code, 1, MaxStrLen(CancelReasonFilter_G));
                        // SetFilter("Order Type (var.) Filter",CancelReasonFilter_G);
                        Rec.SetFilter("Cancel Reason Filter", CancelReasonFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        CancelReasonFilterGOnAfterVali();
                    end;
                }
                field("Status Filter"; StatusFilter_G)
                {
                    ToolTip = 'Specifies the Status Filter.';
                    OptionCaption = ' ,Offen,Freigegeben';

                    trigger OnValidate()
                    begin
                        StatusFilterGOnAfterValidate();
                    end;
                }
                field("Use Precalculation"; UsePrecalculation_G)
                {
                    ToolTip = 'Specifies the Use Precalculation.';
                    Caption = 'Use Precalculation';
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
                        SalesOrderStatistic_LP: Page "BET FN Sales Order Statistic";
                    begin
                        Clear(SalesOrderStatistic_LP);

                        if UsePrecalculation_G then
                            SalesOrderStatistic_LP.CreateLinesFromPrecalculation(Rec)
                        else
                            SalesOrderStatistic_LP.CreateLines(Rec);

                        SalesOrderStatistic_LP.RunModal();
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
        TempSalesOrderStatistic_LTT: Record "BET FN Sales Order Statistic" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        SalesOrderStatistic_LP: Page "BET FN Sales Order Statistic";
        CalcStatisticsQst: Label 'Do you want to calculate the statistics?\Continue.';
    begin
        if not ConfirmManagement.GetResponse(CalcStatisticsQst, false) then
            exit;

        if CloseAction in [Action::OK, Action::LookupOK] then begin
            // Temp. Rec erzeugen....
            TempSalesOrderStatistic_LTT.DeleteAll();
            TempSalesOrderStatistic_LTT.CreateLinesWithQuery(Rec, TempSalesOrderStatistic_LTT);

            // Temp. Rec anzeigen....
            Clear(SalesOrderStatistic_LP);
            SalesOrderStatistic_LP.CopyTempRec(TempSalesOrderStatistic_LTT);
            SalesOrderStatistic_LP.RunModal();
        end;
    end;

    var
        UsePrecalculation_G: Boolean;
        OrderSeasonFilter_G: Code[10];
        CancelReasonFilter_G: Code[20];
        AgentFilter_G: Code[50];
        BrandFilter_G: Code[50];
        CustomerNoFilter: Code[50];
        ItemNoFilter: Code[50];
        LocationCodeFilter: Code[50];
        OrderTypeFilter: Code[50];
        DocumentNoFilter_G: Code[100];
        StatusFilter_G: Option " ",Offen,Freigegeben;
        LatestWhsShipmentDateFilter_G: Text[30];
        WhsShipmentDateFilter_G: Text[30];

    local procedure CustomerNoFilterGOnAfterValida()
    begin
        Rec.SetFilter("Sell-to Customer No. Filter", CustomerNoFilter);
    end;

    local procedure LocationCodeFilterGOnAfterVali()
    begin
        Rec.SetFilter("Location Code Filter", LocationCodeFilter);
    end;

    local procedure OrderTypeFilterGOnAfterValidat()
    begin
        Rec.SetFilter("Order Type (var.) Filter", OrderTypeFilter);
    end;

    local procedure WhsShipmentDateFilterGOnAfterV()
    begin
        Rec.SetFilter("Whs. Shipment Date Filter", WhsShipmentDateFilter_G);
    end;

    local procedure AgentFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Agent Filter", AgentFilter_G);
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
        Rec.SetFilter("Item No. Filter", ItemNoFilter);
    end;

    local procedure BrandFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Brand Filter", BrandFilter_G);
    end;

    local procedure LatestWhsShipmentDateFilterGOn()
    begin
        Rec.SetFilter("LatestWhs. Shipment DateFilter", LatestWhsShipmentDateFilter_G);
    end;

    local procedure CancelReasonFilterGOnAfterVali()
    begin
        Rec.SetFilter("Cancel Reason Filter", CancelReasonFilter_G);
    end;

    local procedure StatusFilterGOnAfterValidate()
    begin
        if Format(StatusFilter_G) <> ' ' then
            Rec.SetFilter("Status Filter", '%1', StatusFilter_G)
        else
            Rec.SetRange("Status Filter");
    end;
}

