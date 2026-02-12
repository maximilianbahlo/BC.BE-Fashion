/// <summary>
/// [sales-orders-to-ship]
/// Modules: 
/// </summary>
page 5232547 "BET FN Sales Ords Shp Stats"
{
    ApplicationArea = All;
    Caption = 'Sales Orders To Ship Statistic';
    PageType = Card;
    SourceTable = "BET FN Sales Ords Shp Stats";
    UsageCategory = ReportsAndAnalysis;
    Extensible = true;
    Permissions = tabledata "BET FN Agent" = r,
                      tabledata "BET FN Order Type" = r,
                      tabledata "BET FN Season" = r,
                      tabledata "Sales Header" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Document No. Filter"; DocumentNoFilter)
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
                            if DocumentNoFilter = '' then
                                DocumentNoFilter := SalesHeader."No."
                            else
                                DocumentNoFilter := CopyStr(DocumentNoFilter + '|' + SalesHeader."No.", 1, MaxStrLen(DocumentNoFilter));

                        Rec.SetFilter("Document No. Filter", DocumentNoFilter);
                    end;

                    trigger OnValidate()
                    begin
                        DocumentNoFilterGOnAfterValida();
                    end;
                }
                field("Sell to Customer No. Filter"; SelltoCustomerNoFilter)
                {
                    ToolTip = 'Specifies the Sell to Customer No. Filter.';
                    Caption = 'Sell-to Customer No.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        CustomerList: Page "Customer List";
                    begin
                        CustomerList.LookupMode(true);
                        if not (CustomerList.RunModal() = Action::LookupOK) then
                            exit(false)
                        else
                            Text := CustomerList.GetSelectionFilter();
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        SelltoCustomerNoFilterGOnAfter();
                    end;
                }
                field("Bill to Customer No. Filter"; BilltoCustomerNoFilter)
                {
                    ToolTip = 'Specifies the Bill to Customer No. Filter.';
                    Caption = 'Bill-to Customer No.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        CustomerList: Page "Customer List";
                    begin
                        CustomerList.LookupMode(true);
                        if not (CustomerList.RunModal() = Action::LookupOK) then
                            exit(false)
                        else
                            Text := CustomerList.GetSelectionFilter();
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        BilltoCustomerNoFilterGOnAfter();
                    end;
                }
                field("Shipment Date Filter"; ShipmentDateFilter)
                {
                    ToolTip = 'Specifies the Shipment Date Filter.';
                    Caption = 'Shipment Date';

                    trigger OnValidate()
                    begin
                        ShipmentDateFilterGOnAfterVali();
                    end;
                }
                field("Order Season Filter"; OrderSeasonFilter)
                {
                    ToolTip = 'Specifies the Order Season Filter.';
                    Caption = 'Order Season Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNSeason: Record "BET FN Season";
                    begin
                        BETFNSeason.Reset();
                        if Page.RunModal(0, BETFNSeason) = Action::LookupOK then
                            if OrderSeasonFilter = '' then
                                OrderSeasonFilter := BETFNSeason.Code
                            else
                                OrderSeasonFilter := CopyStr(OrderSeasonFilter + '|' + BETFNSeason.Code, 1, MaxStrLen(OrderSeasonFilter));

                        Rec.SetFilter("Order Season Filter", OrderSeasonFilter);
                    end;

                    trigger OnValidate()
                    begin
                        OrderSeasonFilterGOnAfterValid();
                    end;
                }
                field("Agent No. Filter"; AgentNoFilter)
                {
                    ToolTip = 'Specifies the Agent No. Filter.';
                    Caption = 'Agent No. Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNAgent: Record "BET FN Agent";
                    begin
                        BETFNAgent.Reset();
                        if Page.RunModal(0, BETFNAgent) = Action::LookupOK then
                            if AgentNoFilter = '' then
                                AgentNoFilter := BETFNAgent.Code
                            else
                                AgentNoFilter := CopyStr(AgentNoFilter + '|' + BETFNAgent.Code, 1, MaxStrLen(AgentNoFilter));

                        Rec.SetFilter("Agent No. Filter", AgentNoFilter);
                    end;

                    trigger OnValidate()
                    begin
                        AgentNoFilterGOnAfterValidate();
                    end;
                }
                field("Order Type Filter"; OrderTypeFilter)
                {
                    ToolTip = 'Specifies the Order Type Filter.';
                    Caption = 'Order Type Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNOrderType: Record "BET FN Order Type";
                    begin
                        BETFNOrderType.Reset();
                        BETFNOrderType.SetRange(Type, BETFNOrderType.Type::Purchase);
                        if Page.RunModal(0, BETFNOrderType) = Action::LookupOK then
                            if OrderTypeFilter = '' then
                                OrderTypeFilter := BETFNOrderType.Code
                            else
                                OrderTypeFilter := CopyStr(OrderTypeFilter + '|' + BETFNOrderType.Code, 1, MaxStrLen(OrderTypeFilter));

                        Rec.SetFilter("Order Type (variable) Filter", OrderTypeFilter);
                    end;

                    trigger OnValidate()
                    begin
                        OrderTypeFilterGOnAfterValidat();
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
                action("Show Orders")
                {
                    Caption = 'Show Orders';
                    ToolTip = 'Show Orders';
                    Image = ViewPage;

                    trigger OnAction()
                    var
                        BETFNSOToShipStat: Page "BET FN Sales Ords Shp Stats Ln";
                    begin
                        Clear(BETFNSOToShipStat);
                        BETFNSOToShipStat.CreateLines(Rec);
                        BETFNSOToShipStat.CalcValues();
                        BETFNSOToShipStat.RunModal();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Show Orders_Promoted"; "Show Orders")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SelltoCustomerNoFilter := CopyStr(Rec.GetFilter("Sell-to Customer No. Filter"), 1, MaxStrLen(SelltoCustomerNoFilter));
    end;

    var
        OrderTypeFilter: Code[10];
        AgentNoFilter: Code[20];
        BilltoCustomerNoFilter: Code[50];
        OrderSeasonFilter: Code[50];
        SelltoCustomerNoFilter: Code[50];
        ShipmentDateFilter: Text[30];
        DocumentNoFilter: Text[50];

    local procedure DocumentNoFilterGOnAfterValida()
    begin
        Rec.SetFilter("Document No. Filter", DocumentNoFilter);
    end;

    local procedure SelltoCustomerNoFilterGOnAfter()
    begin
        Rec.SetFilter("Sell-to Customer No. Filter", SelltoCustomerNoFilter);
    end;

    local procedure BilltoCustomerNoFilterGOnAfter()
    begin
        Rec.SetFilter("Bill-to Customer No. Filter", BilltoCustomerNoFilter);
    end;

    local procedure ShipmentDateFilterGOnAfterVali()
    begin
        Rec.SetFilter("Shipment Date Filter", ShipmentDateFilter);
    end;

    local procedure OrderSeasonFilterGOnAfterValid()
    begin
        Rec.SetFilter("Order Season Filter", OrderSeasonFilter);
    end;

    local procedure AgentNoFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Agent No. Filter", AgentNoFilter);
    end;

    local procedure OrderTypeFilterGOnAfterValidat()
    begin
        Rec.SetFilter("Order Type (variable) Filter", OrderTypeFilter);
    end;
}

