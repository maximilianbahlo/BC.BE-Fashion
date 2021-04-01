/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5079257 "BET FN Retail Action"
{
    // beterna FD 05.09.18  - Erweiterungen aus ML/JF

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Retail Action';
    PageType = Document;
    SourceTable = Campaign;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079207)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field("Starting Date"; Rec."Starting Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Starting Date.';
                    }
                    field("Ending Date"; Rec."Ending Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ending Date.';
                    }
                    field("Salesperson Code"; Rec."Salesperson Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Salesperson Code.';
                        Caption = 'Purchaser Code';
                    }
                }
                group(Control5079208)
                {
                    ShowCaption = false;
                    field(Matchcode; Rec."BET FN Matchcode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Matchcode.';
                    }
                    field("Items included"; Rec."BET FN Items Included")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Items included.';
                    }
                    field("Action Price Type"; Rec."BET FN Action Price Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Action Price Type.';
                    }
                    field("Action Reduction %"; Rec."BET FN Action Reduction Pctg")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Action Reduction %.';
                    }
                    field("Rounded Prices"; Rec."BET FN Rounded Prices")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Rounded Prices.';
                    }
                    field(Status; Rec."BET FN Status")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Status.';
                    }
                }
            }
            part(VerteilZei; "BET FN Retail Action Subpage")
            {
                ApplicationArea = All;
                SubPageLink = Action = FIELD("No.");
            }
            group(Advertisement)
            {
                Caption = 'Advertisement';
                field("Advertising medium"; Rec."BET FN Advertising Medium")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Advertising medium.';
                }
                field("Editorial Date"; Rec."BET FN Editorial Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Editorial Date.';
                }
                field(Circulation; Rec."BET FN Circulation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Circulation.';
                }
                field("Marketing Costs"; Rec."BET FN Marketing Costs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Marketing Costs.';
                }
                field("Action Type"; Rec."BET FN Action Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Action Type.';
                }
                field("Price relevant"; Rec."BET FN Price Relevant")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price relevant.';
                }
            }
        }
        area(factboxes)
        {
            part(Control50792015; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = VerteilZei;
                SubPageLink = "No." = FIELD("Item No.");
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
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
            group("C&ampaign")
            {
                Caption = 'C&ampaign';
                action(Card)
                {
                    ApplicationArea = All;
                    Caption = 'Card';
                    Tooltip = 'Card';
                    Image = Card;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Campaign Card";
                    RunPageLink = "No." = FIELD("No.");
                }
                action("E&ntries")
                {
                    ApplicationArea = All;
                    Caption = 'E&ntries';
                    Tooltip = 'E&ntries';
                    Image = EntriesList;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Campaign Entries";
                    RunPageLink = "Campaign No." = FIELD("No.");
                    RunPageView = SORTING("Campaign No.");
                    ShortCutKey = 'Ctrl+F7';
                }
                action("Co&mments")
                {
                    ApplicationArea = All;
                    Caption = 'Co&mments';
                    Tooltip = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Rlshp. Mgt. Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Campaign),
                                  "No." = FIELD("No."),
                                  "Sub No." = CONST(0);
                }
                action(Statistics)
                {
                    ApplicationArea = All;
                    Caption = 'Statistics';
                    Tooltip = 'Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Campaign Statistics";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'F7';
                }
                action("Branch Retail Action Scheduling")
                {
                    ApplicationArea = All;
                    Caption = 'Branch Retail Action Scheduling';
                    Tooltip = 'Branch Retail Action Scheduling';
                    Image = CalculateCalendar;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CampLocationSchedule_LT: Record "BET FN Campaign Location Sched";
                        CampLocations_LF: Page "BET FN Campaign Location Sched";
                    begin
                        // beterna FD 05.09.18
                        Clear(CampLocations_LF);
                        CampLocationSchedule_LT.Reset();
                        CampLocationSchedule_LT.SetRange("Campaign No.", Rec."No.");
                        CampLocations_LF.SetCampaignNo(Rec."No.");
                        CampLocations_LF.SetTableView(CampLocationSchedule_LT);
                        CampLocations_LF.RunModal();
                    end;
                }
                group(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action("Dimensions-Single")
                    {
                        ApplicationArea = All;
                        Caption = 'Dimensions-Single';
                        Tooltip = 'Dimensions-Single';
                        Image = Dimensions;
                        RunObject = Page "Default Dimensions";
                        RunPageLink = "Table ID" = CONST(5071),
                                      "No." = FIELD("No.");
                        ShortCutKey = 'Shift+Ctrl+D';
                    }
                    action("Dimensions-Multiple")
                    {
                        ApplicationArea = All;
                        Caption = 'Dimensions-&Multiple';
                        Tooltip = 'Dimensions-&Multiple';
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            Campaign: Record Campaign;
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SetSelectionFilter(Campaign);
                            DefaultDimMultiple.SetMultiRecord(Campaign, Rec.FieldNo("No."));
                            DefaultDimMultiple.RunModal();
                        end;
                    }
                }
                action("T&o-dos")
                {
                    ApplicationArea = All;
                    Caption = 'T&o-dos';
                    Tooltip = 'T&o-dos';
                    Image = TaskList;
                    RunObject = Page "Task List";
                    RunPageLink = "Campaign No." = FIELD("No."),
                                  "System To-do Type" = FILTER(Organizer);
                    RunPageView = SORTING("Campaign No.");
                }
                action("S&egments")
                {
                    ApplicationArea = All;
                    Caption = 'S&egments';
                    Tooltip = 'S&egments';
                    Image = Segment;
                    RunObject = Page Segment;
                    RunPageLink = "Campaign No." = FIELD("No.");
                    RunPageView = SORTING("Campaign No.");
                }
                group("Oppo&rtunities")
                {
                    Caption = 'Oppo&rtunities';
                    Image = OpportunityList;
                    action(List)
                    {
                        ApplicationArea = All;
                        Caption = 'List';
                        Tooltip = 'List';
                        Image = OpportunitiesList;
                        RunObject = Page "Opportunity List";
                        RunPageLink = "Campaign No." = FIELD("No.");
                        RunPageView = SORTING("Campaign No.");
                    }
                }
                action("Sales &Prices")
                {
                    ApplicationArea = All;
                    Caption = 'Sales &Prices';
                    Image = SalesPrices;
                    RunObject = Page "Sales Prices";
                    RunPageLink = "Sales Type" = CONST(Campaign),
                                  "Sales Code" = FIELD("No.");
                    RunPageView = SORTING("Sales Type", "Sales Code");
                    Visible = not ExtendedPriceEnabled;
                    ToolTip = 'Define how to set up sales price agreements. These sales prices can be for individual customers, for a group of customers, for all customers, or for a campaign.';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                    ObsoleteTag = '17.0';
                }
                action("Sales L&ine Discounts")
                {
                    ApplicationArea = All;
                    Caption = 'Sales &Line Discounts';
                    Image = SalesLineDisc;
                    RunObject = Page "Sales Line Discounts";
                    RunPageLink = "Sales Type" = CONST(Campaign),
                                  "Sales Code" = FIELD("No.");
                    RunPageView = SORTING("Sales Type", "Sales Code");
                    Visible = not ExtendedPriceEnabled;
                    ToolTip = 'View the sales line discounts that are available. These discount agreements can be for individual customers, for a group of customers, for all customers or for a campaign.';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                    ObsoleteTag = '17.0';
                }
                action(PriceLists)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Price Lists';
                    Image = Price;
                    Visible = ExtendedPriceEnabled;
                    ToolTip = 'View or set up sales price lists for products that you sell to the customer. A product price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                    trigger OnAction()
                    var
                        PriceUXManagement: Codeunit "Price UX Management";
                    begin
                        PriceUXManagement.ShowPriceLists(Rec, "Price Type"::Sale, "Price Amount Type"::Any);
                    end;
                }
                action(PriceListsDiscounts)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Price Lists (Discounts)';
                    Image = LineDiscount;
                    Visible = false;
                    ToolTip = 'View or set up different discounts for products that you sell to the customer. A product line discount is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Action PriceLists shows all sales price lists with prices and discounts';
                    ObsoleteTag = '18.0';

                    trigger OnAction()
                    var
                        PriceUXManagement: Codeunit "Price UX Management";
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        PriceUXManagement.ShowPriceLists(Rec, PriceType::Sale, AmountType::Discount);
                    end;
                }
            }
        }
        area(processing)
        {
            group(Functions)
            {
                Caption = 'F&unctions';
                action("&Activate Sales Prices")
                {
                    ApplicationArea = All;
                    Caption = '&Activate Sales Prices';
                    Tooltip = '&Activate Sales Prices';
                    Image = ActivateDiscounts;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        RetailAction_LT: Record "BET FN Retail Action Assigned";
                    begin
                        RetailAction_LT.FashionCreateSalesPriceLines(Rec);
                    end;
                }
                action("&Get Items")
                {
                    ApplicationArea = All;
                    Caption = '&Get Items';
                    Tooltip = '&Get Items';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        GetRetailActionItems_LR: Report "BET FN Get Retail Action Items";
                    begin
                        // beterna FD 05.09.18
                        Campaign_GT.Reset();
                        if Campaign_GT.Get(Rec."No.") then begin
                            Campaign_GT.SetRecFilter();
                            Clear(GetRetailActionItems_LR);
                            GetRetailActionItems_LR.SetTableView(Campaign_GT);
                            GetRetailActionItems_LR.RunModal();
                        end;
                    end;
                }
                action("&Freigeben")
                {
                    ApplicationArea = All;
                    Caption = '&Freigeben';
                    Tooltip = '&Freigeben';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        // beterna FD 05.09.18
                        Clear(RetailActionMgt_GC);
                        RetailActionMgt_GC.SetCampaignStatus(Rec, Rec."BET FN Status"::Released);
                    end;
                }
                action("Status &zurücksetzen")
                {
                    ApplicationArea = All;
                    Caption = 'Status &zurücksetzen';
                    Tooltip = 'Status &zurücksetzen';
                    Image = ResetStatus;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        // beterna FD 05.09.18
                        Clear(RetailActionMgt_GC);
                        RetailActionMgt_GC.SetCampaignStatus(Rec, Rec."BET FN Status"::Open);
                    end;
                }
                action("Abschließen")
                {
                    ApplicationArea = All;
                    Caption = 'Abschließen';
                    Tooltip = 'Abschließen';
                    Image = Close;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        // beterna FD 05.09.18
                        Clear(RetailActionMgt_GC);
                        RetailActionMgt_GC.SetCampaignStatus(Rec, Rec."BET FN Status"::Finished);
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        ExtendedPriceEnabled := PriceCalculationMgt.IsExtendedPriceCalculationEnabled();
    end;

    var
        Campaign_GT: Record Campaign;
        RetailActionMgt_GC: Codeunit "BET FN Retail Action Mgt";
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
        SalesPriceListsText: Text;
        PurchPriceListsText: Text;
        CreateNewTxt: Label 'Create New...';
        ViewExistingTxt: Label 'View Existing Prices and Discounts...';
        ExtendedPriceEnabled: Boolean;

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

