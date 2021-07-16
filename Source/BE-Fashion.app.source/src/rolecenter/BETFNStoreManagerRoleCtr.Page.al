/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232600 "BET FN Store Manager Role Ctr"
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
            part("BET FN Store Manager Activs"; "BET FN Store Manager Activs")
            {
                ApplicationArea = All;
            }
            part("My Vendors"; "My Vendors")
            {
                ApplicationArea = All;
            }
            part("My Items"; "My Items")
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
                action("Replenishment Document")
                {
                    ApplicationArea = All;
                    Caption = 'Replenishment Document';
                    Tooltip = 'Replenishment Document';
                    Image = NewDocument;
                    RunObject = Page "BET FN Replenishment";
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
                action("Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Price Management';
                    Tooltip = 'Price Management';
                    Image = NewDocument;
                    RunObject = Page "BET FN Price Mgt";
                    RunPageMode = Create;
                }
            }
        group(Tasks)
            {
                Caption = 'Tasks';
                action("Sales per Location an Period")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location an Period';
                    Tooltip = 'Sales per Location an Period';
                    Image = Sales;
                    RunObject = Page "BET FN Sales Per Loc And Prd";
                }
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
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Tooltip = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                }
                action("Purchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Statistic';
                    Tooltip = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Purchase Ord Stats Fltr";
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Tooltip = 'Item Search';
                    Image = Item;
                    RunObject = Page "BET FN Item Search";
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
            action("Price Management Locations")
            {
                ApplicationArea = All;
                Caption = 'Price Management Locations';
                Tooltip = 'Price Management Locations';
                RunObject = Page "BET FN Price Mgt Locs";
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = Page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs';
            }
            action(Action1119402010)
            {
                ApplicationArea = All;
                Caption = 'Price Management';
                Tooltip = 'Price Management';
                RunObject = Page "BET FN Price Mgt List";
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
                action(Locations)
                {
                    ApplicationArea = All;
                    Caption = 'Locations';
                    Tooltip = 'Locations';
                    RunObject = page "Location List";
                }                
                action(Vendors)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    RunObject = Page "Vendor List";
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    Tooltip = 'Label Types';
                    RunObject = Page "BET FN Label Type";
                }
                action(Models)
                {
                    ApplicationArea = All;
                    Caption = 'Models';
                    Tooltip = 'Models';
                    RunObject = Page "BET FN Model List";
                }
                // action(Items)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Items';
                //     Tooltip = 'Items';
                //     RunObject = Page "Item List";
                // }
                // action("EAN List")
                // {
                //     ApplicationArea = All;
                //     Caption = 'EANs';
                //     Tooltip = 'EANs';
                //     RunObject = Page "BET FN EAN List";
                // }
                // action(Division)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Divisions';
                //     Tooltip = 'Divisions';
                //     RunObject = Page "BET FN Division";
                // }
                // action("Main Waregroup")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Main Waregroups';
                //     Tooltip = 'Main Waregroups';
                //     RunObject = Page "BET FN Main Waregroup";
                // }
                // action("Item Categories")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Item Categories';
                //     Tooltip = 'Item Categories';
                //     RunObject = Page "Item Categories";
                // }
                // action("Brands List")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Brands';
                //     Tooltip = 'Brands';
                //     RunObject = Page "BET FN Brands List";
                // }
                // action("Size Runs List")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Size Runs';
                //     Tooltip = 'Size Runs';
                //     RunObject = Page "BET FN Size Run List";
                // }
                // action("Size List")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Sizes';
                //     Tooltip = 'Sizes';
                //     RunObject = Page "BET FN Size List";
                // }
                // action(Colours)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Colours';
                //     Tooltip = 'Colours';
                //     RunObject = Page "BET FN Colours";
                // }
                // action("Price Class")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Price Class';
                //     Tooltip = 'Price Class';
                //     RunObject = Page "BET FN Price Classification";
                // }
                // action("Rounded Prices List")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Rounded Prices List';
                //     Tooltip = 'Rounded Prices List';
                //     RunObject = Page "BET FN Rounded Prices List";
                // }
                // action("Sales Bonus Codes")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Sales Bonus Codes';
                //     Tooltip = 'Sales Bonus Codes';
                //     RunObject = Page "BET FN Sales Bonus";
                // }
                // action("Fashion Dimensions")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Fashion Dimensions';
                //     Tooltip = 'Fashion Dimensions';
                //     RunObject = Page "BET FN Fashion Dimensions";
                // }
                // action(Seasons)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Seasons';
                //     Tooltip = 'Seasons';
                //     RunObject = Page "BET FN Season";
                // }
                // action("Location Group")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Location Group';
                //     Tooltip = 'Location Group';
                //     RunObject = Page "BET FN Location Group";
                // }
                // action("Sales Zone")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Sales Zone';
                //     Tooltip = 'Sales Zone';
                //     RunObject = Page "BET FN Sales Zone";
                // }
                // action("Branch Ranking")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Branch Ranking';
                //     Tooltip = 'Branch Ranking';
                //     RunObject = Page "BET FN Branch Ranking";
                // }
                // action(Customers)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Customers';
                //     Tooltip = 'Customers';
                //     RunObject = Page "Customer List";
                // }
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
                    RunObject = Page "BET FN Posted Price Mgt Lt";
                }
                action("Package Archive")
                {
                    ApplicationArea = All;
                    Caption = 'Package Archive';
                    Tooltip = 'Package Archive';
                    RunObject = page "BET FN Package Archive List";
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

