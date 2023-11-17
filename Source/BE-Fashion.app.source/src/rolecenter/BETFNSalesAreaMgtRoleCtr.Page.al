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
            part("BET FN Package Scan Activities"; "BET FN Package Scan Activities")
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
            part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
            {
                ApplicationArea = Basic, Suite;
            }
            part("Power BI Report Spinner Part"; "Power BI Report Spinner Part")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by PowerBIEmbeddedReportPart';
                Visible = false;
                ObsoleteTag = '21.0';
            }
            part(Control5079241; "Generic Chart")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "Acc. Schedule Name" = R;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by BusinessPerformance';
                Visible = false;
                ObsoleteTag = '22.5';
            }
            part(BusinessPerformance; "Help And Chart Wrapper")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Tasks)
            {
                Caption = 'Tasks';
                action("Sales per Location and Period")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location and Period';
                    Image = Sales;
                    RunObject = page "BET FN Sales Per Loc And Prd";
                    ToolTip = 'Sales per Location and Period';
                }
                action("Items b&y Colours and Sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items by Colours and Sizes';
                    Image = ItemTrackingLines;
                    RunObject = page "BET FN Inventory Matrix";
                    ToolTip = 'Items by Colours and Sizes';
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = page "BET FN Advanced Inventory Info";
                    ToolTip = 'Advanced Inventory Information';
                }
                action("Item Availability Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availability Matrix';
                    Image = ItemAvailability;
                    RunObject = page "BET FN Item Availability Mtx";
                    ToolTip = 'Item Availability Matrix';
                }
                action("Wholesale Availability")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availability';
                    Image = ItemAvailability;
                    RunObject = page "BET FN Whole Sale Availability";
                    ToolTip = 'Wholesale Availability';
                }
                action("Purchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = page "BET FN Purchase Ord Stats Fltr";
                    ToolTip = 'Purchase Order Statistic';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = page "BET FN Item Search";
                    ToolTip = 'Item Search';
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    Image = Find;
                    RunObject = page "BET FN Document Search Fashion";
                    ToolTip = 'Document Search';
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
                    RunObject = page "Purchases & Payables Setup";
                    ToolTip = 'Purchases & Payables Setup';
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = page "BET FN Fashion Setup";
                    ToolTip = 'BE-terna Fashion Setup';
                }
                action("Item Tracking3")
                {
                    ApplicationArea = All;
                    Caption = 'Item Tracking';
                    Image = Certificate;
                    RunObject = page "BET FN In Seas Ctrlg Mtx";
                    ToolTip = 'Item Tracking.';
                }
                action("Item Monitoring3")
                {
                    ApplicationArea = All;
                    Caption = 'Item Monitoring';
                    Image = AnalysisView;
                    RunObject = page "BET FN Item View Matrix";
                    ToolTip = 'Item Monitoring.';
                }
                action("Sales per Loc and Prd3")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location and Period';
                    Image = Aging;
                    RunObject = page "BET FN Sales Per Loc And Prd";
                    ToolTip = 'Sales per Location and Period.';
                }
            }
            group(Action5079249)
            {
                Caption = 'Administration';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Administration Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("Item Tracking")
                {
                    ApplicationArea = All;
                    Caption = 'Item Tracking';
                    Image = Certificate;
                    RunObject = page "BET FN In Season Ctrlg Mtx";
                    ToolTip = 'Item Tracking';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Item Tracking2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Item Monitoring")
                {
                    ApplicationArea = All;
                    Caption = 'Item Monitoring';
                    Image = AnalysisView;
                    RunObject = page "BET FN Item View Matrix";
                    ToolTip = 'Item Monitoring';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Item Monitoring2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales per Loc and Prd")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location and Period';
                    Image = Aging;
                    RunObject = page "BET FN Sales Per Loc And Prd";
                    ToolTip = 'Sales per Location and Period';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales per Loc and Prd2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
            }
            group("Administration Group")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#23240 - Pending removal - group will be replaced by new group Administration Group';
                ObsoleteTag = '21.5';
                Visible = false;
                Enabled = false;
                Caption = 'Administration';
                action("Item Tracking2")
                {
                    ApplicationArea = All;
                    Caption = 'Item Tracking';
                    Image = Certificate;
                    RunObject = page "BET FN In Season Ctrlg Mtx";
                    ToolTip = 'Item Tracking.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23240 - Pending removal - action will be replaced by new group Administration Group';
                    ObsoleteTag = '21.5';
                    Visible = false;
                    Enabled = false;
                }
                action("Item Monitoring2")
                {
                    ApplicationArea = All;
                    Caption = 'Item Monitoring';
                    Image = AnalysisView;
                    RunObject = page "BET FN Item View Matrix";
                    ToolTip = 'Item Monitoring.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23240 - Pending removal - action will be replaced by new group Administration Group';
                    ObsoleteTag = '21.5';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales per Loc and Prd2")
                {
                    ApplicationArea = All;
                    Caption = 'Sales per Location and Period';
                    Image = Aging;
                    RunObject = page "BET FN Sales Per Loc And Prd";
                    ToolTip = 'Sales per Location and Period.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23240 - Pending removal - action will be replaced by new group Administration Group';
                    ObsoleteTag = '21.5';
                    Visible = false;
                    Enabled = false;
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
                    RunObject = page Navigate;
                    ToolTip = 'Navigate';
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
                RunObject = page "BET FN Control Lines WWS";
                ToolTip = 'Control Lines WWS';
            }
            action("NOS Replenishment")
            {
                ApplicationArea = All;
                Caption = 'NOS Replenishments';
                RunObject = page "BET FN Replenishment List";
                ToolTip = 'NOS Replenishments';
            }
            action("Price Management")
            {
                ApplicationArea = All;
                Caption = 'Price Managements';
                RunObject = page "BET FN Price Mgt List";
                ToolTip = 'Price Managements';
            }
            action("Item Distribution List")
            {
                ApplicationArea = All;
                Caption = 'Item Distributions';
                RunObject = page "BET FN Item Distribution List";
                ToolTip = 'Item Distributions';
            }
            action(Stores)
            {
                ApplicationArea = All;
                Caption = 'Stores';
                RunObject = page "Location List";
                ToolTip = 'Stores';
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                RunObject = page "Purchase Order List";
                ToolTip = 'Purchase Orders';
            }
            action(Transfers)
            {
                ApplicationArea = All;
                Caption = 'Transfers';
                RunObject = page "Transfer Orders";
                ToolTip = 'Transfers';
            }
#pragma warning disable AL0432
            action("Price Management Locations")
            {
                ApplicationArea = All;
                Caption = 'Price Management Locations';
                RunObject = page "BET FN Price Mgt Locs";
                ToolTip = 'Price Management Locations';
            }
#pragma warning restore AL0432
            action("Price Notification Worksheet")
            {
                ApplicationArea = All;
                Caption = 'Price Notification Worksheet';
                RunObject = page "BET FN Price Notif. Worksheet";
                ToolTip = 'Price Notification Worksheet';
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs';
            }
            action("Models List")
            {
                ApplicationArea = All;
                Caption = 'Models';
                RunObject = page "BET FN Model List";
                ToolTip = 'Models';
            }
            action("Item Journals")
            {
                ApplicationArea = All;
                Caption = 'Item Journals';
                RunObject = page "Item Journal Batches";
                ToolTip = 'Item Journals';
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
                    RunObject = page "Salespersons/Purchasers";
                    ToolTip = 'Salespeople';
                }
                action("Keep on Stock Quantity")
                {
                    ApplicationArea = All;
                    Caption = 'Keep on Stock Quantity';
                    RunObject = page "BET FN Keep In Stock Qty Lt";
                    ToolTip = 'Keep on Stock Quantity';
                }
                action("NOS Correction Factor")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Correction Factor';
                    RunObject = page "BET FN NOS Correction Factor";
                    ToolTip = 'NOS Correction Factor';
                }
                action("NOS Sales Entry to Replenish")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Sales Entry to Replenish';
                    RunObject = page "BET FN NOS Sales Ent To Rplnsh";
                    ToolTip = 'NOS Sales Entry to Replenish';
                }
                action("Price Management List")
                {
                    ApplicationArea = All;
                    Caption = 'Price Managements';
                    RunObject = page "BET FN Price Mgt List";
                    ToolTip = 'Price Managements';
                }
                action("Restacking List")
                {
                    ApplicationArea = All;
                    Caption = 'Restackings';
                    ToolTip = 'Restackings';
                    RunObject = page "BET FN Restacking List";
                }
                action("Pull Back List")
                {
                    ApplicationArea = All;
                    Caption = 'Pull Backs';
                    ToolTip = 'Pull Backs';
                    RunObject = page "BET FN Pull Back List";
                }
                action("EAN List")
                {
                    ApplicationArea = All;
                    Caption = 'EAN Codes';
                    RunObject = page "BET FN EAN List";
                    ToolTip = 'Open the list of EAN Codes.';
                }
                action("Brands List")
                {
                    ApplicationArea = All;
                    Caption = 'Brands';
                    RunObject = page "BET FN Brands List";
                    ToolTip = 'Brands';
                }
                action("Price Class")
                {
                    ApplicationArea = All;
                    Caption = 'Price Class';
                    RunObject = page "BET FN Price Classification";
                    ToolTip = 'Price Class';
                }
                action("Rounded Prices List")
                {
                    ApplicationArea = All;
                    Caption = 'Rounded Prices List';
                    RunObject = page "BET FN Rounded Prices List";
                    ToolTip = 'Rounded Prices List';
                }
                action("Sales Bonus Codes")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus Codes';
                    RunObject = page "BET FN Sales Bonus";
                    ToolTip = 'Sales Bonus Codes';
                }
                action("Label Type")
                {
                    ApplicationArea = All;
                    Caption = 'Label Type';
                    RunObject = page "BET FN Label Type";
                    ToolTip = 'Label Type';
                }
                action("Sales Zone")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Zone';
                    RunObject = page "BET FN Sales Zone";
                    ToolTip = 'Sales Zone';
                }
                action("Branch Ranking")
                {
                    ApplicationArea = All;
                    Caption = 'Branch Ranking';
                    RunObject = page "BET FN Branch Ranking";
                    ToolTip = 'Branch Ranking';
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
                    RunObject = page "Posted Whse. Receipt List";
                    ToolTip = 'Posted Whse. Receipts';
                }
                action("Posted Transfer Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    RunObject = page "Posted Transfer Shipments";
                    ToolTip = 'Posted Transfer Shipments';
                }
                action("Posted Transfer Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    RunObject = page "Posted Transfer Receipts";
                    ToolTip = 'Posted Transfer Receipts';
                }
                action("Posted Price Management")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Price Management';
                    RunObject = page "BET FN Posted Price Mgt Lt";
                    ToolTip = 'Posted Price Management';
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079267)
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    RunObject = page "BET FN Control Lines WWS";
                    ToolTip = 'Control Lines WWS';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Control Lines WWS2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Control Lines WWS2")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    ToolTip = 'Control Lines WWS.';
                    RunObject = page "BET FN Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    RunObject = page "BET FN Control Lines EDI";
                    ToolTip = 'Control Lines EDI';
                }
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    RunObject = page "BET FN Control Lines IC";
                    ToolTip = 'Control Lines IC';
                }
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    RunObject = page "BET FN Control Lines Job Queue";
                    ToolTip = 'Control Lines NAS';
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    RunObject = page "BET FN Control Lines Fico";
                    ToolTip = 'Control Lines FICO';
                }
                action("<Page Control Line Company Setup>")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                    ToolTip = 'Controll Line Company Setup';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Controll Line Company Setup';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Controll Line Company Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup.';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                }
            }
        }
    }
}

