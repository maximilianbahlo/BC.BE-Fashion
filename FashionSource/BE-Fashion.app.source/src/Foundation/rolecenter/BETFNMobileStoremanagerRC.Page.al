/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5232590 "BET FN Mobile Storemanager RC"
{
    PageType = RoleCenter;
    UsageCategory = None;
    Extensible = true;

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
                AccessByPermission = tabledata "Acc. Schedule Name" = R;
                Caption = 'Key Performance Indicators';
            }
            part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }

    actions
    {
        area(Embedding)
        {
            action(Items)
            {
                ApplicationArea = All;
                Caption = 'Items';
                ToolTip = 'Opens the item list.';
                RunObject = page "Item List";
                RunPageMode = View;
                Visible = false;
            }
            action("Item Requests")
            {
                AccessByPermission = tabledata "BET FN Item Request Header" = R;
                ApplicationArea = All;
                Caption = 'Item Requests';
                ToolTip = 'Opens the item request list.';
                RunObject = page "BET FN Item Requests";
                RunPageMode = View;
                Visible = false;
            }
            action(Contacts)
            {
                ApplicationArea = All;
                Caption = 'Contacts';
                ToolTip = 'Opens the contact list.';
                RunObject = page "Contact List";
                RunPageLink = "Type" = const(Person),
                            "Contact Business Relation" = const(Customer);
                RunPageMode = View;
                Visible = false;
            }
            action(Customers)
            {
                ApplicationArea = All;
                Caption = 'Customers';
                ToolTip = 'Opens the customer list.';
                RunObject = page "Customer List";
                RunPageMode = View;
                Visible = false;
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                RunObject = page "Sales Order List";
                RunPageMode = Edit;
                Visible = false;
            }
            action(Shops)
            {
                ApplicationArea = All;
                Caption = 'Shops';
                ToolTip = 'Shops';
                RunObject = page "Location List";
                RunPageLink = "BET FN Shop" = const(true),
                              "BET FN Active" = const(true);
                Visible = false;
            }
            action("Price Notification Worksheet")
            {
                AccessByPermission = tabledata "BET FN Price Notif. Entry" = R;
                ApplicationArea = All;
                Caption = 'Price Notifications';
                RunObject = page "BET FN Price Notifications";
                ToolTip = 'Price Notifications';
                Visible = false;
            }
            action(RestackingRequests)
            {
                AccessByPermission = tabledata "BET FN Restacking Header" = R;
                ApplicationArea = All;
                Caption = 'Restacking Requests';
                ToolTip = 'Restacking Requests.';
                RunObject = page "BET FN Restacking Scan Reqs.";
                Visible = false;
            }
            action(PullBackRequests)
            {
                AccessByPermission = tabledata "BET FN Pull Back Header" = R;
                ApplicationArea = All;
                Caption = 'Pull Back Requests';
                ToolTip = 'Pull Back Requests.';
                RunObject = page "BET FN Pull Back Scan Req.s";
                Visible = false;
            }
            action("Price Management2")
            {
                AccessByPermission = tabledata "BET FN Price Mgt Header" = R;
                ApplicationArea = All;
                Caption = 'Price Managements';
                ToolTip = 'Price Managements.';
                RunObject = page "BET FN Price Mgt List";
                Visible = false;
            }
            action(Campaigns)
            {
                ApplicationArea = All;
                Caption = 'Campaigns';
                ToolTip = 'Campaigns';
                RunObject = page "Campaign List";
                Visible = false;
            }
            action(Segments)
            {
                ApplicationArea = All;
                Caption = 'Segments';
                ToolTip = 'Segments';
                Image = Segment;
                RunObject = page "Segment List";
                Visible = false;
            }
            action(Salespeople)
            {
                ApplicationArea = All;
                Caption = 'Salespeople';
                ToolTip = 'Salespeople';
                Image = ExportSalesPerson;
                RunObject = page "Salespersons/Purchasers";
                Visible = false;
            }
        }
        area(Processing)
        {
            group(New)
            {
                Caption = 'New';
                ObsoleteState = Pending;
                ObsoleteReason = '#37755 Pending - not needed anymore (29.0)';
                ObsoleteTag = '28.0';
            }
            group(Information)
            {
                Caption = 'Information';
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = ViewPostedOrder;
            }

        }
    }
}