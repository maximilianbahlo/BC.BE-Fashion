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
            part(Control5079214; "BET FN Sales Area Mgt Activs")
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
            group(Tasks)
            {
                Caption = 'Tasks';
                action("Sales per Location and Period")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location and Period';
                    Image = Sales;
                    RunObject = Page "BET FN Sales Per Loc And Prd";
                    ToolTip = 'Specifies the Sales per Location and Period action.';
                }
                action("Items b&y Colours and Sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items b&y Colours and Sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "BET FN Inventory Matrix";
                    ToolTip = 'Specifies the Items b&y Colours and Sizes action.';
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "BET FN Advanced Inventory Info";
                    ToolTip = 'Specifies the Advanced Inventory Information action.';
                }
                action("Item Availability Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availability Matrix';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Item Availability Mtx";
                    ToolTip = 'Specifies the Item Availability Matrix action.';
                }
                action("Wholesale Availability")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availability';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                    ToolTip = 'Specifies the Wholesale Availability action.';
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
            group(Administration)
            {
                Caption = 'Administration';
                action("Purchases & Payables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Purchases & Payables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Purchases & Payables Setup";
                    ToolTip = 'Specifies the Purchases & Payables Setup action.';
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
            group(Action5079249)
            {
                Caption = 'Administration';
                action("Item Tracking")
                {
                    ApplicationArea = All;
                    Caption = 'Item Tracking';
                    Image = Certificate;
                    RunObject = Page "BET FN In Season Ctrlg Mtx";
                    ToolTip = 'Specifies the Item Tracking action.';
                }
                action("Item Monitoring")
                {
                    ApplicationArea = All;
                    Caption = 'Item Monitoring';
                    Image = AnalysisView;
                    RunObject = Page "BET FN Item View Matrix";
                    ToolTip = 'Specifies the Item Monitoring action.';
                }
                action("Sales per Loc and Prd")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location and Period';
                    Image = Aging;
                    RunObject = Page "BET FN Sales Per Loc And Prd";
                    ToolTip = 'Specifies the Sales per Location and Period action.';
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
                RunObject = Page "BET FN Control Lines WWS";
                ToolTip = 'Specifies the Control Lines WWS action.';
            }
            action("NOS Replenishment")
            {
                ApplicationArea = All;
                Caption = 'NOS Replenishments';
                RunObject = Page "BET FN Replenishment List";
                ToolTip = 'Specifies the NOS Replenishments action.';
            }
            action("Price Management")
            {
                ApplicationArea = All;
                Caption = 'Price Managements';
                RunObject = Page "BET FN Price Mgt List";
                ToolTip = 'Specifies the Price Managements action.';
            }
            action("Item Distribution List")
            {
                ApplicationArea = All;
                Caption = 'Item Distributions';
                RunObject = Page "BET FN Item Distribution List";
                ToolTip = 'Specifies the Item Distributions action.';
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
            action("Models List")
            {
                ApplicationArea = All;
                Caption = 'Models';
                RunObject = Page "BET FN Model List";
                ToolTip = 'Specifies the Models action.';
            }
            action("Item Journals")
            {
                ApplicationArea = All;
                Caption = 'Item Journals';
                RunObject = Page "Item Journal Batches";
                ToolTip = 'Specifies the Item Journals action.';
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
                    Image = ExportSalesPerson;
                    RunObject = Page "Salespersons/Purchasers";
                    ToolTip = 'Specifies the Salespeople action.';
                }
                action("Keep on Stock Quantity")
                {
                    ApplicationArea = All;
                    Caption = 'Keep on Stock Quantity';
                    RunObject = Page "BET FN Keep In Stock Qties";
                    ToolTip = 'Specifies the Keep on Stock Quantity action.';
                }
                action("NOS Correction Factor")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Correction Factor';
                    RunObject = Page "BET FN NOS Correction Factor";
                    ToolTip = 'Specifies the NOS Correction Factor action.';
                }
                action("NOS Sales Entry to Replenish")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Sales Entry to Replenish';
                    RunObject = Page "BET FN NOS Sales Ent To Rplnsh";
                    ToolTip = 'Specifies the NOS Sales Entry to Replenish action.';
                }
                action("Price Management List")
                {
                    ApplicationArea = All;
                    Caption = 'Price Managements';
                    RunObject = Page "BET FN Price Mgt List";
                    ToolTip = 'Specifies the Price Managements action.';
                }
                action("EAN List")
                {
                    ApplicationArea = All;
                    Caption = 'EANs';
                    RunObject = Page "BET FN EAN List";
                    ToolTip = 'Specifies the EANs action.';
                }
                action("Brands List")
                {
                    ApplicationArea = All;
                    Caption = 'Brands';
                    RunObject = Page "BET FN Brands List";
                    ToolTip = 'Specifies the Brands action.';
                }
                action("Price Class")
                {
                    ApplicationArea = All;
                    Caption = 'Price Class';
                    RunObject = Page "BET FN Price Classification";
                    ToolTip = 'Specifies the Price Class action.';
                }
                action("Rounded Prices List")
                {
                    ApplicationArea = All;
                    Caption = 'Rounded Prices List';
                    RunObject = Page "BET FN Rounded Prices List";
                    ToolTip = 'Specifies the Rounded Prices List action.';
                }
                action("Sales Bonus Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Codes';
                    RunObject = Page "BET FN Sales Bonus";
                    ToolTip = 'Specifies the Sales Bonus Codes action.';
                }
                action("Label Type")
                {
                    ApplicationArea = All;
                    Caption = 'Label Type';
                    RunObject = Page "BET FN Label Type";
                    ToolTip = 'Specifies the Label Type action.';
                }
                action("Sales Zone")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Zone';
                    RunObject = Page "BET FN Sales Zone";
                    ToolTip = 'Specifies the Sales Zone action.';
                }
                action("Branch Ranking")
                {
                    ApplicationArea = All;
                    Caption = 'Branch Ranking';
                    RunObject = Page "BET FN Branch Ranking";
                    ToolTip = 'Specifies the Branch Ranking action.';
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
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079267)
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

