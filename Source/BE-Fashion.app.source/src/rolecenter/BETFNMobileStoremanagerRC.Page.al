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
                Visible = false;
            }
            action("Item Requests")
            {
                ApplicationArea = All;
                Caption = 'Item Requests';
                ToolTip = 'Opens the item request list.';
                RunObject = Page "BET FN Item Requests";
                RunPageMode = View;
                Visible = false;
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
                Visible = false;
            }
            action("Customers")
            {
                ApplicationArea = All;
                Caption = 'Customers';
                ToolTip = 'Opens the customer list.';
                RunObject = Page "Customer List";
                RunPageMode = View;
                Visible = false;
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                RunObject = Page "Sales Order List";
                RunPageMode = Edit;
                Visible = false;
            }
            action(Shops)
            {
                ApplicationArea = All;
                Caption = 'Shops';
                ToolTip = 'Shops';
                RunObject = Page "Location List";
                RunPageLink = "BET FN Shop" = CONST(true),
                              "BET FN Active" = CONST(true);
                Visible = false;
            }
            action("Price Management Locations")
            {
                ApplicationArea = All;
                Caption = 'Price Management Locations';
                ToolTip = 'Price Management Locations';
                RunObject = Page "BET FN Price Mgt Locs";
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending -  action field will be removed in future updates';
                ObsoleteTag = '22.2';
            }
            action("Price Notification Worksheet")
            {
                ApplicationArea = All;
                Caption = 'Price Notification Worksheet';
                RunObject = Page "BET FN Price Notif. Worksheet";
                ToolTip = 'Price Notification Worksheet';
                Visible = false;
            }
            action(RestackingRequests)
            {
                ApplicationArea = All;
                Caption = 'Restacking Requests';
                ToolTip = 'Restacking Requests.';
                RunObject = Page "BET FN Restacking Scan Reqs.";
                Visible = false;
            }
            action(PullBackRequests)
            {
                ApplicationArea = All;
                Caption = 'Pull Back Requests';
                ToolTip = 'Pull Back Requests.';
                RunObject = Page "BET FN Pull Back Scan Req.s";
                Visible = false;
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                ToolTip = 'Label Print Jobs';
                RunObject = Page "BET FN Label Print Jobs";
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending -  action will be replaced by cue "Label Print Jobs"';
                ObsoleteTag = '22.2';

            }
            action(PriceManagement)
            {
                ApplicationArea = All;
                Caption = 'Price Managements';
                ToolTip = 'Price Managements';
                RunObject = Page "BET FN Price Mgt List";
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
                Visible = false;
            }
            action(Campaigns)
            {
                ApplicationArea = All;
                Caption = 'Campaigns';
                ToolTip = 'Campaigns';
                RunObject = Page "Campaign List";
                Visible = false;
            }
            action(Segments)
            {
                ApplicationArea = All;
                Caption = 'Segments';
                ToolTip = 'Segments';
                Image = Segment;
                RunObject = Page "Segment List";
                Visible = false;
            }
            action(Salespeople)
            {
                ApplicationArea = All;
                Caption = 'Salespeople';
                ToolTip = 'Salespeople';
                Image = ExportSalesPerson;
                RunObject = Page "Salespersons/Purchasers";
                Visible = false;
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
                    ToolTip = 'Replenishment Document';
                    Image = NewDocument;
                    RunObject = Page "BET FN Replenishment";
                    RunPageMode = Create;
                    Visible = false;
                    Enabled = false;

                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending - action will be removed in future updates';
                    ObsoleteTag = '22.2';
                }
                action("Transfer Order")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Order';
                    ToolTip = 'Transfer Order';
                    Image = NewTransferOrder;
                    RunObject = Page "Transfer Order";
                    RunPageMode = Create;
                    Visible = false;
                    Enabled = false;

                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending - action will be removed in future updates';
                    ObsoleteTag = '22.2';
                }
                action("Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Price Management';
                    ToolTip = 'Price Management';
                    Image = NewDocument;
                    RunObject = Page "BET FN Price Mgt";
                    RunPageMode = Create;
                    Visible = false;
                    Enabled = false;

                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending - action will be removed in future updates';
                    ObsoleteTag = '22.2';
                }
            }
            group(Information)
            {
                Caption = 'Information';
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Matrix';
                    ToolTip = 'Inventory Matrix';
                    Image = ShowMatrix;
                    RunObject = Page "BET FN Mobile Inventory Matrix";
                    Visible = false;
                    Enabled = false;

                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending - action will be removed in future updates';
                    ObsoleteTag = '22.2';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    ToolTip = 'Item Search';
                    Image = Item;
                    RunObject = Page "BET FN Item Search Mobile";
                    Visible = false;
                    Enabled = false;

                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending - action will be removed in future updates';
                    ObsoleteTag = '22.2';
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    ToolTip = 'Document Search';
                    Image = Find;
                    RunObject = Page "BET FN Document Search Fashion";
                    Visible = false;
                    Enabled = false;

                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending - action will be removed in future updates';
                    ObsoleteTag = '22.2';
                }
                action("Customer Search")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Search';
                    ToolTip = 'Customer Search';
                    Image = Find;
                    RunObject = Page "BET FN Customer Search";

                    Visible = false;
                    Enabled = false;

                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending - action will be removed in future updates';
                    ObsoleteTag = '22.2';
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = ViewPostedOrder;
                action("Posted Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Receipts';
                    ToolTip = 'Posted Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending -  action field will be removed in future updates';
                    ObsoleteTag = '22.2';
                }
                action("Posted Transfer Shipments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Posted Transfer Shipments';
                    Caption = 'Posted Transfer Shipments';
                    Image = PostedShipment;
                    RunObject = Page "Posted Transfer Shipments";
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending -  action field will be removed in future updates';
                    ObsoleteTag = '22.2';
                }
                action("Posted Transfer Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    ToolTip = 'Posted Transfer Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Transfer Receipts";
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending -  action field will be removed in future updates';
                    ObsoleteTag = '22.2';
                }
                action("Posted Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Price Management';
                    ToolTip = 'Posted Price Management';
                    Image = PostedPayment;
                    RunObject = Page "BET FN Posted Price Mgt Lt";
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending -  action field will be removed in future updates';
                    ObsoleteTag = '22.2';
                }
            }

        }
    }
}