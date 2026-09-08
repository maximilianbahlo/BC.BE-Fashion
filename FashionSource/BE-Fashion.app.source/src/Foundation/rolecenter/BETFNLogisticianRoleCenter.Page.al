/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232603 "BET FN Logistician Role Center"
{

    Caption = 'Logistician Role Center';
    PageType = RoleCenter;
    Extensible = true;

    layout
    {
        area(RoleCenter)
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
                    RunObject = page "BET FN Whse. Cockpit";
                    ToolTip = 'Warehouse Cockpit';
                }
                action("Items b&y colours and sizes")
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
                action("Item Availibilitymatrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availibility Matrix';
                    Image = ItemAvailability;
                    RunObject = page "BET FN Item Availability Mtx";
                    ToolTip = 'View the availability for an item.';
                }
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = page "BET FN Availability List";
                    ToolTip = 'Availability';
                }
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = page "BET FN Whole Sale Availability";
                    ToolTip = 'Wholesale Availibility';
                }
                action("Sales Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order Statistic';
                    Image = Statistics;
                    RunObject = page "BET FN Sales Order Stats Fltr";
                    ToolTip = 'Sales Order Statistic';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#39647 Pending removal - whole functionality obsolete(will be removed in Version 29)';
                    ObsoleteTag = '26.5';
                }
                action("Sales Orders to Ship")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders to Ship';
                    Image = Statistics;
                    RunObject = page "BET FN Sales Ords Shp Stats";
                    ToolTip = 'Sales Orders to Ship';
                }
                action("Purchase Lines Selection")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Lines Selection';
                    Image = FilterLines;
                    RunObject = page "BET FN Purchase Lines Selctn";
                    ToolTip = 'Purchase Lines Selection';
                }
                #region [pmde]
                action("Logistic Control Lines")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Logistic Control Lines';
                    Image = StatisticsDocument;
                    RunObject = page "BET FN MDE Control Lines";
                    ToolTip = 'Logistic Control Lines';
                }
                action("Control Scanning Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Control Scanning Shipment';
                    Image = BarCode;
                    RunObject = page "BET FN Scanpage";
                    ToolTip = 'Control Scanning Shipment';
                }
                #endregion [pmde]
                action("Advice Import Info")
                {
                    AccessByPermission = tabledata "BET FN Advice Header" = r;
                    ApplicationArea = All;
                    Caption = 'Expected Whse. Receipts';
                    Image = Item;
                    RunObject = codeunit "BET FN Advice Import Info Mgt";
                    ToolTip = 'Expected Whse. Receipts';
                }
                action("Document Search Fashion")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Document Search';
                    Image = Item;
                    RunObject = page "BET FN Doc. Search Fashion";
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
                    RunObject = page "Warehouse Setup";
                    ToolTip = 'Warehouse Setup';
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = page "BET FN Fashion Setup";
                    ToolTip = 'BE-terna Fashion Setup';
                }
                action("BE Warehouse Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-Warehouse Setup';
                    Image = Setup;
                    RunObject = page "BET FN BE Warehouse Setup";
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
                    RunObject = page Navigate;
                    ToolTip = 'Navigate';
                }
                action("Item &Tracing")
                {
                    ApplicationArea = All;
                    Caption = 'Item Tracing';
                    Image = ItemTracing;
                    RunObject = page "Item Tracing";
                    ToolTip = 'Item Tracing';
                }
            }
        }
        area(Reporting)
        {
        }
        area(Embedding)
        {
            action("Purchase Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Orders';
                RunObject = page "Purchase Order List";
                ToolTip = 'Create purchase orders to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase orders dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase orders allow partial receipts, unlike with purchase invoices, and enable drop shipment directly from your vendor to your customer. Purchase orders can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
            }
            action(Advices)
            {
                AccessByPermission = tabledata "BET FN Advice Header" = r;
                ApplicationArea = All;
                Caption = 'Advices';
                RunObject = page "BET FN Advice List";
                ToolTip = 'Advices';
            }
            action("Receipt Book List")
            {
                AccessByPermission = tabledata "BET FN Receipt Book" = r;
                ApplicationArea = All;
                Caption = 'Receipt Books';
                RunObject = page "BET FN Receipt Book List";
                ToolTip = 'Receipt Books';
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                RunObject = page "Warehouse Receipts";
                ToolTip = 'Warehouse Receipts';
            }
            action("Picking Proposals")
            {
                AccessByPermission = tabledata "BET FN Picking Proposal Header" = r;
                ApplicationArea = All;
                Caption = 'Picking Proposals';
                RunObject = page "BET FN Picking Proposal List";
                ToolTip = 'Picking Proposals';
            }
            action("Warehouse Shipments")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                RunObject = page "Warehouse Shipment List";
                ToolTip = 'View the list of ongoing warehouse shipments.';
            }
            action(Packages)
            {
                AccessByPermission = tabledata "BET FN Package Header" = r;
                ApplicationArea = All;
                Caption = 'Packages';
                RunObject = page "BET FN Package List";
                ToolTip = 'Packages';
            }
            action("Label Print Jobs")
            {
                AccessByPermission = tabledata "BET FN Label Print Job Header" = r;
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs';
            }
            action("Transfer Orders")
            {
                ApplicationArea = Location;
                Caption = 'Transfer Orders';
                RunObject = page "Transfer Orders";
                ToolTip = 'Move inventory items between company locations. With transfer orders, you ship the outbound transfer from one location and receive the inbound transfer at the other location. This allows you to manage the involved warehouse activities and provides more certainty that inventory quantities are updated correctly.';
            }
            action("Logistic Corrections")
            {
                AccessByPermission = tabledata "BET FN Logistic Correction Hdr" = r;
                ApplicationArea = All;
                Caption = 'Logistic Corrections';
                RunObject = page "BET FN Logistic Corrections";
                ToolTip = 'Logistic Corrections';
            }
            action("Quality Checks")
            {
                AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                ApplicationArea = All;
                Caption = 'Quality Checks';
                RunObject = page "BET FN Quality Checksum";
                ToolTip = 'Quality Checks';
            }
            action("Freight Documents")
            {
                AccessByPermission = tabledata "BET FN Freight Document Header" = r;
                ApplicationArea = All;
                Caption = 'Freight Documents';
                RunObject = page "BET FN Freight Documents";
                ToolTip = 'Freight Documents';
            }
            action(Models2)
            {
                AccessByPermission = tabledata "BET FN PDM Setup" = r;
                ApplicationArea = All;
                Caption = 'Models';
                RunObject = page "BET FN Model List";
                ToolTip = 'Models';
            }
            action("Sales Return Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Return Orders';
                Image = ReturnOrder;
                RunObject = page "Sales Return Order List";
                ToolTip = 'Compensate your customers for incorrect or damaged items that you sent to them and received payment for. Sales return orders enable you to receive items from multiple sales documents with one sales return, automatically create related sales credit memos or other return-related documents, such as a replacement sales order, and support warehouse documents for the item handling. Note: If an erroneous sale has not been paid yet, you can simply cancel the posted sales invoice to automatically revert the financial transaction.';
            }
            action("Purchase Return Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Return Orders';
                RunObject = page "Purchase Return Order List";
                ToolTip = 'Create purchase return orders to mirror sales return documents that vendors send to you for incorrect or damaged items that you have paid for and then returned to the vendor. Purchase return orders enable you to ship back items from multiple purchase documents with one purchase return and support warehouse documents for the item handling. Purchase return orders can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature. Note: If you have not yet paid for an erroneous purchase, you can simply cancel the posted purchase invoice to automatically revert the financial transaction.';
            }
        }
        area(Sections)
        {
            group("Phys. Inventory")
            {
                Caption = 'Phys. Inventory';
                Image = Confirm;
                action("Phys. Inventory Management")
                {
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = r;
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Management';
                    RunObject = page "BET FN Physical Inventory Mgt";
                    ToolTip = 'Phys. Inventory Management';
                }
                action("Phys. Inventory Order List")
                {
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = r;
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Orders';
                    RunObject = page "Physical Inventory Orders";
                    ToolTip = 'Phys. Inventory Orders';
                }
                action("Phys. Inventory Recording List")
                {
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = r;
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Recordings';
                    RunObject = page "Phys. Inventory Recording List";
                    ToolTip = 'Phys. Inventory Recordings';
                }
                action("Posted Phys. Inventory Management")
                {
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = r;
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Management';
                    RunObject = page "BET FN Physical Invt D Arch";
                    ToolTip = 'Posted Phys. Inventory Management';
                }
                action("Posted Phys. Invt. Order List")
                {
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = r;
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Invt. Orders';
                    RunObject = page "Posted Phys. Invt. Order List";
                    ToolTip = 'Posted Phys. Invt. Orders';
                }
                action("Posted Phys. Inventory Recording List")
                {
                    AccessByPermission = tabledata "Phys. Invt. Order Header" = r;
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Recordings';
                    RunObject = page "Posted Phys. Invt. Rec. List";
                    ToolTip = 'Posted Phys. Inventory Recordings';
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Advices")
                {
                    AccessByPermission = tabledata "BET FN Advice Header" = r;
                    ApplicationArea = All;
                    Caption = 'Posted Advices';
                    RunObject = page "BET FN Posted Advice List";
                    ToolTip = 'Posted Advices';
                }
                action("Posted Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = page "Posted Whse. Receipt List";
                    ToolTip = 'Posted Whse. Receipts';
                }
                action("Posted Whse. Shipment List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Shipments';
                    RunObject = page "Posted Whse. Shipment List";
                    ToolTip = 'Posted Whse. Shipments';
                }
                action("Posted Purchase Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Receipts';
                    RunObject = page "Posted Purchase Receipts";
                    ToolTip = 'Posted Purchase Receipts';
                }
                action("Posted Sales Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipments';
                    RunObject = page "Posted Sales Shipments";
                    ToolTip = 'Open the list of posted sales shipments.';
                }
                action("Posted Transfer Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    RunObject = page "Posted Transfer Receipts";
                    ToolTip = 'Posted Transfer Receipts';
                }
                action("Posted Transfer Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    RunObject = page "Posted Transfer Shipments";
                    ToolTip = 'Posted Transfer Shipments';
                }
                action("Posted Logistic Corrections")
                {
                    AccessByPermission = tabledata "BET FN Logistic Correction Hdr" = r;
                    ApplicationArea = All;
                    Caption = 'Posted Logistic Corrections';
                    RunObject = page "BET FN Posted Logistic Cors";
                    ToolTip = 'Posted Logistic Corrections';
                }
                action("Freight Documents Archive")
                {
                    AccessByPermission = tabledata "BET FN Freight Document Header" = r;
                    ApplicationArea = All;
                    Caption = 'Freight Documents Archives';
                    RunObject = page "BET FN Freight Document Archs";
                    ToolTip = 'Freight Documents Archives';
                }
                action("Package Archives")
                {
                    AccessByPermission = tabledata "BET FN Package Header" = r;
                    ApplicationArea = All;
                    Caption = 'Package Archives';
                    RunObject = page "BET FN Package Archive List";
                    ToolTip = 'Package Archives';
                }
                action("Posted Assembly Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Assembly Orders';
                    RunObject = page "Posted Assembly Orders";
                    ToolTip = 'Posted Assembly Orders';
                }
            }
            group(Setup)
            {
                Caption = 'Setup';
                Image = Setup;
                action(Models)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Models';
                    RunObject = page "BET FN Model List";
                    ToolTip = 'Models';
                }
                action(Items)
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    RunObject = page "Item List";
                    ToolTip = 'Items';
                }
                action(Ingredients)
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    RunObject = page "BET FN Ingredient List";
                    ToolTip = 'Ingredients';
                }
                action(Locations)
                {
                    ApplicationArea = All;
                    Caption = 'Locations';
                    RunObject = page "Location List";
                    ToolTip = 'Locations';
                }
                action("Shipping Agents")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agents';
                    RunObject = page "Shipping Agents";
                    ToolTip = 'Shipping Agents';
                }
                action("Shipment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    RunObject = page "Shipment Methods";
                    ToolTip = 'Shipment Methods';
                }
                action("Shipping Units")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Units';
                    RunObject = page "BET FN Shipping Units";
                    ToolTip = 'Shipping Units';
                }
                action("Shipping Costs")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Costs';
                    RunObject = page "BET FN Ship. Costs";
                    ToolTip = 'Shipping Costs';
                }
                action("Entry/Exit Points")
                {
                    ApplicationArea = All;
                    Caption = 'Entry/Exit Points';
                    RunObject = page "Entry/Exit Points";
                    ToolTip = 'Entry/Exit Points';
                }
                action("Countries/Regions")
                {
                    ApplicationArea = All;
                    Caption = 'Countries/Regions';
                    RunObject = page "Countries/Regions";
                    ToolTip = 'Countries/Regions';
                }
                action("Transport Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Transport Methods';
                    RunObject = page "Transport Methods";
                    ToolTip = 'Transport Methods';
                }
                action("Quality Check Types")
                {
                    AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Quality Check Types';
                    RunObject = page "BET FN Quality Check Types";
                    ToolTip = 'Quality Check Types';
                }
                action("Quality Check Criterias")
                {
                    AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Quality Check Criterias';
                    RunObject = page "BET FN Quality Check Criterias";
                    ToolTip = 'Quality Check Criterias';
                }
                action("Quality Check Ratings")
                {
                    AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                    ApplicationArea = All;
                    Caption = 'Quality Check Ratings';
                    RunObject = page "BET FN Quality Check Ratings";
                    ToolTip = 'Quality Check Ratings';
                }
                action("Picking Proposal Batch Setups")
                {
                    AccessByPermission = tabledata "BET FN Picking Proposal Header" = r;
                    ApplicationArea = All;
                    Caption = 'Picking Proposal Batch Setups';
                    RunObject = page "BET FN PickgPrpsl Bat Setup Lt";
                    ToolTip = 'Picking Proposal Batch Setups';
                }
                action("Picking Carriages")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Carriages';
                    RunObject = page "BET FN Picking Carriages";
                    ToolTip = 'Picking Carriages';
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    RunObject = page "BET FN Control Lines WWS";
                    ToolTip = 'Control Lines WWS';
                }
                action("Control Lines EDI")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    RunObject = page "BET FN Control Lines EDI";
                    ToolTip = 'Control Lines EDI';
                }
                action("Control Lines IC")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    RunObject = page "BET FN Control Lines IC";
                    ToolTip = 'Control Lines IC';
                }
                action("Control Lines NAS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    RunObject = page "BET FN Control Lines Job Queue";
                    ToolTip = 'Control Lines NAS';
                }
                action("Control Lines FICO")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    RunObject = page "BET FN Control Lines Fico";
                    ToolTip = 'Control Lines FICO';
                }
                action("Controll Line Company Setup")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup.';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                }
                #region [pmde]
                action("Control Lines MDE")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines MDE';
                    RunObject = page "BET FN MDE Control Lines";
                    RunPageMode = Edit;
                    ToolTip = 'Control Lines MDE';
                }
                #endregion [pmde]
            }
        }
    }
}

