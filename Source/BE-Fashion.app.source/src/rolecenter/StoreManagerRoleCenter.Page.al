page 5232600 "Store Manager Role Center"
{
    // #347 BEDAV FL 01.12.16 - Kontrollzeilen
    // 
    // BEDAV YB 22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" eingefügt
    // beterna KWE 10.07.19 - Action Nachsortierbelege entfernt

    Caption = 'Store Manager Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724808)
            {
                ShowCaption = false;
                part(Control5079200; "Store Manager Activities")
                {
                }
                systempart(Control1901420308; Outlook)
                {
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control1905989608; "My Items")
                {
                }
                systempart(Control1901377608; MyNotes)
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
                action("Replenishment Document")
                {
                    Caption = 'Replenishment Document';
                    Image = NewDocument;
                    RunObject = Page Replenishment;
                    RunPageMode = Create;
                }
                action("Transfer Order")
                {
                    Caption = 'Transfer Order';
                    Image = NewTransferOrder;
                    RunObject = Page "Transfer Order";
                    RunPageMode = Create;
                }
                action("Redistribution Document")
                {
                    Caption = 'Redistribution Document';
                    Image = NewTransferOrder;
                    RunObject = Page "Redistribution Document";
                    RunPageMode = Create;
                }
                action("Price Management")
                {
                    Caption = 'Price Management';
                    Image = NewDocument;
                    RunObject = Page "Price Management";
                    RunPageMode = Create;
                }
            }
            group(Tasks)
            {
                Caption = 'Tasks';
                action("Prepare Redistribution")
                {
                    Caption = 'Prepare Redistribution';
                    Image = CalculateShipment;
                    RunObject = Report "Prepare Redistribution";
                }
            }
        }
        area(reporting)
        {
            action("Location Inventory and Sales")
            {
                Caption = 'Location Inventory and Sales';
                RunObject = Report "Location Invent Sale with Res";
            }
            action("Inventory by Season and Location")
            {
                Caption = 'Inventory by Season and Location';
                Image = "Report";
                RunObject = Report "Inventory Season and Location";
            }
            action("Item Flow List")
            {
                Caption = 'Item Flow List';
                Image = "Report";
                RunObject = Report "Item Flow List";
            }
            action("Vendor KER")
            {
                Caption = 'Vendor KER';
                RunObject = Report "Vendor KER";
            }
            action("KER Main Waregroup")
            {
                Caption = 'KER Main Waregroup';
                RunObject = Report "Main Waregroup KER";
            }
        }
        area(embedding)
        {
            action("Control Lines WWS")
            {
                Caption = 'Control Lines WWS';
                RunObject = Page "Control Lines WWS";
            }
            action(Stores)
            {
                Caption = 'Stores';
                RunObject = Page "Location List";
            }
            action("Purchase Orders")
            {
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
            }
            action(Transfers)
            {
                Caption = 'Transfers';
                RunObject = Page "Transfer Orders";
            }
            action(Redistributions)
            {
                Caption = 'Redistributions';
                RunObject = Page "Redistribution List";
            }
            action("Price Management Locations")
            {
                Caption = 'Price Management Locations';
                RunObject = Page "Price Management Locations";
            }
            action("Print Jobs")
            {
                Caption = 'Print Jobs';
                RunObject = Page "Printjob List";
            }
            action(Action1119402010)
            {
                Caption = 'Price Management';
                RunObject = Page "Price Management List";
            }
            action(Campaigns)
            {
                Caption = 'Campaigns';
                RunObject = Page "Campaign List";
            }
            action(Segments)
            {
                Caption = 'Segments';
                Image = Segment;
                RunObject = Page "Segment List";
            }
            action(Salespeople)
            {
                Caption = 'Salespeople';
                Image = ExportSalesPerson;
                RunObject = Page "Salespersons/Purchasers";
            }
        }
        area(sections)
        {
            group("Master Datas")
            {
                Caption = 'Master Datas';
                Image = ReferenceData;
                action(Items)
                {
                    Caption = 'Items';
                    RunObject = Page "Item List";
                }
                action("EAN List")
                {
                    Caption = 'EAN List';
                    RunObject = Page "EAN List";
                }
                action(Division)
                {
                    Caption = 'Division';
                    RunObject = Page Division;
                }
                action("Main Waregroup")
                {
                    Caption = 'Main Waregroup';
                    RunObject = Page "Main Waregroup";
                }
                action("Item Categories")
                {
                    Caption = 'Item Categories';
                    RunObject = Page "Item Categories";
                }
                action("Brands List")
                {
                    Caption = 'Brands List';
                    RunObject = Page "Brands List";
                }
                action("Size Runs List")
                {
                    Caption = 'Size Runs List';
                    RunObject = Page "Size Run List";
                }
                action("Size List")
                {
                    Caption = 'Size List';
                    RunObject = Page "Size List";
                }
                action(Colours)
                {
                    Caption = 'Colours';
                    RunObject = Page Colours;
                }
                action("Price Class")
                {
                    Caption = 'Price Class';
                    RunObject = Page "Price Class";
                }
                action("Rounded Prices List")
                {
                    Caption = 'Rounded Prices List';
                    RunObject = Page "Rounded Prices List";
                }
                action("Sales Bonus Codes")
                {
                    Caption = 'Sales Bonus Codes';
                    RunObject = Page "Sales Bonus";
                }
                action("Label Type")
                {
                    Caption = 'Label Type';
                    RunObject = Page "Label Type";
                }
                action("Fashion Dimensions")
                {
                    Caption = 'Fashion Dimensions';
                    RunObject = Page "Fashion Dimensions";
                }
                action(Seasons)
                {
                    Caption = 'Seasons';
                    RunObject = Page Season;
                }
                action("Location List")
                {
                    Caption = 'Location List';
                    RunObject = Page "Location List";
                }
                action("Location Group")
                {
                    Caption = 'Location Group';
                    RunObject = Page "Location Group";
                }
                action("Sales Zone")
                {
                    Caption = 'Sales Zone';
                    RunObject = Page "Sales Zone";
                }
                action("Branch Ranking")
                {
                    Caption = 'Branch Ranking';
                    RunObject = Page "Branch Ranking";
                }
                action(Vendors)
                {
                    Caption = 'Vendors';
                    RunObject = Page "Vendor List";
                }
                action(Customers)
                {
                    Caption = 'Customers';
                    RunObject = Page "Customer List";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Whse. Receipts")
                {
                    Caption = 'Posted Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                }
                action("Posted Transfer Shipments")
                {
                    Caption = 'Posted Transfer Shipments';
                    RunObject = Page "Posted Transfer Shipments";
                }
                action("Posted Transfer Receipts")
                {
                    Caption = 'Posted Transfer Receipts';
                    RunObject = Page "Posted Transfer Receipts";
                }
                action("Posted Price Management")
                {
                    Caption = 'Posted Price Management';
                    RunObject = Page "Posted Price Management List";
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079208)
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

