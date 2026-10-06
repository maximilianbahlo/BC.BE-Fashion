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
    Extensible = true;
    Permissions = tabledata "BET FN Item Request Setup" = r,
        tabledata "BET FN Mob Storemanager Setup" = r;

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
                    DrillDownPageId = "BET FN Mobile Whse Receipts";
                    Image = Receipt;
                }
                field("Whse. Rcpt. from Purch. Orders"; Rec."Whse. Rcpt. from Purch. Orders")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Mobile Whse Receipts";
                    Image = Receipt;
                }
                field("Whse. Rcpt. from Trans. Orders"; Rec."Whse. Rcpt. from Trans. Orders")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Mobile Whse Receipts";
                    Image = Receipt;
                }
                field("Whse. Rcpt. from Item Requests"; Rec."Whse. Rcpt. from Item Requests")
                {
                    ApplicationArea = All;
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
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks WR from PurchOrd"; Rec."Scan Checks WR from PurchOrd")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks WR from TransOrd"; Rec."Scan Checks WR from TransOrd")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks WR from Item Rqst"; Rec."Scan Checks WR from Item Rqst")
                {
                    ApplicationArea = All;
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
                    DrillDownPageId = "BET FN Mobile Transfer Orders";
                    Image = Receipt;
                }
                field("Transfer Orders to Location"; Rec."Transfer Orders to Location")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Mobile Transfer Orders";
                    Image = Receipt;
                }
                field("Trans. Ords. from Item Requests"; Rec."Trans. Ords. from Item Rqsts")
                {
                    ApplicationArea = All;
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
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks TO All Receive"; Rec."Scan Checks TO All Receive")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks TO from Item Rqst"; Rec."Scan Checks TO from Item Rqst")
                {
                    ApplicationArea = All;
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
                    DrillDownPageId = "BET FN Item Requests";
                    Image = Document;
                }
                field("Requested Items"; Rec."Item Request To Ship")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Mobile Transfer Orders";
                    Image = Message;
                }
                field("Requested Items Receive"; Rec."Item Request To Receive")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Mobile Transfer Orders";
                    Image = Receipt;
                }
                field("Rejected Items"; Rec."Rejected Items")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Rejected Items";
                    Image = Info;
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
                    Image = Document;
                }
                field("Rest. No of L Scan start nfin"; Rec."Rest. No of L Scan start nfin")
                {
                    ApplicationArea = All;
                    Image = Time;
                }
                field("Rest. No of L Scan finished"; Rec."Rest. No of L Scan finished")
                {
                    ApplicationArea = All;
                    Image = Checklist;
                }
            }

            #endregion [restacking]

            #region [pullback]

            cuegroup(Pullbacks)
            {
                Caption = 'Pull Backs';
                Visible = PullbackVisible;

                field("No. of Loc. Scan not started"; Rec."No. of Loc. Scan not started")
                {
                    ApplicationArea = All;
                    Image = Document;
                }
                field("No. of Loc. Scan startnot fin"; Rec."No. of Loc. Scan startnot fin")
                {
                    ApplicationArea = All;
                    Image = Time;
                }
                field("No. of Loc. Scan finished"; Rec."No. of Loc. Scan finished")
                {
                    ApplicationArea = All;
                    Image = Checklist;
                }
            }
            #endregion [pullback]

            cuegroup("Price Management")
            {
                Caption = 'Price Management';
                Visible = PriceMgtVisible;
                field("Price Management - Open"; Rec."Price Management - Open")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#40011 Pending removal - not used anymore (will be removed on version 29)';
                    ObsoleteTag = '26.5';
                    DrillDownPageId = "BET FN Price Mgt";
                }
                field("Price Management Completed"; Rec."Price Management Completed")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Price Mgt";
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#40011 Pending removal - not used anymore (will be removed on version 29)';
                    ObsoleteTag = '26.5';

                }
                field("Price Notifications - Open"; Rec."Open Price Notifications")
                {
                    ApplicationArea = All;
                    Caption = 'Price Notifications - Open';
                    Image = Document;

                    trigger OnDrillDown()
                    var
                        BETFNPriceNotifications: Page "BET FN Price Notifications";
                    begin
                        BETFNPriceNotifications.SetLocationFilter(CopyStr(LocationFilter, 1, 10));
                        BETFNPriceNotifications.SetReductionDateFilter(ReductionDateFilter);
                        BETFNPriceNotifications.SetStatusFilter(Enum::"BET FN Price Mgt Status"::Open);
                    end;
                }
                field("Price Notifications - Completed"; Rec."Completed Price Notifications")
                {
                    ApplicationArea = All;
                    Caption = 'Price Notifications - Completed';
                    Image = Checklist;

                    trigger OnDrillDown()
                    var
                        BETFNPriceNotifications: Page "BET FN Price Notifications";
                    begin
                        BETFNPriceNotifications.SetLocationFilter(CopyStr(LocationFilter, 1, 10));
                        BETFNPriceNotifications.SetStatusFilter(Enum::"BET FN Price Mgt Status"::Completed);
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
                    DrillDownPageId = "BET FN Label Print Jobs";
                    Image = Document;
                    Editable = false;
                }
                field("Label Print Jobs - Released"; Rec."Label Print Jobs - Released")
                {
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                }
                field("Store Deliveries to be Claimed"; Rec."Packages to be Claimed")
                {
                    DrillDownPageId = "BET FN Package Archive List";
                    Caption = 'Store Deliveries to be Claimed';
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
        TransOrdsVisible: Boolean;
        [Obsolete('#40011 Pending removal - not used anymore (will be removed on version 29)', '26.5')]
#pragma warning disable AA0137
        UsePriceNotifEntry: Boolean;
#pragma warning restore AA0137
        WhseRcptVisible: Boolean;
        LocationFilter: Text;
        ReductionDateFilter: Text;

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
        IsTabletClient := BETFNMobileStoremanagerMgt.CheckTabletClient();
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
        ReductionDateFilter := StrSubstNo('<=%1', WorkDate());

        // Set Date Filter for Completed Cues
        Rec.SetFilter("Location Filter", LocationFilter);

        Rec.SetFilter("Rejection Date Filter", '>%1', RejectionDateFilter);
        Rec.SetFilter("Price Mgt Compl Date Filter", '>%1', PriceMgtComplDateFilter);
        Rec.SetFilter("Pull Backs Compl Date Filter", '>%1', PullBacksComplDateFilter);
        Rec.SetFilter("Restacking Compl Date Filter", '>%1', RestackingComplDateFilter);
        Rec.SetFilter("ItemRequest Compl Date Filter", '>%1', CompleteItemRequestDateFilter);
        Rec.SetFilter("Reduction Date Filter", ReductionDateFilter);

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
    end;

    local procedure CreateNotification(NotificationMsg: Text)
    var
        MyNotification: Notification;
    begin
        MyNotification.Message(StrSubstNo(NotificationMsg));
        MyNotification.Scope(NotificationScope::LocalScope);
        MyNotification.Send();
    end;
}