/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232615 "BET FN EDI Role Center"
{
    // BEDAV BL 18.03.2016 : Aktionen GLN,GLN Partner und Exportplanung in Einrichtung verschoben, Liste Export Container eingfügt
    // BEDAV BL 24.03.2016 : "EDI Teilnehmer" und "EDI spezielle Zuordnungen" ausgeblendet
    // BEDAV BL 09.05.2016 : "EDI Zu-/Abschlagskennzeichen"
    // BEDAV BL 27.05.2016 : EDI Spezielle Zuordnungen / alternative Adressen entfernt - Tabellen nicht mehr benutzt
    // #347 BEDAV FL 01.12.16 - Kontrollzeilen
    // 
    // BEDAV YB 22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" eingefügt

    Caption = 'EDI Role Center';
    PageType = RoleCenter;
    ApplicationArea = All;

    layout
    {
        area(rolecenter)
        {
            group(Control5079203)
            {
                ShowCaption = false;
                part("EDI Retail Activities"; "BET FN EDI Retail Activities")
                {
                    Caption = 'EDI Retail Activities';
                }
                part(Control5079202; "BET FN EDI Whole Sale Activs")
                {
                }
            }
            group(Control5079204)
            {
                ShowCaption = false;
                Visible = false;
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
                Caption = 'EDI Setup';
                ToolTip = 'EDI Setup';
                Image = Setup;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = page "BET FN EDI Setup";
            }
            action("EDI File Browser")
            {
                Caption = 'EDI File Browser';
                ToolTip = 'EDI File Browser';
                Image = DocInBrowser;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = page "BET FN EDI File Browser";
            }
        }
        area(embedding)
        {
            action("Control Lines EDI")
            {
                Caption = 'Control Lines EDI';
                ToolTip = 'Control Lines EDI';
                RunObject = page "BET FN Control Lines EDI";
            }
            action("IN PRICAT")
            {
                Caption = 'IN PRICAT';
                ToolTip = 'IN PRICAT';
                RunObject = page "BET FN IN PRICAT List";
            }
            action("IN ORDERSP")
            {
                Caption = 'IN ORDERSP';
                ToolTip = 'IN ORDERSP';
                RunObject = page "BET FN IN ORDRSP List";
            }
            action("IN DESADV")
            {
                Caption = 'IN DESADV';
                ToolTip = 'IN DESADV';
                RunObject = page "BET FN IN DESADV List";
            }
            action("IN INVOIC")
            {
                Caption = 'IN INVOIC';
                ToolTip = 'IN INVOIC';
                RunObject = page "BET FN IN INVOIC List";
            }
            action("IN ORDERS")
            {
                Caption = 'IN ORDERS';
                ToolTip = 'IN ORDERS';
                RunObject = page "BET FN IN ORDERS List";
            }
            action("IN SLSRPT")
            {
                Caption = 'IN SLSRPT';
                ToolTip = 'IN SLSRPT';
                RunObject = page "BET FN IN SLSRPT List";
            }
            action("IN INVRPT")
            {
                Caption = 'IN INVRPT';
                ToolTip = 'IN INVRPT';
                RunObject = page "BET FN IN INVRPT List";
            }
            action("EDI Export Container")
            {
                Caption = 'Export Container';
                ToolTip = 'Export Container';
                RunObject = page "BET FN EDI Export Handler List";
            }
        }
        area(sections)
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
            group(Einkauf)
            {
                Caption = 'Einkauf';
                Image = Purchasing;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Purchase';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("Purchase Orders")
                {
                    Caption = 'Purchase Orders';
                    ToolTip = 'Purchase Orders';
                    RunObject = page "Purchase Order List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Orders2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Purchase Return Orders")
                {
                    Caption = 'Purchase Return Orders';
                    ToolTip = 'Purchase Return Orders';
                    RunObject = page "Purchase Return Order List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Return Orders2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Purchase Invoice")
                {
                    Caption = 'Purchase Invoice';
                    ToolTip = 'Purchase Invoice';
                    RunObject = page "Purchase Invoices";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Invoice2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Purchase Credit Memos")
                {
                    Caption = 'Purchase Credit Memos';
                    ToolTip = 'Purchase Credit Memos';
                    RunObject = page "Purchase Credit Memos";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Credit Memos2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Warehouse Receipts")
                {
                    Caption = 'Warehouse Receipts';
                    ToolTip = 'Warehouse Receipts';
                    RunObject = page "Warehouse Receipts";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Warehouse Receipts2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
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
            group(Stammdaten)
            {
                Caption = 'Master Datas Items';
                Image = SNInfo;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Master Data Item';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("Sales Quotes")
                {
                    Caption = 'Sales Quotes';
                    ToolTip = 'Sales Quotes';
                    RunObject = page "Sales Quotes";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Quotes2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales Orders")
                {
                    Caption = 'Sales Orders';
                    ToolTip = 'Sales Orders';
                    RunObject = page "Sales Order List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Orders2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales Return Orders")
                {
                    Caption = 'Sales Return Orders';
                    ToolTip = 'Sales Return Orders';
                    RunObject = page "Sales Return Order List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Return Orders2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales Credit Memos")
                {
                    Caption = 'Sales Credit Memos';
                    ToolTip = 'Sales Credit Memos';
                    RunObject = page "Sales Credit Memos";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Credit Memos';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales Invoices")
                {
                    Caption = 'Sales Invoices';
                    ToolTip = 'Sales Invoices';
                    RunObject = page "Sales Invoice List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Invoices2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Warehouse Shipment List")
                {
                    Caption = 'Warehouse Shipments';
                    ToolTip = 'View the list of ongoing warehouse shipments.';
                    RunObject = page "Warehouse Shipment List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Warehouse Shipment List2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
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
                }
            }
            group(Einrichtung)
            {
                Caption = 'Setup';
                Image = Setup;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Setup';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("EDI Partner")
                {
                    Caption = 'EDI Partner';
                    ToolTip = 'EDI Partner';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Partner2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN EDI Partner List";
                }
                action(GLNs)
                {
                    Caption = 'GLNs';
                    ToolTip = 'GLNs';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action GLNs2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN GLN List";
                }
                action("GLN Participants")
                {
                    Caption = 'GLN Participants';
                    ToolTip = 'GLN Participants';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action GLN Participants2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN GLN Participants";
                }
                action("EDI Größenkonvertierung")
                {
                    Caption = 'EDI Size Conversion';
                    ToolTip = 'EDI Size Conversion';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Size Conversion';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN EDI Size Conversion";
                }
                action("EDI Warengruppenkonvertierung")
                {
                    Caption = 'EDI Item Category Conversion';
                    ToolTip = 'EDI Item Category Conversion';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Item Category Conversion';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN EDI Item Category Conv";
                }
                action("EDI Farbkonvertierung")
                {
                    Caption = 'EDI Colour Conversion';
                    ToolTip = 'EDI Colour Conversion';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Colour Conversion';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN EDI Colour Conversion";
                }
                action("EDI Saisonkonvertierung")
                {
                    Caption = 'EDI Season Conversion';
                    ToolTip = 'EDI Season Conversion';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Season Conversion';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN EDI Season Conversion";
                }
                action("EDI Markenkonvertierung")
                {
                    Caption = 'EDI Brand Conversion';
                    ToolTip = 'EDI Brand Conversion';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Brand Conversion';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN EDI Brand Conversion";
                }
                action("EDI Zu-/Abschlagskennzeichen")
                {
                    Caption = 'EDI Charge Signs';
                    ToolTip = 'EDI Charge Signs';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Charge Signs';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN EDI Charge Signs";
                }
                action(Exportplanung)
                {
                    Caption = 'Export Schedule';
                    ToolTip = 'Export Schedule';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Export Schedule';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN Export Schedule List";
                }
            }
            group(Setup)
            {
                Caption = 'Setup';
                Image = Setup;
                action("EDI Partner2")
                {
                    Caption = 'EDI Partner';
                    ToolTip = 'EDI Partner.';
                    RunObject = page "BET FN EDI Partner List";
                }
                action(GLNs2)
                {
                    Caption = 'GLNs';
                    ToolTip = 'GLNs.';
                    RunObject = page "BET FN GLN List";
                }
                action("GLN Participants2")
                {
                    Caption = 'GLN Participants';
                    ToolTip = 'GLN Participants.';
                    RunObject = page "BET FN GLN Participants";
                }
                action("EDI Size Conversion")
                {
                    Caption = 'EDI Size Conversion';
                    ToolTip = 'EDI Size Conversion.';
                    RunObject = page "BET FN EDI Size Conversion";
                }
                action("EDI Item Category Conversion")
                {
                    Caption = 'EDI Item Category Conversion';
                    ToolTip = 'EDI Item Category Conversion.';
                    RunObject = page "BET FN EDI Item Category Conv";
                }
                action("EDI Colour Conversion")
                {
                    Caption = 'EDI Colour Conversion';
                    ToolTip = 'EDI Colour Conversion.';
                    RunObject = page "BET FN EDI Colour Conversion";
                }
                action("EDI Season Conversion")
                {
                    Caption = 'EDI Season Conversion';
                    ToolTip = 'EDI Season Conversion.';
                    RunObject = page "BET FN EDI Season Conversion";
                }
                action("EDI Brand Conversion")
                {
                    Caption = 'EDI Brand Conversion';
                    ToolTip = 'EDI Brand Conversion.';
                    RunObject = page "BET FN EDI Brand Conversion";
                }
                action("EDI Charge Signs")
                {
                    Caption = 'EDI Charge Signs';
                    ToolTip = 'EDI Charge Signs.';
                    RunObject = page "BET FN EDI Charge Signs";
                }
                action("Export Schedule")
                {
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
                    Caption = 'EDI Event Journal';
                    ToolTip = 'EDI Event Journal.';
                    RunObject = page "BET FN EDI Event Journal";
                }
                action("IN PRICAT Archive Lines")
                {
                    Caption = 'IN PRICAT Archive Lines';
                    ToolTip = 'IN PRICAT Archive Lines.';
                    RunObject = page "BET FN IN PRICAT Line Archive";
                }
                action("IN ORDRSP Archive")
                {
                    Caption = 'IN ORDRSP Archive';
                    ToolTip = 'IN ORDRSP Archive.';
                    RunObject = page "BET FN IN ORDRSP Archive List";
                }
                action("IN DESADV Archive")
                {
                    Caption = 'IN DESADV Archive ';
                    ToolTip = 'IN DESADV Archive ';
                    RunObject = page "BET FN IN DESADV Archive List";
                }
                action("IN INVOIC Archive")
                {
                    Caption = 'IN INVOIC Archive';
                    ToolTip = 'IN INVOIC Archive.';
                    RunObject = page "BET FN IN INVOIC Archive List";
                }
                action("IN REMADV Archive")
                {
                    Caption = 'IN REMADV Archive';
                    ToolTip = 'IN REMADV Archive';
                    RunObject = page "BET FN IN REMADV Archive List";
                }
                action("IN ORDERS Archive")
                {
                    Caption = 'IN ORDERS Archive';
                    ToolTip = 'IN ORDERS Archive';
                    RunObject = page "BET FN IN ORDERS Archive List";
                }
                action("IN SLSRPT Archive")
                {
                    Caption = 'IN SLSRPT Archive';
                    ToolTip = 'IN SLSRPT Archive';
                    RunObject = page "BET FN IN SLSRPT Archive List";
                }
                action("IN INVRPT Archive")
                {
                    Caption = 'IN INVRPT Archive';
                    ToolTip = 'IN INVRPT Archive';
                    RunObject = page "BET FN IN INVRPT Archive List";
                }
                action("OUT PRICAT")
                {
                    Caption = 'OUT PRICAT';
                    ToolTip = 'OUT PRICAT';
                    RunObject = page "BET FN OUT PRICAT List";
                }
                action("OUT ORDRSP")
                {
                    Caption = 'OUT ORDRSP';
                    ToolTip = 'OUT ORDRSP';
                    RunObject = page "BET FN OUT ORDRSP List";
                }
                action("OUT DESADV")
                {
                    Caption = 'OUT DESADV';
                    ToolTip = 'OUT DESADV';
                    RunObject = page "BET FN OUT DESADV List";
                }
                action("OUT INVOIC")
                {
                    Caption = 'OUT INVOIC';
                    ToolTip = 'OUT INVOIC';
                    RunObject = page "BET FN OUT INVOIC List";
                }
                action("OUT ORDERS")
                {
                    Caption = 'OUT ORDERS';
                    ToolTip = 'OUT ORDERS.';
                    RunObject = page "BET FN OUT ORDERS List";
                }
                action("OUT SLSRPT")
                {
                    Caption = 'OUT SLSRPT';
                    ToolTip = 'OUT SLSRPT';
                    RunObject = page "BET FN OUT SLSRPT List";
                }
                action("OUT INVRPT")
                {
                    Caption = 'OUT INVRPT';
                    ToolTip = 'OUT INVRPT';
                    RunObject = page "BET FN OUT INVRPT List";
                }
                action("OUT SLSRPT Entries")
                {
                    Caption = 'OUT SLSRPT Entries';
                    ToolTip = 'OUT SLSRPT Entries';
                    RunObject = page "BET FN OUT SLSRPT Entries";
                }
                action("OUT INVRPT Entries")
                {
                    Caption = 'OUT INVRPT Entries';
                    ToolTip = 'OUT INVRPT Entries';
                    RunObject = page "BET FN OUT INVRPT Entries";
                }
                action("EDI Export List")
                {
                    Caption = 'EDI Export List';
                    ToolTip = 'EDI Export List';
                    RunObject = page "BET FN EDI Export List";
                }
            }
            group(Historie)
            {
                Caption = 'History';
                Image = History;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group History Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("EDI Vorgangsjournal")
                {
                    Caption = 'EDI Event Journal';
                    ToolTip = 'EDI Event Journal';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Event Journal';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN EDI Event Journal";
                }
                action("IN PRICAT Archiv Zeilen")
                {
                    Caption = 'IN PRICAT Archive Lines';
                    ToolTip = 'IN PRICAT Archive Lines';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action IN PRICAT Archive Lines';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN IN PRICAT Line Archive";
                }
                action("IN ORDRSP Archive ")
                {
                    Caption = 'IN ORDRSP Archive ';
                    ToolTip = 'IN ORDRSP Archive ';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action IN ORDRSP Archive';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN IN ORDRSP Archive List";
                }
                action("IN INVOIC Archive ")
                {
                    Caption = 'IN INVOIC Archive ';
                    ToolTip = 'IN INVOIC Archive ';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action IN INVOIC Archive';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN IN INVOIC Archive List";
                }
                action("OUT ORDERS ")
                {
                    Caption = 'OUT ORDERS ';
                    ToolTip = 'OUT ORDERS ';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action OUT ORDERS';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN OUT ORDERS List";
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
                    Caption = 'Control Lines WWS';
                    ToolTip = 'Control Lines WWS';
                    RunObject = page "BET FN Control Lines WWS";
                }
                action(Action5079284)
                {
                    Caption = 'Control Lines EDI';
                    ToolTip = 'Control Lines EDI';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Control Lines EDI2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN Control Lines EDI";
                }
                action("Control Lines EDI2")
                {
                    Caption = 'Control Lines EDI';
                    ToolTip = 'Control Lines EDI.';
                    RunObject = page "BET FN Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    Caption = 'Control Lines IC';
                    ToolTip = 'Control Lines IC';
                    RunObject = page "BET FN Control Lines IC";
                }
                action("Control Lines NAS")
                {
                    Caption = 'Control Lines NAS';
                    ToolTip = 'Control Lines NAS';
                    RunObject = page "BET FN Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    Caption = 'Control Lines FICO';
                    ToolTip = 'Control Lines FICO';
                    RunObject = page "BET FN Control Lines Fico";
                }
                action("<Page Control Line Company Setup>")
                {
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup';
                    Image = SetupList;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Controll Line Company Setup';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN Control Line Co Setup";
                }
                action("Controll Line Company Setup")
                {
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup.';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                }
            }
        }
    }
}