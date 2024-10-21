/// <summary>
/// [store-manager]
/// Modules:
/// </summary>
page 5232668 "BET FN Mobile Storemngr Activs"
{
    Caption = 'Activities';
    PageType = CardPart;
    RefreshOnActivate = true;
    SourceTable = "BET FN Store Mgt Cue";

    layout
    {
        area(Content)
        {
            cuegroup("Warehouse Receipts")
            {
                Caption = 'Warehouse Receipts';
                Visible = WhseRcptVisible;
                field("Whse. Rcpts. All"; Rec."Whse. Rcpts. All")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of warehouse receipts for your store (location).';
                    DrillDownPageId = "BET FN Mobile Whse Receipts";
                    Image = Receipt;
                }
                field("Whse. Rcpt. from Purch. Orders"; Rec."Whse. Rcpt. from Purch. Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of warehouse receipts created from purchase orders for your store (location).';
                    DrillDownPageId = "BET FN Mobile Whse Receipts";
                    Image = Receipt;
                }
                field("Whse. Rcpt. from Trans. Orders"; Rec."Whse. Rcpt. from Trans. Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of warehouse receipts created from transfer orders for your store (location).';
                    DrillDownPageId = "BET FN Mobile Whse Receipts";
                    Image = Receipt;
                }
                field("Whse. Rcpt. from Item Requests"; Rec."Whse. Rcpt. from Item Requests")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of warehouse receipts created from item requests for your store (location).';
                    DrillDownPageId = "BET FN Mobile Whse Receipts";
                    Image = Receipt;
                }
            }
            cuegroup("Scan Documents (Warehouse Receipt)")
            {
                Caption = 'Warehouse Receipt Scans';
                Visible = ScanChecksWRVisible;
                field("Scan Checks WR All"; Rec."Scan Checks WR All")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents for your store (location). The scan documents are based on a warehouse receipt.';
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks WR from PurchOrd"; Rec."Scan Checks WR from PurchOrd")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents for your store (location). The scan documents are based on a warehouse receipt for a purchase order.';
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks WR from TransOrd"; Rec."Scan Checks WR from TransOrd")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents for your store (location). The scan documents are based on a warehouse receipt for a transfer order';
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks WR from Item Rqst"; Rec."Scan Checks WR from Item Rqst")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents for your store (location). The scan documents are based on a warehouse receipt for a transfer order and the trasnfer order was created by an item request.';
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                }
            }
            cuegroup("Transfer Orders")
            {
                Caption = 'Transfer Orders';
                Visible = TransOrdsVisible;
                field("Transfer Orders from Location"; Rec."Transfer Orders from Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of transfer orders for your store (location).';
                    DrillDownPageId = "BET FN Mobile Transfer Orders";
                    Image = Receipt;
                }
                field("Transfer Orders to Location"; Rec."Transfer Orders to Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of transfer orders for your store (location).';
                    DrillDownPageId = "BET FN Mobile Transfer Orders";
                    Image = Receipt;
                }
                field("Trans. Ords. from Item Requests"; Rec."Trans. Ords. from Item Rqsts")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of transfer orders from an item request for your store (location).';
                    DrillDownPageId = "BET FN Mobile Transfer Orders";
                    Image = Receipt;
                    Visible = false;
                }
            }
            cuegroup("Scan Documents (Transfer Order)")
            {
                Caption = 'Transfer Order Scans';
                Visible = ScanChecksTOVisible;
                field("Scan Checks TO All"; Rec."Scan Checks TO All")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents from your store (location). The scan documents are based on a transfer order.';
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks TO All Receive"; Rec."Scan Checks TO All Receive")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents for your store (location). The scan documents are based on a transfer order.';
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks TO from Item Rqst"; Rec."Scan Checks TO from Item Rqst")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents created from an item requests for your store (location). The scan documents are based on a transfer order. The transfer order has been created by an item request.';
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                    Visible = false;
                }
            }

            cuegroup("Item Request")
            {
                Caption = 'Item Requests';
                Visible = ItemRequestVisible;

                field("Item Requests"; Rec."Item Requests not received")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of item requests not received by your store.';
                    DrillDownPageId = "BET FN Item Requests";
                    Image = Document;
                }
                field("Requested Items"; Rec."Item Request To Ship")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of the item requests another store requested and are released. The number is based on released transfer orders, created by an item request and has your store as the transfer-from code with any outstanding quantity.';
                    DrillDownPageId = "BET FN Mobile Transfer Orders";
                    Image = Message;
                }
                field("Requested Items Receive"; Rec."Item Request To Receive")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of the item requests your store requested and are in progress. The number is based on released transfer orders, created by an item request and has your store as the transfer-to code with an outstanding quantity.';
                    DrillDownPageId = "BET FN Mobile Transfer Orders";
                    Image = Receipt;
                }
                field("Rejected Items"; Rec."Rejected Items")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of rejected item requests your store requested.';
                    DrillDownPageId = "BET FN Rejected Items";
                    Image = Info;
                }
                field("Requested Items Tablet"; Rec."Item Request To Ship")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending - field will be removed in future updates';
                    ObsoleteTag = '22.2';

                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of the item requests your store requested and are in progress. The number is based on the released transfer orders, created by an item request and with an outstanding quantity.';
                    DrillDownPageId = "BET FN Mobile Transfer Orders";
                    Visible = false;
                    Enabled = false;
                    Image = Message;
                }
            }

            #region [restacking]

            cuegroup(Restackings)
            {
                Caption = 'Restackings';
                Visible = RestackingVisible;
                field("Rest. No of L Scan not starte"; Rec."Rest. No of L Scan not starte")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies no. of open restackings for your store.';
                    Image = Document;
                }
                field("Rest. No of L Scan start nfin"; Rec."Rest. No of L Scan start nfin")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of restackings in progress for your store.';
                    Image = Time;
                }
                field("Rest. No of L Scan finished"; Rec."Rest. No of L Scan finished")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of completed restackings for your store.';
                    Image = Checklist;
                }
            }
            cuegroup(RestackingActions)
            {
                Caption = 'Tasks';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending - actions will be removed in future updates';
                ObsoleteTag = '22.2';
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
                            BETFNScanPullBandRest: Page "BET FN Scan PB and Rest. MDE";
                            ActionType: Option ,"Create Transfer","Finish Document";
                            SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling";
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
                            BETFNScanPullBandRest: Page "BET FN Scan PB and Rest. MDE";
                            ActionType: Option ,"Create Transfer","Finish Document";
                            SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling";
                        begin
                            Clear(BETFNScanPullBandRest);
                            BETFNScanPullBandRest.SetActionType(SourceDocumentType::"Restacking Document", ActionType::"Finish Document");
                            BETFNScanPullBandRest.Run();
                        end;
                    }
                }
            }
            #endregion [restacking]

            #region [pull back]

            cuegroup(Pullbacks)
            {
                Caption = 'Pull Backs';
                Visible = PullbackVisible;

                field("No. of Loc. Scan not started"; Rec."No. of Loc. Scan not started")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of open pull backs.';
                    Image = Document;
                }
                field("No. of Loc. Scan startnot fin"; Rec."No. of Loc. Scan startnot fin")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of pull backs in progress.';
                    Image = Time;
                }
                field("No. of Loc. Scan finished"; Rec."No. of Loc. Scan finished")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of completed pull cacks.';
                    Image = Checklist;
                }
            }
            cuegroup(PullbackActions)
            {
                Caption = 'Tasks';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending - actions will be removed in future updates';
                ObsoleteTag = '22.2';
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
                            BETFNScanPullBandRest: Page "BET FN Scan PB and Rest. MDE";
                            ActionType: Option ,"Create Transfer","Finish Document";
                            SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling";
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
                            BETFNScanPullBandRest: Page "BET FN Scan PB and Rest. MDE";
                            ActionType: Option ,"Create Transfer","Finish Document";
                            SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling";
                        begin
                            Clear(BETFNScanPullBandRest);
                            BETFNScanPullBandRest.SetActionType(SourceDocumentType::"Pull Back Document", ActionType::"Finish Document");
                            BETFNScanPullBandRest.Run();
                        end;
                    }
                }
            }

            #endregion [pull back]

            cuegroup("Price Management")
            {
                Caption = 'Price Management';
                Visible = PriceMgtVisible;
                field("Price Management - Open"; Rec."Price Management - Open")
                {
                    ApplicationArea = All;
                    Visible = not UsePriceNotifEntry;
                    ToolTip = 'Specifies the no. of open price managements.';
                    DrillDownPageId = "BET FN Price Mgt";
                }
                field("Price Management Completed"; Rec."Price Management Completed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of completed price managements.';
                    DrillDownPageId = "BET FN Price Mgt";
                    Visible = not UsePriceNotifEntry;
                }
                field("Price Notifications - Open"; Rec."Open Price Notifications")
                {
                    ApplicationArea = All;
                    Caption = 'Price Notifications - Open';
                    ToolTip = 'Specifies the no. of open price notifications.';
                    Visible = UsePriceNotifEntry;
                    Image = Document;

                    trigger OnDrillDown()
                    var
                        BETFNPriceNotifWorksheet: Page "BET FN Price Notif. Worksheet";
                    begin
                        BETFNPriceNotifWorksheet.SetLocationFilter(CopyStr(LocationFilter, 1, 10));
                        BETFNPriceNotifWorksheet.SetStatusFilter(Enum::"BET FN Price Mgt Status"::Open);
                    end;
                }
                field("Price Notifications - Completed"; Rec."Completed Price Notifications")
                {
                    ApplicationArea = All;
                    Caption = 'Price Notifications - Completed';
                    ToolTip = 'Specifies the no. of completed price notifications.';
                    Visible = UsePriceNotifEntry;
                    Image = Checklist;

                    trigger OnDrillDown()
                    var
                        BETFNPriceNotifWorksheet: Page "BET FN Price Notif. Worksheet";
                    begin
                        BETFNPriceNotifWorksheet.SetLocationFilter(CopyStr(LocationFilter, 1, 10));
                        BETFNPriceNotifWorksheet.SetStatusFilter(Enum::"BET FN Price Mgt Status"::Completed);
                    end;
                }
            }
            cuegroup("Print Jobs")
            {
                Visible = PrintJobsVisible;
                Caption = 'Print Jobs';
                field("Label Print Jobs - Open"; Rec."Label Print Jobs - Open")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of open label print jobs for your store.';
                    DrillDownPageId = "BET FN Label Print Jobs";
                    Image = Document;
                    Editable = false;
                }
                field("Label Print Jobs - Released"; Rec."Label Print Jobs - Released")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of released label print jobs for your store.';
                    DrillDownPageId = "BET FN Label Print Jobs";
                    Image = Document;
                    Editable = false;
                }
            }
            cuegroup("Multi-Channel")
            {
                Visible = MultiChannelVisible;
                Caption = 'Multi-Channel';
                field("Store Deliveries in Transit"; Rec."Packages In Transit To Store")
                {
                    DrillDownPageId = "BET FN Package Archive List";
                    Caption = 'Store Deliveries in Transit';
                    ToolTip = 'Specifies the no. of packages created by the multi-channel process "delivery to store" that are in transit to this store.';
                    ApplicationArea = All;
                }
                field("Store Deliveries to be Claimed"; Rec."Packages to be Claimed")
                {
                    DrillDownPageId = "BET FN Package Archive List";
                    Caption = 'Store Deliveries to be Claimed';
                    ToolTip = 'Specifies the no. of packages created by the multi-channel process "delivery to store" that are ready to be claimed.';
                    ApplicationArea = All;
                }
                field("Click Collect Orders - Open"; Rec."Sales Orders for Collect")
                {
                    DrillDownPageId = "Sales Order List";
                    Caption = 'Click & Collect Orders - Open';
                    ToolTip = 'Specifies the no. of open sales orders crated by the multi-channel process "click and collect".';
                    ApplicationArea = All;
                }
                field("Click Collect Shipments - Pick"; Rec."Warehouse Shipments to pick")
                {
                    DrillDownPageId = "Warehouse Shipment List";
                    Caption = 'Click & Collect Shipments to Pick';
                    ToolTip = 'Specifies the no. of warehouse shipments created by the multi-channel process "click and collect" that are ready to be picked.';
                    ApplicationArea = All;
                }
                field("Click Collect Shipments - Collect"; Rec."Posted WS to collect")
                {
                    DrillDownPageId = "Posted Whse. Shipment List";
                    Caption = 'Click & Collect Shipments to Collect';
                    ToolTip = 'Specifies the no. of warehouse shipments created by the multi-channel process "click and collect" that are ready to be collected.';
                    ApplicationArea = All;
                }
            }

            #region Obsolete
            group(Restacking)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending - group will be removed in future updates';
                ObsoleteTag = '22.2';
            }
            group(Pullback)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending - group will be removed in future updates';
                ObsoleteTag = '22.2';
            }
            cuegroup(Item)
            {
                Caption = 'Item';
                Visible = false;

                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending -  cuegroup will be replaced with page "BET FN Mobile Storemngr Act2"';
                ObsoleteTag = '22.2';
                Enabled = false;
                actions
                {
                    action("Item Information")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Information';
                        ToolTip = 'Let''s you scan a barcode and shows you available information for that item variant.';
                        Image = TileInfo;
                        RunObject = page "BET FN Mobile Item Inf Scn";
                    }
                    action("Item Search")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Search';
                        ToolTip = 'Open the item search';
                        Image = TileInfo;
                        RunObject = page "BET FN Item Search Mobile";
                    }
                }
            }
            cuegroup(Documents)
            {
                Caption = 'Documents';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending -  cuegroup will be replaced with page "BET FN Mobile Storemngr Act2"';
                ObsoleteTag = '22.2';
                actions
                {
                    action("Create New Transfer Order")
                    {
                        ApplicationArea = All;
                        Caption = 'New Transfer Order';
                        ToolTip = 'Creates a new transfer order in order to perform a manual transfer.';
                        Image = TileNew;
                        RunObject = page "BET FN Mobile Transfer Order";
                        RunPageMode = Create;
                    }
                    action("Create New Print Job")
                    {
                        ApplicationArea = All;
                        Caption = 'New Label Print Job';
                        ToolTip = 'Create a new label print job that let''s you print price labels.';
                        Image = TileNew;

                        trigger OnAction()
                        var
                            BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
                        begin
                            BETFNMobileStoremanagerMgt.CreateLabelPrintJob(Database::"BET FN Store Mgt Cue", 0, '');
                        end;
                    }
                }
            }
            cuegroup(Contact)
            {
                Caption = 'Contacts';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending -  cuegroup will be replaced with page "BET FN Mobile Storemngr Act2"';
                ObsoleteTag = '22.2';

                actions
                {
                    action("Customer Search")
                    {
                        ApplicationArea = All;
                        Caption = 'Customer Search';
                        ToolTip = 'Search a contact or customer.';
                        Image = TileInfo;
                        RunObject = page "BET FN Customer Search";
                    }
                    action("Create Contact")
                    {
                        ApplicationArea = All;
                        Caption = 'New Customer';
                        ToolTip = 'Creates a new contact.';
                        Image = TileNew;
                        RunObject = page "BET FN Mobile Contact Creation";
                        RunPageMode = Create;
                    }
                }
            }
            #endregion Obsolete
        }
    }

    actions
    {
        area(Processing)
        {
            action("Set Up Cues")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Set Up Cues';
                Image = Setup;
                ToolTip = 'Set Up Cues';

                trigger OnAction()
                var
                    CuesAndKPIs: Codeunit "Cues And KPIs";
                    CueRecordRef: RecordRef;
                begin
                    CueRecordRef.GetTable(Rec);
                    CuesAndKPIs.OpenCustomizePageForCurrentUser(CueRecordRef.Number());
                end;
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

    protected var
        IsTabletClient: Boolean;
        ItemRequestVisible: Boolean;
        MultiChannelVisible: Boolean;
        PriceMgtVisible: Boolean;
        PrintJobsVisible: Boolean;
        PullbackVisible: Boolean;
        RestackingVisible: Boolean;
        ScanChecksTOVisible: Boolean;
        ScanChecksWRVisible: Boolean;
#pragma warning disable AA0137
        [Obsolete('#26677 Pending removal - Variable will be replaced in future updates', '22.2')]
        TabletClientUsed: Boolean;
#pragma warning restore AA0137        
        TransOrdsVisible: Boolean;
        UsePriceNotifEntry: Boolean;
        WhseRcptVisible: Boolean;
#pragma warning disable AA0137        
        [Obsolete('#26677 Pending removal - Variable will be replaced in future updates', '22.2')]
        LocationFilterGlobal: Code[10];
        [Obsolete('#26677 Pending removal - Variable will be replaced in future updates', '22.2')]
        CentralLocationFilter: Text;
#pragma warning restore AA0137        
        LocationFilter: Text;
#pragma warning disable AA0137        
        [Obsolete('#26677 Pending removal - Variable will be replaced in future updates', '22.2')]
        StyleTest: Text;
#pragma warning restore AA0137        

    procedure GetFilterValues()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
        PullBacksComplDateFilter, RestackingComplDateFilter : Date;
        PriceMgtComplDateFilter, RejectionDateFilter, CompleteItemRequestDateFilter : DateTime;
        MissingSetupMsg: Label '%1 is missing.', Comment = '%1';
        MissingWhseEmployMsg: Label 'Default location could not be found for user %1. Please define a default location in the warehouse employee list.', Comment = '%1';
        ReplenishmentFilter: Text;
    begin
#pragma warning disable AA0206
        IsTabletClient := BETFNMobileStoremanagerMgt.CheckTabletClient(); //TODO not used yet!
#pragma warning restore AA0206        
        LocationFilter := BETFNMobileStoremanagerMgt.GetStore(false);
        ReplenishmentFilter := Format(Database::"BET FN Replenishment Header");

        // Checks if the current Whse Employee has a default value
        if LocationFilter = '' then
            CreateNotification(StrSubstNo(MissingWhseEmployMsg, UserId())); // TODO refactor Notification Mgt!

        // Checks if Fashion Setup and Store Manager Setup is ready
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if not BETFNItemRequestSetup.Get() then
            CreateNotification(StrSubstNo(MissingSetupMsg, BETFNItemRequestSetup.TableCaption())); // TODO refactor Notification Mgt!
        if not BETFNMobStoremanagerSetup.Get() then
            CreateNotification(StrSubstNo(MissingSetupMsg, BETFNMobStoremanagerSetup.TableCaption()));

        // Get Date Filter Values for Completed Cues
        RejectionDateFilter := CreateDateTime(CalcDate(BETFNMobStoremanagerSetup."Rejected Items Date Formula", WorkDate()), 0T);
        CompleteItemRequestDateFilter := CreateDateTime(CalcDate(BETFNMobStoremanagerSetup."ItemRequest Compl Date Formula", WorkDate()), 0T);
        PriceMgtComplDateFilter := CreateDateTime(CalcDate(BETFNMobStoremanagerSetup."Price Mgt Compl Date Formula", WorkDate()), 0T);
        PullBacksComplDateFilter := CalcDate(BETFNMobStoremanagerSetup."Pull Backs Compl Date Formula", WorkDate());
        RestackingComplDateFilter := CalcDate(BETFNMobStoremanagerSetup."Restacking Compl Date Formula", WorkDate());

        // Set Date Filter for Completed Cues
        Rec.SetFilter("Location Filter", LocationFilter);

        Rec.SetFilter("Rejection Date Filter", '>%1', RejectionDateFilter);
        Rec.SetFilter("Price Mgt Compl Date Filter", '>%1', PriceMgtComplDateFilter);
        Rec.SetFilter("Pull Backs Compl Date Filter", '>%1', PullBacksComplDateFilter);
        Rec.SetFilter("Restacking Compl Date Filter", '>%1', RestackingComplDateFilter);
        Rec.SetFilter("ItemRequest Compl Date Filter", '>%1', CompleteItemRequestDateFilter);

        // Set Visibilities for Cues
        WhseRcptVisible := BETFNMobStoremanagerSetup."Show Warehouse Receipt tiles";
        TransOrdsVisible := BETFNMobStoremanagerSetup."Show Transfer Order tiles";
        ScanChecksWRVisible := BETFNMobStoremanagerSetup."Show Scan Check WR tiles";
        ScanChecksTOVisible := BETFNMobStoremanagerSetup."Show Scan Check TO tiles";
        ItemRequestVisible := BETFNMobStoremanagerSetup."Show Item Request tiles";
        RestackingVisible := BETFNMobStoremanagerSetup."Show Restacking tiles";
        PullbackVisible := BETFNMobStoremanagerSetup."Show Pull Back tiles";
        PriceMgtVisible := BETFNMobStoremanagerSetup."Show Price Mgt tiles";
        PrintJobsVisible := BETFNMobStoremanagerSetup."Show Print Jobs tiles";
        MultiChannelVisible := BETFNMobStoremanagerSetup."Show Multi-Channel tiles";

        // [price-management]
#pragma warning disable AL0432
        UsePriceNotifEntry := BETFNFashionSetup."Use Price Notif. Entry";
#pragma warning restore AL0432

        // CentralLocationFilter := BETFNFashionSetup."Central Warehouse Retail";
        // Rec.SetFilter("Central Location Filter", CentralLocationFilter); 
        // Rec.SetFilter("Other Location Filter", '<>' + CentralLocationFilter);
        // Rec.SetFilter("Replenishment Filter", ReplenishmentFilter); 
    end;

    local procedure CreateNotification(NotificationMsg: Text)
    var
        MyNotification: Notification;
    begin
        MyNotification.Message := StrSubstNo(NotificationMsg);
        MyNotification.Scope := NotificationScope::LocalScope;
        MyNotification.Send();
    end;
}