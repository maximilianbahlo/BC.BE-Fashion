page 5232728 "Sales Area Mgt. Role Center"
{
    // BEDAV USC 13.07.16 Rollencenter angelegt, auf Basis Vorlage aus ENTW_FN_Demo_2016 (Ticket 719)
    // #347 BEDAV FL 01.12.16 - Kontrollzeilen
    // 
    // BEDAV YB 22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" eingefügt

    Caption = 'Sales Area Management Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control5079208)
            {
                ShowCaption = false;
                part(Control5079214; "Sales Area Mgt. Activities")
                {
                }
                systempart(Control5079206; Outlook)
                {
                }
                systempart(Control5079205; MyNotes)
                {
                }
            }
            group(Control5079204)
            {
                ShowCaption = false;
                part(Control5079203; "Generic Chart")
                {
                    AccessByPermission = TableData "Acc. Schedule Name" = R;
                }
                part(Control5079202; "My Customers")
                {
                }
                part(Control5079201; "My Vendors")
                {
                }
                part(Control5079200; "My Items")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Tasks)
            {
                Caption = 'Tasks';
                action("Sales per Location an Period")
                {
                    Caption = 'Sales per Location an Period';
                    Image = Sales;
                    RunObject = Page "Sales per Location an Period";
                }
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
                action("Item Search")
                {
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "Item Search";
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
                action("Purchases & Payables Setup")
                {
                    Caption = 'Purchases & Payables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Purchases & Payables Setup";
                }
                action("Fashion Setup")
                {
                    Caption = 'Fashion Setup';
                    Image = Setup;
                    RunObject = Page "Fashion Setup";
                }
            }
            group(Action5079249)
            {
                Caption = 'Administration';
                action("Item Tracking")
                {
                    Caption = 'Item Tracking';
                    Image = Certificate;
                    RunObject = Page "In-Season Controlling Matrix";
                }
                action("Item Monitoring")
                {
                    Caption = 'Item Monitoring';
                    Image = AnalysisView;
                    RunObject = Page "Item View Matrix";
                }
                action(Action5079216)
                {
                    Caption = 'Sales per Location an Period';
                    Image = Aging;
                    RunObject = Page "Sales per Location an Period";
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
            group(Admin)
            {
                Caption = 'Admin';
            }
        }
        area(embedding)
        {
            action("Control Lines WWS")
            {
                Caption = 'Control Lines WWS';
                RunObject = Page "Control Lines WWS";
            }
            action("NOS Replenishment")
            {
                Caption = 'NOS Replenishment';
                RunObject = Page "Replenishment List";
            }
            action("Price Management")
            {
                Caption = 'Price Management';
                RunObject = Page "Price Management List";
            }
            action("Item Distribution List")
            {
                Caption = 'Item Distribution List';
                RunObject = Page "Item Distribution List";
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
            action("Models List")
            {
                Caption = 'Models List';
                RunObject = Page "Model List";
            }
            action("Item Journals")
            {
                Caption = 'Item Journals';
                RunObject = Page "Item Journal Batches";
            }
        }
        area(sections)
        {
            group("Retail Management")
            {
                Caption = 'Retail Management';
                Image = ResourcePlanning;
                action(Salespeople)
                {
                    Caption = 'Salespeople';
                    Image = ExportSalesPerson;
                    RunObject = Page "Salespersons/Purchasers";
                }
                action("Keep on Stock Quantity")
                {
                    Caption = 'Keep on Stock Quantity';
                    RunObject = Page "Keep in Stock Quantities";
                }
                action("NOS Correction Factor")
                {
                    Caption = 'NOS Correction Factor';
                    RunObject = Page "NOS Correction Factor";
                }
                action("NOS Sales Entry to Replenish")
                {
                    Caption = 'NOS Sales Entry to Replenish';
                    RunObject = Page "NOS Sales Entry to Replenish";
                }
                action(Action5079225)
                {
                    Caption = 'Price Management';
                    RunObject = Page "Price Management List";
                }
                action("EAN List")
                {
                    Caption = 'EAN List';
                    RunObject = Page "EAN List";
                }
                action("Brands List")
                {
                    Caption = 'Brands List';
                    RunObject = Page "Brands List";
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
                action(Action5079267)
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

