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
            cuegroup("Warehouse Receipts")
            {
                Caption = 'Warehouse Receipts';
                field("Whse. Rcpt. from Purch. Orders"; Rec."Whse. Rcpt. from Purch. Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of Warehouse Receipts created from Purchase Orders.';
                    DrillDownPageID = "Warehouse Receipts";
                }
                field("Whse. Rcpt. from Trans. Orders"; Rec."Whse. Rcpt. from Trans. Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of Warehouse Receipts created from Transfer Orders.';
                    DrillDownPageID = "Warehouse Receipts";
                }
                field("Whse. Rcpt. from Item Requests"; Rec."Whse. Rcpt. from Item Requests")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of Warehouse Receipts created from Item Requests.';
                    DrillDownPageID = "Warehouse Receipts";
                }
            }
            cuegroup("Item Request")
            {
                Caption = 'Item Request';
                field("Requested Items"; Rec."Item Request To Ship")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of released transfer orders with an outstanding quantity for an item request.';
                    DrillDownPageID = "Transfer Orders";
                }
                field("Rejected Items"; Rec."Rejected Items")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of rejected transfer orders.';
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
            cuegroup("Price Management/Restacking")
            {
                field("Price Management - Posted"; Rec."Price Management - Posted")
                {
                    ApplicationArea = All;
                    Caption = 'Price Mgt. - Posted';
                    Tooltip = 'Specifies how many prices are posted.';
                    DrillDownPageID = "BET FN Posted Price Mgt Lt";
                }
                field("Price Management Completed"; Rec."Price Management Completed")
                {
                    ApplicationArea = All;
                    Caption = 'Price Mgt. Completed';
                    Tooltip = 'Specifies how many price managements are completed.';
                    DrillDownPageID = "BET FN Price Mgt";
                }
            }
            group(TransferOrderCuseGroup)
            {
                Caption = 'Transfer Order';
                cuegroup("Transfer Orders")
                {
                    Caption = 'Transfer Orders';
                    field("Outgoing Transfer"; Rec."Outgoing Transfer")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Outgoing Transfer field.';
                        DrillDownPageID = "Transfer Orders";
                    }
                    field("Incoming Transfer"; Rec."Incoming Transfer")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Incoming Transfer field.';
                        DrillDownPageID = "Transfer Orders";
                    }
                    field("Incoming Transfer CL"; Rec."Incoming Transfer CL")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Incoming Transfer CL field.';
                        DrillDownPageID = "Transfer Orders";
                    }
                }
                cuegroup("Transfer Orders creation")
                {
                    Caption = 'Creation';
                    actions
                    {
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
                        ToolTip = 'Specifies the amount of Restacking Open.';
                    }
                    field("Rest. No of L Scan start nfin"; Rec."Rest. No of L Scan start nfin")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of started Restacking In Progress.';
                    }
                    field("Rest. No of L Scan finished"; Rec."Rest. No of L Scan finished")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of started Restacking Completed.';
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
                Caption = 'Pull backs';
                cuegroup(Pullback)
                {
                    Caption = 'Pullback Requests';

                    field("No. of Loc. Scan not started"; Rec."No. of Loc. Scan not started")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Pull Backs Open field.';
                    }
                    field("No. of Loc. Scan startnot fin"; Rec."No. of Loc. Scan startnot fin")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Pull Backs In Progress field.';
                    }
                    field("No. of Loc. Scan finished"; Rec."No. of Loc. Scan finished")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Pull Backs Completed field.';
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
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        BETFNWMSMgtFunctions: Codeunit "BET FN WMS Mgt Functions";
        BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LocationFilter: Text;
        CentralLocationFilter: Text;
        ReplenishmentFilter: Text;
        RejectionDateFilter, PriceMgtComplDateFilter : DateTime;
        PullBacksComplDateFilter, RestackingComplDateFilter : Date;
    begin
        LocationFilter := BETFNPackageScanMgt.GetDefaultLocation(UserId(), false);

        if LocationFilter = '' then
            LocationFilter := BETFNWMSMgtFunctions.GetLocationFilterFromWhseEmployee_FN(UserId());

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        CentralLocationFilter := BETFNFashionSetup."Central Warehouse Retail";

        ReplenishmentFilter := Format(Database::"BET FN Replenishment Header");

        BETFNItemRequestSetup.Get();
        BETFNMobStoremanagerSetup.Get();
        RejectionDateFilter := CreateDateTime(CalcDate(BETFNItemRequestSetup."Rejection Date Formula", WorkDate()), 0T);
        PriceMgtComplDateFilter := CreateDateTime(CalcDate(BETFNMobStoremanagerSetup."Price Mgt Compl Date Formula", WorkDate()), 0T);
        PullBacksComplDateFilter := CalcDate(BETFNMobStoremanagerSetup."Pull Backs Compl Date Formula", WorkDate());
        RestackingComplDateFilter := CalcDate(BETFNMobStoremanagerSetup."Restacking Compl Date Formula", WorkDate());

        Rec.FilterGroup(2);
        Rec.SetFilter("Location Filter", LocationFilter);
        Rec.SetFilter("Central Location Filter", CentralLocationFilter);
        Rec.SetFilter("Other Location Filter", '<>' + CentralLocationFilter);
        Rec.SetFilter("Replenishment Filter", ReplenishmentFilter);
        Rec.SetFilter("Rejection Date Filter", '>%1', RejectionDateFilter);
        Rec.SetFilter("Price Mgt Compl Date Filter", '>%1', PriceMgtComplDateFilter);
        Rec.SetFilter("Pull Backs Compl Date Filter", '>%1', PullBacksComplDateFilter);
        Rec.SetFilter("Restacking Compl Date Filter", '>%1', RestackingComplDateFilter);
        Rec.FilterGroup(0);
    end;
}
