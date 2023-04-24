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
        area(content)
        {
            cuegroup("Warehouse Receipts")
            {
                Caption = 'Warehouse Receipts';
                Visible = WhseRcptVisible;
                field("Whse. Rcpts. All"; Rec."Whse. Rcpts. All")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of warehouse receipts for your shop (location).';
                    DrillDownPageID = "BET FN Mobile Whse Receipts";
                    Image = Receipt;
                    StyleExpr = StyleTest;
                }
                field("Whse. Rcpt. from Purch. Orders"; Rec."Whse. Rcpt. from Purch. Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of warehouse receipts created from purchase orders for your shop (location).';
                    DrillDownPageID = "BET FN Mobile Whse Receipts";
                    Image = Receipt;
                }
                field("Whse. Rcpt. from Trans. Orders"; Rec."Whse. Rcpt. from Trans. Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of warehouse receipts created from transfer orders for your shop (location).';
                    DrillDownPageID = "BET FN Mobile Whse Receipts";
                    Image = Receipt;
                }
                field("Whse. Rcpt. from Item Requests"; Rec."Whse. Rcpt. from Item Requests")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of warehouse receipts created from item requests for your shop (location).';
                    DrillDownPageID = "BET FN Mobile Whse Receipts";
                    Image = Receipt;
                }
            }
            cuegroup("Scan Documents (Warehouse Receipt)")
            {
                Caption = 'Scan Documents (Warehouse Receipt)';
                Visible = ScanChecksWRVisible;
                field("Scan Checks WR All"; Rec."Scan Checks WR All")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents for your shop (location). The scan documents are based on a warehouse receipt.';
                    DrillDownPageID = "BET FN Scan Check List";
                    Image = Receipt;
                    StyleExpr = StyleTest;
                }
                field("Scan Checks WR from PurchOrd"; Rec."Scan Checks WR from PurchOrd")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents for your shop (location). The scan documents are based on a warehouse receipt for a purchase order.';
                    DrillDownPageID = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks WR from TransOrd"; Rec."Scan Checks WR from TransOrd")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents for your shop (location). The scan documents are based on a warehouse receipt for a transfer order';
                    DrillDownPageID = "BET FN Scan Check List";
                    Image = Receipt;
                }
                field("Scan Checks WR from Item Rqst"; Rec."Scan Checks WR from Item Rqst")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents for your shop (location). The scan documents are based on a warehouse receipt for a transfer order. The transfer order has been created by an item request.';
                    DrillDownPageID = "BET FN Scan Check List";
                    Image = Receipt;
                }
            }
            cuegroup("Transfer Orders")
            {
                Caption = 'Transfer Orders';
                Visible = TransOrdsVisible;
                field("Transfer Orders to Location"; Rec."Transfer Orders to Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of transfer orders for your shop (location).';
                    DrillDownPageID = "Transfer Orders";
                    Image = Receipt;
                    StyleExpr = StyleTest;
                }
                field("Trans. Ords. from Item Requests"; Rec."Trans. Ords. from Item Rqsts")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of transfer orders for your shop (location).';
                    DrillDownPageID = "Transfer Orders";
                    Image = Receipt;
                }
            }
            cuegroup("Scan Documents (Transfer Order)")
            {
                Caption = 'Scan Documents (Transfer Order)';
                Visible = ScanChecksTOVisible;
                field("Scan Checks TO All"; Rec."Scan Checks TO All")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents for your shop (location). The scan documents are based on a transfer order.';
                    DrillDownPageID = "BET FN Scan Check List";
                    Image = Receipt;
                    StyleExpr = StyleTest;
                }
                field("Scan Checks TO from Item Rqst"; Rec."Scan Checks TO from Item Rqst")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of scan documents created from an item requests for your shop (location). The scan documents are based on a transfer order. The transfer order has been created by an item request.';
                    DrillDownPageID = "BET FN Scan Check List";
                    Image = Receipt;
                }
            }
            group(Restacking)
            {
                cuegroup(Restackings)
                {
                    Caption = 'Restackings';
                    field("Rest. No of L Scan not starte"; Rec."Rest. No of L Scan not starte")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies no. of open restackings.';
                        Image = Document;
                    }
                    field("Rest. No of L Scan start nfin"; Rec."Rest. No of L Scan start nfin")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the no. of restackings in progress.';
                        Image = Time;
                    }
                    field("Rest. No of L Scan finished"; Rec."Rest. No of L Scan finished")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the no. of completed restackings.';
                        Image = Checklist;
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

            group(Pullback)
            {
                cuegroup(Pullbacks)
                {
                    Caption = 'Pull Backs';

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
            cuegroup("Item Request")
            {
                Caption = 'Item Requests';
                field("Requested Items"; Rec."Item Request To Ship")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of released transfer orders with an outstanding quantity for an item request.';
                    DrillDownPageID = "Transfer Orders";
                    Visible = not TabletClientUsed;
                    Image = Message;
                }
                field("Requested Items Tablet"; Rec."Item Request To Ship")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of released transfer orders with an outstanding quantity for an item request.';
                    DrillDownPageID = "BET FN Mobile Transfer Orders";
                    Visible = TabletClientUsed;
                    Image = Message;
                }
                field("Rejected Items"; Rec."Rejected Items")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of rejected item requests.';
                    DrillDownPageID = "BET FN Rejected Items";
                    Image = Info;
                }
            }
            cuegroup("Price Management")
            {
                Caption = 'Price Management';
                field("Price Management - Open"; Rec."Price Management - Open")
                {
                    ApplicationArea = All;
                    Visible = not UsePriceNotifEntry;
                    Tooltip = 'Specifies how many price managements are open.';
                    DrillDownPageID = "BET FN Price Mgt";
                }
                field("Price Management Completed"; Rec."Price Management Completed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies how many price managements are completed.';
                    DrillDownPageID = "BET FN Price Mgt";
                    Visible = not UsePriceNotifEntry;
                }
                field("Price Notifications - Open"; Rec."Open Price Notifications")
                {
                    ApplicationArea = All;
                    Caption = 'Price Notifications - Open';
                    Tooltip = 'Specifies the no. of open price notifications.';
                    Visible = UsePriceNotifEntry;
                    Image = Document;

                    trigger OnDrillDown()
                    var
                        BETFNPriceNotifWorksheet: Page "BET FN Price Notif. Worksheet";
                    begin
                        BETFNPriceNotifWorksheet.SetLocationFilter(LocationFilterGlobal);
                        BETFNPriceNotifWorksheet.SetStatusFilter(Enum::"BET FN Price Mgt Status"::Open);
                    end;
                }
                field("Price Notifications - Completed"; Rec."Completed Price Notifications")
                {
                    ApplicationArea = All;
                    Caption = 'Price Notifications - Completed';
                    Tooltip = 'Specifies the no. of completed price notifications.';
                    Visible = UsePriceNotifEntry;
                    Image = Checklist;

                    trigger OnDrillDown()
                    var
                        BETFNPriceNotifWorksheet: Page "BET FN Price Notif. Worksheet";
                    begin
                        BETFNPriceNotifWorksheet.SetLocationFilter(LocationFilterGlobal);
                        BETFNPriceNotifWorksheet.SetStatusFilter(Enum::"BET FN Price Mgt Status"::Completed);
                    end;
                }
            }
            cuegroup("Item")
            {
                Caption = 'Item';
                Visible = false;
                actions
                {
                    action("Item Information")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Information';
                        ToolTip = 'Let''s you scan a barcode and shows you available information for that item variant.';
                        Image = TileInfo;
                        RunObject = Page "BET FN Mobile Item Inf Scn";
                    }
                    action("Item Search")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Search';
                        ToolTip = 'Open the item search';
                        Image = TileInfo;
                        RunObject = Page "BET FN Item Search Mobile";
                    }
                }
            }
            cuegroup("Documents")
            {
                Caption = 'Documents';
                Visible = false;
                actions
                {
                    action("Create New Transfer Order")
                    {
                        ApplicationArea = All;
                        Caption = 'New Transfer Order';
                        ToolTip = 'Creates a new transfer order in order to perform a manual transfer.';
                        Image = TileNew;
                        RunObject = Page "BET FN Mobile Transfer Order";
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
                            BETFNFashionSetup: Record "BET FN Fashion Setup";
                            BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
                            BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
                            Location: Record Location;
                            UserSetup: Record "User Setup";
                            BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                            BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
                            BETFNLabelPrintJob: Page "BET FN Label Print Job";
                            SalesCode: Code[20];
                        begin
                            if LocationFilter <> '' then
                                if Location.Get(LocationFilter) then
                                    SalesCode := Location."BET FN Location Price Group";

                            if SalesCode = '' then begin
                                BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
                                SalesCode := BETFNFashionSetup."Retail Price Group";
                            end;

                            BETFNMobStoremanagerSetup.Get();
                            UserSetup.Get(UserId);

                            BETFNLabelPrintJobMgt.CreateLabelPrintJobHeader(BETFNLabelPrintJobHeader, 0, 0, '', BETFNMobStoremanagerSetup."Default Label Type", UserSetup."BET FN Default Printer Name", Location.Code, '',
              BETFNLabelPrintJobHeader."Sales Type"::"Customer Price Group", SalesCode, WorkDate());

                            BETFNLabelPrintJob.SetTableView(BETFNLabelPrintJobHeader);
                            BETFNLabelPrintJob.SetRecord(BETFNLabelPrintJobHeader);
                            BETFNLabelPrintJob.Run();
                        end;
                    }
                }
            }
            cuegroup("Contact")
            {
                Caption = 'Contacts';
                Visible = false;
                actions
                {
                    action("Customer Search")
                    {
                        ApplicationArea = All;
                        Caption = 'Customer Search';
                        ToolTip = 'Search a contact or customer.';
                        Image = TileInfo;
                        RunObject = Page "BET FN Customer Search";
                    }
                    action("Create Contact")
                    {
                        ApplicationArea = All;
                        Caption = 'New Customer';
                        ToolTip = 'Creates a new contact.';
                        Image = TileNew;
                        RunObject = Page "BET FN Mobile Contact Creation";
                        RunPageMode = Create;
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Set Up Cues")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Set Up Cues';
                Image = Setup;
                ToolTip = 'Set Up Cues';

                trigger OnAction()
                var
                    CuesAndKPIs_LC: Codeunit "Cues And KPIs";
                    CueRecordRef_L: RecordRef;
                begin
                    CueRecordRef_L.GetTable(Rec);
                    CuesAndKPIs_LC.OpenCustomizePageForCurrentUser(CueRecordRef_L.Number());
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
        SetStyleOnCues();
    end;

    protected var
        LocationFilter: Text;
        CentralLocationFilter: Text;
        LocationFilterGlobal: Code[10];
        UsePriceNotifEntry: Boolean;
        TabletClientUsed: Boolean;
        StyleTest: Text;
        WhseRcptVisible: Boolean;
        TransOrdsVisible: Boolean;
        ScanChecksWRVisible: Boolean;
        ScanChecksTOVisible: Boolean;

    procedure GetFilterValues()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
        BETFNWMSMgtFunctions: Codeunit "BET FN WMS Mgt Functions";
        PullBacksComplDateFilter, RestackingComplDateFilter : Date;
        PriceMgtComplDateFilter, RejectionDateFilter : DateTime;
        ReplenishmentFilter: Text;
        MissingWhseEmployMsg: Label 'Default location could not be found for user %1. Please define a default location in the warehouse employee list.', Comment = '%1';
        MissingSetupMsg: Label '%1 is missing.', Comment = '%1';
    begin
        LocationFilter := BETFNPackageScanMgt.GetDefaultLocation(UserId(), false);

        if LocationFilter = '' then begin
            CreateNotification(StrSubstNo(MissingWhseEmployMsg, UserId()));
        end;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if not BETFNItemRequestSetup.Get() then begin
            CreateNotification(StrSubstNo(MissingSetupMsg, BETFNItemRequestSetup.TableCaption()));
        end;
        if not BETFNMobStoremanagerSetup.Get() then begin
            CreateNotification(StrSubstNo(MissingSetupMsg, BETFNMobStoremanagerSetup.TableCaption()));
        end;

        CentralLocationFilter := BETFNFashionSetup."Central Warehouse Retail";
        ReplenishmentFilter := Format(Database::"BET FN Replenishment Header");
        RejectionDateFilter := CreateDateTime(CalcDate(BETFNMobStoremanagerSetup."Rejected Items Date Formula", WorkDate()), 0T);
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

        WhseRcptVisible := BETFNMobStoremanagerSetup."Show Warehouse Receipt tiles";
        TransOrdsVisible := BETFNMobStoremanagerSetup."Show Transfer Order tiles";
        ScanChecksWRVisible := BETFNMobStoremanagerSetup."Show Scan Check WR tiles";
        ScanChecksTOVisible := BETFNMobStoremanagerSetup."Show Scan Check TO tiles";

        // [price-management]
        UsePriceNotifEntry := BETFNFashionSetup."Use Price Notif. Entry";

        // [tablet client]
        if CurrentClientType() = ClientType::Tablet then
            TabletClientUsed := true
        else
            TabletClientUsed := false;
    end;

    local procedure CreateNotification(NotificationMsg: Text)
    var
        MyNotification: Notification;
    begin
        MyNotification.Message := StrSubstNo(NotificationMsg);
        MyNotification.Scope := NotificationScope::LocalScope;
        MyNotification.Send();
    end;

    local procedure SetStyleOnCues()
    begin
        if Rec."Whse. Rcpts. All" > 10 then
            StyleTest := 'Ambiguous';
    end;
}