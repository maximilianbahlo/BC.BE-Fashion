/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232602 "BET FN Purchaser Role Center"
{
    // 

    Caption = 'Purchaser Role Center';
    PageType = RoleCenter;
    Extensible = true;

    layout
    {
        area(RoleCenter)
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
                action(Vendor)
                {
                    ApplicationArea = All;
                    Caption = 'New Vendor';
                    Image = Vendor;
                    RunObject = page "Vendor Card";
                    RunPageMode = Create;
                    ToolTip = 'Specifies a new Vendor.';
                }
                action("Purchase Order")
                {
                    ApplicationArea = All;
                    Caption = 'New Purchase Order';
                    Image = Document;
                    RunObject = page "Purchase Order";
                    RunPageMode = Create;
                    ToolTip = 'Specifies a new Purchase Order.';
                }
                action("New Item")
                {
                    ApplicationArea = All;
                    Caption = 'New Item';
                    Image = NewItem;
                    RunObject = page "Item Card";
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
                action("Wholesale Availibility")
                {
                    ApplicationArea = All;
                    Caption = 'Wholesale Availibility';
                    Image = ItemAvailability;
                    RunObject = page "BET FN Whole Sale Availability";
                    ToolTip = 'Wholesale Availibility';
                }
                action("Purchase Lines Selection")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Lines Selection';
                    Image = FilterLines;
                    RunObject = page "BET FN Purchase Lines Selctn";
                    ToolTip = 'Purchase Lines Selection';
                }
                action(Availability)
                {
                    ApplicationArea = All;
                    Caption = 'Availability';
                    Image = "Report";
                    RunObject = page "BET FN Availability List";
                    ToolTip = 'Availability';
                }
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Image = Item;
                    RunObject = page "BET FN Items Search";
                    ToolTip = 'Item Search';
                }
                action("Advice Import Info")
                {
                    AccessByPermission = tabledata "BET FN Advice Header" = r;
                    ApplicationArea = All;
                    Caption = 'Expected Whse. Receipts';
                    Image = Item;
                    RunObject = codeunit "BET FN Advice Import Info Mgt";
                    ToolTip = 'Expected Whse. Receipts';
                }
            }
            group("Currency Planning")
            {
                Caption = 'Currency Planning';
                action("Currency Requirements")
                {
                    AccessByPermission = tabledata "BET FN Currency Plan Header" = r;
                    ApplicationArea = All;
                    Caption = 'Currency Requirements';
                    Image = Currency;
                    RunObject = page "BET FN Curr Plan Requirements";
                    ToolTip = 'Currency Requirements.';
                }
                action("Currency Balance")
                {
                    AccessByPermission = tabledata "BET FN Currency Plan Header" = r;
                    ApplicationArea = All;
                    Caption = 'Currency Balance';
                    Image = CoupledCurrency;
                    RunObject = page "BET FN Curr Plan BalbyPeriods";
                    ToolTip = 'Currency Balance.';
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
                action("Providing Setup")
                {
                    AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                    ApplicationArea = All;
                    Caption = 'Providing Setup';
                    Image = ProductionSetup;
                    RunObject = page "BET FN Providing Setup";
                    ToolTip = 'Providing Setup';
                }
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = page "BET FN Fashion Setup";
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
                    RunObject = page Navigate;
                    ToolTip = 'Navigate';
                }
            }
        }
        area(Reporting)
        {
        }
        area(Embedding)
        {
            action("Control Lines WWS")
            {
                AccessByPermission = tabledata "BET FN Control Line" = r;
                ApplicationArea = All;
                Caption = 'Control Lines WWS';
                RunObject = page "BET FN Control Lines WWS";
                ToolTip = 'Control Lines WWS';
            }
            action(Vendors)
            {
                ApplicationArea = All;
                Caption = 'Vendors';
                RunObject = page "Vendor List";
                ToolTip = 'Vendors';
            }
            action("Purchase Quotes")
            {
                ApplicationArea = All;
                Caption = 'Purchase Quotes';
                RunObject = page "Purchase Quotes";
                ToolTip = 'Purchase Quotes';
            }
            action("Blanket Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Blanket Purchase Orders';
                RunObject = page "Blanket Purchase Orders";
                ToolTip = 'Blanket Purchase Orders';
            }
            action("Order Proposals")
            {
                ApplicationArea = All;
                Caption = 'Order Proposals';
                RunObject = page "BET FN Order Proposal List";
                ToolTip = 'Order Proposals';
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                RunObject = page "Purchase Order List";
                ToolTip = 'Purchase Orders';
            }
            action("Purchase Invoices")
            {
                ApplicationArea = All;
                Caption = 'Purchase Invoices';
                RunObject = page "Purchase Invoices";
                ToolTip = 'Purchase Invoices';
            }
            action("Purchase Return Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Return Orders';
                RunObject = page "Purchase Return Order List";
                ToolTip = 'Purchase Return Orders';
            }
            action("Purchase Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Purchase Credit Memos';
                RunObject = page "Purchase Credit Memos";
                ToolTip = 'Purchase Credit Memos';
            }
            action("Label Print Jobs")
            {
                AccessByPermission = tabledata "BET FN Label Print Job Header" = r;
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                RunObject = page "BET FN Label Print Jobs";
                ToolTip = 'Label Print Jobs';
            }
            action(Advices)
            {
                AccessByPermission = tabledata "BET FN Advice Header" = r;
                ApplicationArea = All;
                Caption = 'Advices';
                RunObject = page "BET FN Advice List";
                ToolTip = 'Advices';
            }
            action("Product Delivery Planning")
            {
                AccessByPermission = tabledata "BET FN PDM Setup" = r;
                ApplicationArea = All;
                Caption = 'Product Delivery Planning';
                RunObject = page "Product Delivery Planning List";
                ToolTip = 'Manage delivery planning for items, including delivery dates and rhythms for vendors';
            }
            action("Warehouse Receipts")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                RunObject = page "Warehouse Receipts";
                ToolTip = 'Warehouse Receipts';
            }
            action("Receipt Difference")
            {
                AccessByPermission = tabledata "BET FN Advice Header" = r;
                ApplicationArea = All;
                Caption = 'Receipt Differences';
                ToolTip = 'Management of Receipt Differences.';
                RunObject = page "BET FN Receipt Difference";
            }
            action("Quality Checks")
            {
                AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                ApplicationArea = All;
                Caption = 'Quality Checks';
                RunObject = page "BET FN Quality Checksum";
                ToolTip = 'Quality Checks';
            }
            action("Component Providings")
            {
                AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                ApplicationArea = All;
                Caption = 'Component Providings';
                RunObject = page "BET FN Component Providing Lt";
                ToolTip = 'Component Providings';
            }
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
        }
        area(Sections)
        {
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Purchase Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Receipts';
                    RunObject = page "Posted Purchase Receipts";
                    ToolTip = 'Posted Purchase Receipts';
                }
                action("Posted Whse. Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Receipts';
                    RunObject = page "Posted Whse. Receipt List";
                    ToolTip = 'Posted Whse. Receipts';
                }
                action("Posted Advices")
                {
                    AccessByPermission = tabledata "BET FN Advice Header" = r;
                    ApplicationArea = All;
                    Caption = 'Posted Advices';
                    RunObject = page "BET FN Posted Advice List";
                    ToolTip = 'Posted Advices';
                }
                action("Posted Purchase Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Invoices';
                    RunObject = page "Posted Purchase Invoices";
                    ToolTip = 'Posted Purchase Invoices';
                }
                action("Posted Return Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Shipments';
                    RunObject = page "Posted Return Shipments";
                    ToolTip = 'Posted Return Shipments';
                }
                action("Posted Purchase Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = page "Posted Purchase Credit Memos";
                    ToolTip = 'Posted Purchase Credit Memos';
                }
                action("Posted Assembly Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Assembly Orders';
                    RunObject = page "Posted Assembly Orders";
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
                    RunObject = page "Salespersons/Purchasers";
                    Visible = false;
                    ToolTip = 'Salespeople/Purchasers';
                }
                action("Cancel Reasons")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Reasons';
                    RunObject = page "BET FN Cancel Reason";
                    ToolTip = 'Cancel Reasons';
                }
                action("Order Types")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    RunObject = page "BET FN Order Types";
                    ToolTip = 'Order Types';
                }
                action("Payment Terms")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Terms';
                    RunObject = page "Payment Terms";
                    ToolTip = 'Payment Terms';
                }
                action("Payment Methods")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Methods';
                    RunObject = page "Payment Methods";
                    ToolTip = 'Payment Methods';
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

            }
            group("Control Lines")
            {
                Caption = 'Control Lines';

                action("Control Lines WWS2")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    ToolTip = 'Control Lines WWS.';
                    RunObject = page "BET FN Control Lines WWS";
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
            }
        }
    }
}

