page 5079257 "Retail Action"
{
    // beterna FD 05.09.18  - Erweiterungen aus ML/JF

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
                    field("No."; "No.")
                    {
                    }
                    field(Description; Description)
                    {
                    }
                    field("Starting Date"; "Starting Date")
                    {
                    }
                    field("Ending Date"; "Ending Date")
                    {
                    }
                    field("Salesperson Code"; "Salesperson Code")
                    {
                        Caption = 'Purchaser Code';
                    }
                }
                group(Control5079208)
                {
                    ShowCaption = false;
                    field(Matchcode; Matchcode)
                    {
                    }
                    field("Items included"; "Items included")
                    {
                    }
                    field("Action Price Type"; "Action Price Type")
                    {
                    }
                    field("Action Reduction %"; "Action Reduction %")
                    {
                    }
                    field("Rounded Prices"; "Rounded Prices")
                    {
                    }
                    field(Status; Status)
                    {
                    }
                }
            }
            part(VerteilZei; "Retail Action Subform")
            {
                SubPageLink = Action = FIELD("No.");
            }
            group(Advertisement)
            {
                Caption = 'Advertisement';
                field("Advertising medium"; "Advertising medium")
                {
                }
                field("Editorial Date"; "Editorial Date")
                {
                }
                field(Circulation; Circulation)
                {
                }
                field("Marketing Costs"; "Marketing Costs")
                {
                }
                field("Action Type"; "Action Type")
                {
                }
                field("Price relevant"; "Price relevant")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control50792015; "Item Picture Part")
            {
                Provider = VerteilZei;
                SubPageLink = "No." = FIELD("Item No.");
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
        area(navigation)
        {
            group("C&ampaign")
            {
                Caption = 'C&ampaign';
                action(Card)
                {
                    Caption = 'Card';
                    Image = Card;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Campaign Card";
                    RunPageLink = "No." = FIELD("No.");
                }
                action("E&ntries")
                {
                    Caption = 'E&ntries';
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
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Rlshp. Mgt. Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Campaign),
                                  "No." = FIELD("No."),
                                  "Sub No." = CONST(0);
                }
                action(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Campaign Statistics";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'F7';
                }
                action("Branch Retail Action Scheduling")
                {
                    Caption = 'Branch Retail Action Scheduling';
                    Image = CalculateCalendar;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CampLocationSchedule_LT: Record "Campaign Location Schedule";
                        CampLocations_LF: Page "Campaign Location Schedule";
                    begin
                        // beterna FD 05.09.18
                        Clear(CampLocations_LF);
                        CampLocationSchedule_LT.Reset();
                        CampLocationSchedule_LT.SetRange("Campaign No.", "No.");
                        CampLocations_LF.SetCampaignNo("No.");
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
                        Image = Dimensions;
                        RunObject = Page "Default Dimensions";
                        RunPageLink = "Table ID" = CONST(5071),
                                      "No." = FIELD("No.");
                        ShortCutKey = 'Shift+Ctrl+D';
                    }
                    action("Dimensions-Multiple")
                    {
                        Caption = 'Dimensions-&Multiple';
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            Campaign: Record Campaign;
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SetSelectionFilter(Campaign);
                            DefaultDimMultiple.SetMultiRecord(Campaign, FieldNo("No."));
                            DefaultDimMultiple.RunModal();
                        end;
                    }
                }
                action("T&o-dos")
                {
                    Caption = 'T&o-dos';
                    Image = TaskList;
                    RunObject = Page "Task List";
                    RunPageLink = "Campaign No." = FIELD("No."),
                                  "System To-do Type" = FILTER(Organizer);
                    RunPageView = SORTING("Campaign No.");
                }
                action("S&egments")
                {
                    Caption = 'S&egments';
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
                        Caption = 'List';
                        Image = OpportunitiesList;
                        RunObject = Page "Opportunity List";
                        RunPageLink = "Campaign No." = FIELD("No.");
                        RunPageView = SORTING("Campaign No.");
                    }
                }
                action("Sales &Prices")
                {
                    Caption = 'Sales &Prices';
                    Image = SalesPrices;
                    RunObject = Page "Sales Prices";
                    RunPageLink = "Sales Type" = CONST(Campaign),
                                  "Sales Code" = FIELD("No.");
                    RunPageView = SORTING("Sales Type", "Sales Code");
                }
                action("Sales L&ine Discounts")
                {
                    Caption = 'Sales L&ine Discounts';
                    Image = SalesLineDisc;
                    RunObject = Page "Sales Line Discounts";
                    RunPageLink = "Sales Type" = CONST(Campaign),
                                  "Sales Code" = FIELD("No.");
                    RunPageView = SORTING("Sales Type", "Sales Code");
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
                    Caption = '&Activate Sales Prices';
                    Image = ActivateDiscounts;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        RetailAction_LT: Record "Retail Action Assigned";
                    begin
                        RetailAction_LT.FashionCreateSalesPriceLines(Rec);
                    end;
                }
                action("&Get Items")
                {
                    Caption = '&Get Items';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        GetRetailActionItems_LR: Report "Get Retail Action Items";
                    begin
                        // beterna FD 05.09.18
                        Campaign_GT.Reset();
                        if Campaign_GT.Get("No.") then begin
                            Campaign_GT.SetRecFilter();
                            Clear(GetRetailActionItems_LR);
                            GetRetailActionItems_LR.SetTableView(Campaign_GT);
                            GetRetailActionItems_LR.RunModal();
                        end;
                    end;
                }
                action("&Freigeben")
                {
                    Caption = '&Freigeben';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        // beterna FD 05.09.18
                        Clear(RetailActionMgt_GC);
                        RetailActionMgt_GC.SetCampaignStatus(Rec, Rec.Status::Released);
                    end;
                }
                action("Status &zurücksetzen")
                {
                    Caption = 'Status &zurücksetzen';
                    Image = ResetStatus;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        // beterna FD 05.09.18
                        Clear(RetailActionMgt_GC);
                        RetailActionMgt_GC.SetCampaignStatus(Rec, Rec.Status::Open);
                    end;
                }
                action("Abschließen")
                {
                    Caption = 'Abschließen';
                    Image = Close;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        // beterna FD 05.09.18
                        Clear(RetailActionMgt_GC);
                        RetailActionMgt_GC.SetCampaignStatus(Rec, Rec.Status::Finished);
                    end;
                }
            }
        }
    }

    var
        Campaign_GT: Record Campaign;
        RetailActionMgt_GC: Codeunit "Retail Action Mgt.";
}

