/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232601 "BET FN Sales Agent Role Center"
{
    // 

    Caption = 'Sales Agent Role Center';
    PageType = RoleCenter;
    Extensible = true;

    layout
    {
        area(RoleCenter)
        {
            part(Control1906034408; "BET FN Sales Agent Activities")
            {
                ApplicationArea = All;
            }
            part(Control1907692008; "My Customers")
            {
                ApplicationArea = All;
            }
            part(Control1905989608; "My Items")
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
                action(Customer)
                {
                    ApplicationArea = All;
                    Caption = 'Customer';
                    Image = NewCustomer;
                    RunObject = page "Customer Card";
                    RunPageMode = Create;
                    ToolTip = 'Customer';
                }
                action("Sales Order")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order';
                    Image = NewOrder;
                    RunObject = page "Sales Order";
                    RunPageMode = Create;
                    ToolTip = 'Sales Order';
                }
                action("New Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Invoices';
                    Image = NewSalesInvoice;
                    RunObject = page "Sales Invoice";
                    RunPageMode = Create;
                    ToolTip = 'Sales Invoices';
                }
                action("Sales Return Order")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Return Order';
                    Image = ReturnOrder;
                    RunObject = page "Sales Return Order";
                    RunPageMode = Create;
                    ToolTip = 'Sales Return Order';
                }
                action("Sales Credit Memo")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Credit Memo';
                    Image = NewDocument;
                    RunObject = page "Sales Credit Memo";
                    RunPageMode = Create;
                    ToolTip = 'Sales Credit Memo';
                }
            }
            group(Tasks)
            {
                Caption = 'Tasks';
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
                action("Sales Orders to Ship")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders to Ship';
                    Image = Statistics;
                    RunObject = page "BET FN Sales Ords Shp Stats";
                    ToolTip = 'Sales Orders to Ship';
                }
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = page "BET FN Availability List";
                    ToolTip = 'Availability';
                }
                action("Customer Structure List")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Structure List';
                    Image = Hierarchy;
                    RunObject = page "BET FN Customer Struct List";
                    ToolTip = 'Customer Structure List';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = page "BET FN Items Search";
                    ToolTip = 'Item Search';
                }
                action("Customer Search")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Search';
                    Image = Customer;
                    RunObject = page "BET FN Cust Search";
                    ToolTip = 'Customer Search';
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
            group(Administration)
            {
                Caption = 'Administration';
                action("Sales & Receivables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Sales & Receivables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = page "Sales & Receivables Setup";
                    ToolTip = 'Sales & Receivables Setup';
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = page "BET FN Fashion Setup";
                    ToolTip = 'BE-terna Fashion Setup';
                }
            }
            group(History)
            {
                Caption = 'History';
                action(Navigate)
                {
                    ApplicationArea = All;
                    Caption = 'Navigate';
                    Image = Navigate;
                    RunObject = page Navigate;
                    ToolTip = 'Navigate';
                }
            }
        }
        area(Reporting)
        {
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
            }
            action(Customer2)
            {
                ApplicationArea = All;
                Caption = 'Customer';
                ToolTip = 'Customer.';
                RunObject = page "Customer List";
            }
            action("Sales Quotes")
            {
                ApplicationArea = All;
                Caption = 'Sales Quotes';
                RunObject = page "Sales Quotes";
                ToolTip = 'Sales Quotes';
            }
            action("Blanket Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Blanket Sales Orders';
                RunObject = page "Blanket Sales Orders";
                ToolTip = 'Blanket Sales Orders';
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                RunObject = page "Sales Order List";
                ToolTip = 'Sales Orders';
            }
            action("Sales Invoices")
            {
                ApplicationArea = All;
                Caption = 'Sales Invoices';
                RunObject = page "Sales Invoice List";
                ToolTip = 'Sales Invoices';
            }
            action("Sales Return Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Return Orders';
                RunObject = page "Sales Return Order List";
                ToolTip = 'Sales Return Orders';
            }
            action("Sales Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Sales Credit Memos';
                RunObject = page "Sales Credit Memos";
                ToolTip = 'Sales Credit Memos';
            }
#pragma warning disable AL0432
            action("Commission Calculation List")
            {
                AccessByPermission = tabledata "BET FN Commission" = r;
                ApplicationArea = All;
                Caption = 'Commission Calculations';
                RunObject = page "BET FN Commission Calcu Lt";
                ToolTip = 'Commission Calculations';
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
            }
#pragma warning restore AL0432
            action("Correction Document List")
            {
                AccessByPermission = tabledata "BET FN Order Correction Header" = r;
                ApplicationArea = All;
                Caption = 'Correction Documents';
                RunObject = page "BET FN Order Correction List";
                ToolTip = 'Correction Documents';
            }
            action("Label Print Jobs")
            {
                AccessByPermission = tabledata "BET FN Label Print Job Header" = r;
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs';
            }
            action("Picking Proposals")
            {
                AccessByPermission = tabledata "BET FN Picking Proposal Header" = r;
                ApplicationArea = All;
                Caption = 'Picking Proposals';
                RunObject = page "BET FN Picking Proposal List";
                ToolTip = 'Picking Proposals';
            }
            action("Warehouse Shipment List")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                RunObject = page "Warehouse Shipment List";
                ToolTip = 'View the list of ongoing warehouse shipments.';
            }
            action("Quality Checks")
            {
                AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                ApplicationArea = All;
                Caption = 'Quality Checks';
                RunObject = page "BET FN Quality Checksum";
                ToolTip = 'Quality Checks';
            }
            action("Collective Invoice Lists")
            {
                AccessByPermission = tabledata "BET FN Collective Inv Lt Hdr" = r;
                ApplicationArea = All;
                Caption = 'Collective Invoice Lists';
                RunObject = page "BET FN Collective Inv Lt Lt";
                ToolTip = 'Collective Invoice Lists';
            }
            action(Models)
            {
                AccessByPermission = tabledata "BET FN PDM Setup" = r;
                ApplicationArea = All;
                Caption = 'Models';
                RunObject = page "BET FN Model List";
                ToolTip = 'Models';
            }
            action(Packages)
            {
                AccessByPermission = tabledata "BET FN Package Header" = r;
                ApplicationArea = All;
                Caption = 'Packages';
                RunObject = page "BET FN Package List";
                ToolTip = 'Packages';
            }
        }
        area(Sections)
        {
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Sales Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipments';
                    RunObject = page "Posted Sales Shipments";
                    ToolTip = 'Open the list of posted sales shipments.';
                }
                action("Posted Whse. Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Shipments';
                    RunObject = page "Posted Whse. Shipment List";
                    ToolTip = 'Posted Whse. Shipments';
                }
                action("Posted Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Invoices';
                    RunObject = page "Posted Sales Invoices";
                    ToolTip = 'Open the list of posted sales credit memos.';
                }
                action("Posted Return Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Receipts';
                    RunObject = page "Posted Return Receipts";
                    ToolTip = 'Posted Return Receipts';
                }
                action("Posted Sales Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = page "Posted Sales Credit Memos";
                    ToolTip = 'Posted Sales Credit Memos';
                }
                action("Package Archive")
                {
                    AccessByPermission = tabledata "BET FN Package Header" = r;
                    ApplicationArea = All;
                    Caption = 'Package Archive';
                    RunObject = page "BET FN Package Archive List";
                    ToolTip = 'Package Archive';
                }
                action("Posted Assembly Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Assembly Orders';
                    RunObject = page "Posted Assembly Orders";
                    ToolTip = 'Posted Assembly Orders';
                }
            }
            group(Setup)
            {
                Caption = 'Setup';
                Image = Setup;
                action("Salespeople/Purchasers")
                {
                    ApplicationArea = All;
                    Caption = 'Salespeople/Purchasers';
                    RunObject = page "Salespersons/Purchasers";
                    Visible = false;
                    ToolTip = 'Salespeople/Purchasers';
                }
#pragma warning disable AL0432
                action(Commission)
                {
                    AccessByPermission = tabledata "BET FN Commission" = r;
                    ApplicationArea = All;
                    Caption = 'Commission';
                    RunObject = page "BET FN Commission List";
                    ToolTip = 'Commission';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                    ObsoleteTag = '29.0';
                }
                action(Agent)
                {
                    AccessByPermission = tabledata "BET FN Agent" = r;
                    ApplicationArea = All;
                    Caption = 'Agent';
                    RunObject = page "BET FN Agent List";
                    ToolTip = 'Agent';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                    ObsoleteTag = '29.0';
                }
#pragma warning restore AL0432
                action("Customer Groups")
                {
                    AccessByPermission = tabledata "BET FN Customer Group" = r;
                    ApplicationArea = All;
                    Caption = 'Customer Groups';
                    RunObject = page "BET FN Customer Group List";
                    ToolTip = 'Customer Groups';
                }
                action("Cancel Reasons")
                {
                    AccessByPermission = tabledata "BET FN Cancel Reason" = r;
                    ApplicationArea = All;
                    Caption = 'Cancel Reasons';
                    RunObject = page "BET FN Cancel Reason";
                    ToolTip = 'Cancel Reasons';
                }
                action("Order Types")
                {
                    AccessByPermission = tabledata "BET FN Order Type" = r;
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    RunObject = page "BET FN Order Types";
                    ToolTip = 'Order Types';
                }
                action("Payment Terms")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Terms';
                    RunObject = page "Payment Terms";
                    ToolTip = 'Payment Terms';
                }
                action("Payment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Methods';
                    RunObject = page "Payment Methods";
                    ToolTip = 'Payment Methods';
                }
                action("Shipping Agent")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agent';
                    RunObject = page "Shipping Agents";
                    ToolTip = 'Shipping Agent';
                }
                action("Shipment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    RunObject = page "Shipment Methods";
                    ToolTip = 'Shipment Methods';
                }
                action("Shipping Units")
                {
                    AccessByPermission = tabledata "BET FN Shipping Unit" = r;
                    ApplicationArea = All;
                    Caption = 'Shipping Units';
                    RunObject = page "BET FN Shipping Units";
                    ToolTip = 'Shipping Units';
                }
                action("Shipping Costs")
                {
                    AccessByPermission = tabledata "BET FN Ship. Cost" = r;
                    ApplicationArea = All;
                    Caption = 'Shipping Costs';
                    RunObject = page "BET FN Ship. Costs";
                    ToolTip = 'Shipping Costs';
                }
                action("Type of Send Invoices")
                {
                    AccessByPermission = tabledata "BET FN Type Of Send Document" = r;
                    ApplicationArea = All;
                    Caption = 'Type of Send Invoices';
                    RunObject = page "BET FN Type Of Send Documents";
                    ToolTip = 'Type of Send Invoices';
                }
                action("Quality Check Types")
                {
                    AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Quality Check Types';
                    RunObject = page "BET FN Quality Check Types";
                    ToolTip = 'Quality Check Types';
                }
                action("Quality Check Criterias")
                {
                    AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Quality Check Criterias';
                    RunObject = page "BET FN Quality Check Criterias";
                    ToolTip = 'Quality Check Criterias';
                }
                action("Quality Check Ratings")
                {
                    AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Quality Check Ratings';
                    RunObject = page "BET FN Quality Check Ratings";
                    ToolTip = 'Quality Check Ratings';
                }
                action("Picking Proposal Batch Setup List")
                {
                    AccessByPermission = tabledata "BET FN Picking Proposal Header" = r;
                    ApplicationArea = All;
                    Caption = 'Picking Proposal Batch Setup List';
                    RunObject = page "BET FN PickgPrpsl Bat Setup Lt";
                    ToolTip = 'Picking Proposal Batch Setup List';
                }
                action("BET FN Customer Group List")
                {
                    AccessByPermission = tabledata "BET FN Customer Group" = r;
                    ApplicationArea = All;
                    Caption = 'Customer Group List';
                    RunObject = page "BET FN Customer Group List";
                    ToolTip = 'Customer Group List';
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

