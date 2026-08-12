/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5079289 "BET FN Retail Action List"
{
    AccessByPermission = tabledata "BET FN Retail Action Assigned" = R;
    ApplicationArea = All;
    Caption = 'Retail Actions';
    CardPageId = "BET FN Retail Action";
    Editable = false;
    PageType = List;
    SourceTable = Campaign;
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "Campaign" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the Salesperson Code.';
                    Caption = 'Purchaser Code';
                }
                field("Status Code"; Rec."Status Code")
                {
                    ToolTip = 'Specifies the Status Code.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
                field("Action Type"; Rec."BET FN Action Type")
                {
                }
                field("Price relevant"; Rec."BET FN Price Relevant")
                {
                }
            }
        }
        area(FactBoxes)
        {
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
                Image = Campaign;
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
                    Image = Entries;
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
                    action("Dimensions-&Multiple")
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
                    RunObject = page "Segment List";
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
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
                action("&Activate Sales Prices/Line Discounts")
                {
                    Caption = 'Activate Sales Prices/Line Discounts';
                    ToolTip = 'Activate Sales Prices/Line Discounts';
                    Image = ActivateDiscounts;

                    trigger OnAction()
                    begin
                        CampaignMgmt.ActivateCampaign(Rec);
                    end;
                }
                action("&Deactivate Sales Prices/Line Discounts")
                {
                    Caption = 'Deactivate Sales Prices/Line Discounts';
                    ToolTip = 'Deactivate Sales Prices/Line Discounts';
                    Image = DeactivateDiscounts;

                    trigger OnAction()
                    begin
                        CampaignMgmt.DeactivateCampaign(Rec, true);
                    end;
                }
            }
        }
        area(Reporting)
        {
            action("Campaign Details")
            {
                Caption = 'Campaign Details';
                ToolTip = 'Campaign Details';
                Image = "Report";
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";
                RunObject = report "Campaign - Details";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("S&egments_Promoted"; "S&egments")
                {
                }
                actionref("&Activate Sales Prices/Line Discounts_Promoted"; "&Activate Sales Prices/Line Discounts")
                {
                }
                actionref("&Deactivate Sales Prices/Line Discounts_Promoted"; "&Deactivate Sales Prices/Line Discounts")
                {
                }
                actionref(Card_Promoted; Card)
                {
                }
                actionref(Statistics_Promoted; Statistics)
                {
                }
            }
        }
    }

    var
        CampaignMgmt: Codeunit "Campaign Target Group Mgt";

    procedure GetSelectionFilter(): Text
    var
        Campaign: Record Campaign;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SetSelectionFilter(Campaign);
        exit(SelectionFilterManagement.GetSelectionFilterForCampaign(Campaign));
    end;
}

