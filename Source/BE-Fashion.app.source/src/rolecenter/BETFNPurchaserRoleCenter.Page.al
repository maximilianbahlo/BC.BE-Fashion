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
                action(Vendor)
                {
                    ApplicationArea = All;
                    Caption = 'Vendor';
                    Image = Vendor;
                    RunObject = Page "Vendor Card";
                    RunPageMode = Create;
                    ToolTip = 'Specifies the Vendor action.';
                }
                action("Purchase Order")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order';
                    Image = Document;
                    RunObject = Page "Purchase Order";
                    RunPageMode = Create;
                    ToolTip = 'Specifies the Purchase Order action.';
                }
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
                action("Purchase Lines Selection")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Lines Selection';
                    Image = FilterLines;
                    RunObject = Page "BET FN Purchase Lines Selctn";
                    ToolTip = 'Specifies the Purchase Lines Selection action.';
                }
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = Page "BET FN Availability List";
                    ToolTip = 'Specifies the Availability action.';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = Page "BET FN Item Search";
                    ToolTip = 'Specifies the Item Search action.';
                }
                action("Advice Import Info")
                {
                    ApplicationArea = All;
                    Caption = 'Advice Import Info';
                    Image = Item;
                    // RunObject = Page "BET FN Advice Import Info Fltr";
                    RunObject = Codeunit "BET FN Advice Import Info Mgt";
                    ToolTip = 'Specifies the Advice Import Info action.';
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
                action("Providing Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Providing Setup';
                    Image = ProductionSetup;
                    RunObject = Page "BET FN Providing Setup";
                    ToolTip = 'Specifies the Providing Setup action.';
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
                ToolTip = 'Specifies the Control Lines WWS action.';
            }
            action(Vendors)
            {
                ApplicationArea = All;
                Caption = 'Vendors';
                RunObject = Page "Vendor List";
                ToolTip = 'Specifies the Vendors action.';
            }
            action("Purchase Quotes")
            {
                ApplicationArea = All;
                Caption = 'Purchase Quotes';
                RunObject = Page "Purchase Quotes";
                ToolTip = 'Specifies the Purchase Quotes action.';
            }
            action("Blanket Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Blanket Purchase Orders';
                RunObject = Page "Blanket Purchase Orders";
                ToolTip = 'Specifies the Blanket Purchase Orders action.';
            }
            action("Order Proposals")
            {
                ApplicationArea = All;
                Caption = 'Order Proposals';
                RunObject = Page "BET FN Order Proposal List";
                ToolTip = 'Specifies the Order Proposals action.';
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
                ToolTip = 'Specifies the Purchase Orders action.';
            }
            action("Purchase Invoices")
            {
                ApplicationArea = All;
                Caption = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
                ToolTip = 'Specifies the Purchase Invoices action.';
            }
            action("Purchase Return Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Return Orders';
                RunObject = Page "Purchase Return Order List";
                ToolTip = 'Specifies the Purchase Return Orders action.';
            }
            action("Purchase Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Purchase Credit Memos';
                RunObject = Page "Purchase Credit Memos";
                ToolTip = 'Specifies the Purchase Credit Memos action.';
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = Page "BET FN Label Print Jobs";
                ToolTip = 'Specifies the Label Print Jobs action.';
            }
            action(Advices)
            {
                ApplicationArea = All;
                Caption = 'Advices';
                RunObject = Page "BET FN Advice List";
                ToolTip = 'Specifies the Advices action.';
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                RunObject = Page "Warehouse Receipts";
                ToolTip = 'Specifies the Warehouse Receipts action.';
            }
            action("Quality Checks")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                RunObject = Page "BET FN Quality Checksum";
                ToolTip = 'Specifies the Quality Checks action.';
            }
            action("Component Providings")
            {
                ApplicationArea = All;
                Caption = 'Component Providings';
                RunObject = Page "BET FN Component Providing Lt";
                ToolTip = 'Specifies the Component Providings action.';
            }
            action("Models")
            {
                ApplicationArea = All;
                Caption = 'Models';
                RunObject = Page "BET FN Model List";
                ToolTip = 'Specifies the Models action.';
            }
            action("Ingredients")
            {
                ApplicationArea = All;
                Caption = 'Ingredients';
                RunObject = Page "BET FN Ingredient List";
                ToolTip = 'Specifies the Ingredients action.';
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
                    ToolTip = 'Specifies the Posted Purchase Receipts action.';
                }
                action("Posted Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Receipts';
                    RunObject = Page "Posted Whse. Receipt List";
                    ToolTip = 'Specifies the Posted Whse. Receipts action.';
                }
                action("Posted Advices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Advices';
                    RunObject = Page "BET FN Posted Advice List";
                    ToolTip = 'Specifies the Posted Advices action.';
                }
                action("Posted Purchase Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                    ToolTip = 'Specifies the Posted Purchase Invoices action.';
                }
                action("Posted Return Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Shipments';
                    RunObject = Page "Posted Return Shipments";
                    ToolTip = 'Specifies the Posted Return Shipments action.';
                }
                action("Posted Purchase Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                    ToolTip = 'Specifies the Posted Purchase Credit Memos action.';
                }
                action("Posted Assembly Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Assembly Orders';
                    RunObject = Page "Posted Assembly Orders";
                    ToolTip = 'Specifies the Posted Assembly Orders action.';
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
                    ToolTip = 'Specifies the Salespeople/Purchasers action.';
                }
                action("Cancel Reasons")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Reasons';
                    RunObject = Page "BET FN Cancel Reason";
                    ToolTip = 'Specifies the Cancel Reasons action.';
                }
                action("Order Types")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    RunObject = Page "BET FN Order Types";
                    ToolTip = 'Specifies the Order Types action.';
                }
                action("Payment Terms")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Terms';
                    RunObject = Page "Payment Terms";
                    ToolTip = 'Specifies the Payment Terms action.';
                }
                action("Payment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Methods';
                    RunObject = Page "Payment Methods";
                    ToolTip = 'Specifies the Payment Methods action.';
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
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action(Action5079212)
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

