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
            group(Control1900724808)
            {
                ShowCaption = false;
                part(Control1906034408; "BET FN Sales Agent Activities")
                {
                    ApplicationArea = All;
                }
                systempart(Control1901420308; Outlook)
                {
                    ApplicationArea = All;
                }
                systempart(Control1901377608; MyNotes)
                {
                    ApplicationArea = All;
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control5079241; "Generic Chart")
                {
                    ApplicationArea = All;
                    AccessByPermission = TableData "Acc. Schedule Name" = R;
                }
                part(Control1907692008; "My Customers")
                {
                    ApplicationArea = All;
                }
                part(Control1905989608; "My Items")
                {
                    ApplicationArea = All;
                }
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
                    Tooltip = 'Customer';
                    Image = NewCustomer;
                    RunObject = Page "Customer Card";
                    RunPageMode = Create;
                }
                action("Sales Order")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order';
                    Tooltip = 'Sales Order';
                    Image = NewOrder;
                    RunObject = Page "Sales Order";
                    RunPageMode = Create;
                }
                action("Sales Credit Memo")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Credit Memo';
                    Tooltip = 'Sales Credit Memo';
                    Image = NewDocument;
                    RunObject = Page "Sales Credit Memo";
                    RunPageMode = Create;
                }
            }
            group(Tasks)
            {
                Caption = 'Tasks';
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items b&y colours and sizes';
                    Tooltip = 'Items b&y colours and sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "BET FN Inventory Matrix";
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Tooltip = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "BET FN Advanced Inventory Info";
                }
                action("Item Availibilitymatrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availibilitymatrix';
                    Tooltip = 'Item Availibilitymatrix';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Item Availability Mtx";
                }
                action("Sales Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order Statistic';
                    Tooltip = 'Sales Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Order Stats Fltr";
                }
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Tooltip = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                }
                action("Sales Orders to Ship")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders to Ship';
                    Tooltip = 'Sales Orders to Ship';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Ords Shp Stats";
                }
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Tooltip = 'Availability';
                    Image = "Report";
                    RunObject = Page "BET FN Availability List";
                }
                action("Customer Structure List")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Structure List';
                    Tooltip = 'Customer Structure List';
                    Image = Hierarchy;
                    RunObject = Page "BET FN Customer Structure List";
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Tooltip = 'Item Search';
                    Image = Item;
                    RunObject = Page "BET FN Item Search";
                }
                action("Customer Search")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Search';
                    Tooltip = 'Customer Search';
                    Image = Customer;
                    RunObject = Page "BET FN Customer Search";
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    Tooltip = 'Document Search';
                    Image = Find;
                    RunObject = Page "BET FN Document Search Fashion";
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Sales & Receivables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Sales & Receivables Setup';
                    Tooltip = 'Sales & Receivables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Sales & Receivables Setup";
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Setup';
                    Tooltip = 'Fashion Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Fashion Setup";
                }
            }
            group(History)
            {
                Caption = 'History';
                action(Navigate)
                {
                    ApplicationArea = All;
                    Caption = 'Navigate';
                    Tooltip = 'Navigate';
                    Image = Navigate;
                    RunObject = Page Navigate;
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
                Tooltip = 'Control Lines WWS';
                RunObject = Page "BET FN Control Lines WWS";
            }
            action(Action1119402003)
            {
                ApplicationArea = All;
                Caption = 'Customer';
                Tooltip = 'Customer';
                RunObject = Page "Customer List";
            }
            action("Sales Quotes")
            {
                ApplicationArea = All;
                Caption = 'Sales Quotes';
                Tooltip = 'Sales Quotes';
                RunObject = Page "Sales Quotes";
            }
            action("Blanket Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Blanket Sales Orders';
                Tooltip = 'Blanket Sales Orders';
                RunObject = Page "Blanket Sales Orders";
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                Tooltip = 'Sales Orders';
                RunObject = Page "Sales Order List";
            }
            action("Sales Invoices")
            {
                ApplicationArea = All;
                Caption = 'Sales Invoices';
                Tooltip = 'Sales Invoices';
                RunObject = Page "Sales Invoice List";
            }
            action("Sales Return Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Return Orders';
                Tooltip = 'Sales Return Orders';
                RunObject = Page "Sales Return Order List";
            }
            action("Sales Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Sales Credit Memos';
                Tooltip = 'Sales Credit Memos';
                RunObject = Page "Sales Credit Memos";
            }
            action("Commission Calculation List")
            {
                ApplicationArea = All;
                Caption = 'Commission Calculation List';
                Tooltip = 'Commission Calculation List';
                RunObject = Page "BET FN Commission Calcu Lt";
            }
            action("Correction Document List")
            {
                ApplicationArea = All;
                Caption = 'Correction Document List';
                Tooltip = 'Correction Document List';
                RunObject = Page "BET FN Order Correction List";
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = Page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs.';
            }
            action("Picking Proposals")
            {
                ApplicationArea = All;
                Caption = 'Picking Proposals';
                Tooltip = 'Picking Proposals';
                RunObject = Page "BET FN Picking Proposal List";
            }
            action("Warehouse Shipment List")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipment List';
                Tooltip = 'Warehouse Shipment List';
                RunObject = Page "Warehouse Shipment List";
            }
            action("Quality Checks")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                Tooltip = 'Quality Checks';
                RunObject = Page "BET FN Quality Checksum";
            }
            action("Collective Invoice Lists")
            {
                ApplicationArea = All;
                Caption = 'Collective Invoice Lists';
                Tooltip = 'Collective Invoice Lists';
                RunObject = Page "BET FN Collective Inv Lt Lt";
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
                    Tooltip = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Whse. Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Shipments';
                    Tooltip = 'Posted Whse. Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                }
                action("Posted Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Invoices';
                    Tooltip = 'Posted Sales Invoices';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Return Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Receipts';
                    Tooltip = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
                }
                action("Posted Sales Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Credit Memos';
                    Tooltip = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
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
                    Tooltip = 'Salespeople/Purchasers';
                    RunObject = Page "Salespersons/Purchasers";
                    Visible = false;
                }
                action(Commission)
                {
                    ApplicationArea = All;
                    Caption = 'Commission';
                    Tooltip = 'Commission';
                    RunObject = Page "BET FN Commission List";
                }
                action(Agent)
                {
                    ApplicationArea = All;
                    Caption = 'Agent';
                    Tooltip = 'Agent';
                    RunObject = Page "BET FN Agent List";
                }
                action("Customer Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Groups';
                    Tooltip = 'Customer Groups';
                    RunObject = Page "BET FN Customer Group List";
                }
                action("Cancel Reasons")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Reasons';
                    Tooltip = 'Cancel Reasons';
                    RunObject = Page "BET FN Cancel Reason";
                }
                action("Order Types")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    Tooltip = 'Order Types';
                    RunObject = Page "BET FN Order Types";
                }
                action("Payment Terms")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Terms';
                    Tooltip = 'Payment Terms';
                    RunObject = Page "Payment Terms";
                }
                action("Payment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Methods';
                    Tooltip = 'Payment Methods';
                    RunObject = Page "Payment Methods";
                }
                action("Shipping Agent")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agent';
                    Tooltip = 'Shipping Agent';
                    RunObject = Page "Shipping Agents";
                }
                action("Shipment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    Tooltip = 'Shipment Methods';
                    RunObject = Page "Shipment Methods";
                }
                action(Versandeinheiten)
                {
                    ApplicationArea = All;
                    Caption = 'Versandeinheiten';
                    Tooltip = 'Versandeinheiten';
                    RunObject = Page "BET FN Shipping Units";
                }
                action("Shipping Costs")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Costs';
                    Tooltip = 'Shipping Costs';
                    RunObject = Page "BET FN Shipping Costs";
                }
                action("Type of Send Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Type of Send Invoices';
                    Tooltip = 'Type of Send Invoices';
                    RunObject = Page "BET FN Type Of Send Documents";
                }
                action("Quality Check Types")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Types';
                    Tooltip = 'Quality Check Types';
                    RunObject = Page "BET FN Quality Check Types";
                }
                action("Quality Check Criterias")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Criterias';
                    Tooltip = 'Quality Check Criterias';
                    RunObject = Page "BET FN Quality Check Criterias";
                }
                action("Quality Check Ratings")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Ratings';
                    Tooltip = 'Quality Check Ratings';
                    RunObject = Page "BET FN Quality Check Ratings";
                }
                action("Picking Proposal Batch Setup List")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Proposal Batch Setup List';
                    Tooltip = 'Picking Proposal Batch Setup List';
                    RunObject = Page "BET FN PickgPrpsl Bat Setup Lt";
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079219)
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    Tooltip = 'Control Lines WWS';
                    RunObject = Page "BET FN Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    Tooltip = 'Control Lines EDI';
                    RunObject = Page "BET FN Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    Tooltip = 'Control Lines IC';
                    RunObject = Page "BET FN Control Lines IC";
                }
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    Tooltip = 'Control Lines NAS';
                    RunObject = Page "BET FN Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    Tooltip = 'Control Lines FICO';
                    RunObject = Page "BET FN Control Lines Fico";
                }
                action("<Page Control Line Company Setup>")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Tooltip = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                }
            }
        }
    }
}

