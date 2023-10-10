/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232603 "BET FN Logistician Role Center"
{
    // BEDAV YB 22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" eingefügt
    // beterna CLI 24.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt

    Caption = 'Logistician Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            part(Control1901552008; "BET FN Logistician Activities")
            {
                ApplicationArea = All;
            }
            part(Control50021; "My Customers")
            {
                ApplicationArea = All;
            }
            part(Control50020; "My Vendors")
            {
                ApplicationArea = All;
            }
            part(Control1901420308; "My Items")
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
                AccessByPermission = TableData "Acc. Schedule Name" = R;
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
        area(processing)
        {
            group(New)
            {
                Caption = 'New';
            }
            group(Tasks)
            {
                Caption = 'Tasks';
                action(WarehouseCockpit)
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Cockpit';
                    Image = WarehouseSetup;
                    RunObject = Page "BET FN Whse. Cockpit";
                    ToolTip = 'Warehouse Cockpit';
                }
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items by colours and sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "BET FN Inventory Matrix";
                    ToolTip = 'Items by colours and sizes';
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    RunObject = Page "BET FN Advanced Inventory Info";
                    ToolTip = 'Advanced Inventory Information';
                }
                action("Item Availibilitymatrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availibility Matrix';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Item Availability Mtx";
                    Tooltip = 'View the availability for an item.';
                }
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = Page "BET FN Availability List";
                    ToolTip = 'Availability';
                }
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                    ToolTip = 'Wholesale Availibility';
                }
                action("Sales Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Order Stats Fltr";
                    ToolTip = 'Sales Order Statistic';
                }
                action("Sales Orders to Ship")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders to Ship';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Ords Shp Stats";
                    ToolTip = 'Sales Orders to Ship';
                }
                action("Purchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Purchase Ord Stats Fltr";
                    ToolTip = 'Purchase Order Statistic';
                }
                action("Purchase Lines Selection")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Lines Selection';
                    Image = FilterLines;
                    RunObject = Page "BET FN Purchase Lines Selctn";
                    ToolTip = 'Purchase Lines Selection';
                }
                #region [pmde]
                action("Logistic Control Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Logistic Control Lines';
                    Image = StatisticsDocument;
                    RunObject = Page "BET FN MDE Control Lines";
                    ToolTip = 'Logistic Control Lines';
                }
                action("Control Scanning Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Control Scanning Shipment';
                    Image = BarCode;
                    RunObject = Page "BET FN Scanpage";
                    ToolTip = 'Control Scanning Shipment';
                }
                #endregion [pmde]
                action("Advice Import Info")
                {
                    ApplicationArea = All;
                    Caption = 'Expected Whse. Receipts';
                    Image = Item;
                    RunObject = Codeunit "BET FN Advice Import Info Mgt";
                    ToolTip = 'Expected Whse. Receipts';
                }
                action("Document Search Fashion")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Document Search';
                    Image = Item;
                    RunObject = Page "BET FN Document Search Fashion";
                    ToolTip = 'BE-terna Fashion Document Search';
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Warehouse Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Setup';
                    Image = WarehouseSetup;
                    RunObject = Page "Warehouse Setup";
                    ToolTip = 'Warehouse Setup';
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Fashion Setup";
                    ToolTip = 'BE-terna Fashion Setup';
                }
                action("BE Warehouse Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-Warehouse Setup';
                    Image = Setup;
                    RunObject = Page "BET FN BE Warehouse Setup";
                    ToolTip = 'BE-Warehouse Setup';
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
                    ToolTip = 'Navigate';
                }
                action("Item &Tracing")
                {
                    ApplicationArea = All;
                    Caption = 'Item Tracing';
                    Image = ItemTracing;
                    RunObject = Page "Item Tracing";
                    ToolTip = 'Item Tracing';
                }
            }
        }
        area(reporting)
        {
        }
        area(embedding)
        {
            action("Purchase Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
                ToolTip = 'Create purchase orders to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase orders dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase orders allow partial receipts, unlike with purchase invoices, and enable drop shipment directly from your vendor to your customer. Purchase orders can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
            }
            action(Advices)
            {
                ApplicationArea = All;
                Caption = 'Advices';
                RunObject = Page "BET FN Advice List";
                ToolTip = 'Advices';
            }
            action("Receipt Book List")
            {
                ApplicationArea = All;
                Caption = 'Receipt Books';
                RunObject = Page "BET FN Receipt Book List";
                ToolTip = 'Receipt Books';
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                RunObject = Page "Warehouse Receipts";
                ToolTip = 'Warehouse Receipts';
            }
            action("Picking Proposals")
            {
                ApplicationArea = All;
                Caption = 'Picking Proposals';
                RunObject = Page "BET FN Picking Proposal List";
                ToolTip = 'Picking Proposals';
            }
            action("Warehouse Shipments")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                RunObject = Page "Warehouse Shipment List";
                ToolTip = 'View the list of ongoing warehouse shipments.';
            }
            action(Packages)
            {
                ApplicationArea = All;
                Caption = 'Packages';
                RunObject = Page "BET FN Package List";
                ToolTip = 'Packages';
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = Page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs';
            }
            action("Transfer Orders")
            {
                ApplicationArea = Location;
                Caption = 'Transfer Orders';
                RunObject = Page "Transfer Orders";
                ToolTip = 'Move inventory items between company locations. With transfer orders, you ship the outbound transfer from one location and receive the inbound transfer at the other location. This allows you to manage the involved warehouse activities and provides more certainty that inventory quantities are updated correctly.';
            }
            action("Logistic Corrections")
            {
                ApplicationArea = All;
                Caption = 'Logistic Corrections';
                RunObject = Page "BET FN Logistic Corrections";
                ToolTip = 'Logistic Corrections';
            }
            action("Quality Checks")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                RunObject = Page "BET FN Quality Checksum";
                ToolTip = 'Quality Checks';
            }
            action("Freight Documents")
            {
                ApplicationArea = All;
                Caption = 'Freight Documents';
                RunObject = Page "BET FN Freight Documents";
                ToolTip = 'Freight Documents';
            }
            action(Models2)
            {
                ApplicationArea = All;
                Caption = 'Models';
                RunObject = Page "BET FN Model List";
                ToolTip = 'Models';
            }
            action("Sales Return Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Return Orders';
                Image = ReturnOrder;
                RunObject = Page "Sales Return Order List";
                ToolTip = 'Compensate your customers for incorrect or damaged items that you sent to them and received payment for. Sales return orders enable you to receive items from multiple sales documents with one sales return, automatically create related sales credit memos or other return-related documents, such as a replacement sales order, and support warehouse documents for the item handling. Note: If an erroneous sale has not been paid yet, you can simply cancel the posted sales invoice to automatically revert the financial transaction.';
            }
            action("Purchase Return Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Return Orders';
                RunObject = Page "Purchase Return Order List";
                ToolTip = 'Create purchase return orders to mirror sales return documents that vendors send to you for incorrect or damaged items that you have paid for and then returned to the vendor. Purchase return orders enable you to ship back items from multiple purchase documents with one purchase return and support warehouse documents for the item handling. Purchase return orders can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature. Note: If you have not yet paid for an erroneous purchase, you can simply cancel the posted purchase invoice to automatically revert the financial transaction.';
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
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Management';
                    RunObject = Page "BET FN Physical Inventory Mgt";
                    ToolTip = 'Phys. Inventory Management';
                }
                action("Phys. Inventory Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Orders';
                    RunObject = Page "Physical Inventory Orders";
                    ToolTip = 'Phys. Inventory Orders';
                }
                action("Phys. Inventory Recording List")
                {
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Recordings';
                    RunObject = Page "Phys. Inventory Recording List";
                    ToolTip = 'Phys. Inventory Recordings';
                }
                action("Posted Phys. Inventory Management")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Management';
                    RunObject = Page "BET FN Physical Invt D Arch";
                    ToolTip = 'Posted Phys. Inventory Management';
                }
                action("Posted Phys. Invt. Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Invt. Orders';
                    RunObject = Page "Posted Phys. Invt. Order List";
                    ToolTip = 'Posted Phys. Invt. Orders';
                }
                action("Posted Phys. Inventory Recording List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Recordings';
                    RunObject = Page "Posted Phys. Invt. Rec. List";
                    ToolTip = 'Posted Phys. Inventory Recordings';
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Advices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Advices';
                    RunObject = Page "BET FN Posted Advice List";
                    ToolTip = 'Posted Advices';
                }
                action("Posted Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                    ToolTip = 'Posted Whse. Receipts';
                }
                action("Posted Whse. Shipment List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                    ToolTip = 'Posted Whse. Shipments';
                }
                action("Posted Purchase Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                    ToolTip = 'Posted Purchase Receipts';
                }
                action("Posted Sales Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                    Tooltip = 'Open the list of posted sales shipments.';
                }
                action("Posted Transfer Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    RunObject = Page "Posted Transfer Receipts";
                    ToolTip = 'Posted Transfer Receipts';
                }
                action("Posted Transfer Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    RunObject = Page "Posted Transfer Shipments";
                    ToolTip = 'Posted Transfer Shipments';
                }
                action("Posted Logistic Corrections")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Logistic Corrections';
                    RunObject = Page "BET FN Posted Logistic Cors";
                    ToolTip = 'Posted Logistic Corrections';
                }
                action("Freight Documents Archive")
                {
                    ApplicationArea = All;
                    Caption = 'Freight Documents Archives';
                    RunObject = Page "BET FN Freight Document Archs";
                    ToolTip = 'Freight Documents Archives';
                }
                action("Package Archives")
                {
                    ApplicationArea = All;
                    Caption = 'Package Archives';
                    RunObject = Page "BET FN Package Archive List";
                    ToolTip = 'Package Archives';
                }
                action("Posted Assembly Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Assembly Orders';
                    RunObject = Page "Posted Assembly Orders";
                    ToolTip = 'Posted Assembly Orders';
                }
            }
            group(Setup)
            {
                Caption = 'Setup';
                Image = Setup;
                action(Models)
                {
                    ApplicationArea = All;
                    Caption = 'Models';
                    RunObject = Page "BET FN Model List";
                    ToolTip = 'Models';
                }
                action(Items)
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    RunObject = Page "Item List";
                    ToolTip = 'Items';
                }
                action(Ingredients)
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    RunObject = Page "BET FN Ingredient List";
                    ToolTip = 'Ingredients';
                }
                action(Locations)
                {
                    ApplicationArea = All;
                    Caption = 'Locations';
                    RunObject = Page "Location List";
                    ToolTip = 'Locations';
                }
                action("Shipping Agents")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agents';
                    RunObject = Page "Shipping Agents";
                    ToolTip = 'Shipping Agents';
                }
                action("Shipment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    RunObject = Page "Shipment Methods";
                    ToolTip = 'Shipment Methods';
                }
                action("Shipping Units")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Units';
                    RunObject = Page "BET FN Shipping Units";
                    ToolTip = 'Shipping Units';
                }
                action("Shipping Costs")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Costs';
                    RunObject = Page "BET FN Shipping Costs";
                    ToolTip = 'Shipping Costs';
                }
                action("Entry/Exit Points")
                {
                    ApplicationArea = All;
                    Caption = 'Entry/Exit Points';
                    RunObject = Page "Entry/Exit Points";
                    ToolTip = 'Entry/Exit Points';
                }
                action("Countries/Regions")
                {
                    ApplicationArea = All;
                    Caption = 'Countries/Regions';
                    RunObject = Page "Countries/Regions";
                    ToolTip = 'Countries/Regions';
                }
                action("Transport Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Transport Methods';
                    RunObject = Page "Transport Methods";
                    ToolTip = 'Transport Methods';
                }
                action("Quality Check Types")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Types';
                    RunObject = Page "BET FN Quality Check Types";
                    ToolTip = 'Quality Check Types';
                }
                action("Quality Check Criterias")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Criterias';
                    RunObject = Page "BET FN Quality Check Criterias";
                    ToolTip = 'Quality Check Criterias';
                }
                action("Quality Check Ratings")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Ratings';
                    RunObject = Page "BET FN Quality Check Ratings";
                    ToolTip = 'Quality Check Ratings';
                }
                action("Shipping Agt Serv Opts")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agent Service Options';
                    Image = Setup;
                    RunObject = Page "BET FN Shipping Agt Serv Opts";
                    ToolTip = 'Shipping Agent Service Options';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal';
                    ObsoleteTag = '20.2';
                }
                action("Picking Proposal Batch Setups")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Proposal Batch Setups';
                    RunObject = Page "BET FN PickgPrpsl Bat Setup Lt";
                    ToolTip = 'Picking Proposal Batch Setups';
                }
                action("Picking Carriages")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Carriages';
                    RunObject = Page "BET FN Picking Carriages";
                    ToolTip = 'Picking Carriages';
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    RunObject = Page "BET FN Control Lines WWS";
                    ToolTip = 'Control Lines WWS';
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    RunObject = Page "BET FN Control Lines EDI";
                    ToolTip = 'Control Lines EDI';
                }
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    RunObject = Page "BET FN Control Lines IC";
                    ToolTip = 'Control Lines IC';
                }
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    RunObject = Page "BET FN Control Lines Job Queue";
                    ToolTip = 'Control Lines NAS';
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    RunObject = Page "BET FN Control Lines Fico";
                    ToolTip = 'Control Lines FICO';
                }
                action("<Page Control Line Company Setup>")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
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
                    RunObject = Page "BET FN Control Line Co Setup";
                }
                #region [pmde]
                action("Control Lines MDE")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines MDE';
                    RunObject = Page "BET FN MDE Control Lines";
                    RunPageMode = Edit;
                    ToolTip = 'Control Lines MDE';
                }
                #endregion [pmde]
            }
        }
    }
}

