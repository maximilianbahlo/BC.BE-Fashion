/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5232590 "BET FN Mobile Storemanager RC"
{
    PageType = RoleCenter;
    UsageCategory = None;

    layout
    {
        area(RoleCenter)
        {
            part("BET FN Mobile Storemngr Activs"; "BET FN Mobile Storemngr Activs")
            {
                ApplicationArea = All;
            }
            part("BET FN Mobile Storemngr Act2"; "BET FN Mobile Storemngr Act2")
            {
                ApplicationArea = All;
            }
            part("BET FN Loc. Sale Qty. per Mth."; "BET FN Loc. Sale Qty. per Mth.")
            {
                ApplicationArea = All;
            }
            part("Help And Chart Wrapper"; "Help And Chart Wrapper")
            {
                ApplicationArea = All;
                AccessByPermission = TableData "Acc. Schedule Name" = R;
                Caption = 'Key Performance Indicators';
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
        }
    }

    actions
    {
        area(Embedding)
        {
            action("Items")
            {
                ApplicationArea = All;
                Caption = 'Items';
                ToolTip = 'Opens the item list.';
                RunObject = Page "Item List";
                RunPageMode = View;
            }
            action("Item Requests")
            {
                ApplicationArea = All;
                Caption = 'Item Requests';
                ToolTip = 'Opens the item request list.';
                RunObject = Page "BET FN Item Requests";
                RunPageMode = View;
            }
            action("Contacts")
            {
                ApplicationArea = All;
                Caption = 'Contacts';
                ToolTip = 'Opens the contact list.';
                RunObject = Page "Contact List";
                RunPageLink = "Type" = CONST(Person),
                            "Contact Business Relation" = CONST(Customer);
                RunPageMode = View;
            }
            action("Customers")
            {
                ApplicationArea = All;
                Caption = 'Customers';
                ToolTip = 'Opens the customer list.';
                RunObject = Page "Customer List";
                RunPageMode = View;
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                RunObject = Page "Sales Order List";
                RunPageMode = Edit;
            }
            action(Shops)
            {
                ApplicationArea = All;
                Caption = 'Shops';
                RunObject = Page "Location List";
                RunPageLink = "BET FN Shop" = CONST(true),
                              "BET FN Active" = CONST(true);
                ToolTip = 'Shops';
            }
            action("Price Management Locations")
            {
                ApplicationArea = All;
                Caption = 'Price Management Locations';
                RunObject = Page "BET FN Price Mgt Locs";
                ToolTip = 'Price Management Locations';
            }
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
            action(PriceManagement)
            {
                ApplicationArea = All;
                Caption = 'Price Managements';
                RunObject = Page "BET FN Price Mgt List";
                ToolTip = 'Price Managements';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Price Management2';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
            }
            action("Price Management2")
            {
                ApplicationArea = All;
                Caption = 'Price Managements';
                ToolTip = 'Price Managements.';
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
        area(Processing)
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
            group(Information)
            {
                Caption = 'Information';
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Matrix';
                    Image = ItemTrackingLines;
                    RunObject = Page "BET FN Mobile Inventory Matrix";
                    ToolTip = 'Inventory Matrix';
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
                action("Customer Search")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Search';
                    Image = Find;
                    RunObject = Page "BET FN Document Search Fashion";
                    ToolTip = 'Customer Search';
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
            }

        }

    }
}