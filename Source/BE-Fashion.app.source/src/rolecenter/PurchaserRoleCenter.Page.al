page 5232602 "Purchaser Role Center"
{
    // BEDAV BSF 11.03.2014 - neue Action für Ordervorschläge
    // #347 BEDAV FL 01.12.16 - Kontrollzeilen
    // 
    // BEDAV YB 22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" eingefügt

    Caption = 'Purchaser Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724808)
            {
                ShowCaption = false;
                part(Control1906428508; "Purchaser Activities")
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
                part(Control1902476008; "My Vendors")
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
                action(Vendor)
                {
                    Caption = 'Vendor';
                    Image = Vendor;
                    RunObject = Page "Vendor Card";
                    RunPageMode = Create;
                }
                action("Purchase Order")
                {
                    Caption = 'Purchase Order';
                    Image = Document;
                    RunObject = Page "Purchase Order";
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
                action("Wholesale Availibility")
                {
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "Whole Sale Availability";
                }
                action("Purchase Order Statistic")
                {
                    Caption = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = Page "Purchase Order Statistic Filt.";
                }
                action("Purchase Lines Selection")
                {
                    Caption = 'Purchase Lines Selection';
                    Image = FilterLines;
                    RunObject = Page "Purchase Lines Selection";
                }
                action(Availability)
                {
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = Page "Availability List";
                }
                action("Item Search")
                {
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "Item Search";
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Purchases & Payables Setup")
                {
                    Caption = 'Purchases & Payables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Purchases & Payables Setup";
                }
                action("Providing Setup")
                {
                    Caption = 'Providing Setup';
                    Image = ProductionSetup;
                    RunObject = Page "Providing Setup";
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
            action(Vendors)
            {
                Caption = 'Vendors';
                RunObject = Page "Vendor List";
            }
            action("Purchase Quotes")
            {
                Caption = 'Purchase Quotes';
                RunObject = Page "Purchase Quotes";
            }
            action("Blanket Purchase Orders")
            {
                Caption = 'Blanket Purchase Orders';
                RunObject = Page "Blanket Purchase Orders";
            }
            action("Order Proposals")
            {
                Caption = 'Order Proposals';
                RunObject = Page "Order Proposal List";
            }
            action("Purchase Orders")
            {
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
            }
            action("Purchase Invoices")
            {
                Caption = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
            }
            action("Purchase Return Orders")
            {
                Caption = 'Purchase Return Orders';
                RunObject = Page "Purchase Return Order List";
            }
            action("Purchase Credit Memos")
            {
                Caption = 'Purchase Credit Memos';
                RunObject = Page "Purchase Credit Memos";
            }
            action(Printjobs)
            {
                Caption = 'Printjobs';
                RunObject = Page "Printjob List";
            }
            action(Advices)
            {
                Caption = 'Advices';
                RunObject = Page "Advice List";
            }
            action("Warehouse Receipts")
            {
                Caption = 'Warehouse Receipts';
                RunObject = Page "Warehouse Receipts";
            }
            action("Quality Checks")
            {
                Caption = 'Quality Checks';
                RunObject = Page "Quality Checks";
            }
            action("Component Providings")
            {
                Caption = 'Component Providings';
                RunObject = Page "Component Providing List";
            }
        }
        area(sections)
        {
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Whse. Receipts")
                {
                    Caption = 'Posted Whse. Receipts';
                    RunObject = Page "Posted Whse. Receipt List";
                }
                action("Posted Advices")
                {
                    Caption = 'Posted Advices';
                    RunObject = Page "Posted Advice List";
                }
                action("Posted Purchase Invoices")
                {
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Return Shipments")
                {
                    Caption = 'Posted Return Shipments';
                    RunObject = Page "Posted Return Shipments";
                }
                action("Posted Purchase Credit Memos")
                {
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                }
            }
            group("Purchase Setup")
            {
                Caption = 'Purchase Setup';
                Image = AdministrationSalesPurchases;
                action("Salespeople/Purchasers")
                {
                    Caption = 'Salespeople/Purchasers';
                    RunObject = Page "Salespersons/Purchasers";
                    Visible = false;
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
                action("Shipping Agents")
                {
                    Caption = 'Shipping Agents';
                    RunObject = Page "Shipping Agents";
                }
                action("Shipment Methods")
                {
                    Caption = 'Shipment Methods';
                    RunObject = Page "Shipment Methods";
                }
                action("Entry/Exit Points")
                {
                    Caption = 'Entry/Exit Points';
                    RunObject = Page "Entry/Exit Points";
                }
                action("Countries/Regions")
                {
                    Caption = 'Countries/Regions';
                    RunObject = Page "Countries/Regions";
                }
                action("Transport Methods")
                {
                    Caption = 'Transport Methods';
                    RunObject = Page "Transport Methods";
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
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079212)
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

