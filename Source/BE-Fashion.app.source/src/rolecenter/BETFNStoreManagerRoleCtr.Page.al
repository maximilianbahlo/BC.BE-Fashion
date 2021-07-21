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
                    Image = NewDocument;
                    RunObject = Page "BET FN Replenishment";
                    RunPageMode = Create;
                    ToolTip = 'Specifies the Replenishment Document action.';
                }
                action("Transfer Order")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Order';
                    Image = NewTransferOrder;
                    RunObject = Page "Transfer Order";
                    RunPageMode = Create;
                    ToolTip = 'Specifies the Transfer Order action.';
                }
                action("Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Price Management';
                    Image = NewDocument;
                    RunObject = Page "BET FN Price Mgt";
                    RunPageMode = Create;
                    ToolTip = 'Specifies the Price Management action.';
                }
            }
            group(Tasks)
            {
                Caption = 'Tasks';
                action("Sales per Location an Period")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location an Period';
                    Image = Sales;
                    RunObject = Page "BET FN Sales Per Loc And Prd";
                    ToolTip = 'Specifies the Sales per Location an Period action.';
                }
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
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                    ToolTip = 'Specifies the Wholesale Availibility action.';
                }
                action("Purchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Purchase Ord Stats Fltr";
                    ToolTip = 'Specifies the Purchase Order Statistic action.';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "BET FN Item Search";
                    ToolTip = 'Specifies the Item Search action.';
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
            action(Stores)
            {
                ApplicationArea = All;
                Caption = 'Stores';
                RunObject = Page "Location List";
                ToolTip = 'Specifies the Stores action.';
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
                ToolTip = 'Specifies the Purchase Orders action.';
            }
            action(Transfers)
            {
                ApplicationArea = All;
                Caption = 'Transfers';
                RunObject = Page "Transfer Orders";
                ToolTip = 'Specifies the Transfers action.';
            }
            action("Price Management Locations")
            {
                ApplicationArea = All;
                Caption = 'Price Management Locations';
                RunObject = Page "BET FN Price Mgt Locs";
                ToolTip = 'Specifies the Price Management Locations action.';
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = Page "BET FN Label Print Jobs";
                ToolTip = 'Specifies the Label Print Jobs action.';
            }
            action(Action1119402010)
            {
                ApplicationArea = All;
                Caption = 'Price Management';
                RunObject = Page "BET FN Price Mgt List";
                ToolTip = 'Specifies the Price Management action.';
            }
            action(Campaigns)
            {
                ApplicationArea = All;
                Caption = 'Campaigns';
                RunObject = Page "Campaign List";
                ToolTip = 'Specifies the Campaigns action.';
            }
            action(Segments)
            {
                ApplicationArea = All;
                Caption = 'Segments';
                Image = Segment;
                RunObject = Page "Segment List";
                ToolTip = 'Specifies the Segments action.';
            }
            action(Salespeople)
            {
                ApplicationArea = All;
                Caption = 'Salespeople';
                Image = ExportSalesPerson;
                RunObject = Page "Salespersons/Purchasers";
                ToolTip = 'Specifies the Salespeople action.';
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
                    RunObject = page "Location List";
                    ToolTip = 'Specifies the Locations action.';
                }
                action(Vendors)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    RunObject = Page "Vendor List";
                    ToolTip = 'Specifies the Vendors action.';
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    RunObject = Page "BET FN Label Type";
                    ToolTip = 'Specifies the Label Types action.';
                }
                action(Models)
                {
                    ApplicationArea = All;
                    Caption = 'Models';
                    RunObject = Page "BET FN Model List";
                    ToolTip = 'Specifies the Models action.';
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
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                    ToolTip = 'Specifies the Posted Whse. Receipts action.';
                }
                action("Posted Transfer Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    RunObject = Page "Posted Transfer Shipments";
                    ToolTip = 'Specifies the Posted Transfer Shipments action.';
                }
                action("Posted Transfer Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    RunObject = Page "Posted Transfer Receipts";
                    ToolTip = 'Specifies the Posted Transfer Receipts action.';
                }
                action("Posted Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Price Management';
                    RunObject = Page "BET FN Posted Price Mgt Lt";
                    ToolTip = 'Specifies the Posted Price Management action.';
                }
                action("Package Archive")
                {
                    ApplicationArea = All;
                    Caption = 'Package Archive';
                    RunObject = page "BET FN Package Archive List";
                    ToolTip = 'Specifies the Package Archive action.';
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079208)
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

