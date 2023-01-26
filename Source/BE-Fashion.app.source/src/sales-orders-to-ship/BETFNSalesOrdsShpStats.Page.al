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
                field("Sell to Customer No. Filter"; SelltoCustomerNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell to Customer No. Filter.';
                    Caption = 'Sell-to Customer No.';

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
                        SelltoCustomerNoFilterGOnAfter();
                    end;
                }
                field("Bill to Customer No. Filter"; BilltoCustomerNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill to Customer No. Filter.';
                    Caption = 'Bill-to Customer No.';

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
                        BilltoCustomerNoFilterGOnAfter();
                    end;
                }
                field("Shipment Date Filter"; ShipmentDateFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date Filter.';
                    Caption = 'Shipment Date';

                    trigger OnValidate()
                    begin
                        ShipmentDateFilterGOnAfterVali();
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
                field("Agent No. Filter"; AgentNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No. Filter.';
                    Caption = 'Agent No. Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Agent_LT: Record "BET FN Agent";
                    begin
                        Agent_LT.Reset();
                        if Page.RunModal(0, Agent_LT) = Action::LookupOK then
                            if AgentNoFilter_G = '' then
                                AgentNoFilter_G := Agent_LT.Code
                            else
                                AgentNoFilter_G := AgentNoFilter_G + '|' + Agent_LT.Code;

                        Rec.SetFilter("Agent No. Filter", AgentNoFilter_G);
                    end;

                    trigger OnValidate()
                    begin
                        AgentNoFilterGOnAfterValidate();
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
                        OrderType_LT.SetRange(Type, OrderType_LT.Type::Purchase);
                        if Page.RunModal(0, OrderType_LT) = Action::LookupOK then
                            if OrderTypeFilter_G = '' then
                                OrderTypeFilter_G := OrderType_LT.Code
                            else
                                OrderTypeFilter_G := OrderTypeFilter_G + '|' + OrderType_LT.Code;

                        Rec.SetFilter("Order Type (variable) Filter", OrderTypeFilter_G);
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Show Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Show Orders';
                    Tooltip = 'Show Orders';
                    Image = ViewPage;

                    trigger OnAction()
                    var
                        SOToShipStat_LP: Page "BET FN Sales Ords Shp Stats Ln";
                    begin
                        Clear(SOToShipStat_LP);
                        SOToShipStat_LP.CreateLines(Rec);
                        SOToShipStat_LP.CalcValues();
                        SOToShipStat_LP.RunModal();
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
        SelltoCustomerNoFilter_G := Rec.GetFilter("Sell-to Customer No. Filter");  // BEDAV USC
    end;

    var
        DocumentNoFilter_G: Text[50];
        SelltoCustomerNoFilter_G: Code[50];
        BilltoCustomerNoFilter_G: Code[50];
        ShipmentDateFilter_G: Text[30];
        OrderSeasonFilter_G: Code[50];
        AgentNoFilter_G: Code[20];
        OrderTypeFilter_G: Code[10];

    local procedure DocumentNoFilterGOnAfterValida()
    begin
        Rec.SetFilter("Document No. Filter", DocumentNoFilter_G);
    end;

    local procedure SelltoCustomerNoFilterGOnAfter()
    begin
        Rec.SetFilter("Sell-to Customer No. Filter", SelltoCustomerNoFilter_G);
    end;

    local procedure BilltoCustomerNoFilterGOnAfter()
    begin
        Rec.SetFilter("Bill-to Customer No. Filter", BilltoCustomerNoFilter_G);
    end;

    local procedure ShipmentDateFilterGOnAfterVali()
    begin
        Rec.SetFilter("Shipment Date Filter", ShipmentDateFilter_G);
    end;

    local procedure OrderSeasonFilterGOnAfterValid()
    begin
        Rec.SetFilter("Order Season Filter", OrderSeasonFilter_G);
    end;

    local procedure AgentNoFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Agent No. Filter", AgentNoFilter_G);
    end;

    local procedure OrderTypeFilterGOnAfterValidat()
    begin
        Rec.SetFilter("Order Type (variable) Filter", OrderTypeFilter_G);
    end;
}

