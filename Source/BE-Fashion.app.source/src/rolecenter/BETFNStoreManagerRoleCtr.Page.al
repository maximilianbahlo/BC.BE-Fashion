/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232600 "BET FN Store Manager Role Ctr"
{
    // #347 BEDAV FL 01.12.16 - Kontrollzeilen
    // 
    // BEDAV YB 22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" eingefügt
    // beterna KWE 10.07.19 - Action Nachsortierbelege entfernt

    Caption = 'Store Manager Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            part("BET FN Store Manager Activs"; "BET FN Store Manager Activs")
            {
                ApplicationArea = All;
            }
            part("BET FN Store Act. Requests"; "BET FN Store Act. Requests")
            {
                ApplicationArea = All;
            }
            part("BET FN Package Scan Activities"; "BET FN Package Scan Activities")
            {
                ApplicationArea = All;
            }
            part("BET FN Click Collect Activs"; "BET FN Click Collect Activs")
            {
                ApplicationArea = All;
            }
            part("My Vendors"; "My Vendors")
            {
                ApplicationArea = All;
            }
            part("My Items"; "My Items")
            {
                ApplicationArea = All;
            }
            part("Report Inbox Part"; "Report Inbox Part")
            {
                ApplicationArea = All;
            }
            part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
            {
                ApplicationArea = Basic, Suite;
            }
            part("Power BI Report Spinner Part"; "Power BI Report Spinner Part")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by PowerBIEmbeddedReportPart';
                Visible = false;
                ObsoleteTag = '21.0';
            }
            part(Control5079241; "Generic Chart")
            {
                ApplicationArea = All;
                AccessByPermission = TableData "Acc. Schedule Name" = R;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by BusinessPerformance';
                Visible = false;
                ObsoleteTag = '22.5';
            }
            part(BusinessPerformance; "Help And Chart Wrapper")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(New)
            {
                Caption = 'New';
                action("Replenishment Document")
                {
                    ApplicationArea = All;
                    Caption = 'Replenishment Document';
                    Image = NewDocument;
                    RunObject = Page "BET FN Replenishment";
                    RunPageMode = Create;
                    ToolTip = 'Replenishment Document';
                }
                action("Transfer Order")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Order';
                    Image = NewTransferOrder;
                    RunObject = Page "Transfer Order";
                    RunPageMode = Create;
                    ToolTip = 'Transfer Order';
                }
                action("Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Price Management';
                    Image = NewDocument;
                    RunObject = Page "BET FN Price Mgt";
                    RunPageMode = Create;
                    ToolTip = 'Price Management';
                }
            }
            group(Tasks)
            {
                Caption = 'Tasks';
                action("Sales per Location an Period")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location an Period';
                    Image = Sales;
                    RunObject = Page "BET FN Sales Per Loc And Prd";
                    ToolTip = 'Sales per Location an Period';
                }
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items by colours and sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "BET FN Inventory Matrix";
                    ToolTip = 'Items by colours and sizes';
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "BET FN Advanced Inventory Info";
                    ToolTip = 'Advanced Inventory Information';
                }
                action("Item Availibilitymatrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availibility Matrix';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Item Availability Mtx";
                    Tooltip = 'View the availability for an item.';
                }
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                    ToolTip = 'Wholesale Availibility';
                }
                action("Purchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Purchase Ord Stats Fltr";
                    ToolTip = 'Purchase Order Statistic';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "BET FN Item Search";
                    ToolTip = 'Item Search';
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    Image = Find;
                    RunObject = Page "BET FN Document Search Fashion";
                    ToolTip = 'Document Search';
                }
            }
        }
        area(embedding)
        {
            action("Control Lines WWS")
            {
                ApplicationArea = All;
                Caption = 'Control Lines WWS';
                RunObject = Page "BET FN Control Lines WWS";
                ToolTip = 'Control Lines WWS';
                Visible = false;
            }
            action(Stores)
            {
                ApplicationArea = All;
                Caption = 'Stores';
                RunObject = Page "Location List";
                ToolTip = 'Stores';
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
                ToolTip = 'Purchase Orders';
            }
            action(Transfers)
            {
                ApplicationArea = All;
                Caption = 'Transfers';
                RunObject = Page "Transfer Orders";
                ToolTip = 'Transfers';
            }
#pragma warning disable AL0432
            action("Price Management Locations")
            {
                ApplicationArea = All;
                Caption = 'Price Management Locations';
                RunObject = Page "BET FN Price Mgt Locs";
                ToolTip = 'Price Management Locations';
            }
#pragma warning restore AL0432
            action("Price Notification Worksheet")
            {
                ApplicationArea = All;
                Caption = 'Price Notification Worksheet';
                RunObject = Page "BET FN Price Notif. Worksheet";
                ToolTip = 'Price Notification Worksheet';
            }
            action(RestackingRequests)
            {
                ApplicationArea = All;
                Caption = 'Restacking Requests';
                RunObject = Page "BET FN Restacking Scan Reqs.";
                ToolTip = 'Restacking Requests.';
            }
            action(PullBackRequests)
            {
                ApplicationArea = All;
                Caption = 'Pull Back Requests';
                RunObject = Page "BET FN Pull Back Scan Req.s";
                ToolTip = 'Pull Back Requests.';
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = Page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs';
            }
            action(Action1119402010)
            {
                ApplicationArea = All;
                Caption = 'Price Management';
                RunObject = Page "BET FN Price Mgt List";
                ToolTip = 'Price Management';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Price Management2';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
            }
            action("Price Management2")
            {
                ApplicationArea = All;
                Caption = 'Price Management';
                ToolTip = 'Price Management.';
                RunObject = Page "BET FN Price Mgt List";
            }
            action(Campaigns)
            {
                ApplicationArea = All;
                Caption = 'Campaigns';
                RunObject = Page "Campaign List";
                ToolTip = 'Campaigns';
            }
            action(Segments)
            {
                ApplicationArea = All;
                Caption = 'Segments';
                Image = Segment;
                RunObject = Page "Segment List";
                ToolTip = 'Segments';
            }
            action(Salespeople)
            {
                ApplicationArea = All;
                Caption = 'Salespeople';
                Image = ExportSalesPerson;
                RunObject = Page "Salespersons/Purchasers";
                ToolTip = 'Salespeople';
            }
        }
        area(sections)
        {
            group("Master Datas")
            {
                Caption = 'Master Datas';
                Image = ReferenceData;
                action(Locations)
                {
                    ApplicationArea = All;
                    Caption = 'Locations';
                    RunObject = page "Location List";
                    ToolTip = 'Locations';
                }
                action(Vendors)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    RunObject = Page "Vendor List";
                    ToolTip = 'Vendors';
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    RunObject = Page "BET FN Label Type";
                    ToolTip = 'Label Types';
                }
                action(Models)
                {
                    ApplicationArea = All;
                    Caption = 'Models';
                    RunObject = Page "BET FN Model List";
                    ToolTip = 'Models';
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                    ToolTip = 'Posted Whse. Receipts';
                }
                action("Posted Transfer Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    RunObject = Page "Posted Transfer Shipments";
                    ToolTip = 'Posted Transfer Shipments';
                }
                action("Posted Transfer Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    RunObject = Page "Posted Transfer Receipts";
                    ToolTip = 'Posted Transfer Receipts';
                }
                action("Posted Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Price Management';
                    RunObject = Page "BET FN Posted Price Mgt Lt";
                    ToolTip = 'Posted Price Management';
                }
                action("Package Archive")
                {
                    ApplicationArea = All;
                    Caption = 'Package Archive';
                    RunObject = page "BET FN Package Archive List";
                    ToolTip = 'Package Archive';
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079208)
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    RunObject = Page "BET FN Control Lines WWS";
                    ToolTip = 'Control Lines WWS';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Control Lines WWS2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Control Lines WWS2")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    ToolTip = 'Control Lines WWS.';
                    RunObject = Page "BET FN Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    RunObject = Page "BET FN Control Lines EDI";
                    ToolTip = 'Control Lines EDI';
                }
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    RunObject = Page "BET FN Control Lines IC";
                    ToolTip = 'Control Lines IC';
                }
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    RunObject = Page "BET FN Control Lines Job Queue";
                    ToolTip = 'Control Lines NAS';
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    RunObject = Page "BET FN Control Lines Fico";
                    ToolTip = 'Control Lines FICO';
                }
                action("<Page Control Line Company Setup>")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                    ToolTip = 'Controll Line Company Setup';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Controll Line Company Setup';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Controll Line Company Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup.';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                }
            }

        }
    }
}

