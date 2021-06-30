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
            group(Control1900724808)
            {
                ShowCaption = false;
                part(Control1901552008; "BET FN Logistician Activities")
                {
                    ApplicationArea = All;
                }
                systempart(Control1901377608; MyNotes)
                {
                    ApplicationArea = All;
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control1901420308; "My Items")
                {
                    ApplicationArea = All;
                }
                part(Control50020; "My Vendors")
                {
                    ApplicationArea = All;
                }
                part(Control50021; "My Customers")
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
            }
            group(Tasks)
            {
                Caption = 'Tasks';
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
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Tooltip = 'Availability';
                    Image = "Report";
                    RunObject = Page "BET FN Availability List";
                }
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Tooltip = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                }
                action("Sales Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order Statistic';
                    Tooltip = 'Sales Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Order Stats Fltr";
                }
                action("Sales Orders to Ship")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders to Ship';
                    Tooltip = 'Sales Orders to Ship';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Ords Shp Stats";
                }
                action("Purchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Statistic';
                    Tooltip = 'Purchase Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Purchase Ord Stats Fltr";
                }
                action("Purchase Lines Selection")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Lines Selection';
                    Tooltip = 'Purchase Lines Selection';
                    Image = FilterLines;
                    RunObject = Page "BET FN Purchase Lines Selctn";
                }
                #region [pmde]
                action("Logistic Control Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Logistic Control Lines';
                    Tooltip = 'Logistic Control Lines';
                    Image = StatisticsDocument;
                    RunObject = Page "BET FN MDE Control Lines";
                }
                 action("Control Scanning Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Control Scanning Shipment';
                    Tooltip = 'Control Scanning Shipment';
                    Image = BarCode;
                    RunObject = Page "BET FN Scanpage";
                }
                #endregion [pmde]
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Purchases & Payables Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Purchases & Payables Setup';
                    Tooltip = 'Purchases & Payables Setup';
                    Image = WarehouseSetup;
                    RunObject = Page "Warehouse Setup";
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Setup';
                    Tooltip = 'Fashion Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Fashion Setup";
                }
                action("Fashion Warehouse Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Warehouse Setup';
                    Tooltip = 'Fashion Warehouse Setup';
                    Image = WarehouseSetup;
                    RunObject = Page "BET FN BE Warehouse Setup";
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
                action("Item &Tracing")
                {
                    ApplicationArea = All;
                    Caption = 'Item &Tracing';
                    Tooltip = 'Item &Tracing';
                    Image = ItemTracing;
                    RunObject = Page "Item Tracing";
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
                Tooltip = 'Advices';
                RunObject = Page "BET FN Advice List";
            }
            action("Receipt Book List")
            {
                ApplicationArea = All;
                Caption = 'Receipt Books';
                Tooltip = 'Receipt Books';
                RunObject = Page "BET FN Receipt Book List";
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                Tooltip = 'Warehouse Receipts';
                RunObject = Page "Warehouse Receipts";
            }
            action("Picking Proposals")
            {
                ApplicationArea = All;
                Caption = 'Picking Proposals';
                Tooltip = 'Picking Proposals';
                RunObject = Page "BET FN Picking Proposal List";
            }
            action("Warehouse Shipments")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                Tooltip = 'Warehouse Shipments';
                RunObject = Page "Warehouse Shipment List";
            }
            action(Packages)
            {
                ApplicationArea = All;
                Caption = 'Packages';
                Tooltip = 'Packages';
                RunObject = Page "BET FN Package List";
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
                ApplicationArea = All;
                Caption = 'Transfer Orders';
                Tooltip = 'Transfer Orders';
                Image = Document;
                RunObject = Page "Transfer Orders";
            }
            action("Logistic Corrections")
            {
                ApplicationArea = All;
                Caption = 'Logistic Corrections';
                Tooltip = 'Logistic Corrections';
                RunObject = Page "BET FN Logistic Corrections";
            }
            action("Quality Checks")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                Tooltip = 'Quality Checks';
                RunObject = Page "BET FN Quality Checksum";
            }
            action("Freight Documents")
            {
                ApplicationArea = All;
                Caption = 'Freight Documents';
                Tooltip = 'Freight Documents';
                RunObject = Page "BET FN Freight Documents";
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
                    Tooltip = 'Phys. Inventory Management';
                    RunObject = Page "BET FN Physical Inventory Mgt";
                }
                action("Phys. Inventory Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Orders';
                    Tooltip = 'Phys. Inventory Orders';
                    RunObject = Page "Physical Inventory Orders";
                }
                action("Phys. Inventory Recording List")
                {
                    ApplicationArea = All;
                    Caption = 'Phys. Inventory Recordings';
                    Tooltip = 'Phys. Inventory Recordings';
                    RunObject = Page "Phys. Inventory Recording List";
                }
                action("Posted Phys. Inventory Management")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Management';
                    Tooltip = 'Posted Phys. Inventory Management';
                    RunObject = Page "BET FN Physical Invt D Arch";
                }
                action("Posted Phys. Invt. Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Invt. Orders';
                    Tooltip = 'Posted Phys. Invt. Orders';
                    RunObject = Page "Posted Phys. Invt. Order List";
                }
                action("Posted Phys. Inventory Recording List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Phys. Inventory Recordings';
                    Tooltip = 'Posted Phys. Inventory Recordings';
                    RunObject = Page "Posted Phys. Invt. Rec. List";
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
                    Tooltip = 'Posted Advices';
                    RunObject = Page "BET FN Posted Advice List";
                }
                action("Posted Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Receipts';
                    Tooltip = 'Posted Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                }
                action("Posted Whse. Shipment List")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Shipments';
                    Tooltip = 'Posted Whse. Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                }
                action("Posted Purchase Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Receipts';
                    Tooltip = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Sales Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipments';
                    Tooltip = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Transfer Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Receipts';
                    Tooltip = 'Posted Transfer Receipts';
                    RunObject = Page "Posted Transfer Receipts";
                }
                action("Posted Transfer Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Transfer Shipments';
                    Tooltip = 'Posted Transfer Shipments';
                    RunObject = Page "Posted Transfer Shipments";
                }
                action("Posted Logistic Corrections")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Logistic Corrections';
                    Tooltip = 'Posted Logistic Corrections';
                    RunObject = Page "BET FN Posted Logistic Cors";
                }
                action("Freight Documents Archive")
                {
                    ApplicationArea = All;
                    Caption = 'Freight Documents Archives';
                    Tooltip = 'Freight Documents Archives';
                    RunObject = Page "BET FN Freight Document Archs";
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
                    Tooltip = 'Models';
                    RunObject = Page "BET FN Model List";
                }
                action(Items)
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    Tooltip = 'Items';
                    RunObject = Page "Item List";
                }
                action(Ingredients)
                {
                    ApplicationArea = All;
                    Caption = 'Ingredients';
                    Tooltip = 'Ingredients';
                    RunObject = Page "BET FN Ingredient List";
                }
                action(Locations)
                {
                    ApplicationArea = All;
                    Caption = 'Locations';
                    Tooltip = 'Locations';
                    RunObject = Page "Location List";
                }
                action("Shipping Agents")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Agents';
                    Tooltip = 'Shipping Agents';
                    RunObject = Page "Shipping Agents";
                }
                action("Shipment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Shipment Methods';
                    Tooltip = 'Shipment Methods';
                    RunObject = Page "Shipment Methods";
                }
                action(Versandeinheiten)
                {
                    ApplicationArea = All;
                    Caption = 'Versandeinheiten';
                    Tooltip = 'Versandeinheiten';
                    RunObject = Page "BET FN Shipping Units";
                }
                action("Shipping Costs")
                {
                    ApplicationArea = All;
                    Caption = 'Shipping Costs';
                    Tooltip = 'Shipping Costs';
                    RunObject = Page "BET FN Shipping Costs";
                }
                action("Entry/Exit Points")
                {
                    ApplicationArea = All;
                    Caption = 'Entry/Exit Points';
                    Tooltip = 'Entry/Exit Points';
                    RunObject = Page "Entry/Exit Points";
                }
                action("Countries/Regions")
                {
                    ApplicationArea = All;
                    Caption = 'Countries/Regions';
                    Tooltip = 'Countries/Regions';
                    RunObject = Page "Countries/Regions";
                }
                action("Transport Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Transport Methods';
                    Tooltip = 'Transport Methods';
                    RunObject = Page "Transport Methods";
                }
                action("Quality Check Types")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Types';
                    Tooltip = 'Quality Check Types';
                    RunObject = Page "BET FN Quality Check Types";
                }
                action("Quality Check Criterias")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Criterias';
                    Tooltip = 'Quality Check Criterias';
                    RunObject = Page "BET FN Quality Check Criterias";
                }
                action("Quality Check Ratings")
                {
                    ApplicationArea = All;
                    Caption = 'Quality Check Ratings';
                    Tooltip = 'Quality Check Ratings';
                    RunObject = Page "BET FN Quality Check Ratings";
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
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
                #region [pmde]
                action("Control Lines MDE")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines MDE';
                    Tooltip = 'Control Lines MDE';
                    RunObject = Page "BET FN MDE Control Lines";
                    RunPageMode = Edit;
                }
                #endregion [pmde]
            }
        }
    }
}

