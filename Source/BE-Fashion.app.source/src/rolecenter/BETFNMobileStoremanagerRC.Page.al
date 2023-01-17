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
            part("O365 Activities"; "BET FN Mobile Storemngr Activs")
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
                RunObject = Page "Sales Orders";
                RunPageMode = Edit;
            }
        }
    }
}