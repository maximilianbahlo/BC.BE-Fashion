/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232602 "BET FN Purchaser Role Center"
{
    // BEDAV BSF 11.03.2014 - neue Action für Ordervorschläge
    // #347 BEDAV FL 01.12.16 - Kontrollzeilen
    // 
    // BEDAV YB 22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" eingefügt

    Caption = 'Purchaser Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            part(Control1906428508; "BET FN Purchaser Activities")
            {
                ApplicationArea = All;
            }
            part(Control1902476008; "My Vendors")
            {
                ApplicationArea = All;
            }
            part(Control1905989608; "My Items")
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
                action(Vendor)
                {
                    ApplicationArea = All;
                    Caption = 'New Vendor';
                    Image = Vendor;
                    RunObject = Page "Vendor Card";
                    RunPageMode = Create;
                    ToolTip = 'Specifies a new Vendor.';
                }
                action("Purchase Order")
                {
                    ApplicationArea = All;
                    Caption = 'New Purchase Order';
                    Image = Document;
                    RunObject = Page "Purchase Order";
                    RunPageMode = Create;
                    ToolTip = 'Specifies a new Purchase Order.';
                }
                action("New Item")
                {
                    ApplicationArea = All;
                    Caption = 'New Item';
                    Image = NewItem;
                    RunObject = Page "Item Card";
                    RunPageMode = Create;
                    ToolTip = 'Specifies a New Item.';
                }
            }
            group(Tasks)
            {
                Caption = 'Tasks';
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
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Whole Sale Availability";
                    ToolTip = 'Wholesale Availibility';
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
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = Page "BET FN Availability List";
                    ToolTip = 'Availability';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "BET FN Item Search";
                    ToolTip = 'Item Search';
                }
                action("Advice Import Info")
                {
                    ApplicationArea = All;
                    Caption = 'Expected Whse. Receipts';
                    Image = Item;
                    RunObject = Codeunit "BET FN Advice Import Info Mgt";
                    ToolTip = 'Expected Whse. Receipts';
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
                    ToolTip = 'Purchases & Payables Setup';
                }
                action("Providing Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Providing Setup';
                    Image = ProductionSetup;
                    RunObject = Page "BET FN Providing Setup";
                    ToolTip = 'Providing Setup';
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Fashion Setup";
                    ToolTip = 'BE-terna Fashion Setup';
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
            }
        }
        area(reporting)
        {
        }
        area(embedding)
        {
            action("Control Lines WWS")
            {
                ApplicationArea = All;
                Caption = 'Control Lines WWS';
                RunObject = Page "BET FN Control Lines WWS";
                ToolTip = 'Control Lines WWS';
            }
            action(Vendors)
            {
                ApplicationArea = All;
                Caption = 'Vendors';
                RunObject = Page "Vendor List";
                ToolTip = 'Vendors';
            }
            action("Purchase Quotes")
            {
                ApplicationArea = All;
                Caption = 'Purchase Quotes';
                RunObject = Page "Purchase Quotes";
                ToolTip = 'Purchase Quotes';
            }
            action("Blanket Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Blanket Purchase Orders';
                RunObject = Page "Blanket Purchase Orders";
                ToolTip = 'Blanket Purchase Orders';
            }
            action("Order Proposals")
            {
                ApplicationArea = All;
                Caption = 'Order Proposals';
                RunObject = Page "BET FN Order Proposal List";
                ToolTip = 'Order Proposals';
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
                ToolTip = 'Purchase Orders';
            }
            action("Purchase Invoices")
            {
                ApplicationArea = All;
                Caption = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
                ToolTip = 'Purchase Invoices';
            }
            action("Purchase Return Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Return Orders';
                RunObject = Page "Purchase Return Order List";
                ToolTip = 'Purchase Return Orders';
            }
            action("Purchase Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Purchase Credit Memos';
                RunObject = Page "Purchase Credit Memos";
                ToolTip = 'Purchase Credit Memos';
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = Page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs';
            }
            action(Advices)
            {
                ApplicationArea = All;
                Caption = 'Advices';
                RunObject = Page "BET FN Advice List";
                ToolTip = 'Advices';
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                RunObject = Page "Warehouse Receipts";
                ToolTip = 'Warehouse Receipts';
            }
            action("Receipt Difference")
            {
                ApplicationArea = All;
                Caption = 'Receipt Differences';
                Tooltip = 'Management of Receipt Differences.';
                RunObject = Page "BET FN Receipt Difference";
            }
            action("Quality Checks")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                RunObject = Page "BET FN Quality Checksum";
                ToolTip = 'Quality Checks';
            }
            action("Component Providings")
            {
                ApplicationArea = All;
                Caption = 'Component Providings';
                RunObject = Page "BET FN Component Providing Lt";
                ToolTip = 'Component Providings';
            }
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
        }
        area(sections)
        {
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Purchase Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                    ToolTip = 'Posted Purchase Receipts';
                }
                action("Posted Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Receipts';
                    RunObject = Page "Posted Whse. Receipt List";
                    ToolTip = 'Posted Whse. Receipts';
                }
                action("Posted Advices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Advices';
                    RunObject = Page "BET FN Posted Advice List";
                    ToolTip = 'Posted Advices';
                }
                action("Posted Purchase Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                    ToolTip = 'Posted Purchase Invoices';
                }
                action("Posted Return Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Shipments';
                    RunObject = Page "Posted Return Shipments";
                    ToolTip = 'Posted Return Shipments';
                }
                action("Posted Purchase Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                    ToolTip = 'Posted Purchase Credit Memos';
                }
                action("Posted Assembly Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Assembly Orders';
                    RunObject = Page "Posted Assembly Orders";
                    ToolTip = 'Posted Assembly Orders';
                }
            }
            group("Purchase Setup")
            {
                Caption = 'Purchase Setup';
                Image = AdministrationSalesPurchases;
                action("Salespeople/Purchasers")
                {
                    ApplicationArea = All;
                    Caption = 'Salespeople/Purchasers';
                    RunObject = Page "Salespersons/Purchasers";
                    Visible = false;
                    ToolTip = 'Salespeople/Purchasers';
                }
                action("Cancel Reasons")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Reasons';
                    RunObject = Page "BET FN Cancel Reason";
                    ToolTip = 'Cancel Reasons';
                }
                action("Order Types")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    RunObject = Page "BET FN Order Types";
                    ToolTip = 'Order Types';
                }
                action("Payment Terms")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Terms';
                    RunObject = Page "Payment Terms";
                    ToolTip = 'Payment Terms';
                }
                action("Payment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Methods';
                    RunObject = Page "Payment Methods";
                    ToolTip = 'Payment Methods';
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
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079212)
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    RunObject = Page "BET FN Control Lines WWS";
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
                    RunObject = Page "BET FN Control Lines WWS";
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
            }
        }
    }
}

