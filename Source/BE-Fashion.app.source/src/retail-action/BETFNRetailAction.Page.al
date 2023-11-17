/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5079257 "BET FN Retail Action"
{
    // beterna FD 05.09.18  - Erweiterungen aus ML/JF

    ApplicationArea = All;
    Caption = 'Retail Action';
    PageType = Document;
    UsageCategory = None;
    SourceTable = Campaign;
    PopulateAllFields = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079207)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ToolTip = 'Specifies the No.';

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field(Description; Rec.Description)
                    {
                        ToolTip = 'Specifies the Description.';
                    }
                    field("Starting Date"; Rec."Starting Date")
                    {
                        ToolTip = 'Specifies the Starting Date.';
                    }
                    field("Ending Date"; Rec."Ending Date")
                    {
                        ToolTip = 'Specifies the Ending Date.';
                    }
                    field("Salesperson Code"; Rec."Salesperson Code")
                    {
                        ToolTip = 'Specifies the Salesperson Code.';
                        Caption = 'Purchaser Code';
                    }
                }
                group(Control5079208)
                {
                    ShowCaption = false;
                    field(Matchcode; Rec."BET FN Matchcode")
                    {
                        ToolTip = 'Specifies the Matchcode.';
                    }
                    field("Items included"; Rec."BET FN Items Included")
                    {
                        ToolTip = 'Specifies the Items included.';
                    }
                    field("Action Price Type"; Rec."BET FN Action Price Type")
                    {
                        ToolTip = 'Specifies the Action Price Type.';
                    }
                    field("Action Reduction %"; Rec."BET FN Action Reduction Pctg")
                    {
                        ToolTip = 'Specifies the Action Reduction %.';
                    }
                    field("Rounded Prices"; Rec."BET FN Rounded Prices")
                    {
                        ToolTip = 'Specifies the Rounded Prices.';
                    }
                    field(Status; Rec."BET FN Status")
                    {
                        ToolTip = 'Specifies the Status.';
                    }
                }
            }
            part(VerteilZei; "BET FN Retail Action Subpage")
            {
                SubPageLink = Action = field("No.");
            }
            group(Advertisement)
            {
                Caption = 'Advertisement';
                field("Advertising medium"; Rec."BET FN Advertising Medium")
                {
                    ToolTip = 'Specifies the Advertising medium.';
                }
                field("Editorial Date"; Rec."BET FN Editorial Date")
                {
                    ToolTip = 'Specifies the Editorial Date.';
                }
                field(Circulation; Rec."BET FN Circulation")
                {
                    ToolTip = 'Specifies the Circulation.';
                }
                field("Marketing Costs"; Rec."BET FN Marketing Costs")
                {
                    ToolTip = 'Specifies the Marketing Costs.';
                }
                field("Action Type"; Rec."BET FN Action Type")
                {
                    ToolTip = 'Specifies the Action Type.';
                }
                field("Price relevant"; Rec."BET FN Price Relevant")
                {
                    ToolTip = 'Specifies the Price relevant.';
                }
            }
        }
        area(FactBoxes)
        {
            part(Control50792015; "BET FN Item Picture Part")
            {
                Provider = VerteilZei;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Provider = VerteilZei;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("Colour Code");
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("C&ampaign")
            {
                Caption = 'Campaign';
                action(Card)
                {
                    Caption = 'Campaign Card';
                    ToolTip = 'Campaign Card';
                    Image = Card;
                    RunObject = page "Campaign Card";
                    RunPageLink = "No." = field("No.");
                }
                action("E&ntries")
                {
                    Caption = 'Entries';
                    ToolTip = 'Entries';
                    Image = EntriesList;
                    RunObject = page "Campaign Entries";
                    RunPageLink = "Campaign No." = field("No.");
                    RunPageView = sorting("Campaign No.");
                    ShortcutKey = 'Ctrl+F7';
                }
                action("Co&mments")
                {
                    Caption = 'Comments';
                    ToolTip = 'Comments';
                    Image = ViewComments;
                    RunObject = page "Rlshp. Mgt. Comment Sheet";
                    RunPageLink = "Table Name" = const(Campaign),
                                  "No." = field("No."),
                                  "Sub No." = const(0);
                }
                action(Statistics)
                {
                    Caption = 'Statistics';
                    ToolTip = 'Statistics';
                    Image = Statistics;
                    RunObject = page "Campaign Statistics";
                    RunPageLink = "No." = field("No.");
                    ShortcutKey = 'F7';
                }
                action("Branch Retail Action Scheduling")
                {
                    Caption = 'Branch Retail Action Scheduling';
                    ToolTip = 'Branch Retail Action Scheduling';
                    Image = CalculateCalendar;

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
                        Caption = 'Dimensions-Single';
                        ToolTip = 'Dimensions-Single';
                        Image = Dimensions;
                        RunObject = page "Default Dimensions";
                        RunPageLink = "Table ID" = const(5071),
                                      "No." = field("No.");
                        ShortcutKey = 'Shift+Ctrl+D';
                    }
                    action("Dimensions-Multiple")
                    {
                        Caption = 'Dimensions-Multiple';
                        ToolTip = 'Dimensions-Multiple';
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
                    Caption = 'To-dos';
                    ToolTip = 'To-dos';
                    Image = TaskList;
                    RunObject = page "Task List";
                    RunPageLink = "Campaign No." = field("No."),
                                  "System To-do Type" = filter(Organizer);
                    RunPageView = sorting("Campaign No.");
                }
                action("S&egments")
                {
                    Caption = 'Segments';
                    ToolTip = 'Segments';
                    Image = Segment;
                    RunObject = page Segment;
                    RunPageLink = "Campaign No." = field("No.");
                    RunPageView = sorting("Campaign No.");
                }
                group("Oppo&rtunities")
                {
                    Caption = 'Opportunities';
                    Image = OpportunityList;
                    action(List)
                    {
                        Caption = 'List';
                        ToolTip = 'List';
                        Image = OpportunitiesList;
                        RunObject = page "Opportunity List";
                        RunPageLink = "Campaign No." = field("No.");
                        RunPageView = sorting("Campaign No.");
                    }
                }
                action(PriceLists)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Price Lists';
                    Image = Price;
                    ToolTip = 'View or set up sales price lists for products that you sell to the customer. A product price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                    trigger OnAction()
                    var
                        PriceUXManagement: Codeunit "Price UX Management";
                    begin
                        PriceUXManagement.ShowPriceLists(Rec, "Price Type"::Sale, "Price Amount Type"::Any);
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action("&Get Items")
                {
                    Caption = 'Get Items';
                    ToolTip = 'Get Items';
                    Image = Item;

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
                action("&Activate Sales Prices")
                {
                    Caption = 'Activate Sales Prices';
                    ToolTip = 'Activate Sales Prices';
                    Image = ActivateDiscounts;

                    trigger OnAction()
                    var
                        RetailAction_LT: Record "BET FN Retail Action Assigned";
                    begin
                        RetailAction_LT.FashionCreateSalesPriceLines(Rec);
                    end;
                }
                action("&Freigeben")
                {
                    Caption = 'Release';
                    ToolTip = 'Release';
                    Image = ReleaseDoc;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22624 Pending removal - action will be replaced by new action Release';
                    ObsoleteTag = '21.3';

                    trigger OnAction()
                    begin
                        // beterna FD 05.09.18
                        Clear(RetailActionMgt_GC);
                        RetailActionMgt_GC.SetCampaignStatus(Rec, Rec."BET FN Status", 0);
                    end;
                }
                action("%Release")
                {
                    Caption = 'Release';
                    ToolTip = 'Release';
                    Image = ReleaseDoc;

                    trigger OnAction()
                    begin
                        // beterna FD 05.09.18
                        Clear(RetailActionMgt_GC);
                        RetailActionMgt_GC.SetCampaignStatus(Rec, Rec."BET FN Status", 0);
                    end;
                }
                action("Status &zurücksetzen")
                {
                    Caption = 'Reset Status';
                    ToolTip = 'Reset Status';
                    Image = ResetStatus;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Reset Status';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    begin
                        // beterna FD 05.09.18
                        Clear(RetailActionMgt_GC);
                        RetailActionMgt_GC.SetCampaignStatus(Rec, Rec."BET FN Status", 1);
                    end;
                }
                action("Reset Status")
                {
                    Caption = 'Reset Status';
                    ToolTip = 'Reset Status.';
                    Image = ResetStatus;

                    trigger OnAction()
                    begin
                        // beterna FD 05.09.18
                        Clear(RetailActionMgt_GC);
                        RetailActionMgt_GC.SetCampaignStatus(Rec, Rec."BET FN Status", 1);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("E&ntries_Promoted"; "E&ntries")
                {
                }
                actionref("&Get Items_Promoted"; "&Get Items")
                {
                }
                actionref("&Activate Sales Prices_Promoted"; "&Activate Sales Prices")
                {
                }
#pragma warning disable AL0432
                actionref("&Freigeben_Promoted"; "&Freigeben")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22624 Pending removal - action will be replaced by new action Release';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("%Release_Promoted"; "%Release")
                {
                }
#pragma warning disable AL0432
                actionref("Status &zurücksetzen_Promoted"; "Status &zurücksetzen")
                {
                }
#pragma warning restore AL0432
                actionref(Card_Promoted; Card)
                {
                }
                actionref(Statistics_Promoted; Statistics)
                {
                }
                actionref("Branch Retail Action Scheduling_Promoted"; "Branch Retail Action Scheduling")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Campaign_GT: Record Campaign;
        RetailActionMgt_GC: Codeunit "BET FN Retail Action Mgt";
        UseAssignedColours: Boolean;
        CreateNewTxt: Label 'Create New...';
        ViewExistingTxt: Label 'View Existing Prices and Discounts...';
        PurchPriceListsText: Text;
        SalesPriceListsText: Text;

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
        AmountType: Enum "Price Amount Type";
        AssetType: Enum "Price Asset Type";
    begin
        PriceAssetList.Add(AssetType::Item, Rec."No.");
        PriceUXManagement.SetPriceListLineFilters(PriceListLine, PriceAssetList, PriceType, AmountType::Any);
        if PriceListLine.IsEmpty() then
            exit(CreateNewTxt);
        exit(ViewExistingTxt);
    end;
}

