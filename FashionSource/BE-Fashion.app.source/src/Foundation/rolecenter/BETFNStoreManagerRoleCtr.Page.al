/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232600 "BET FN Store Manager Role Ctr"
{
    // 

    Caption = 'Store Manager Role Center';
    PageType = RoleCenter;
    Extensible = true;

    layout
    {
        area(RoleCenter)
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
            part(BusinessPerformance; "Help And Chart Wrapper")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(New)
            {
                Caption = 'New';
                action("Replenishment Document")
                {
                    AccessByPermission = tabledata "BET FN Replenishment Header" = ri;
                    ApplicationArea = All;
                    Caption = 'Replenishment Document';
                    Image = NewDocument;
                    RunObject = page "BET FN Replenishment";
                    RunPageMode = Create;
                    ToolTip = 'Replenishment Document';
                }
                action("Transfer Order")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Order';
                    Image = NewTransferOrder;
                    RunObject = page "Transfer Order";
                    RunPageMode = Create;
                    ToolTip = 'Transfer Order';
                }
                action("Price Management")
                {
                    AccessByPermission = tabledata "BET FN Price Mgt Header" = ri;
                    ApplicationArea = All;
                    Caption = 'Price Management';
                    Image = NewDocument;
                    RunObject = page "BET FN Price Mgt";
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
                    RunObject = page "BET FN Sales Per Loc And Prd";
                    ToolTip = 'Sales per Location an Period';
                }
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Matrix';
                    Image = ItemTrackingLines;
                    RunObject = page "BET FN Inventory Matrix";
                    ToolTip = 'Inventory Matrix';
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = page "BET FN Advanced Invt Info";
                    ToolTip = 'Advanced Inventory Information';
                }
                action("Item Availibilitymatrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availibility Matrix';
                    Image = ItemAvailability;
                    RunObject = page "BET FN Item Availability Mtx";
                    ToolTip = 'View the availability for an item.';
                }
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = page "BET FN Whole Sale Availability";
                    ToolTip = 'Wholesale Availibility';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = page "BET FN Items Search";
                    ToolTip = 'Item Search';
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    Image = Find;
                    RunObject = page "BET FN Doc. Search Fashion";
                    ToolTip = 'Document Search';
                }
            }
        }
        area(Embedding)
        {
            action("Control Lines WWS")
            {
                AccessByPermission = tabledata "BET FN Control Line" = r;
                ApplicationArea = All;
                Caption = 'Control Lines WWS';
                RunObject = page "BET FN Control Lines WWS";
                ToolTip = 'Control Lines WWS';
                Visible = false;
            }
            action(Stores)
            {
                ApplicationArea = All;
                Caption = 'Stores';
                RunObject = page "Location List";
                ToolTip = 'Stores';
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                RunObject = page "Purchase Order List";
                ToolTip = 'Purchase Orders';
            }
            action(Transfers)
            {
                ApplicationArea = All;
                Caption = 'Transfers';
                RunObject = page "Transfer Orders";
                ToolTip = 'Transfers';
            }
            action("Price Notification Worksheet")
            {
                AccessByPermission = tabledata "BET FN Price Notif. Entry" = r;
                ApplicationArea = All;
                Caption = 'Price Notifications';
                RunObject = page "BET FN Price Notifications";
                ToolTip = 'Price Notifications';
            }
            action(RestackingRequests)
            {
                AccessByPermission = tabledata "BET FN Restacking Header" = r;
                ApplicationArea = All;
                Caption = 'Restacking Requests';
                RunObject = page "BET FN Restacking Scan Reqs.";
                ToolTip = 'Restacking Requests.';
            }
            action(PullBackRequests)
            {
                AccessByPermission = tabledata "BET FN Pull Back Header" = r;
                ApplicationArea = All;
                Caption = 'Pull Back Requests';
                RunObject = page "BET FN Pull Back Scan Req.s";
                ToolTip = 'Pull Back Requests.';
            }
            action("Label Print Jobs")
            {
                AccessByPermission = tabledata "BET FN Label Print Job Header" = r;
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs';
            }
            action("Price Management2")
            {
                AccessByPermission = tabledata "BET FN Price Mgt Header" = r;
                ApplicationArea = All;
                Caption = 'Price Management';
                ToolTip = 'Price Management.';
                RunObject = page "BET FN Price Mgt List";
            }
            action(Campaigns)
            {
                ApplicationArea = All;
                Caption = 'Campaigns';
                RunObject = page "Campaign List";
                ToolTip = 'Campaigns';
            }
            action(Segments)
            {
                ApplicationArea = All;
                Caption = 'Segments';
                Image = Segment;
                RunObject = page "Segment List";
                ToolTip = 'Segments';
            }
            action(Salespeople)
            {
                ApplicationArea = All;
                Caption = 'Salespeople';
                Image = ExportSalesPerson;
                RunObject = page "Salespersons/Purchasers";
                ToolTip = 'Salespeople';
            }
        }
        area(Sections)
        {
            group("Master Datas")
            {
                Caption = 'Master Data';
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
                    RunObject = page "Vendor List";
                    ToolTip = 'Vendors';
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    RunObject = page "BET FN Label Type";
                    ToolTip = 'Label Types';
                }
                action(Models)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Models';
                    RunObject = page "BET FN Model List";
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
                    RunObject = page "Posted Whse. Receipt List";
                    ToolTip = 'Posted Whse. Receipts';
                }
                action("Posted Transfer Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    RunObject = page "Posted Transfer Shipments";
                    ToolTip = 'Posted Transfer Shipments';
                }
                action("Posted Transfer Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    RunObject = page "Posted Transfer Receipts";
                    ToolTip = 'Posted Transfer Receipts';
                }
                action("Posted Price Management")
                {
                    AccessByPermission = tabledata "BET FN Price Mgt Header" = r;
                    ApplicationArea = All;
                    Caption = 'Posted Price Management';
                    RunObject = page "BET FN Posted Price Mgt Lt";
                    ToolTip = 'Posted Price Management';
                }
                action("Package Archive")
                {
                    AccessByPermission = tabledata "BET FN Package Header" = r;
                    ApplicationArea = All;
                    Caption = 'Package Archive';
                    RunObject = page "BET FN Package Archive List";
                    ToolTip = 'Package Archive';
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';

                action("Control Lines WWS2")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    ToolTip = 'Control Lines WWS.';
                    RunObject = page "BET FN Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    RunObject = page "BET FN Control Lines EDI";
                    ToolTip = 'Control Lines EDI';
                }
                action("Control Lines IC")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    RunObject = page "BET FN Control Lines IC";
                    ToolTip = 'Control Lines IC';
                }
                action("Control Lines NAS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    RunObject = page "BET FN Control Lines Job Queue";
                    ToolTip = 'Control Lines NAS';
                }
                action("Control Lines FICO")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    RunObject = page "BET FN Control Lines Fico";
                    ToolTip = 'Control Lines FICO';
                }
                action("Controll Line Company Setup")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup.';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                }
            }

        }
    }
}

