page 5232615 "EDI Role Center"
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
                part("EDI Retail Activities"; "EDI Retail Activities")
                {
                    Caption = 'EDI Retail Activities';
                }
                part(Control5079202; "EDI Whole Sale Activities")
                {
                }
            }
            group(Control5079204)
            {
                ShowCaption = false;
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
    }

    actions
    {
        area(processing)
        {
            action("EDI Setup")
            {
                Caption = 'EDI Setup';
                Image = Setup;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = Page "EDI Setup";
            }
            action("EDI File Browser")
            {
                Caption = 'EDI File Browser';
                Image = DocInBrowser;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = Page "EDI File Browser";
            }
        }
        area(embedding)
        {
            action("Control Lines EDI")
            {
                Caption = 'Control Lines EDI';
                RunObject = Page "Control Lines EDI";
            }
            action("IN PRICAT")
            {
                Caption = 'IN PRICAT';
                RunObject = Page "IN PRICAT List";
            }
            action("IN ORDERSP")
            {
                Caption = 'IN ORDERSP';
                RunObject = Page "IN ORDRSP List";
            }
            action("IN DESADV")
            {
                Caption = 'IN DESADV';
                RunObject = Page "IN DESADV List";
            }
            action("IN INVOIC")
            {
                Caption = 'IN INVOIC';
                RunObject = Page "IN INVOIC List";
            }
            action("IN ORDERS")
            {
                Caption = 'IN ORDERS';
                RunObject = Page "IN ORDERS List";
            }
            action("IN SLSRPT")
            {
                Caption = 'IN SLSRPT';
                RunObject = Page "IN SLSRPT List";
            }
            action("IN INVRPT")
            {
                Caption = 'IN INVRPT';
                RunObject = Page "IN INVRPT List";
            }
            action("EDI Export Container")
            {
                Caption = 'Export Container';
                RunObject = Page "EDI Export Handler List";
            }
        }
        area(sections)
        {
            group(Einkauf)
            {
                Caption = 'Einkauf';
                Image = Purchasing;
                action("Purchase Orders")
                {
                    Caption = 'Purchase Orders';
                    RunObject = Page "Purchase Order List";
                }
                action("Purchase Return Orders")
                {
                    Caption = 'Purchase Return Orders';
                    RunObject = Page "Purchase Return Order List";
                }
                action("Purchase Invoice")
                {
                    Caption = 'Purchase Invoice';
                    RunObject = Page "Purchase Invoices";
                }
                action("Purchase Credit Memos")
                {
                    Caption = 'Purchase Credit Memos';
                    RunObject = Page "Purchase Credit Memos";
                }
                action("Warehouse Receipts")
                {
                    Caption = 'Warehouse Receipts';
                    RunObject = Page "Warehouse Receipts";
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                Image = Sales;
                action("Sales Quotes")
                {
                    Caption = 'Sales Quotes';
                    RunObject = Page "Sales Quotes";
                }
                action("Sales Orders")
                {
                    Caption = 'Sales Orders';
                    RunObject = Page "Sales Order List";
                }
                action("Sales Return Orders")
                {
                    Caption = 'Sales Return Orders';
                    RunObject = Page "Sales Return Order List";
                }
                action("Sales Credit Memos")
                {
                    Caption = 'Sales Credit Memos';
                    RunObject = Page "Sales Credit Memos";
                }
                action("Sales Invoices")
                {
                    Caption = 'Sales Invoices';
                    RunObject = Page "Sales Invoice List";
                }
                action("Warehouse Shipment List")
                {
                    Caption = 'Warehouse Shipment List';
                    RunObject = Page "Warehouse Shipment List";
                }
            }
            group(Stammdaten)
            {
                Caption = 'Master Datas Items';
                Image = SNInfo;
                action(Vendors)
                {
                    Caption = 'Vendors';
                    RunObject = Page "Vendor List";
                }
                action(Customer)
                {
                    Caption = 'Customer';
                    RunObject = Page "Customer List";
                }
                action(Locations)
                {
                    Caption = 'Locations';
                    RunObject = Page "Location List";
                }
                action("Item List")
                {
                    Caption = 'Item List';
                    RunObject = Page "Item List";
                }
                action("EAN List")
                {
                    Caption = 'EAN List';
                    RunObject = Page "EAN List";
                }
            }
            group(Einrichtung)
            {
                Caption = 'Setup';
                Image = Setup;
                action("EDI Partner")
                {
                    Caption = 'EDI Partner';
                    RunObject = Page "EDI Partner List";
                }
                action(GLNs)
                {
                    Caption = 'GLNs';
                    RunObject = Page "GLN List";
                }
                action("GLN Participants")
                {
                    Caption = 'GLN Participants';
                    RunObject = Page "GLN Participants";
                }
                action("EDI Größenkonvertierung")
                {
                    Caption = 'EDI Size Conversion';
                    RunObject = Page "EDI Size Conversion";
                }
                action("EDI Warengruppenkonvertierung")
                {
                    Caption = 'EDI Item Category Conversion';
                    RunObject = Page "EDI Item Category Conversion";
                }
                action("EDI Farbkonvertierung")
                {
                    Caption = 'EDI Colour Conversion';
                    RunObject = Page "EDI Colour Conversion";
                }
                action("EDI Saisonkonvertierung")
                {
                    Caption = 'EDI Season Conversion';
                    RunObject = Page "EDI Season Conversion";
                }
                action("EDI Markenkonvertierung")
                {
                    Caption = 'EDI Brand Conversion';
                    RunObject = Page "EDI Brand Conversion";
                }
                action("EDI Zu-/Abschlagskennzeichen")
                {
                    Caption = 'EDI Charge Signs';
                    RunObject = Page "EDI Charge Signs";
                }
                action(Exportplanung)
                {
                    Caption = 'Export Schedule';
                    RunObject = Page "Export Schedule List";
                }
            }
            group(Historie)
            {
                Caption = 'History';
                Image = History;
                action("EDI Vorgangsjournal")
                {
                    Caption = 'EDI Event Journal';
                    RunObject = Page "EDI Event Journal";
                }
                action("IN PRICAT Archiv Zeilen")
                {
                    Caption = 'IN PRICAT Archive Lines';
                    RunObject = Page "IN PRICAT Line Archive";
                }
                action("IN ORDRSP Archive ")
                {
                    Caption = 'IN ORDRSP Archive ';
                    RunObject = Page "IN ORDRSP Archive List";
                }
                action("IN DESADV Archive")
                {
                    Caption = 'IN DESADV Archive ';
                    RunObject = Page "IN DESADV Archive List";
                }
                action("IN INVOIC Archive ")
                {
                    Caption = 'IN INVOIC Archive ';
                    RunObject = Page "IN INVOIC Archive List";
                }
                action("IN REMADV Archive")
                {
                    Caption = 'IN REMADV Archive';
                    RunObject = Page "IN REMADV Archive List";
                }
                action("IN ORDERS Archive")
                {
                    Caption = 'IN ORDERS Archive';
                    RunObject = Page "IN ORDERS Archive List";
                }
                action("IN SLSRPT Archive")
                {
                    Caption = 'IN SLSRPT Archive';
                    RunObject = Page "IN SLSRPT Archive List";
                }
                action("IN INVRPT Archive")
                {
                    Caption = 'IN INVRPT Archive';
                    RunObject = Page "IN INVRPT Archive List";
                }
                action("OUT PRICAT")
                {
                    Caption = 'OUT PRICAT';
                    RunObject = Page "OUT PRICAT List";
                }
                action("OUT ORDRSP")
                {
                    Caption = 'OUT ORDRSP';
                    RunObject = Page "OUT ORDRSP List";
                }
                action("OUT DESADV")
                {
                    Caption = 'OUT DESADV';
                    RunObject = Page "OUT DESADV List";
                }
                action("OUT INVOIC")
                {
                    Caption = 'OUT INVOIC';
                    RunObject = Page "OUT INVOIC List";
                }
                action("OUT ORDERS ")
                {
                    Caption = 'OUT ORDERS ';
                    RunObject = Page "OUT ORDERS List";
                }
                action("OUT SLSRPT")
                {
                    Caption = 'OUT SLSRPT';
                    RunObject = Page "OUT SLSRPT List";
                }
                action("OUT INVRPT")
                {
                    Caption = 'OUT INVRPT';
                    RunObject = Page "OUT INVRPT List";
                }
                action("OUT SLSRPT Entries")
                {
                    Caption = 'OUT SLSRPT Entries';
                    RunObject = Page "OUT SLSRPT Entries";
                }
                action("OUT INVRPT Entries")
                {
                    Caption = 'OUT INVRPT Entries';
                    RunObject = Page "OUT INVRPT Entries";
                }
                action("EDI Export List")
                {
                    Caption = 'EDI Export List';
                    RunObject = Page "EDI Export List";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Whse. ReceiptS")
                {
                    Caption = 'Posted Whse. ReceiptS';
                    RunObject = Page "Posted Whse. Receipt List";
                }
                action("Posted Purchase Invoices")
                {
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Purchase Credit Memos")
                {
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                }
                action("Posted Return Shipments")
                {
                    Caption = 'Posted Return Shipments';
                    RunObject = Page "Posted Return Shipments";
                }
            }
            group("Posted Sales Documents")
            {
                Caption = 'Posted Sales Documents';
                Image = FiledPosted;
                action("Posted Sales Shipments")
                {
                    Caption = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Warehouse Shipments")
                {
                    Caption = 'Posted Warehouse Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                }
                action("Posted Sales Invoices")
                {
                    Caption = 'Posted Sales Invoices';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Sales Credit Memos")
                {
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                }
                action("Posted Return Receipts")
                {
                    Caption = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
                }
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
                {
                    Caption = 'Control Lines WWS';
                    RunObject = Page "Control Lines WWS";
                }
                action(Action5079284)
                {
                    Caption = 'Control Lines EDI';
                    RunObject = Page "Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    Caption = 'Control Lines IC';
                    RunObject = Page "Control Lines IC";
                }
                action("Control Lines NAS")
                {
                    Caption = 'Control Lines NAS';
                    RunObject = Page "Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    Caption = 'Control Lines FICO';
                    RunObject = Page "Control Lines FICO";
                }
                action("<Page Control Line Company Setup>")
                {
                    Caption = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "Control Line Company Setup";
                }
            }
        }
    }
}

