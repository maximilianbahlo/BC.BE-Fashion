/// <summary>
/// [sales-order-statistic]
/// Modules: 
/// </summary>
page 5232540 "BET FN Sales Order Stats Fltr"
{
    // beterna CLI 06.09.19 #1338 Filter CancelReasonFilter_G angepasst

    ApplicationArea = All;
    Caption = 'Order Statistic Filter';
    PageType = Card;
    SourceTable = "BET FN Sales Order Statistic";
    UsageCategory = ReportsAndAnalysis;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Document No. Filter"; DocumentNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No. Filter.';
                    Caption = 'Document No. Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SalesHeader_LT: Record "Sales Header";
                    begin
                        SalesHeader_LT.Reset();
                        SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
                        if Page.RunModal(0, SalesHeader_LT) = Action::LookupOK then
                            if DocumentNoFilter_G = '' then
                                DocumentNoFilter_G := SalesHeader_LT."No."
                            else
                                DocumentNoFilter_G := DocumentNoFilter_G + '|' + SalesHeader_LT."No.";

                        Rec.SetFilter("Document No. Filter", DocumentNoFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        DocumentNoFilterGOnAfterValida();
                    end;
                }
                field("Customer No. Filter"; CustomerNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No. Filter.';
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
                field("Item No. Filter"; ItemNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. Filter.';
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
                field("Location Code Filter"; LocationCodeFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code Filter.';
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type Filter.';
                    Caption = 'Order Type Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderType_LT: Record "BET FN Order Type";
                    begin
                        OrderType_LT.Reset();
                        OrderType_LT.SetRange(Type, OrderType_LT.Type::Sale);
                        if Page.RunModal(0, OrderType_LT) = Action::LookupOK then
                            if OrderTypeFilter_G = '' then
                                OrderTypeFilter_G := OrderType_LT.Code
                            else
                                OrderTypeFilter_G := OrderTypeFilter_G + '|' + OrderType_LT.Code;

                        Rec.SetFilter("Order Type (var.) Filter", OrderTypeFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        OrderTypeFilterGOnAfterValidat();
                    end;
                }
                field("Order Season Filter"; OrderSeasonFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season Filter.';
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
                                OrderSeasonFilter_G := OrderSeasonFilter_G + '|' + Season_LT.Code;

                        Rec.SetFilter("Order Season Filter", OrderSeasonFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        OrderSeasonFilterGOnAfterValid();
                    end;
                }
                field("Agent Filter"; AgentFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent Filter.';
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
                                AgentFilter_G := AgentFilter_G + '|' + Agent_LT.Code;

                        Rec.SetFilter("Agent Filter", AgentFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        AgentFilterGOnAfterValidate();
                    end;
                }
                field("Brand Filter"; BrandFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand Filter.';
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
                                BrandFilter_G := BrandFilter_G + '|' + Brand_LT.Code;

                        Rec.SetFilter("Brand Filter", BrandFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        BrandFilterGOnAfterValidate();
                    end;
                }
                field("Whse. Shipment Date Filter"; WhsShipmentDateFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whse. Shipment Date Filter.';
                    Caption = 'Whs. Shipment Date Filter';

                    trigger OnValidate()
                    begin
                        WhsShipmentDateFilterGOnAfterV();
                    end;
                }
                field("Latest Whse. Shipment Date Filter"; LatestWhsShipmentDateFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Latest Whse. Shipment Date Filter.';
                    Caption = 'LatestWhs. Shipment DateFilter';

                    trigger OnValidate()
                    begin
                        LatestWhsShipmentDateFilterGOn();
                    end;
                }
                field("Cancel Reason Filter"; CancelReasonFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Reason Filter.';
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
                                CancelReasonFilter_G := CancelReasonFilter_G + '|' + CancelReason_LT.Code;

                        // beterna CLI 06.09.19... #1338
                        // SetFilter("Order Type (var.) Filter",CancelReasonFilter_G);
                        Rec.SetFilter("Cancel Reason Filter", CancelReasonFilter_G);
                        // ...beterna CLI 06.09.19
                    end;

                    trigger OnValidate()
                    begin
                        CancelReasonFilterGOnAfterVali();
                    end;
                }
                field("Status Filter"; StatusFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status Filter.';
                    Caption = 'Status Filter';

                    trigger OnValidate()
                    begin
                        StatusFilterGOnAfterValidate();
                    end;
                }
                field("Use Precalculation"; UsePrecalculation_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Use Precalculation.';
                    Caption = 'Use Precalculation';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Calucalate Values")
                {
                    ApplicationArea = All;
                    Caption = 'Calucalate Values';
                    Tooltip = 'Calucalate Values';
                    Image = Refresh;
                    ShortCutKey = 'F7';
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
        SalesOrderStatistic_LP: Page "BET FN Sales Order Statistic";
        CalcStatisticsQst: Label 'Do you want to calculate the statistics?\Continue.';
    begin
        if not Confirm(CalcStatisticsQst) then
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
        DocumentNoFilter_G: Code[100];
        CustomerNoFilter_G: Code[50];
        ItemNoFilter_G: Code[50];
        LocationCodeFilter_G: Code[50];
        OrderTypeFilter_G: Code[50];
        OrderSeasonFilter_G: Code[10];
        AgentFilter_G: Code[50];
        BrandFilter_G: Code[50];
        WhsShipmentDateFilter_G: Text[30];
        LatestWhsShipmentDateFilter_G: Text[30];
        CancelReasonFilter_G: Code[20];
        StatusFilter_G: Option " ",Offen,Freigegeben;

    local procedure CustomerNoFilterGOnAfterValida()
    begin
        Rec.SetFilter("Sell-to Customer No. Filter", CustomerNoFilter_G);
    end;

    local procedure LocationCodeFilterGOnAfterVali()
    begin
        Rec.SetFilter("Location Code Filter", LocationCodeFilter_G);
    end;

    local procedure OrderTypeFilterGOnAfterValidat()
    begin
        Rec.SetFilter("Order Type (var.) Filter", OrderTypeFilter_G);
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
        Rec.SetFilter("Item No. Filter", ItemNoFilter_G);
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

