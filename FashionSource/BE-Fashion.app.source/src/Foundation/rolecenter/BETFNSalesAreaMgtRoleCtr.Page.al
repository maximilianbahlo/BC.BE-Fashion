/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232728 "BET FN Sales Area Mgt Role Ctr"
{
    // 

    Caption = 'Sales Area Management Role Center';
    PageType = RoleCenter;
    Extensible = true;

    layout
    {
        area(RoleCenter)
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
                    Caption = 'Inventory Matrix';
                    Image = ItemTrackingLines;
                    RunObject = page "BET FN Inventory Matrix";
                    ToolTip = 'Inventory Matrix';
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = page "BET FN Advanced Invt Info";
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
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = page "BET FN Items Search";
                    ToolTip = 'Item Search';
                }
                action("Document Search")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search';
                    Image = Find;
                    RunObject = page "BET FN Doc. Search Fashion";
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
        area(Embedding)
        {
            action("Control Lines WWS")
            {
                AccessByPermission = tabledata "BET FN Control Line" = R;
                ApplicationArea = All;
                Caption = 'Control Lines WWS';
                RunObject = page "BET FN Control Lines WWS";
                ToolTip = 'Control Lines WWS';
            }
            action("NOS Replenishment")
            {
                AccessByPermission = tabledata "BET FN Replenishment Header" = R;
                ApplicationArea = All;
                Caption = 'NOS Replenishments';
                RunObject = page "BET FN Replenishment List";
                ToolTip = 'NOS Replenishments';
            }
            action("Price Management")
            {
                AccessByPermission = tabledata "BET FN Price Mgt Header" = R;
                ApplicationArea = All;
                Caption = 'Price Managements';
                RunObject = page "BET FN Price Mgt List";
                ToolTip = 'Price Managements';
            }
            action("Item Distribution List")
            {
                AccessByPermission = tabledata "BET FN Distribution Hdr Purch" = R;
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
            action("Price Notification Worksheet")
            {
                AccessByPermission = tabledata "BET FN Price Notif. Entry" = R;
                ApplicationArea = All;
                Caption = 'Price Notifications';
                RunObject = page "BET FN Price Notifications";
                ToolTip = 'Price Notifications';
            }
            action("Label Print Jobs")
            {
                AccessByPermission = tabledata "BET FN Label Print Job Header" = R;
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs';
            }
            action("Models List")
            {
                AccessByPermission = tabledata "BET FN PDM Setup" = R;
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
        area(Sections)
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
                    AccessByPermission = tabledata "BET FN Replenishment Header" = R;
                    ApplicationArea = All;
                    Caption = 'Keep on Stock Quantity';
                    RunObject = page "BET FN Keep In Stock Qty Lt";
                    ToolTip = 'Keep on Stock Quantity';
                }
                action("NOS Correction Factor")
                {
                    AccessByPermission = tabledata "BET FN Replenishment Header" = R;
                    ApplicationArea = All;
                    Caption = 'NOS Correction Factor';
                    RunObject = page "BET FN NOS Correction Factor";
                    ToolTip = 'NOS Correction Factor';
                }
                action("NOS Sales Entry to Replenish")
                {
                    AccessByPermission = tabledata "BET FN Replenishment Header" = R;
                    ApplicationArea = All;
                    Caption = 'NOS Sales Entry to Replenish';
                    RunObject = page "BET FN NOS Sales Ent To Rplnsh";
                    ToolTip = 'NOS Sales Entry to Replenish';
                }
                action("Price Management List")
                {
                    AccessByPermission = tabledata "BET FN Price Mgt Header" = R;
                    ApplicationArea = All;
                    Caption = 'Price Managements';
                    RunObject = page "BET FN Price Mgt List";
                    ToolTip = 'Price Managements';
                }
                action("Restacking List")
                {
                    AccessByPermission = tabledata "BET FN Restacking Header" = R;
                    ApplicationArea = All;
                    Caption = 'Restackings';
                    ToolTip = 'Restackings';
                    RunObject = page "BET FN Restacking List";
                }
                action("Pull Back List")
                {
                    AccessByPermission = tabledata "BET FN Pull Back Header" = R;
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
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35558: replaced by GTIN List, switch to the new action immediately';
                    ObsoleteTag = '26.3';
                }
                action("GTIN List")
                {
                    ApplicationArea = All;
                    Caption = 'GTINs', Locked = true;
                    ToolTip = 'Open the list of GTIN Codes.';
                    Image = BarCode;
                    RunObject = page "Item Reference List";
                    RunPageView = sorting("Item No.") where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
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
                    AccessByPermission = tabledata "BET FN Price Classification" = R;
                    ApplicationArea = All;
                    Caption = 'Price Class';
                    RunObject = page "BET FN Price Classification";
                    ToolTip = 'Price Class';
                }
                action("Rounded Prices List")
                {
                    AccessByPermission = tabledata "BET FN Rounded Prices Header" = R;
                    ApplicationArea = All;
                    Caption = 'Rounded Prices List';
                    RunObject = page "BET FN Rounded Prices List";
                    ToolTip = 'Rounded Prices List';
                }
                action("Sales Bonus Codes")
                {
                    AccessByPermission = tabledata "BET FN Sales Bonus" = R;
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
                    AccessByPermission = tabledata "BET FN Price Mgt Header" = R;
                    ApplicationArea = All;
                    Caption = 'Posted Price Management';
                    RunObject = page "BET FN Posted Price Mgt Lt";
                    ToolTip = 'Posted Price Management';
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';

                action("Control Lines WWS2")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    ToolTip = 'Control Lines WWS.';
                    RunObject = page "BET FN Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    RunObject = page "BET FN Control Lines EDI";
                    ToolTip = 'Control Lines EDI';
                }
                action("Control Lines IC")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    RunObject = page "BET FN Control Lines IC";
                    ToolTip = 'Control Lines IC';
                }
                action("Control Lines NAS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    RunObject = page "BET FN Control Lines Job Queue";
                    ToolTip = 'Control Lines NAS';
                }
                action("Control Lines FICO")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    RunObject = page "BET FN Control Lines Fico";
                    ToolTip = 'Control Lines FICO';
                }
                action("Controll Line Company Setup")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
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

