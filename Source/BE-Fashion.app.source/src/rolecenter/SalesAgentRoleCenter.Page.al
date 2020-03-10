page 5232601 "Sales Agent Role Center"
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
                part(Control1906034408; "Sales Agent Activities")
                {
                }
                systempart(Control1901420308; Outlook)
                {
                }
                systempart(Control1901377608; MyNotes)
                {
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control5079241; "Generic Chart")
                {
                    AccessByPermission = TableData "Acc. Schedule Name" = R;
                }
                part(Control1907692008; "My Customers")
                {
                }
                part(Control1905989608; "My Items")
                {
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
                    Caption = 'Customer';
                    Image = NewCustomer;
                    RunObject = Page "Customer Card";
                    RunPageMode = Create;
                }
                action("Sales Order")
                {
                    Caption = 'Sales Order';
                    Image = NewOrder;
                    RunObject = Page "Sales Order";
                    RunPageMode = Create;
                }
                action("Sales Credit Memo")
                {
                    Caption = 'Sales Credit Memo';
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
                    Caption = 'Items b&y colours and sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "Inventory Matrix";
                }
                action("Advanced Inventory Information")
                {
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "Advanced InventoryInformation";
                }
                action("Item Availibilitymatrix")
                {
                    Caption = 'Item Availibilitymatrix';
                    Image = ItemAvailability;
                    RunObject = Page "Item Availability Matrix";
                }
                action("Sales Order Statistic")
                {
                    Caption = 'Sales Order Statistic';
                    Image = Statistics;
                    RunObject = Page "Sales Order Statistic Filter";
                }
                action("Wholesale Availibility")
                {
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "Whole Sale Availability";
                }
                action("Sales Orders to Ship")
                {
                    Caption = 'Sales Orders to Ship';
                    Image = Statistics;
                    RunObject = Page "Sales Orders To Ship Statistic";
                }
                action(Availability)
                {
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = Page "Availability List";
                }
                action("Customer Structure List")
                {
                    Caption = 'Customer Structure List';
                    Image = Hierarchy;
                    RunObject = Page "Customer Structure List";
                }
                action("Item Search")
                {
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "Item Search";
                }
                action("Customer Search")
                {
                    Caption = 'Customer Search';
                    Image = Customer;
                    RunObject = Page "Customer Search";
                }
                action("Document Search")
                {
                    Caption = 'Document Search';
                    Image = Find;
                    RunObject = Page "Document Search FN";
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Sales & Receivables Setup")
                {
                    Caption = 'Sales & Receivables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Sales & Receivables Setup";
                }
                action("Fashion Setup")
                {
                    Caption = 'Fashion Setup';
                    Image = Setup;
                    RunObject = Page "Fashion Setup";
                }
            }
            group(History)
            {
                Caption = 'History';
                action(Navigate)
                {
                    Caption = 'Navigate';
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
                Caption = 'Control Lines WWS';
                RunObject = Page "Control Lines WWS";
            }
            action(Action1119402003)
            {
                Caption = 'Customer';
                RunObject = Page "Customer List";
            }
            action("Sales Quotes")
            {
                Caption = 'Sales Quotes';
                RunObject = Page "Sales Quotes";
            }
            action("Blanket Sales Orders")
            {
                Caption = 'Blanket Sales Orders';
                RunObject = Page "Blanket Sales Orders";
            }
            action("Sales Orders")
            {
                Caption = 'Sales Orders';
                RunObject = Page "Sales Order List";
            }
            action("Sales Invoices")
            {
                Caption = 'Sales Invoices';
                RunObject = Page "Sales Invoice List";
            }
            action("Sales Return Orders")
            {
                Caption = 'Sales Return Orders';
                RunObject = Page "Sales Return Order List";
            }
            action("Sales Credit Memos")
            {
                Caption = 'Sales Credit Memos';
                RunObject = Page "Sales Credit Memos";
            }
            action("Commission Calculation List")
            {
                Caption = 'Commission Calculation List';
                RunObject = Page "Commission Calculation List";
            }
            action("Correction Document List")
            {
                Caption = 'Correction Document List';
                RunObject = Page "Order Correction List";
            }
            action("Printjob List")
            {
                Caption = 'Printjob List';
                RunObject = Page "Printjob List";
            }
            action("Picking Proposals")
            {
                Caption = 'Picking Proposals';
                RunObject = Page "Picking Proposal List";
            }
            action("Warehouse Shipment List")
            {
                Caption = 'Warehouse Shipment List';
                RunObject = Page "Warehouse Shipment List";
            }
            action("Quality Checks")
            {
                Caption = 'Quality Checks';
                RunObject = Page "Quality Checks";
            }
            action("Collective Invoice Lists")
            {
                Caption = 'Collective Invoice Lists';
                RunObject = Page "Collective Invoice List List";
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
                    Caption = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Whse. Shipments")
                {
                    Caption = 'Posted Whse. Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                }
                action("Posted Sales Invoices")
                {
                    Caption = 'Posted Sales Invoices';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Return Receipts")
                {
                    Caption = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
                }
                action("Posted Sales Credit Memos")
                {
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                }
            }
            group(Setup)
            {
                Caption = 'Setup';
                Image = Setup;
                action("Salespeople/Purchasers")
                {
                    Caption = 'Salespeople/Purchasers';
                    RunObject = Page "Salespersons/Purchasers";
                    Visible = false;
                }
                action(Commission)
                {
                    Caption = 'Commission';
                    RunObject = Page "Commission List";
                }
                action(Agent)
                {
                    Caption = 'Agent';
                    RunObject = Page "Agent List";
                }
                action("Customer Groups")
                {
                    Caption = 'Customer Groups';
                    RunObject = Page "Customer Group List";
                }
                action("Cancel Reasons")
                {
                    Caption = 'Cancel Reasons';
                    RunObject = Page "Cancel Reason";
                }
                action("Order Types")
                {
                    Caption = 'Order Types';
                    RunObject = Page "Order Types";
                }
                action("Payment Terms")
                {
                    Caption = 'Payment Terms';
                    RunObject = Page "Payment Terms";
                }
                action("Payment Methods")
                {
                    Caption = 'Payment Methods';
                    RunObject = Page "Payment Methods";
                }
                action("Shipping Agent")
                {
                    Caption = 'Shipping Agent';
                    RunObject = Page "Shipping Agents";
                }
                action("Shipment Methods")
                {
                    Caption = 'Shipment Methods';
                    RunObject = Page "Shipment Methods";
                }
                action(Versandeinheiten)
                {
                    Caption = 'Versandeinheiten';
                    RunObject = Page "Shipping Units";
                }
                action("Shipping Costs")
                {
                    Caption = 'Shipping Costs';
                    RunObject = Page "Shipping Costs";
                }
                action("Type of Send Invoices")
                {
                    Caption = 'Type of Send Invoices';
                    RunObject = Page "Type of Send Doucments";
                }
                action("Quality Check Types")
                {
                    Caption = 'Quality Check Types';
                    RunObject = Page "Quality Check Types";
                }
                action("Quality Check Criterias")
                {
                    Caption = 'Quality Check Criterias';
                    RunObject = Page "Quality Check Criterias";
                }
                action("Quality Check Ratings")
                {
                    Caption = 'Quality Check Ratings';
                    RunObject = Page "Quality Check Ratings";
                }
                action("Picking Proposal Batch Setup List")
                {
                    Caption = 'Picking Proposal Batch Setup List';
                    RunObject = Page "Pick. Prop. Batch Setup List";
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079219)
                {
                    Caption = 'Control Lines WWS';
                    RunObject = Page "Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    Caption = 'Control Lines EDI';
                    RunObject = Page "Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    Caption = 'Control Lines IC';
                    RunObject = Page "Control Lines IC";
                }
                action("Control Lines NAS")
                {
                    Caption = 'Control Lines NAS';
                    RunObject = Page "Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    Caption = 'Control Lines FICO';
                    RunObject = Page "Control Lines FICO";
                }
                action("<Page Control Line Company Setup>")
                {
                    Caption = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "Control Line Company Setup";
                }
            }
        }
    }
}

