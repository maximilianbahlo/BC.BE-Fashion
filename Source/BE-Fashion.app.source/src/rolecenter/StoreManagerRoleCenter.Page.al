/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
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
                    ApplicationArea = All;
                }
                systempart(Control1901420308; Outlook)
                {
                    ApplicationArea = All;
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control1905989608; "My Items")
                {
                    ApplicationArea = All;
                }
                systempart(Control1901377608; MyNotes)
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
                action("Replenishment Document")
                {
                    ApplicationArea = All;
                    Caption = 'Replenishment Document';
                    Tooltip = 'Replenishment Document';
                    Image = NewDocument;
                    RunObject = Page Replenishment;
                    RunPageMode = Create;
                }
                action("Transfer Order")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Order';
                    Tooltip = 'Transfer Order';
                    Image = NewTransferOrder;
                    RunObject = Page "Transfer Order";
                    RunPageMode = Create;
                }
                action("Redistribution Document")
                {
                    ApplicationArea = All;
                    Caption = 'Redistribution Document';
                    Tooltip = 'Redistribution Document';
                    Image = NewTransferOrder;
                    RunObject = Page "Redistribution Document";
                    RunPageMode = Create;
                }
                action("Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Price Management';
                    Tooltip = 'Price Management';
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
                    ApplicationArea = All;
                    Caption = 'Prepare Redistribution';
                    Tooltip = 'Prepare Redistribution';
                    Image = CalculateShipment;
                    RunObject = Report "Prepare Redistribution";
                }
            }
        }
        area(embedding)
        {
            action("Control Lines WWS")
            {
                ApplicationArea = All;
                Caption = 'Control Lines WWS';
                Tooltip = 'Control Lines WWS';
                RunObject = Page "Control Lines WWS";
            }
            action(Stores)
            {
                ApplicationArea = All;
                Caption = 'Stores';
                Tooltip = 'Stores';
                RunObject = Page "Location List";
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                Tooltip = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
            }
            action(Transfers)
            {
                ApplicationArea = All;
                Caption = 'Transfers';
                Tooltip = 'Transfers';
                RunObject = Page "Transfer Orders";
            }
            action(Redistributions)
            {
                ApplicationArea = All;
                Caption = 'Redistributions';
                Tooltip = 'Redistributions';
                RunObject = Page "Redistribution List";
            }
            action("Price Management Locations")
            {
                ApplicationArea = All;
                Caption = 'Price Management Locations';
                Tooltip = 'Price Management Locations';
                RunObject = Page "Price Management Locations";
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = Page "Label Print Jobs";
                ToolTip = 'Label Print Jobs.';
            }
            action(Action1119402010)
            {
                ApplicationArea = All;
                Caption = 'Price Management';
                Tooltip = 'Price Management';
                RunObject = Page "Price Management List";
            }
            action(Campaigns)
            {
                ApplicationArea = All;
                Caption = 'Campaigns';
                Tooltip = 'Campaigns';
                RunObject = Page "Campaign List";
            }
            action(Segments)
            {
                ApplicationArea = All;
                Caption = 'Segments';
                Tooltip = 'Segments';
                Image = Segment;
                RunObject = Page "Segment List";
            }
            action(Salespeople)
            {
                ApplicationArea = All;
                Caption = 'Salespeople';
                Tooltip = 'Salespeople';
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
                    ApplicationArea = All;
                    Caption = 'Items';
                    Tooltip = 'Items';
                    RunObject = Page "Item List";
                }
                action("EAN List")
                {
                    ApplicationArea = All;
                    Caption = 'EAN List';
                    Tooltip = 'EAN List';
                    RunObject = Page "EAN List";
                }
                action(Division)
                {
                    ApplicationArea = All;
                    Caption = 'Division';
                    Tooltip = 'Division';
                    RunObject = Page Division;
                }
                action("Main Waregroup")
                {
                    ApplicationArea = All;
                    Caption = 'Main Waregroup';
                    Tooltip = 'Main Waregroup';
                    RunObject = Page "Main Waregroup";
                }
                action("Item Categories")
                {
                    ApplicationArea = All;
                    Caption = 'Item Categories';
                    Tooltip = 'Item Categories';
                    RunObject = Page "Item Categories";
                }
                action("Brands List")
                {
                    ApplicationArea = All;
                    Caption = 'Brands List';
                    Tooltip = 'Brands List';
                    RunObject = Page "Brands List";
                }
                action("Size Runs List")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs List';
                    Tooltip = 'Size Runs List';
                    RunObject = Page "Size Run List";
                }
                action("Size List")
                {
                    ApplicationArea = All;
                    Caption = 'Size List';
                    Tooltip = 'Size List';
                    RunObject = Page "Size List";
                }
                action(Colours)
                {
                    ApplicationArea = All;
                    Caption = 'Colours';
                    Tooltip = 'Colours';
                    RunObject = Page Colours;
                }
                action("Price Class")
                {
                    ApplicationArea = All;
                    Caption = 'Price Class';
                    Tooltip = 'Price Class';
                    RunObject = Page "Price Class";
                }
                action("Rounded Prices List")
                {
                    ApplicationArea = All;
                    Caption = 'Rounded Prices List';
                    Tooltip = 'Rounded Prices List';
                    RunObject = Page "Rounded Prices List";
                }
                action("Sales Bonus Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Codes';
                    Tooltip = 'Sales Bonus Codes';
                    RunObject = Page "Sales Bonus";
                }
                action("Label Type")
                {
                    ApplicationArea = All;
                    Caption = 'Label Type';
                    Tooltip = 'Label Type';
                    RunObject = Page "Label Type";
                }
                action("Fashion Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Dimensions';
                    Tooltip = 'Fashion Dimensions';
                    RunObject = Page "Fashion Dimensions";
                }
                action(Seasons)
                {
                    ApplicationArea = All;
                    Caption = 'Seasons';
                    Tooltip = 'Seasons';
                    RunObject = Page Season;
                }
                action("Location List")
                {
                    ApplicationArea = All;
                    Caption = 'Location List';
                    Tooltip = 'Location List';
                    RunObject = Page "Location List";
                }
                action("Location Group")
                {
                    ApplicationArea = All;
                    Caption = 'Location Group';
                    Tooltip = 'Location Group';
                    RunObject = Page "Location Group";
                }
                action("Sales Zone")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Zone';
                    Tooltip = 'Sales Zone';
                    RunObject = Page "Sales Zone";
                }
                action("Branch Ranking")
                {
                    ApplicationArea = All;
                    Caption = 'Branch Ranking';
                    Tooltip = 'Branch Ranking';
                    RunObject = Page "Branch Ranking";
                }
                action(Vendors)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    RunObject = Page "Vendor List";
                }
                action(Customers)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    Tooltip = 'Customers';
                    RunObject = Page "Customer List";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Receipts';
                    Tooltip = 'Posted Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                }
                action("Posted Transfer Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    Tooltip = 'Posted Transfer Shipments';
                    RunObject = Page "Posted Transfer Shipments";
                }
                action("Posted Transfer Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    Tooltip = 'Posted Transfer Receipts';
                    RunObject = Page "Posted Transfer Receipts";
                }
                action("Posted Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Price Management';
                    Tooltip = 'Posted Price Management';
                    RunObject = Page "Posted Price Management List";
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079208)
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    Tooltip = 'Control Lines WWS';
                    RunObject = Page "Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    Tooltip = 'Control Lines EDI';
                    RunObject = Page "Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    Tooltip = 'Control Lines IC';
                    RunObject = Page "Control Lines IC";
                }
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    Tooltip = 'Control Lines NAS';
                    RunObject = Page "Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    Tooltip = 'Control Lines FICO';
                    RunObject = Page "Control Lines FICO";
                }
                action("<Page Control Line Company Setup>")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Tooltip = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "Control Line Company Setup";
                }
            }
        }
    }
}

