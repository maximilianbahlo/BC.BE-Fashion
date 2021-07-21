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
            part("Power BI Report Spinner Part"; "Power BI Report Spinner Part")
            {
                ApplicationArea = All;
            }
            part(Control5079241; "Generic Chart")
            {
                ApplicationArea = All;
                AccessByPermission = TableData "Acc. Schedule Name" = R;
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
                    ToolTip = 'Specifies the Customer action.';
                }
                action("Sales Order")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order';
                    Image = NewOrder;
                    RunObject = Page "Sales Order";
                    RunPageMode = Create;
                    ToolTip = 'Specifies the Sales Order action.';
                }
                action("New Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Invoices';
                    Image = NewSalesInvoice;
                    RunObject = Page "Sales Invoice";
                    RunPageMode = Create;
                    ToolTip = 'Specifies the Sales Invoices action.';
                }
                action("Sales Return Order")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Return Order';
                    Image = ReturnOrder;
                    RunObject = Page "Sales Return Order";
                    RunPageMode = Create;
                    ToolTip = 'Specifies the Sales Return Order action.';
                }
                action("Sales Credit Memo")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Credit Memo';
                    Image = NewDocument;
                    RunObject = Page "Sales Credit Memo";
                    RunPageMode = Create;
                    ToolTip = 'Specifies the Sales Credit Memo action.';
                }
            }
            group(Tasks)
            {
                Caption = 'Tasks';
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items b&y colours and sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "BET FN Inventory Matrix";
                    ToolTip = 'Specifies the Items b&y colours and sizes action.';
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "BET FN Advanced Inventory Info";
                    ToolTip = 'Specifies the Advanced Inventory Information action.';
                }
                action("Item Availibilitymatrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availibilitymatrix';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Item Availability Mtx";
                    ToolTip = 'Specifies the Item Availibilitymatrix action.';
                }
                action("Sales Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Order Stats Fltr";
                    ToolTip = 'Specifies the Sales Order Statistic action.';
                }
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                    ToolTip = 'Specifies the Wholesale Availibility action.';
                }
                action("Sales Orders to Ship")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders to Ship';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Ords Shp Stats";
                    ToolTip = 'Specifies the Sales Orders to Ship action.';
                }
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = Page "BET FN Availability List";
                    ToolTip = 'Specifies the Availability action.';
                }
                action("Customer Structure List")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Structure List';
                    Image = Hierarchy;
                    RunObject = Page "BET FN Customer Structure List";
                    ToolTip = 'Specifies the Customer Structure List action.';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "BET FN Item Search";
                    ToolTip = 'Specifies the Item Search action.';
                }
                action("Customer Search")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Search';
                    Image = Customer;
                    RunObject = Page "BET FN Customer Search";
                    ToolTip = 'Specifies the Customer Search action.';
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    Image = Find;
                    RunObject = Page "BET FN Document Search Fashion";
                    ToolTip = 'Specifies the Document Search action.';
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
                    ToolTip = 'Specifies the Sales & Receivables Setup action.';
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Fashion Setup";
                    ToolTip = 'Specifies the Fashion Setup action.';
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
                    ToolTip = 'Specifies the Navigate action.';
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
                ToolTip = 'Specifies the Control Lines WWS action.';
            }
            action(Action1119402003)
            {
                ApplicationArea = All;
                Caption = 'Customer';
                RunObject = Page "Customer List";
                ToolTip = 'Specifies the Customer action.';
            }
            action("Sales Quotes")
            {
                ApplicationArea = All;
                Caption = 'Sales Quotes';
                RunObject = Page "Sales Quotes";
                ToolTip = 'Specifies the Sales Quotes action.';
            }
            action("Blanket Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Blanket Sales Orders';
                RunObject = Page "Blanket Sales Orders";
                ToolTip = 'Specifies the Blanket Sales Orders action.';
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                RunObject = Page "Sales Order List";
                ToolTip = 'Specifies the Sales Orders action.';
            }
            action("Sales Invoices")
            {
                ApplicationArea = All;
                Caption = 'Sales Invoices';
                RunObject = Page "Sales Invoice List";
                ToolTip = 'Specifies the Sales Invoices action.';
            }
            action("Sales Return Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Return Orders';
                RunObject = Page "Sales Return Order List";
                ToolTip = 'Specifies the Sales Return Orders action.';
            }
            action("Sales Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Sales Credit Memos';
                RunObject = Page "Sales Credit Memos";
                ToolTip = 'Specifies the Sales Credit Memos action.';
            }
            action("Commission Calculation List")
            {
                ApplicationArea = All;
                Caption = 'Commission Calculations';
                RunObject = Page "BET FN Commission Calcu Lt";
                ToolTip = 'Specifies the Commission Calculations action.';
            }
            action("Correction Document List")
            {
                ApplicationArea = All;
                Caption = 'Correction Documents';
                RunObject = Page "BET FN Order Correction List";
                ToolTip = 'Specifies the Correction Documents action.';
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = Page "BET FN Label Print Jobs";
                ToolTip = 'Specifies the Label Print Jobs action.';
            }
            action("Picking Proposals")
            {
                ApplicationArea = All;
                Caption = 'Picking Proposals';
                RunObject = Page "BET FN Picking Proposal List";
                ToolTip = 'Specifies the Picking Proposals action.';
            }
            action("Warehouse Shipment List")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                RunObject = Page "Warehouse Shipment List";
                ToolTip = 'Specifies the Warehouse Shipments action.';
            }
            action("Quality Checks")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                RunObject = Page "BET FN Quality Checksum";
                ToolTip = 'Specifies the Quality Checks action.';
            }
            action("Collective Invoice Lists")
            {
                ApplicationArea = All;
                Caption = 'Collective Invoice Lists';
                RunObject = Page "BET FN Collective Inv Lt Lt";
                ToolTip = 'Specifies the Collective Invoice Lists action.';
            }
            action("Models")
            {
                ApplicationArea = All;
                Caption = 'Models';
                RunObject = Page "BET FN Model List";
                ToolTip = 'Specifies the Models action.';
            }
            action("Packages")
            {
                ApplicationArea = All;
                Caption = 'Packages';
                RunObject = Page "BET FN Package List";
                ToolTip = 'Specifies the Packages action.';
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
                    ToolTip = 'Specifies the Posted Sales Shipments action.';
                }
                action("Posted Whse. Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                    ToolTip = 'Specifies the Posted Whse. Shipments action.';
                }
                action("Posted Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Invoices';
                    RunObject = Page "Posted Sales Invoices";
                    ToolTip = 'Specifies the Posted Sales Invoices action.';
                }
                action("Posted Return Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
                    ToolTip = 'Specifies the Posted Return Receipts action.';
                }
                action("Posted Sales Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                    ToolTip = 'Specifies the Posted Sales Credit Memos action.';
                }
                action("Package Archive")
                {
                    ApplicationArea = All;
                    Caption = 'Package Archive';
                    RunObject = Page "BET FN Package Archive List";
                    ToolTip = 'Specifies the Package Archive action.';
                }
                action("Posted Assembly Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Assembly Orders';
                    RunObject = Page "Posted Assembly Orders";
                    ToolTip = 'Specifies the Posted Assembly Orders action.';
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
                    ToolTip = 'Specifies the Salespeople/Purchasers action.';
                }
                action(Commission)
                {
                    ApplicationArea = All;
                    Caption = 'Commission';
                    RunObject = Page "BET FN Commission List";
                    ToolTip = 'Specifies the Commission action.';
                }
                action(Agent)
                {
                    ApplicationArea = All;
                    Caption = 'Agent';
                    RunObject = Page "BET FN Agent List";
                    ToolTip = 'Specifies the Agent action.';
                }
                action("Customer Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Groups';
                    RunObject = Page "BET FN Customer Group List";
                    ToolTip = 'Specifies the Customer Groups action.';
                }
                action("Cancel Reasons")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Reasons';
                    RunObject = Page "BET FN Cancel Reason";
                    ToolTip = 'Specifies the Cancel Reasons action.';
                }
                action("Order Types")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    RunObject = Page "BET FN Order Types";
                    ToolTip = 'Specifies the Order Types action.';
                }
                action("Payment Terms")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Terms';
                    RunObject = Page "Payment Terms";
                    ToolTip = 'Specifies the Payment Terms action.';
                }
                action("Payment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Methods';
                    RunObject = Page "Payment Methods";
                    ToolTip = 'Specifies the Payment Methods action.';
                }
                action("Shipping Agent")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agent';
                    RunObject = Page "Shipping Agents";
                    ToolTip = 'Specifies the Shipping Agent action.';
                }
                action("Shipment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    RunObject = Page "Shipment Methods";
                    ToolTip = 'Specifies the Shipment Methods action.';
                }
                action("Shipping Units")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Units';
                    RunObject = Page "BET FN Shipping Units";
                    ToolTip = 'Specifies the Shipping Units action.';
                }
                action("Shipping Costs")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Costs';
                    RunObject = Page "BET FN Shipping Costs";
                    ToolTip = 'Specifies the Shipping Costs action.';
                }
                action("Type of Send Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Type of Send Invoices';
                    RunObject = Page "BET FN Type Of Send Documents";
                    ToolTip = 'Specifies the Type of Send Invoices action.';
                }
                action("Quality Check Types")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Types';
                    RunObject = Page "BET FN Quality Check Types";
                    ToolTip = 'Specifies the Quality Check Types action.';
                }
                action("Quality Check Criterias")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Criterias';
                    RunObject = Page "BET FN Quality Check Criterias";
                    ToolTip = 'Specifies the Quality Check Criterias action.';
                }
                action("Quality Check Ratings")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Ratings';
                    RunObject = Page "BET FN Quality Check Ratings";
                    ToolTip = 'Specifies the Quality Check Ratings action.';
                }
                action("Picking Proposal Batch Setup List")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Proposal Batch Setup List';
                    RunObject = Page "BET FN PickgPrpsl Bat Setup Lt";
                    ToolTip = 'Specifies the Picking Proposal Batch Setup List action.';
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
                    ToolTip = 'Specifies the Control Lines WWS action.';
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    RunObject = Page "BET FN Control Lines EDI";
                    ToolTip = 'Specifies the Control Lines EDI action.';
                }
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    RunObject = Page "BET FN Control Lines IC";
                    ToolTip = 'Specifies the Control Lines IC action.';
                }
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    RunObject = Page "BET FN Control Lines Job Queue";
                    ToolTip = 'Specifies the Control Lines NAS action.';
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    RunObject = Page "BET FN Control Lines Fico";
                    ToolTip = 'Specifies the Control Lines FICO action.';
                }
                action("<Page Control Line Company Setup>")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                    ToolTip = 'Specifies the Controll Line Company Setup action.';
                }
            }
        }
    }
}

