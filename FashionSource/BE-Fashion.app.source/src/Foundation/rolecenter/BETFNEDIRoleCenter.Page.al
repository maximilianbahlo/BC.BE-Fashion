/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232615 "BET FN EDI Role Center"
{
    Caption = 'EDI Role Center';
    PageType = RoleCenter;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(RoleCenter)
        {
            group(Control5079203)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#48254 Pending removal - Legacy EDI Role Center groups replaced by "BET FN EDI Retail Activities" (will be removed in 30.5)';
                ObsoleteTag = '27.5';
                Visible = false;
                ShowCaption = false;
            }
            group(Control5079204)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#48254 Pending removal - Legacy EDI Role Center groups replaced by "BET FN EDI Retail Activities" (will be removed in 30.5)';
                ObsoleteTag = '27.5';
                ShowCaption = false;
                Visible = false;
            }
            part("EDI Retail Activities"; "BET FN EDI Retail Activities")
            {
                Caption = 'EDI Retail Activities';
            }
            part(Control5079202; "BET FN EDI Whole Sale Activs")
            {
            }
            part("<My Job Queue>"; "My Job Queue")
            {
                Caption = 'My Job Cue';
            }
            systempart(Control5079206; MyNotes)
            {
            }
            systempart(Control5079207; Outlook)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("EDI Setup")
            {
                AccessByPermission = tabledata "BET FN EDI Setup" = R;
                Caption = 'EDI Setup';
                ToolTip = 'EDI Setup';
                Image = Setup;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = page "BET FN EDI Setup";
            }
            action("EDI File Browser")
            {
                AccessByPermission = tabledata "BET FN EDI Setup" = R;
                Caption = 'EDI File Browser';
                ToolTip = 'EDI File Browser';
                Image = DocInBrowser;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = page "BET FN EDI File Browser";
            }
        }
        area(Embedding)
        {
            action("Control Lines EDI")
            {
                AccessByPermission = tabledata "BET FN EDI Setup" = R;
                Caption = 'Control Lines EDI';
                ToolTip = 'Control Lines EDI';
                RunObject = page "BET FN Control Lines EDI";
            }
            action("IN PRICAT")
            {
                AccessByPermission = tabledata "BET FN EDI Setup" = R;
                Caption = 'IN PRICAT';
                ToolTip = 'IN PRICAT';
                RunObject = page "BET FN IN PRICAT List";
            }
            action("IN ORDERSP")
            {
                AccessByPermission = tabledata "BET FN EDI Setup" = R;
                Caption = 'IN ORDERSP';
                ToolTip = 'IN ORDERSP';
                RunObject = page "BET FN IN ORDRSP List";
            }
            action("IN DESADV")
            {
                AccessByPermission = tabledata "BET FN EDI Setup" = R;
                Caption = 'IN DESADV';
                ToolTip = 'IN DESADV';
                RunObject = page "BET FN IN DESADV List";
            }
            action("IN INVOIC")
            {
                AccessByPermission = tabledata "BET FN EDI Setup" = R;
                Caption = 'IN INVOIC';
                ToolTip = 'IN INVOIC';
                RunObject = page "BET FN IN INVOIC List";
            }
            action("IN ORDERS")
            {
                AccessByPermission = tabledata "BET FN EDI Setup" = R;
                Caption = 'IN ORDERS';
                ToolTip = 'IN ORDERS';
                RunObject = page "BET FN IN ORDERS List";
            }
            action("IN SLSRPT")
            {
                AccessByPermission = tabledata "BET FN EDI Setup" = R;
                Caption = 'IN SLSRPT';
                ToolTip = 'IN SLSRPT';
                RunObject = page "BET FN IN SLSRPT List";
            }
            action("IN INVRPT")
            {
                AccessByPermission = tabledata "BET FN EDI Setup" = R;
                Caption = 'IN INVRPT';
                ToolTip = 'IN INVRPT';
                RunObject = page "BET FN IN INVRPT List";
            }
            action("EDI Export Container")
            {
                AccessByPermission = tabledata "BET FN EDI Setup" = R;
                Caption = 'Export Container';
                ToolTip = 'Export Container';
                RunObject = page "BET FN EDI Export Handler List";
            }
        }
        area(Sections)
        {
            group(Purchase)
            {
                Caption = 'Purchase';
                Image = Purchasing;
                action("Purchase Orders2")
                {
                    Caption = 'Purchase Orders';
                    ToolTip = 'Purchase Orders.';
                    RunObject = page "Purchase Order List";
                }
                action("Purchase Return Orders2")
                {
                    Caption = 'Purchase Return Orders';
                    ToolTip = 'Purchase Return Orders.';
                    RunObject = page "Purchase Return Order List";
                }
                action("Purchase Invoice2")
                {
                    Caption = 'Purchase Invoice';
                    ToolTip = 'Purchase Invoice.';
                    RunObject = page "Purchase Invoices";
                }
                action("Purchase Credit Memos2")
                {
                    Caption = 'Purchase Credit Memos';
                    ToolTip = 'Purchase Credit Memos.';
                    RunObject = page "Purchase Credit Memos";
                }
                action("Warehouse Receipts2")
                {
                    Caption = 'Warehouse Receipts';
                    ToolTip = 'Warehouse Receipts.';
                    RunObject = page "Warehouse Receipts";
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                Image = Sales;
                action("Sales Quotes2")
                {
                    Caption = 'Sales Quotes';
                    ToolTip = 'Sales Quotes.';
                    RunObject = page "Sales Quotes";
                }
                action("Sales Orders2")
                {
                    Caption = 'Sales Orders';
                    ToolTip = 'Sales Orders.';
                    RunObject = page "Sales Order List";
                }
                action("Sales Return Orders2")
                {
                    Caption = 'Sales Return Orders';
                    ToolTip = 'Sales Return Orders.';
                    RunObject = page "Sales Return Order List";
                }
                action("Sales Credit Memos2")
                {
                    Caption = 'Sales Credit Memos';
                    ToolTip = 'Sales Credit Memos.';
                    RunObject = page "Sales Credit Memos";
                }
                action("Sales Invoices2")
                {
                    Caption = 'Sales Invoices';
                    ToolTip = 'Sales Invoices.';
                    RunObject = page "Sales Invoice List";
                }
                action("Warehouse Shipment List2")
                {
                    Caption = 'Warehouse Shipments';
                    ToolTip = 'Warehouse Shipments.';
                    RunObject = page "Warehouse Shipment List";
                }
            }
            group("Master Data Item")
            {
                Caption = 'Master Data Item';
                Image = SNInfo;
                action(Vendors)
                {
                    Caption = 'Vendors';
                    ToolTip = 'Vendors';
                    RunObject = page "Vendor List";
                }
                action(Customer)
                {
                    Caption = 'Customer';
                    ToolTip = 'Customer';
                    RunObject = page "Customer List";
                }
                action(Locations)
                {
                    Caption = 'Locations';
                    ToolTip = 'Locations';
                    RunObject = page "Location List";
                }
                action("Item List")
                {
                    Caption = 'Items';
                    ToolTip = 'Items';
                    RunObject = page "Item List";
                }
                action("EAN List")
                {
                    Caption = 'EAN Codes';
                    ToolTip = 'Open the list of EAN Codes.';
                    RunObject = page "BET FN EAN List";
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
            }
            group(Setup)
            {
                Caption = 'Setup';
                Image = Setup;
                action("EDI Partner2")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'EDI Partner';
                    ToolTip = 'EDI Partner.';
                    RunObject = page "BET FN EDI Partner List";
                }
                action(GLNs2)
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'GLNs';
                    ToolTip = 'GLNs.';
                    RunObject = page "BET FN GLN List";
                }
                action("GLN Participants2")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'GLN Participants';
                    ToolTip = 'GLN Participants.';
                    RunObject = page "BET FN GLN Participants";
                }
                action("EDI Size Conversion")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'EDI Size Conversion';
                    ToolTip = 'EDI Size Conversion.';
                    RunObject = page "BET FN EDI Size Conversion";
                }
                action("EDI Item Category Conversion New")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'EDI Item Category Conversion';
                    ToolTip = 'EDI Item Category Conversion.';
                    RunObject = page "BET FN EDI Item Category Con";
                }
                action("EDI Colour Conversion")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'EDI Colour Conversion';
                    ToolTip = 'EDI Colour Conversion.';
                    RunObject = page "BET FN EDI Colour Conversion";
                }
                action("EDI Season Conversion")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'EDI Season Conversion';
                    ToolTip = 'EDI Season Conversion.';
                    RunObject = page "BET FN EDI Season Conversion";
                }
                action("EDI Brand Conversion")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'EDI Brand Conversion';
                    ToolTip = 'EDI Brand Conversion.';
                    RunObject = page "BET FN EDI Brand Conversion";
                }
                action("EDI Charge Signs")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'EDI Charge Signs';
                    ToolTip = 'EDI Charge Signs.';
                    RunObject = page "BET FN EDI Charge Signs";
                }
                action("Export Schedule")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'Export Schedule';
                    ToolTip = 'Export Schedule.';
                    RunObject = page "BET FN Export Schedule List";
                }
            }
            group("History Group")
            {
                Caption = 'History';
                Image = History;
                action("EDI Event Journal")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'EDI Event Journal';
                    ToolTip = 'EDI Event Journal.';
                    RunObject = page "BET FN EDI Event Journal";
                }
                action("IN PRICAT Archive Lines")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'IN PRICAT Archive Lines';
                    ToolTip = 'IN PRICAT Archive Lines.';
                    RunObject = page "BET FN IN PRICAT Line Archive";
                }
                action("IN ORDRSP Archive")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'IN ORDRSP Archive';
                    ToolTip = 'IN ORDRSP Archive.';
                    RunObject = page "BET FN IN ORDRSP Archive List";
                }
                action("IN DESADV Archive")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'IN DESADV Archive ';
                    ToolTip = 'IN DESADV Archive ';
                    RunObject = page "BET FN IN DESADV Archive List";
                }
                action("IN INVOIC Archive")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'IN INVOIC Archive';
                    ToolTip = 'IN INVOIC Archive.';
                    RunObject = page "BET FN IN INVOIC Archive List";
                }
                action("IN REMADV Archive")
                {
                    Caption = 'IN REMADV Archive';
                    ToolTip = 'IN REMADV Archive';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal - not used anymore (will be removed in version 30.5)';
                    ObsoleteTag = '27.5';
                    Visible = false;
                    RunObject = page "BET FN IN ORDERS Archive List"; //To avoid warning
                }
                action("IN ORDERS Archive")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'IN ORDERS Archive';
                    ToolTip = 'IN ORDERS Archive';
                    RunObject = page "BET FN IN ORDERS Archive List";
                }
                action("IN SLSRPT Archive")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'IN SLSRPT Archive';
                    ToolTip = 'IN SLSRPT Archive';
                    RunObject = page "BET FN IN SLSRPT Archive List";
                }
                action("IN INVRPT Archive")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'IN INVRPT Archive';
                    ToolTip = 'IN INVRPT Archive';
                    RunObject = page "BET FN IN INVRPT Archive List";
                }
                action("OUT PRICAT")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'OUT PRICAT';
                    ToolTip = 'OUT PRICAT';
                    RunObject = page "BET FN OUT PRICAT List";
                }
                action("OUT ORDRSP")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'OUT ORDRSP';
                    ToolTip = 'OUT ORDRSP';
                    RunObject = page "BET FN OUT ORDRSP List";
                }
                action("OUT DESADV")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'OUT DESADV';
                    ToolTip = 'OUT DESADV';
                    RunObject = page "BET FN OUT DESADV List";
                }
                action("OUT INVOIC")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'OUT INVOIC';
                    ToolTip = 'OUT INVOIC';
                    RunObject = page "BET FN OUT INVOIC List";
                }
                action("OUT ORDERS")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'OUT ORDERS';
                    ToolTip = 'OUT ORDERS.';
                    RunObject = page "BET FN OUT ORDERS List";
                }
                action("OUT SLSRPT")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'OUT SLSRPT';
                    ToolTip = 'OUT SLSRPT';
                    RunObject = page "BET FN OUT SLSRPT List";
                }
                action("OUT INVRPT")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'OUT INVRPT';
                    ToolTip = 'OUT INVRPT';
                    RunObject = page "BET FN OUT INVRPT List";
                }
                action("OUT SLSRPT Entries")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'OUT SLSRPT Entries';
                    ToolTip = 'OUT SLSRPT Entries';
                    RunObject = page "BET FN OUT SLSRPT Entries";
                }
                action("OUT INVRPT Entries")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'OUT INVRPT Entries';
                    ToolTip = 'OUT INVRPT Entries';
                    RunObject = page "BET FN OUT INVRPT Entries";
                }
                action("EDI Export List")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = R;
                    Caption = 'EDI Export List';
                    ToolTip = 'EDI Export List';
                    RunObject = page "BET FN EDI Export List";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                    ToolTip = 'Posted Purchase Receipts';
                    RunObject = page "Posted Purchase Receipts";
                }
                action("Posted Whse. ReceiptS")
                {
                    Caption = 'Posted Whse. ReceiptS';
                    ToolTip = 'Posted Whse. ReceiptS';
                    RunObject = page "Posted Whse. Receipt List";
                }
                action("Posted Purchase Invoices")
                {
                    Caption = 'Posted Purchase Invoices';
                    ToolTip = 'Posted Purchase Invoices';
                    RunObject = page "Posted Purchase Invoices";
                }
                action("Posted Purchase Credit Memos")
                {
                    Caption = 'Posted Purchase Credit Memos';
                    ToolTip = 'Posted Purchase Credit Memos';
                    RunObject = page "Posted Purchase Credit Memos";
                }
                action("Posted Return Shipments")
                {
                    Caption = 'Posted Return Shipments';
                    ToolTip = 'Posted Return Shipments';
                    RunObject = page "Posted Return Shipments";
                }
            }
            group("Posted Sales Documents")
            {
                Caption = 'Posted Sales Documents';
                Image = FiledPosted;
                action("Posted Sales Shipments")
                {
                    Caption = 'Posted Sales Shipments';
                    ToolTip = 'Open the list of posted sales shipments.';
                    RunObject = page "Posted Sales Shipments";
                }
                action("Posted Warehouse Shipments")
                {
                    Caption = 'Posted Warehouse Shipments';
                    ToolTip = 'Open the list of posted warehouse shipments.';
                    RunObject = page "Posted Whse. Shipment List";
                }
                action("Posted Sales Invoices")
                {
                    Caption = 'Posted Sales Invoices';
                    ToolTip = 'Open the list of posted sales credit memos.';
                    RunObject = page "Posted Sales Invoices";
                }
                action("Posted Sales Credit Memos")
                {
                    Caption = 'Posted Sales Credit Memos';
                    ToolTip = 'Posted Sales Credit Memos';
                    RunObject = page "Posted Sales Credit Memos";
                }
                action("Posted Return Receipts")
                {
                    Caption = 'Posted Return Receipts';
                    ToolTip = 'Posted Return Receipts';
                    RunObject = page "Posted Return Receipts";
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    Caption = 'Control Lines WWS';
                    ToolTip = 'Control Lines WWS';
                    RunObject = page "BET FN Control Lines WWS";
                }
                action("Control Lines EDI2")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    Caption = 'Control Lines EDI';
                    ToolTip = 'Control Lines EDI.';
                    RunObject = page "BET FN Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    Caption = 'Control Lines IC';
                    ToolTip = 'Control Lines IC';
                    RunObject = page "BET FN Control Lines IC";
                }
                action("Control Lines NAS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    Caption = 'Control Lines NAS';
                    ToolTip = 'Control Lines NAS';
                    RunObject = page "BET FN Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    Caption = 'Control Lines FICO';
                    ToolTip = 'Control Lines FICO';
                    RunObject = page "BET FN Control Lines Fico";
                }
                action("Controll Line Company Setup")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = R;
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup.';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                }
            }
        }
    }
}