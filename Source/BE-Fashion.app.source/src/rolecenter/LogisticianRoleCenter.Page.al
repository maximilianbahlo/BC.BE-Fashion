page 5232603 "Logistician Role Center"
{
    // BEDAV YB 22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" eingefügt
    // beterna CLI 24.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt

    Caption = 'Logistician Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724808)
            {
                ShowCaption = false;
                part(Control1901552008; "Logistician Activities")
                {
                }
                systempart(Control1901377608; MyNotes)
                {
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control1901420308; "My Items")
                {
                }
                part(Control50020; "My Vendors")
                {
                }
                part(Control50021; "My Customers")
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
                action(Availability)
                {
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = Page "Availability List";
                }
                action("Wholesale Availibility")
                {
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "Whole Sale Availability";
                }
                action("Sales Order Statistic")
                {
                    Caption = 'Sales Order Statistic';
                    Image = Statistics;
                    RunObject = Page "Sales Order Statistic Filter";
                }
                action("Sales Orders to Ship")
                {
                    Caption = 'Sales Orders to Ship';
                    Image = Statistics;
                    RunObject = Page "Sales Orders To Ship Statistic";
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
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Purchases & Payables Setup")
                {
                    Caption = 'Purchases & Payables Setup';
                    Image = WarehouseSetup;
                    RunObject = Page "Warehouse Setup";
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
                action("Item &Tracing")
                {
                    Caption = 'Item &Tracing';
                    Image = ItemTracing;
                    RunObject = Page "Item Tracing";
                }
            }
        }
        area(reporting)
        {
        }
        area(embedding)
        {
            action(Advices)
            {
                Caption = 'Advices';
                RunObject = Page "Advice List";
            }
            action("Receipt Book List")
            {
                Caption = 'Receipt Book List';
                RunObject = Page "Receipt Book List";
            }
            action("Warehouse Receipts")
            {
                Caption = 'Warehouse Receipts';
                RunObject = Page "Warehouse Receipts";
            }
            action("Picking Proposals")
            {
                Caption = 'Picking Proposals';
                RunObject = Page "Picking Proposal List";
            }
            action("Warehouse Shipments")
            {
                Caption = 'Warehouse Shipments';
                RunObject = Page "Warehouse Shipment List";
            }
            action(Packages)
            {
                Caption = 'Packages';
                RunObject = Page "Package List";
            }
            action("Print Jobs")
            {
                Caption = 'Print Jobs';
                RunObject = Page "Printjob List";
            }
            action("Transfer Orders")
            {
                Caption = 'Transfer Orders';
                Image = Document;
                RunObject = Page "Transfer Orders";
            }
            action("Logistic Corrections")
            {
                Caption = 'Logistic Corrections';
                RunObject = Page "Logistic Corrections";
            }
            action("Quality Checks")
            {
                Caption = 'Quality Checks';
                RunObject = Page "Quality Checks";
            }
            action("Freight Documents")
            {
                Caption = 'Freight Documents';
                RunObject = Page "Freight Documents";
            }
        }
        area(sections)
        {
            group("Phys. Inventory")
            {
                Caption = 'Phys. Inventory';
                Image = Confirm;
                action("Phys. Inventory Management")
                {
                    Caption = 'Phys. Inventory Management';
                    RunObject = Page "Phys. Inventory Management";
                }
                action("Phys. Inventory Order List")
                {
                    Caption = 'Phys. Inventory Order List';
                    RunObject = Page "Physical Inventory Orders";
                }
                action("Phys. Inventory Recording List")
                {
                    Caption = 'Phys. Inventory Recording List';
                    RunObject = Page "Phys. Inventory Recording List";
                }
                action("Posted Phys. Inventory Management")
                {
                    Caption = 'Posted Phys. Inventory Management';
                    RunObject = Page "Phys. Inventory Date Archive";
                }
                action("Posted Phys. Invt. Order List")
                {
                    Caption = 'Posted Phys. Invt. Order List';
                    RunObject = Page "Posted Phys. Invt. Order List";
                }
                action("Posted Phys. Inventory Recording List")
                {
                    Caption = 'Posted Phys. Inventory Recording List';
                    RunObject = Page "Posted Phys. Invt. Rec. List";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Advices")
                {
                    Caption = 'Posted Advices';
                    RunObject = Page "Posted Advice List";
                }
                action("Posted Whse. Receipts")
                {
                    Caption = 'Posted Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                }
                action("Posted Whse. Shipment List")
                {
                    Caption = 'Posted Whse. Shipment List';
                    RunObject = Page "Posted Whse. Shipment List";
                }
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Sales Shipments")
                {
                    Caption = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Transfer Receipts")
                {
                    Caption = 'Posted Transfer Receipts';
                    RunObject = Page "Posted Transfer Receipts";
                }
                action("Posted Transfer Shipments")
                {
                    Caption = 'Posted Transfer Shipments';
                    RunObject = Page "Posted Transfer Shipments";
                }
                action("Posted Logistic Corrections")
                {
                    Caption = 'Posted Logistic Corrections';
                    RunObject = Page "Posted Logistic Corrections";
                }
                action("Freight Documents Archive")
                {
                    Caption = 'Freight Documents Archive';
                    RunObject = Page "Freight Document Archives";
                }
            }
            group(Setup)
            {
                Caption = 'Setup';
                Image = Setup;
                action(Models)
                {
                    Caption = 'Models';
                    RunObject = Page "Model List";
                }
                action(Items)
                {
                    Caption = 'Items';
                    RunObject = Page "Item List";
                }
                action(Ingredients)
                {
                    Caption = 'Ingredients';
                    RunObject = Page "Ingredient List";
                }
                action(Locations)
                {
                    Caption = 'Locations';
                    RunObject = Page "Location List";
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
                action("Control Lines WWS")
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

