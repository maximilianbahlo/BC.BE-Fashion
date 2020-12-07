/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232728 "BET FN Sales Area Mgt Role Ctr"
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
                part(Control5079214; "BET FN Sales Area Mgt Activs")
                {
                    ApplicationArea = All;
                }
                systempart(Control5079206; Outlook)
                {
                    ApplicationArea = All;
                }
                systempart(Control5079205; MyNotes)
                {
                    ApplicationArea = All;
                }
            }
            group(Control5079204)
            {
                ShowCaption = false;
                part(Control5079203; "Generic Chart")
                {
                    ApplicationArea = All;
                    AccessByPermission = TableData "Acc. Schedule Name" = R;
                }
                part(Control5079202; "My Customers")
                {
                    ApplicationArea = All;
                }
                part(Control5079201; "My Vendors")
                {
                    ApplicationArea = All;
                }
                part(Control5079200; "My Items")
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
            group(Administration)
            {
                Caption = 'Administration';
                action("Purchases & Payables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Purchases & Payables Setup';
                    Tooltip = 'Purchases & Payables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Purchases & Payables Setup";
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
            group(Action5079249)
            {
                Caption = 'Administration';
                action("Item Tracking")
                {
                    ApplicationArea = All;
                    Caption = 'Item Tracking';
                    Tooltip = 'Item Tracking';
                    Image = Certificate;
                    RunObject = Page "BET FN In Season Ctrlg Mtx";
                }
                action("Item Monitoring")
                {
                    ApplicationArea = All;
                    Caption = 'Item Monitoring';
                    Tooltip = 'Item Monitoring';
                    Image = AnalysisView;
                    RunObject = Page "BET FN Item View Matrix";
                }
                action(Action5079216)
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location an Period';
                    Tooltip = 'Sales per Location an Period';
                    Image = Aging;
                    RunObject = Page "BET FN Sales Per Loc And Prd";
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
            group(Admin)
            {
                Caption = 'Admin';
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
            action("NOS Replenishment")
            {
                ApplicationArea = All;
                Caption = 'NOS Replenishment';
                Tooltip = 'NOS Replenishment';
                RunObject = Page "BET FN Replenishment List";
            }
            action("Price Management")
            {
                ApplicationArea = All;
                Caption = 'Price Management';
                Tooltip = 'Price Management';
                RunObject = Page "BET FN Price Mgt List";
            }
            action("Item Distribution List")
            {
                ApplicationArea = All;
                Caption = 'Item Distribution List';
                Tooltip = 'Item Distribution List';
                RunObject = Page "BET FN Item Distribution List";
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
                ToolTip = 'Label Print Jobs.';
            }
            action("Models List")
            {
                ApplicationArea = All;
                Caption = 'Models List';
                Tooltip = 'Models List';
                RunObject = Page "BET FN Model List";
            }
            action("Item Journals")
            {
                ApplicationArea = All;
                Caption = 'Item Journals';
                Tooltip = 'Item Journals';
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
                    ApplicationArea = All;
                    Caption = 'Salespeople';
                    Tooltip = 'Salespeople';
                    Image = ExportSalesPerson;
                    RunObject = Page "Salespersons/Purchasers";
                }
                action("Keep on Stock Quantity")
                {
                    ApplicationArea = All;
                    Caption = 'Keep on Stock Quantity';
                    Tooltip = 'Keep on Stock Quantity';
                    RunObject = Page "BET FN Keep In Stock Qties";
                }
                action("NOS Correction Factor")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Correction Factor';
                    Tooltip = 'NOS Correction Factor';
                    RunObject = Page "BET FN NOS Correction Factor";
                }
                action("NOS Sales Entry to Replenish")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Sales Entry to Replenish';
                    Tooltip = 'NOS Sales Entry to Replenish';
                    RunObject = Page "BET FN NOS Sales Ent To Rplnsh";
                }
                action(Action5079225)
                {
                    ApplicationArea = All;
                    Caption = 'Price Management';
                    Tooltip = 'Price Management';
                    RunObject = Page "BET FN Price Mgt List";
                }
                action("EAN List")
                {
                    ApplicationArea = All;
                    Caption = 'EAN List';
                    Tooltip = 'EAN List';
                    RunObject = Page "BET FN EAN List";
                }
                action("Brands List")
                {
                    ApplicationArea = All;
                    Caption = 'Brands List';
                    Tooltip = 'Brands List';
                    RunObject = Page "BET FN Brands List";
                }
                action("Price Class")
                {
                    ApplicationArea = All;
                    Caption = 'Price Class';
                    Tooltip = 'Price Class';
                    RunObject = Page "BET FN Price Classification";
                }
                action("Rounded Prices List")
                {
                    ApplicationArea = All;
                    Caption = 'Rounded Prices List';
                    Tooltip = 'Rounded Prices List';
                    RunObject = Page "BET FN Rounded Prices List";
                }
                action("Sales Bonus Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Codes';
                    Tooltip = 'Sales Bonus Codes';
                    RunObject = Page "BET FN Sales Bonus";
                }
                action("Label Type")
                {
                    ApplicationArea = All;
                    Caption = 'Label Type';
                    Tooltip = 'Label Type';
                    RunObject = Page "BET FN Label Type";
                }
                action("Sales Zone")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Zone';
                    Tooltip = 'Sales Zone';
                    RunObject = Page "BET FN Sales Zone";
                }
                action("Branch Ranking")
                {
                    ApplicationArea = All;
                    Caption = 'Branch Ranking';
                    Tooltip = 'Branch Ranking';
                    RunObject = Page "BET FN Branch Ranking";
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
                    RunObject = Page "BET FN Posted Price Mgt Lt";
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079267)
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

