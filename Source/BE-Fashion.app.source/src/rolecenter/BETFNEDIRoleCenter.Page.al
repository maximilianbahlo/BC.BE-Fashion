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

    layout
    {
        area(rolecenter)
        {
            group(Control5079203)
            {
                ShowCaption = false;
                part("EDI Retail Activities"; "BET FN EDI Retail Activities")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Retail Activities';
                }
                part(Control5079202; "BET FN EDI Whole Sale Activs")
                {
                    ApplicationArea = All;
                }
            }
            group(Control5079204)
            {
                ShowCaption = false;
                part("<My Job Queue>"; "My Job Queue")
                {
                    ApplicationArea = All;
                    Caption = 'My Job Cue';
                }
                systempart(Control5079206; MyNotes)
                {
                    ApplicationArea = All;
                }
                systempart(Control5079207; Outlook)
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
            action("EDI Setup")
            {
                ApplicationArea = All;
                Caption = 'EDI Setup';
                Tooltip = 'EDI Setup';
                Image = Setup;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = Page "BET FN EDI Setup";
            }
            action("EDI File Browser")
            {
                ApplicationArea = All;
                Caption = 'EDI File Browser';
                Tooltip = 'EDI File Browser';
                Image = DocInBrowser;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = Page "BET FN EDI File Browser";
            }
        }
        area(embedding)
        {
            action("Control Lines EDI")
            {
                ApplicationArea = All;
                Caption = 'Control Lines EDI';
                Tooltip = 'Control Lines EDI';
                RunObject = Page "BET FN Control Lines EDI";
            }
            action("IN PRICAT")
            {
                ApplicationArea = All;
                Caption = 'IN PRICAT';
                Tooltip = 'IN PRICAT';
                RunObject = Page "BET FN IN PRICAT List";
            }
            action("IN ORDERSP")
            {
                ApplicationArea = All;
                Caption = 'IN ORDERSP';
                Tooltip = 'IN ORDERSP';
                RunObject = Page "BET FN IN ORDRSP List";
            }
            action("IN DESADV")
            {
                ApplicationArea = All;
                Caption = 'IN DESADV';
                Tooltip = 'IN DESADV';
                RunObject = Page "BET FN IN DESADV List";
            }
            action("IN INVOIC")
            {
                ApplicationArea = All;
                Caption = 'IN INVOIC';
                Tooltip = 'IN INVOIC';
                RunObject = Page "BET FN IN INVOIC List";
            }
            action("IN ORDERS")
            {
                ApplicationArea = All;
                Caption = 'IN ORDERS';
                Tooltip = 'IN ORDERS';
                RunObject = Page "BET FN IN ORDERS List";
            }
            action("IN SLSRPT")
            {
                ApplicationArea = All;
                Caption = 'IN SLSRPT';
                Tooltip = 'IN SLSRPT';
                RunObject = Page "BET FN IN SLSRPT List";
            }
            action("IN INVRPT")
            {
                ApplicationArea = All;
                Caption = 'IN INVRPT';
                Tooltip = 'IN INVRPT';
                RunObject = Page "BET FN IN INVRPT List";
            }
            action("EDI Export Container")
            {
                ApplicationArea = All;
                Caption = 'Export Container';
                Tooltip = 'Export Container';
                RunObject = Page "BET FN EDI Export Handler List";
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
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    Tooltip = 'Purchase Orders.';
                    RunObject = Page "Purchase Order List";
                }
                action("Purchase Return Orders2")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Return Orders';
                    Tooltip = 'Purchase Return Orders.';
                    RunObject = Page "Purchase Return Order List";
                }
                action("Purchase Invoice2")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Invoice';
                    Tooltip = 'Purchase Invoice.';
                    RunObject = Page "Purchase Invoices";
                }
                action("Purchase Credit Memos2")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Credit Memos';
                    Tooltip = 'Purchase Credit Memos.';
                    RunObject = Page "Purchase Credit Memos";
                }
                action("Warehouse Receipts2")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Receipts';
                    Tooltip = 'Warehouse Receipts.';
                    RunObject = Page "Warehouse Receipts";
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
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    Tooltip = 'Purchase Orders';
                    RunObject = Page "Purchase Order List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Orders2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Purchase Return Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Return Orders';
                    Tooltip = 'Purchase Return Orders';
                    RunObject = Page "Purchase Return Order List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Return Orders2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Purchase Invoice")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Invoice';
                    Tooltip = 'Purchase Invoice';
                    RunObject = Page "Purchase Invoices";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Invoice2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Purchase Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Credit Memos';
                    Tooltip = 'Purchase Credit Memos';
                    RunObject = Page "Purchase Credit Memos";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Credit Memos2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Warehouse Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Receipts';
                    Tooltip = 'Warehouse Receipts';
                    RunObject = Page "Warehouse Receipts";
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
                    ApplicationArea = All;
                    Caption = 'Sales Quotes';
                    Tooltip = 'Sales Quotes.';
                    RunObject = Page "Sales Quotes";
                }
                action("Sales Orders2")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders';
                    Tooltip = 'Sales Orders.';
                    RunObject = Page "Sales Order List";
                }
                action("Sales Return Orders2")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Return Orders';
                    Tooltip = 'Sales Return Orders.';
                    RunObject = Page "Sales Return Order List";
                }
                action("Sales Credit Memos2")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Credit Memos';
                    Tooltip = 'Sales Credit Memos.';
                    RunObject = Page "Sales Credit Memos";
                }
                action("Sales Invoices2")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Invoices';
                    Tooltip = 'Sales Invoices.';
                    RunObject = Page "Sales Invoice List";
                }
                action("Warehouse Shipment List2")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Shipments';
                    ToolTip = 'Warehouse Shipments.';
                    RunObject = Page "Warehouse Shipment List";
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
                    ApplicationArea = All;
                    Caption = 'Sales Quotes';
                    Tooltip = 'Sales Quotes';
                    RunObject = Page "Sales Quotes";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Quotes2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders';
                    Tooltip = 'Sales Orders';
                    RunObject = Page "Sales Order List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Orders2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales Return Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Return Orders';
                    Tooltip = 'Sales Return Orders';
                    RunObject = Page "Sales Return Order List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Return Orders2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Credit Memos';
                    Tooltip = 'Sales Credit Memos';
                    RunObject = Page "Sales Credit Memos";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Credit Memos';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Invoices';
                    Tooltip = 'Sales Invoices';
                    RunObject = Page "Sales Invoice List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Invoices2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Warehouse Shipment List")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Shipments';
                    ToolTip = 'View the list of ongoing warehouse shipments.';
                    RunObject = Page "Warehouse Shipment List";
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
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    RunObject = Page "Vendor List";
                }
                action(Customer)
                {
                    ApplicationArea = All;
                    Caption = 'Customer';
                    Tooltip = 'Customer';
                    RunObject = Page "Customer List";
                }
                action(Locations)
                {
                    ApplicationArea = All;
                    Caption = 'Locations';
                    Tooltip = 'Locations';
                    RunObject = Page "Location List";
                }
                action("Item List")
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    Tooltip = 'Items';
                    RunObject = Page "Item List";
                }
                action("EAN List")
                {
                    ApplicationArea = All;
                    Caption = 'EAN Codes';
                    Tooltip = 'Open the list of EAN Codes.';
                    RunObject = Page "BET FN EAN List";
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
                    ApplicationArea = All;
                    Caption = 'EDI Partner';
                    Tooltip = 'EDI Partner';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Partner2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN EDI Partner List";
                }
                action(GLNs)
                {
                    ApplicationArea = All;
                    Caption = 'GLNs';
                    Tooltip = 'GLNs';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action GLNs2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN GLN List";
                }
                action("GLN Participants")
                {
                    ApplicationArea = All;
                    Caption = 'GLN Participants';
                    Tooltip = 'GLN Participants';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action GLN Participants2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN GLN Participants";
                }
                action("EDI Größenkonvertierung")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Size Conversion';
                    Tooltip = 'EDI Size Conversion';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Size Conversion';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN EDI Size Conversion";
                }
                action("EDI Warengruppenkonvertierung")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Item Category Conversion';
                    Tooltip = 'EDI Item Category Conversion';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Item Category Conversion';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN EDI Item Category Conv";
                }
                action("EDI Farbkonvertierung")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Colour Conversion';
                    Tooltip = 'EDI Colour Conversion';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Colour Conversion';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN EDI Colour Conversion";
                }
                action("EDI Saisonkonvertierung")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Season Conversion';
                    Tooltip = 'EDI Season Conversion';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Season Conversion';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN EDI Season Conversion";
                }
                action("EDI Markenkonvertierung")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Brand Conversion';
                    Tooltip = 'EDI Brand Conversion';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Brand Conversion';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN EDI Brand Conversion";
                }
                action("EDI Zu-/Abschlagskennzeichen")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Charge Signs';
                    Tooltip = 'EDI Charge Signs';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Charge Signs';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN EDI Charge Signs";
                }
                action(Exportplanung)
                {
                    ApplicationArea = All;
                    Caption = 'Export Schedule';
                    Tooltip = 'Export Schedule';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Export Schedule';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN Export Schedule List";
                }
            }
            group(Setup)
            {
                Caption = 'Setup';
                Image = Setup;
                action("EDI Partner2")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Partner';
                    Tooltip = 'EDI Partner.';
                    RunObject = Page "BET FN EDI Partner List";
                }
                action(GLNs2)
                {
                    ApplicationArea = All;
                    Caption = 'GLNs';
                    Tooltip = 'GLNs.';
                    RunObject = Page "BET FN GLN List";
                }
                action("GLN Participants2")
                {
                    ApplicationArea = All;
                    Caption = 'GLN Participants';
                    Tooltip = 'GLN Participants.';
                    RunObject = Page "BET FN GLN Participants";
                }
                action("EDI Size Conversion")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Size Conversion';
                    Tooltip = 'EDI Size Conversion.';
                    RunObject = Page "BET FN EDI Size Conversion";
                }
                action("EDI Item Category Conversion")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Item Category Conversion';
                    Tooltip = 'EDI Item Category Conversion.';
                    RunObject = Page "BET FN EDI Item Category Conv";
                }
                action("EDI Colour Conversion")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Colour Conversion';
                    Tooltip = 'EDI Colour Conversion.';
                    RunObject = Page "BET FN EDI Colour Conversion";
                }
                action("EDI Season Conversion")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Season Conversion';
                    Tooltip = 'EDI Season Conversion.';
                    RunObject = Page "BET FN EDI Season Conversion";
                }
                action("EDI Brand Conversion")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Brand Conversion';
                    Tooltip = 'EDI Brand Conversion.';
                    RunObject = Page "BET FN EDI Brand Conversion";
                }
                action("EDI Charge Signs")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Charge Signs';
                    Tooltip = 'EDI Charge Signs.';
                    RunObject = Page "BET FN EDI Charge Signs";
                }
                action("Export Schedule")
                {
                    ApplicationArea = All;
                    Caption = 'Export Schedule';
                    Tooltip = 'Export Schedule.';
                    RunObject = Page "BET FN Export Schedule List";
                }
            }
            group("History Group")
            {
                Caption = 'History';
                Image = History;
                action("EDI Event Journal")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Event Journal';
                    Tooltip = 'EDI Event Journal.';
                    RunObject = Page "BET FN EDI Event Journal";
                }
                action("IN PRICAT Archive Lines")
                {
                    ApplicationArea = All;
                    Caption = 'IN PRICAT Archive Lines';
                    Tooltip = 'IN PRICAT Archive Lines.';
                    RunObject = Page "BET FN IN PRICAT Line Archive";
                }
                action("IN ORDRSP Archive")
                {
                    ApplicationArea = All;
                    Caption = 'IN ORDRSP Archive';
                    Tooltip = 'IN ORDRSP Archive.';
                    RunObject = Page "BET FN IN ORDRSP Archive List";
                }
                action("IN DESADV Archive")
                {
                    ApplicationArea = All;
                    Caption = 'IN DESADV Archive ';
                    Tooltip = 'IN DESADV Archive ';
                    RunObject = Page "BET FN IN DESADV Archive List";
                }
                action("IN INVOIC Archive")
                {
                    ApplicationArea = All;
                    Caption = 'IN INVOIC Archive';
                    Tooltip = 'IN INVOIC Archive.';
                    RunObject = Page "BET FN IN INVOIC Archive List";
                }
                action("IN REMADV Archive")
                {
                    ApplicationArea = All;
                    Caption = 'IN REMADV Archive';
                    Tooltip = 'IN REMADV Archive';
                    RunObject = Page "BET FN IN REMADV Archive List";
                }
                action("IN ORDERS Archive")
                {
                    ApplicationArea = All;
                    Caption = 'IN ORDERS Archive';
                    Tooltip = 'IN ORDERS Archive';
                    RunObject = Page "BET FN IN ORDERS Archive List";
                }
                action("IN SLSRPT Archive")
                {
                    ApplicationArea = All;
                    Caption = 'IN SLSRPT Archive';
                    Tooltip = 'IN SLSRPT Archive';
                    RunObject = Page "BET FN IN SLSRPT Archive List";
                }
                action("IN INVRPT Archive")
                {
                    ApplicationArea = All;
                    Caption = 'IN INVRPT Archive';
                    Tooltip = 'IN INVRPT Archive';
                    RunObject = Page "BET FN IN INVRPT Archive List";
                }
                action("OUT PRICAT")
                {
                    ApplicationArea = All;
                    Caption = 'OUT PRICAT';
                    Tooltip = 'OUT PRICAT';
                    RunObject = Page "BET FN OUT PRICAT List";
                }
                action("OUT ORDRSP")
                {
                    ApplicationArea = All;
                    Caption = 'OUT ORDRSP';
                    Tooltip = 'OUT ORDRSP';
                    RunObject = Page "BET FN OUT ORDRSP List";
                }
                action("OUT DESADV")
                {
                    ApplicationArea = All;
                    Caption = 'OUT DESADV';
                    Tooltip = 'OUT DESADV';
                    RunObject = Page "BET FN OUT DESADV List";
                }
                action("OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'OUT INVOIC';
                    Tooltip = 'OUT INVOIC';
                    RunObject = Page "BET FN OUT INVOIC List";
                }
                action("OUT ORDERS")
                {
                    ApplicationArea = All;
                    Caption = 'OUT ORDERS';
                    Tooltip = 'OUT ORDERS.';
                    RunObject = Page "BET FN OUT ORDERS List";
                }
                action("OUT SLSRPT")
                {
                    ApplicationArea = All;
                    Caption = 'OUT SLSRPT';
                    Tooltip = 'OUT SLSRPT';
                    RunObject = Page "BET FN OUT SLSRPT List";
                }
                action("OUT INVRPT")
                {
                    ApplicationArea = All;
                    Caption = 'OUT INVRPT';
                    Tooltip = 'OUT INVRPT';
                    RunObject = Page "BET FN OUT INVRPT List";
                }
                action("OUT SLSRPT Entries")
                {
                    ApplicationArea = All;
                    Caption = 'OUT SLSRPT Entries';
                    Tooltip = 'OUT SLSRPT Entries';
                    RunObject = Page "BET FN OUT SLSRPT Entries";
                }
                action("OUT INVRPT Entries")
                {
                    ApplicationArea = All;
                    Caption = 'OUT INVRPT Entries';
                    Tooltip = 'OUT INVRPT Entries';
                    RunObject = Page "BET FN OUT INVRPT Entries";
                }
                action("EDI Export List")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Export List';
                    Tooltip = 'EDI Export List';
                    RunObject = Page "BET FN EDI Export List";
                }
            }
            group("Historie")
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
                    ApplicationArea = All;
                    Caption = 'EDI Event Journal';
                    Tooltip = 'EDI Event Journal';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EDI Event Journal';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN EDI Event Journal";
                }
                action("IN PRICAT Archiv Zeilen")
                {
                    ApplicationArea = All;
                    Caption = 'IN PRICAT Archive Lines';
                    Tooltip = 'IN PRICAT Archive Lines';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action IN PRICAT Archive Lines';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN IN PRICAT Line Archive";
                }
                action("IN ORDRSP Archive ")
                {
                    ApplicationArea = All;
                    Caption = 'IN ORDRSP Archive ';
                    Tooltip = 'IN ORDRSP Archive ';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action IN ORDRSP Archive';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN IN ORDRSP Archive List";
                }
                action("IN INVOIC Archive ")
                {
                    ApplicationArea = All;
                    Caption = 'IN INVOIC Archive ';
                    Tooltip = 'IN INVOIC Archive ';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action IN INVOIC Archive';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN IN INVOIC Archive List";
                }
                action("OUT ORDERS ")
                {
                    ApplicationArea = All;
                    Caption = 'OUT ORDERS ';
                    Tooltip = 'OUT ORDERS ';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action OUT ORDERS';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN OUT ORDERS List";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Purchase Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Receipts';
                    Tooltip = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Whse. ReceiptS")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. ReceiptS';
                    Tooltip = 'Posted Whse. ReceiptS';
                    RunObject = Page "Posted Whse. Receipt List";
                }
                action("Posted Purchase Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Invoices';
                    Tooltip = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Purchase Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Credit Memos';
                    Tooltip = 'Posted Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                }
                action("Posted Return Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Shipments';
                    Tooltip = 'Posted Return Shipments';
                    RunObject = Page "Posted Return Shipments";
                }
            }
            group("Posted Sales Documents")
            {
                Caption = 'Posted Sales Documents';
                Image = FiledPosted;
                action("Posted Sales Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipments';
                    Tooltip = 'Open the list of posted sales shipments.';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Warehouse Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Warehouse Shipments';
                    Tooltip = 'Open the list of posted warehouse shipments.';
                    RunObject = Page "Posted Whse. Shipment List";
                }
                action("Posted Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Invoices';
                    Tooltip = 'Open the list of posted sales credit memos.';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Sales Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Credit Memos';
                    Tooltip = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                }
                action("Posted Return Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Receipts';
                    Tooltip = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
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
                action(Action5079284)
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    Tooltip = 'Control Lines EDI';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Control Lines EDI2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN Control Lines EDI";
                }
                action("Control Lines EDI2")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    Tooltip = 'Control Lines EDI.';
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
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Controll Line Company Setup';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN Control Line Co Setup";
                }
                action("Controll Line Company Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Tooltip = 'Controll Line Company Setup.';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                }
            }
        }
    }
}