/// <summary>
/// [store-manager]
/// Modules:
/// </summary>
page 5232668 "BET FN Mobile Storemngr Activs"
{
    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Store Mgt Cue";

    layout
    {
        area(content)
        {
            cuegroup("Item Managment")
            {
                Caption = 'Item Management';
                actions
                {
                    action("Manager")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Information';
                        ToolTip = 'Item information.';
                        Image = TileViolet;
                        RunObject = Page "BET FN Mobile Item Search";
                        //RunPageMode = Edit;
                    }
                    action("Item Search")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Search';
                        ToolTip = 'Search an item.';
                        Image = TileBlue;

                        RunObject = Page "BET FN Item Search";
                        RunPageMode = Edit;
                    }
                    action("Create Item Request")
                    {
                        ApplicationArea = All;
                        Caption = 'Create Item Request';
                        ToolTip = 'Create item request.';
                        Image = TileRed;

                        RunObject = Page "BET FN Item Request";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Tasks")
            {
                Caption = 'Tasks';
                actions
                {
                    action("Open Tasks")
                    {
                        ApplicationArea = All;
                        Caption = 'Open Tasks';
                        ToolTip = 'View a list of open tasks.';
                        Image = TileLightGreen;

                        RunObject = Page "BET FN Open Tasks";
                        RunPageMode = Edit;
                    }
                }
            }
            cuegroup("Contact")
            {
                Caption = 'Contact';
                actions
                {
                    action("Customer Search")
                    {
                        ApplicationArea = All;
                        Caption = 'Customer Search';
                        ToolTip = 'Search a Contact or Customer.';
                        Image = TileGreen;
                        RunObject = Page "BET FN Customer Search";
                    }
                    action("Create Contact")
                    {
                        ApplicationArea = All;
                        Caption = 'Create Contact';
                        ToolTip = 'Creates new Contact.';
                        Image = TileOrange;
                        RunObject = Page "BET FN Mobile Contact Creation";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Item Request")
            {
                Caption = 'Item Request';
                field("Item Request To Ship"; Rec."Item Request To Ship")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of released transfer orders with an outstanding quantity for an item request.';
                    DrillDownPageID = "Transfer Orders";
                }
                field("Received not informed"; Rec."Received not informed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of item requests in which the customer has not been informed about the receipt of the item.';
                    DrillDownPageID = "BET FN Item Requests";
                }
                field("Canceled not informed"; Rec."Canceled not informed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of item requests in which the customer has not been informed about the cancellation.';
                    DrillDownPageID = "BET FN Item Requests";
                }
            }
            cuegroup("Transfer Orders")
            {
                Caption = 'Transfer Orders';
                actions
                {
                    action("Outgoing Transfer")
                    {
                        ApplicationArea = All;
                        Caption = 'Outgoing Transfer';
                        ToolTip = 'Shows outgoing transfer orders list.';
                        Image = TileLightGreen;
                        RunObject = Page "Transfer Orders";
                        RunPageLink = "Transfer-from Code" = field("Location Filter"),
                                    "BET FN Source Type" = field("Replenishment Filter");
                    }
                    action("Incoming Transfer")
                    {
                        ApplicationArea = All;
                        Caption = 'Incoming Transfer';
                        ToolTip = 'Shows incoming transfer orders list.';
                        Image = TileLightGreen;
                        RunObject = Page "Transfer Orders";
                        RunPageLink = "Transfer-to Code" = field("Location Filter"),
                                    "Transfer-from Code" = field("Other Location Filter");
                        RunPageMode = View;

                    }
                    action("Incoming Transfer CL")
                    {
                        ApplicationArea = All;
                        Caption = 'Incoming Transfer CL';
                        ToolTip = 'Shows incoming transfer orders list from central location.';
                        Image = TileLightGreen;
                        RunObject = Page "Transfer Orders";
                        RunPageLink = "Transfer-to Code" = field("Location Filter"),
                                    "Transfer-from Code" = field("Central Location Filter");
                        RunPageMode = View;
                    }
                    action("Create New Transfer Order")
                    {
                        ApplicationArea = All;
                        Caption = 'Create New Transfer Order';
                        ToolTip = 'Creates New Transfer Order.';
                        Image = TileLightGreen;
                        RunObject = Page "BET FN Mobile Transfer Order";
                        RunPageMode = Create;
                    }
                }
            }
            group(RestackingCueGroups)
            {
                Caption = 'Restacking';

                cuegroup(Restacking)
                {
                    Caption = 'Restacking Requests';

                    field("Rest. No of L Scan not starte"; Rec."Rest. No of L Scan not starte")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of Restacking Scan Requests not started.';
                    }
                    field("Rest. No of L Scan start nfin"; Rec."Rest. No of L Scan start nfin")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of started Restacking Scan Requests not finished.';
                    }
                }
                cuegroup(RestackingActions)
                {
                    Caption = 'Tasks';

                    actions
                    {
                        action(ScanRestacking)
                        {
                            ApplicationArea = All;
                            Caption = 'Scan Restacking Request';
                            ToolTip = 'Scan a printed Restacking Request.';
                            Image = TileYellow;

                            trigger OnAction()
                            var
                                BETFNScanPullBandRest: page "BET FN Scan PB and Rest. MDE";
                                SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling";
                                ActionType: Option ,"Create Transfer","Finish Document";
                            begin
                                Clear(BETFNScanPullBandRest);
                                BETFNScanPullBandRest.SetActionType(SourceDocumentType::"Restacking Document", ActionType::"Create Transfer");
                                BETFNScanPullBandRest.Run();
                            end;
                        }

                        action(FinishRestacking)
                        {
                            ApplicationArea = All;
                            Caption = 'Finish Restacking Request';
                            ToolTip = 'Finish a scanned Restacking Request.';
                            Image = TileGreen;

                            trigger OnAction()
                            var
                                BETFNScanPullBandRest: page "BET FN Scan PB and Rest. MDE";
                                SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling";
                                ActionType: Option ,"Create Transfer","Finish Document";
                            begin
                                Clear(BETFNScanPullBandRest);
                                BETFNScanPullBandRest.SetActionType(SourceDocumentType::"Restacking Document", ActionType::"Finish Document");
                                BETFNScanPullBandRest.Run();
                            end;
                        }
                    }
                }
            }
            group(PullbackCueGroups)
            {
                Caption = 'Pullback';
                cuegroup(Pullback)
                {
                    Caption = 'Pullback Requests';

                    field("No. of Loc. Scan not started"; Rec."No. of Loc. Scan not started")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Loc. Scan not started field.';
                    }
                    field("No. of Loc. Scan startnot fin"; Rec."No. of Loc. Scan startnot fin")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Loc. Scan started and not finished field.';
                    }
                }
                cuegroup(PullbackActions)
                {
                    Caption = 'Tasks';

                    actions
                    {
                        action(ScanPullback)
                        {
                            ApplicationArea = All;
                            Caption = 'Scan Pullback Request';
                            ToolTip = 'Scan a printed Pullback Request.';
                            Image = TileYellow;

                            trigger OnAction()
                            var
                                BETFNScanPullBandRest: page "BET FN Scan PB and Rest. MDE";
                                SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling";
                                ActionType: Option ,"Create Transfer","Finish Document";
                            begin
                                Clear(BETFNScanPullBandRest);
                                BETFNScanPullBandRest.SetActionType(SourceDocumentType::"Pull Back Document", ActionType::"Create Transfer");
                                BETFNScanPullBandRest.Run();
                            end;
                        }

                        action(FinishPullback)
                        {
                            ApplicationArea = All;
                            Caption = 'Finish Pullback Request';
                            ToolTip = 'Finish a scanned Pullback Request.';
                            Image = TileGreen;

                            trigger OnAction()
                            var
                                BETFNScanPullBandRest: page "BET FN Scan PB and Rest. MDE";
                                SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling";
                                ActionType: Option ,"Create Transfer","Finish Document";
                            begin
                                Clear(BETFNScanPullBandRest);
                                BETFNScanPullBandRest.SetActionType(SourceDocumentType::"Pull Back Document", ActionType::"Finish Document");
                                BETFNScanPullBandRest.Run();
                            end;
                        }
                    }
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Clear(Rec);
            Rec.Insert();
        end;

        GetFilterValues();
    end;

    procedure GetFilterValues()
    var
        BETFNWMSMgtFunctions: Codeunit "BET FN WMS Mgt Functions";
        BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LocationFilter: Text;
        CentralLocationFilter: Text;
        ReplenishmentFilter: Text;
    begin
        LocationFilter := BETFNPackageScanMgt.GetDefaultLocation(UserId(), false);

        if LocationFilter = '' then
            LocationFilter := BETFNWMSMgtFunctions.GetLocationFilterFromWhseEmployee_FN(UserId());

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        CentralLocationFilter := BETFNFashionSetup."Central Warehouse Retail";

        ReplenishmentFilter := Format(Database::"BET FN Replenishment Header");

        Rec.FilterGroup(2);
        Rec.SetFilter("Location Filter", LocationFilter);
        Rec.SetFilter("Central Location Filter", CentralLocationFilter);
        Rec.SetFilter("Other Location Filter", '<>' + CentralLocationFilter);
        Rec.SetFilter("Replenishment Filter", ReplenishmentFilter);
        Rec.FilterGroup(0);
    end;
}
