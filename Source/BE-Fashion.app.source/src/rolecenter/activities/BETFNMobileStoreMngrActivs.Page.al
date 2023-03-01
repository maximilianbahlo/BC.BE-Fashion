/// <summary>
/// [store-manager]
/// Modules:
/// </summary>
page 5232668 "BET FN Mobile Storemngr Activs"
{
    Caption = ' ';
    PageType = CardPart;
    SourceTable = "BET FN Store Mgt Cue";

    layout
    {
        area(content)
        {
            group(WarehouseMgt)
            {
                Caption = 'Warehouse Management';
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
                cuegroup(Restacking)
                {
                    Caption = 'Restacking';

                    field("Rest. No of L Scan not starte"; Rec."Rest. No of L Scan not starte")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of Open Restacking.';
                    }
                    field("Rest. No of L Scan start nfin"; Rec."Rest. No of L Scan start nfin")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of Restackings In Progress.';
                    }
                    field("Rest. No of L Scan finished"; Rec."Rest. No of L Scan finished")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of Completed Restackings.';
                    }
                }
                cuegroup(Pullbacks)
                {
                    Caption = 'Pull Backs';

                    field("No. of Loc. Scan not started"; Rec."No. of Loc. Scan not started")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of Open Pull Backs.';
                    }
                    field("No. of Loc. Scan startnot fin"; Rec."No. of Loc. Scan startnot fin")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of Pull Backs In Progress.';
                    }
                    field("No. of Loc. Scan finished"; Rec."No. of Loc. Scan finished")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of Completed Pull Backs.';
                    }
                }
                cuegroup("Item Request")
                {
                    Caption = 'Item Request';
                    field("Requested Items"; Rec."Item Request To Ship")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of Released Transfer Orders with an outstanding quantity for an Item Request.';
                        DrillDownPageID = "Transfer Orders";
                    }
                    field("Rejected Items"; Rec."Rejected Items")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the amount of Rejected Transfer Orders.';
                        DrillDownPageID = "BET FN Rejected Items";
                    }
                }

                cuegroup("Documents")
                {
                    Caption = 'Documents';
                    actions
                    {
                        action("Create New Transfer Order")
                        {
                            ApplicationArea = All;
                            Caption = 'Manual Transfer';
                            ToolTip = 'Creates New Transfer Order.';
                            Image = TileGreen;
                            RunObject = Page "BET FN Mobile Transfer Order";
                            RunPageMode = Create;
                        }
                        action("Incoming Warehouse Receipt")
                        {
                            ApplicationArea = All;
                            Caption = 'Warehouse Receipts';
                            ToolTip = 'Shows open warehouse receipts for your location.';
                            Image = TileLightGreen;
                            RunObject = Page "BET FN Store Mgr. Whse. Rcpts.";
                            RunPageLink = "Location code" = field("Location Filter");
                        }
                    }
                }
            }

            group(ItemMgt)
            {
                Caption = 'Item Management';
                cuegroup("Item Information")
                {
                    Caption = 'Item Information';
                    actions
                    {
                        action("Manager")
                        {
                            ApplicationArea = All;
                            Caption = 'Item Information';
                            ToolTip = 'Item information.';
                            Image = TileBlue;
                            RunObject = Page "BET FN Mobile Item Inf Scn";
                        }
                        action("Item Search")
                        {
                            ApplicationArea = All;
                            Caption = 'Item Search';
                            ToolTip = 'Search an item.';
                            Image = TileBlue;
                            RunObject = Page "BET FN Item Search Mobile";
                            RunPageMode = Edit;
                        }
                        action("Create New Print Job")
                        {
                            ApplicationArea = All;
                            Caption = 'Label Print Job';
                            ToolTip = 'Creates new Label Print Job.';
                            Image = TileBlue;

                            trigger OnAction()
                            var
                                BETFNFashionSetup: Record "BET FN Fashion Setup";
                                BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
                                BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
                                Location: Record Location;
                                UserSetup: Record "User Setup";
                                BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                                BETFNLabelPrintJob: Page "BET FN Label Print Job";
                                SalesCode: Code[20];
                            begin
                                if Rec."Location Filter" <> '' then
                                    if Location.Get(Rec."Location Filter") then
                                        SalesCode := Location."BET FN Location Price Group";

                                if SalesCode = '' then begin
                                    BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
                                    SalesCode := BETFNFashionSetup."Retail Price Group";
                                end;

                                BETFNMobStoremanagerSetup.Get();
                                UserSetup.Get(UserId);

                                BETFNLabelPrintJobHeader.Init();
                                BETFNLabelPrintJobHeader."No." := '';
                                BETFNLabelPrintJobHeader.Insert(true);
                                BETFNLabelPrintJobHeader."Sales Type" := BETFNLabelPrintJobHeader."Sales Type"::"Customer Price Group";
                                BETFNLabelPrintJobHeader."Sales Code" := SalesCode;
                                BETFNLabelPrintJobHeader."Label Type" := BETFNMobStoremanagerSetup."Default Label Type";
                                BETFNLabelPrintJobHeader."Printer Name" := UserSetup."BET FN Default Printer Name";
                                BETFNLabelPrintJobHeader.Modify();

                                BETFNLabelPrintJob.SetTableView(BETFNLabelPrintJobHeader);
                                BETFNLabelPrintJob.SetRecord(BETFNLabelPrintJobHeader);
                                BETFNLabelPrintJob.Run();
                            end;
                        }
                    }
                }
                cuegroup("Price Management")
                {
                    Caption = 'Price Management';
                    field("Price Management - Open"; Rec."Price Management - Open")
                    {
                        ApplicationArea = All;
                        Visible = false;
                        Caption = 'Price Mgt. - Open';
                        Tooltip = 'Specifies how many price managements are open.';
                        DrillDownPageID = "BET FN Price Mgt";
                    }
                    field("Price Management Completed"; Rec."Price Management Completed")
                    {
                        ApplicationArea = All;
                        Caption = 'Price Mgt. Completed';
                        Tooltip = 'Specifies how many price managements are completed.';
                        DrillDownPageID = "BET FN Price Mgt";
                        Visible = false;
                    }
                    field("Price Notifications - Open"; Rec."Open Price Notifications")
                    {
                        ApplicationArea = All;
                        Caption = 'Price Notifications - Open';
                        Tooltip = 'Specifies how many price managements are open.';

                        trigger OnDrillDown()
                        var
                            BETFNPriceMgtLocList: Page "BET FN Price Mgt Loc List";
                        begin
                            BETFNPriceMgtLocList.SetLocationFilter(LocationFilterGlobal);
                            BETFNPriceMgtLocList.SetStatusFilter(Enum::"BET FN Price Mgt Status"::Open);
                        end;
                    }
                    field("Price Notifications - Completed"; Rec."Completed Price Notifications")
                    {
                        ApplicationArea = All;
                        Caption = 'Price Notifications - Completed';
                        Tooltip = 'Specifies how many price managements are open.';

                        trigger OnDrillDown()
                        var
                            BETFNPriceMgtLocList: Page "BET FN Price Mgt Loc List";
                        begin
                            BETFNPriceMgtLocList.SetLocationFilter(LocationFilterGlobal);
                            BETFNPriceMgtLocList.SetStatusFilter(Enum::"BET FN Price Mgt Status"::Completed);
                        end;
                    }
                }
            }
            group(CustomerMgt)
            {
                Caption = 'Customer Management';
                cuegroup("Contact")
                {
                    Caption = 'Customer Information';
                    actions
                    {
                        action("Customer Search")
                        {
                            ApplicationArea = All;
                            Caption = 'Customer Search';
                            ToolTip = 'Search a Contact or Customer.';
                            Image = TileYellow;
                            RunObject = Page "BET FN Customer Search";
                        }
                        action("Create Contact")
                        {
                            ApplicationArea = All;
                            Caption = 'New Customer';
                            ToolTip = 'Creates new Contact.';
                            Image = TileYellow;
                            RunObject = Page "BET FN Mobile Contact Creation";
                            RunPageMode = Create;
                        }
                    }
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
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

        Rec.SetFilter("Location Filter", LocationFilter);
        Rec.SetFilter("Central Location Filter", CentralLocationFilter);
        Rec.SetFilter("Other Location Filter", '<>' + CentralLocationFilter);
        Rec.SetFilter("Replenishment Filter", ReplenishmentFilter);
        Rec.SetFilter("Rejection Date Filter", '>%1', RejectionDateFilter);
        Rec.SetFilter("Price Mgt Compl Date Filter", '>%1', PriceMgtComplDateFilter);
        Rec.SetFilter("Pull Backs Compl Date Filter", '>%1', PullBacksComplDateFilter);
        Rec.SetFilter("Restacking Compl Date Filter", '>%1', RestackingComplDateFilter);

        LocationFilterGlobal := LocationFilter;
    end;

    var
        LocationFilterGlobal: Code[10];
}