/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232601 "BET FN Sales Agent Role Center"
{
    // BEDAV SF 14.03.16 - Aufruf Debitorenstruktur
    // BEDAV FL 01.12.16 - Kontrollzeilen (#347)
    // BEDAV USC 28.12.16 - Aufruf Artikelsuche und Debitorensuche
    // 
    // BEDAV YB 22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" eingefügt

    Caption = 'Sales Agent Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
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
                action(Customer)
                {
                    ApplicationArea = All;
                    Caption = 'Customer';
                    Image = NewCustomer;
                    RunObject = Page "Customer Card";
                    RunPageMode = Create;
                    ToolTip = 'Customer';
                }
                action("Sales Order")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order';
                    Image = NewOrder;
                    RunObject = Page "Sales Order";
                    RunPageMode = Create;
                    ToolTip = 'Sales Order';
                }
                action("New Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Invoices';
                    Image = NewSalesInvoice;
                    RunObject = Page "Sales Invoice";
                    RunPageMode = Create;
                    ToolTip = 'Sales Invoices';
                }
                action("Sales Return Order")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Return Order';
                    Image = ReturnOrder;
                    RunObject = Page "Sales Return Order";
                    RunPageMode = Create;
                    ToolTip = 'Sales Return Order';
                }
                action("Sales Credit Memo")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Credit Memo';
                    Image = NewDocument;
                    RunObject = Page "Sales Credit Memo";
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
                action("Sales Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Order Stats Fltr";
                    ToolTip = 'Sales Order Statistic';
                }
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                    ToolTip = 'Wholesale Availibility';
                }
                action("Sales Orders to Ship")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders to Ship';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Ords Shp Stats";
                    ToolTip = 'Sales Orders to Ship';
                }
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = Page "BET FN Availability List";
                    ToolTip = 'Availability';
                }
                action("Customer Structure List")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Structure List';
                    Image = Hierarchy;
                    RunObject = Page "BET FN Customer Structure List";
                    ToolTip = 'Customer Structure List';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "BET FN Item Search";
                    ToolTip = 'Item Search';
                }
                action("Customer Search")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Search';
                    Image = Customer;
                    RunObject = Page "BET FN Customer Search";
                    ToolTip = 'Customer Search';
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
            group(Administration)
            {
                Caption = 'Administration';
                action("Sales & Receivables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Sales & Receivables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Sales & Receivables Setup";
                    ToolTip = 'Sales & Receivables Setup';
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Fashion Setup";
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
                    RunObject = Page Navigate;
                    ToolTip = 'Navigate';
                }
            }
        }
        area(reporting)
        {
        }
        area(embedding)
        {
            action("Control Lines WWS")
            {
                ApplicationArea = All;
                Caption = 'Control Lines WWS';
                RunObject = Page "BET FN Control Lines WWS";
                ToolTip = 'Control Lines WWS';
            }
            action(Action1119402003)
            {
                ApplicationArea = All;
                Caption = 'Customer';
                RunObject = Page "Customer List";
                ToolTip = 'Customer';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Customer2';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
            }
            action(Customer2)
            {
                ApplicationArea = All;
                Caption = 'Customer';
                ToolTip = 'Customer.';
                RunObject = Page "Customer List";
            }
            action("Sales Quotes")
            {
                ApplicationArea = All;
                Caption = 'Sales Quotes';
                RunObject = Page "Sales Quotes";
                ToolTip = 'Sales Quotes';
            }
            action("Blanket Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Blanket Sales Orders';
                RunObject = Page "Blanket Sales Orders";
                ToolTip = 'Blanket Sales Orders';
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                RunObject = Page "Sales Order List";
                ToolTip = 'Sales Orders';
            }
            action("Sales Invoices")
            {
                ApplicationArea = All;
                Caption = 'Sales Invoices';
                RunObject = Page "Sales Invoice List";
                ToolTip = 'Sales Invoices';
            }
            action("Sales Return Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Return Orders';
                RunObject = Page "Sales Return Order List";
                ToolTip = 'Sales Return Orders';
            }
            action("Sales Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Sales Credit Memos';
                RunObject = Page "Sales Credit Memos";
                ToolTip = 'Sales Credit Memos';
            }
            action("Commission Calculation List")
            {
                ApplicationArea = All;
                Caption = 'Commission Calculations';
                RunObject = Page "BET FN Commission Calcu Lt";
                ToolTip = 'Commission Calculations';
            }
            action("Correction Document List")
            {
                ApplicationArea = All;
                Caption = 'Correction Documents';
                RunObject = Page "BET FN Order Correction List";
                ToolTip = 'Correction Documents';
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = Page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs';
            }
            action("Picking Proposals")
            {
                ApplicationArea = All;
                Caption = 'Picking Proposals';
                RunObject = Page "BET FN Picking Proposal List";
                ToolTip = 'Picking Proposals';
            }
            action("Warehouse Shipment List")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                RunObject = Page "Warehouse Shipment List";
                ToolTip = 'View the list of ongoing warehouse shipments.';
            }
            action("Quality Checks")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                RunObject = Page "BET FN Quality Checksum";
                ToolTip = 'Quality Checks';
            }
            action("Collective Invoice Lists")
            {
                ApplicationArea = All;
                Caption = 'Collective Invoice Lists';
                RunObject = Page "BET FN Collective Inv Lt Lt";
                ToolTip = 'Collective Invoice Lists';
            }
            action("Models")
            {
                ApplicationArea = All;
                Caption = 'Models';
                RunObject = Page "BET FN Model List";
                ToolTip = 'Models';
            }
            action("Packages")
            {
                ApplicationArea = All;
                Caption = 'Packages';
                RunObject = Page "BET FN Package List";
                ToolTip = 'Packages';
            }
        }
        area(sections)
        {
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Sales Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                    Tooltip = 'Open the list of posted sales shipments.';
                }
                action("Posted Whse. Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                    ToolTip = 'Posted Whse. Shipments';
                }
                action("Posted Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Invoices';
                    RunObject = Page "Posted Sales Invoices";
                    Tooltip = 'Open the list of posted sales credit memos.';
                }
                action("Posted Return Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
                    ToolTip = 'Posted Return Receipts';
                }
                action("Posted Sales Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                    ToolTip = 'Posted Sales Credit Memos';
                }
                action("Package Archive")
                {
                    ApplicationArea = All;
                    Caption = 'Package Archive';
                    RunObject = Page "BET FN Package Archive List";
                    ToolTip = 'Package Archive';
                }
                action("Posted Assembly Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Assembly Orders';
                    RunObject = Page "Posted Assembly Orders";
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
                    RunObject = Page "Salespersons/Purchasers";
                    Visible = false;
                    ToolTip = 'Salespeople/Purchasers';
                }
                action(Commission)
                {
                    ApplicationArea = All;
                    Caption = 'Commission';
                    RunObject = Page "BET FN Commission List";
                    ToolTip = 'Commission';
                }
                action(Agent)
                {
                    ApplicationArea = All;
                    Caption = 'Agent';
                    RunObject = Page "BET FN Agent List";
                    ToolTip = 'Agent';
                }
                action("Customer Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Groups';
                    RunObject = Page "BET FN Customer Group List";
                    ToolTip = 'Customer Groups';
                }
                action("Cancel Reasons")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Reasons';
                    RunObject = Page "BET FN Cancel Reason";
                    ToolTip = 'Cancel Reasons';
                }
                action("Order Types")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    RunObject = Page "BET FN Order Types";
                    ToolTip = 'Order Types';
                }
                action("Payment Terms")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Terms';
                    RunObject = Page "Payment Terms";
                    ToolTip = 'Payment Terms';
                }
                action("Payment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Methods';
                    RunObject = Page "Payment Methods";
                    ToolTip = 'Payment Methods';
                }
                action("Shipping Agent")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agent';
                    RunObject = Page "Shipping Agents";
                    ToolTip = 'Shipping Agent';
                }
                action("Shipment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    RunObject = Page "Shipment Methods";
                    ToolTip = 'Shipment Methods';
                }
                action("Shipping Units")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Units';
                    RunObject = Page "BET FN Shipping Units";
                    ToolTip = 'Shipping Units';
                }
                action("Shipping Costs")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Costs';
                    RunObject = Page "BET FN Shipping Costs";
                    ToolTip = 'Shipping Costs';
                }
                action("Type of Send Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Type of Send Invoices';
                    RunObject = Page "BET FN Type Of Send Documents";
                    ToolTip = 'Type of Send Invoices';
                }
                action("Quality Check Types")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Types';
                    RunObject = Page "BET FN Quality Check Types";
                    ToolTip = 'Quality Check Types';
                }
                action("Quality Check Criterias")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Criterias';
                    RunObject = Page "BET FN Quality Check Criterias";
                    ToolTip = 'Quality Check Criterias';
                }
                action("Quality Check Ratings")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Ratings';
                    RunObject = Page "BET FN Quality Check Ratings";
                    ToolTip = 'Quality Check Ratings';
                }
                action("Picking Proposal Batch Setup List")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Proposal Batch Setup List';
                    RunObject = Page "BET FN PickgPrpsl Bat Setup Lt";
                    ToolTip = 'Picking Proposal Batch Setup List';
                }
                action("BET FN Customer Group List")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Group List';
                    RunObject = Page "BET FN Customer Group List";
                    ToolTip = 'Customer Group List';
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079219)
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

