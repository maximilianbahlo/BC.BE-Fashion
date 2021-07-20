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
            }
            group(Tasks)
            {
                Caption = 'Tasks';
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
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = Page "BET FN Availability List";
                    ToolTip = 'Specifies the Availability action.';
                }
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                    ToolTip = 'Specifies the Wholesale Availibility action.';
                }
                action("Sales Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Order Stats Fltr";
                    ToolTip = 'Specifies the Sales Order Statistic action.';
                }
                action("Sales Orders to Ship")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders to Ship';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Ords Shp Stats";
                    ToolTip = 'Specifies the Sales Orders to Ship action.';
                }
                action("Purchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Purchase Ord Stats Fltr";
                    ToolTip = 'Specifies the Purchase Order Statistic action.';
                }
                action("Purchase Lines Selection")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Lines Selection';
                    Image = FilterLines;
                    RunObject = Page "BET FN Purchase Lines Selctn";
                    ToolTip = 'Specifies the Purchase Lines Selection action.';
                }
                #region [pmde]
                action("Logistic Control Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Logistic Control Lines';
                    Image = StatisticsDocument;
                    RunObject = Page "BET FN MDE Control Lines";
                    ToolTip = 'Specifies the Logistic Control Lines action.';
                }
                action("Control Scanning Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Control Scanning Shipment';
                    Image = BarCode;
                    RunObject = Page "BET FN Scanpage";
                    ToolTip = 'Specifies the Control Scanning Shipment action.';
                }
                #endregion [pmde]
                action("Advice Import Info")
                {
                    ApplicationArea = All;
                    Caption = 'Advice Import Info';
                    Image = Item;
                    RunObject = Codeunit "BET FN Advice Import Info Mgt";
                    ToolTip = 'Specifies the Advice Import Info action.';
                }
                action("Document Search Fashion")
                {
                    ApplicationArea = All;
                    Caption = 'Document Search Fashion';
                    Image = Item;
                    RunObject = Page "BET FN Document Search Fashion";
                    ToolTip = 'Specifies the Document Search Fashion action.';
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Purchases & Payables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Purchases & Payables Setup';
                    Image = WarehouseSetup;
                    RunObject = Page "Warehouse Setup";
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
                action("BE Warehouse Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE Warehouse Setup';
                    Image = Setup;
                    RunObject = Page "BET FN BE Warehouse Setup";
                    ToolTip = 'Specifies the BE Warehouse Setup action.';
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
                action("Item &Tracing")
                {
                    ApplicationArea = All;
                    Caption = 'Item &Tracing';
                    Image = ItemTracing;
                    RunObject = Page "Item Tracing";
                    ToolTip = 'Specifies the Item &Tracing action.';
                }
            }
        }
        area(reporting)
        {
        }
        area(embedding)
        {
            action(Advices)
            {
                ApplicationArea = All;
                Caption = 'Advices';
                RunObject = Page "BET FN Advice List";
                ToolTip = 'Specifies the Advices action.';
            }
            action("Receipt Book List")
            {
                ApplicationArea = All;
                Caption = 'Receipt Books';
                RunObject = Page "BET FN Receipt Book List";
                ToolTip = 'Specifies the Receipt Books action.';
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                RunObject = Page "Warehouse Receipts";
                ToolTip = 'Specifies the Warehouse Receipts action.';
            }
            action("Picking Proposals")
            {
                ApplicationArea = All;
                Caption = 'Picking Proposals';
                RunObject = Page "BET FN Picking Proposal List";
                ToolTip = 'Specifies the Picking Proposals action.';
            }
            action("Warehouse Shipments")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                RunObject = Page "Warehouse Shipment List";
                ToolTip = 'Specifies the Warehouse Shipments action.';
            }
            action(Packages)
            {
                ApplicationArea = All;
                Caption = 'Packages';
                RunObject = Page "BET FN Package List";
                ToolTip = 'Specifies the Packages action.';
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = Page "BET FN Label Print Jobs";
                ToolTip = 'Specifies the Label Print Jobs action.';
            }
            action("Transfer Orders")
            {
                ApplicationArea = All;
                Caption = 'Transfer Orders';
                Image = Document;
                RunObject = Page "Transfer Orders";
                ToolTip = 'Specifies the Transfer Orders action.';
            }
            action("Logistic Corrections")
            {
                ApplicationArea = All;
                Caption = 'Logistic Corrections';
                RunObject = Page "BET FN Logistic Corrections";
                ToolTip = 'Specifies the Logistic Corrections action.';
            }
            action("Quality Checks")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                RunObject = Page "BET FN Quality Checksum";
                ToolTip = 'Specifies the Quality Checks action.';
            }
            action("Freight Documents")
            {
                ApplicationArea = All;
                Caption = 'Freight Documents';
                RunObject = Page "BET FN Freight Documents";
                ToolTip = 'Specifies the Freight Documents action.';
            }
            action("Models2")
            {
                ApplicationArea = All;
                Caption = 'Models';
                RunObject = Page "BET FN Model List";
                ToolTip = 'Specifies the Models action.';
            }
            action("Sales Return Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Return Orders';
                RunObject = Page "Sales Return Order List";
                ToolTip = 'Specifies the Sales Return Orders action.';
            }
            action("Purchase Return Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Return Orders';
                RunObject = Page "Purchase Return Order List";
                ToolTip = 'Specifies the Purchase Return Orders action.';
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
                    ToolTip = 'Specifies the Phys. Inventory Management action.';
                }
                action("Phys. Inventory Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Orders';
                    RunObject = Page "Physical Inventory Orders";
                    ToolTip = 'Specifies the Phys. Inventory Orders action.';
                }
                action("Phys. Inventory Recording List")
                {
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Recordings';
                    RunObject = Page "Phys. Inventory Recording List";
                    ToolTip = 'Specifies the Phys. Inventory Recordings action.';
                }
                action("Posted Phys. Inventory Management")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Management';
                    RunObject = Page "BET FN Physical Invt D Arch";
                    ToolTip = 'Specifies the Posted Phys. Inventory Management action.';
                }
                action("Posted Phys. Invt. Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Invt. Orders';
                    RunObject = Page "Posted Phys. Invt. Order List";
                    ToolTip = 'Specifies the Posted Phys. Invt. Orders action.';
                }
                action("Posted Phys. Inventory Recording List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Recordings';
                    RunObject = Page "Posted Phys. Invt. Rec. List";
                    ToolTip = 'Specifies the Posted Phys. Inventory Recordings action.';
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
                    ToolTip = 'Specifies the Posted Advices action.';
                }
                action("Posted Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                    ToolTip = 'Specifies the Posted Whse. Receipts action.';
                }
                action("Posted Whse. Shipment List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                    ToolTip = 'Specifies the Posted Whse. Shipments action.';
                }
                action("Posted Purchase Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                    ToolTip = 'Specifies the Posted Purchase Receipts action.';
                }
                action("Posted Sales Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                    ToolTip = 'Specifies the Posted Sales Shipments action.';
                }
                action("Posted Transfer Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    RunObject = Page "Posted Transfer Receipts";
                    ToolTip = 'Specifies the Posted Transfer Receipts action.';
                }
                action("Posted Transfer Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    RunObject = Page "Posted Transfer Shipments";
                    ToolTip = 'Specifies the Posted Transfer Shipments action.';
                }
                action("Posted Logistic Corrections")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Logistic Corrections';
                    RunObject = Page "BET FN Posted Logistic Cors";
                    ToolTip = 'Specifies the Posted Logistic Corrections action.';
                }
                action("Freight Documents Archive")
                {
                    ApplicationArea = All;
                    Caption = 'Freight Documents Archives';
                    RunObject = Page "BET FN Freight Document Archs";
                    ToolTip = 'Specifies the Freight Documents Archives action.';
                }
                action("Package Archives")
                {
                    ApplicationArea = All;
                    Caption = 'Package Archives';
                    RunObject = Page "BET FN Package Archive List";
                    ToolTip = 'Specifies the Package Archives action.';
                }
                action("Posted Assembly Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Assembly Orders';
                    RunObject = Page "Posted Assembly Orders";
                    ToolTip = 'Specifies the Posted Assembly Orders action.';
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
                    ToolTip = 'Specifies the Models action.';
                }
                action(Items)
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    RunObject = Page "Item List";
                    ToolTip = 'Specifies the Items action.';
                }
                action(Ingredients)
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    RunObject = Page "BET FN Ingredient List";
                    ToolTip = 'Specifies the Ingredients action.';
                }
                action(Locations)
                {
                    ApplicationArea = All;
                    Caption = 'Locations';
                    RunObject = Page "Location List";
                    ToolTip = 'Specifies the Locations action.';
                }
                action("Shipping Agents")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agents';
                    RunObject = Page "Shipping Agents";
                    ToolTip = 'Specifies the Shipping Agents action.';
                }
                action("Shipment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    RunObject = Page "Shipment Methods";
                    ToolTip = 'Specifies the Shipment Methods action.';
                }
                action("Shipping Units")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Units';
                    RunObject = Page "BET FN Shipping Units";
                    ToolTip = 'Specifies the Shipping Units action.';
                }
                action("Shipping Costs")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Costs';
                    RunObject = Page "BET FN Shipping Costs";
                    ToolTip = 'Specifies the Shipping Costs action.';
                }
                action("Entry/Exit Points")
                {
                    ApplicationArea = All;
                    Caption = 'Entry/Exit Points';
                    RunObject = Page "Entry/Exit Points";
                    ToolTip = 'Specifies the Entry/Exit Points action.';
                }
                action("Countries/Regions")
                {
                    ApplicationArea = All;
                    Caption = 'Countries/Regions';
                    RunObject = Page "Countries/Regions";
                    ToolTip = 'Specifies the Countries/Regions action.';
                }
                action("Transport Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Transport Methods';
                    RunObject = Page "Transport Methods";
                    ToolTip = 'Specifies the Transport Methods action.';
                }
                action("Quality Check Types")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Types';
                    RunObject = Page "BET FN Quality Check Types";
                    ToolTip = 'Specifies the Quality Check Types action.';
                }
                action("Quality Check Criterias")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Criterias';
                    RunObject = Page "BET FN Quality Check Criterias";
                    ToolTip = 'Specifies the Quality Check Criterias action.';
                }
                action("Quality Check Ratings")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Ratings';
                    RunObject = Page "BET FN Quality Check Ratings";
                    ToolTip = 'Specifies the Quality Check Ratings action.';
                }
                action("Shipping Agt Serv Opts")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agent Service Options';
                    Image = Setup;
                    RunObject = Page "BET FN Shipping Agt Serv Opts";
                    ToolTip = 'Specifies the Shipping Agent Service Options action.';
                }
                action("Picking Proposal Batch Setups")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Proposal Batch Setups';
                    RunObject = Page "BET FN PickgPrpsl Bat Setup Lt";
                    ToolTip = 'Specifies the Picking Proposal Batch Setups action.';
                }
                action("Picking Carriages")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Carriages';
                    RunObject = Page "BET FN Picking Carriages";
                    ToolTip = 'Specifies the Picking Carriages action.';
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
                #region [pmde]
                action("Control Lines MDE")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines MDE';
                    RunObject = Page "BET FN MDE Control Lines";
                    RunPageMode = Edit;
                    ToolTip = 'Specifies the Control Lines MDE action.';
                }
                #endregion [pmde]
            }
        }
    }
}

