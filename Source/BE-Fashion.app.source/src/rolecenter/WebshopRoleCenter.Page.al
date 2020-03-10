page 5407556 "Webshop Role Center"
{
    // BE.Commerce
    // BEDAV YB 22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" eingefügt

    Caption = 'Webshop Role Center';
    PageType = RoleCenter;
    PromotedActionCategories = 'New,Process,Report,Setup,Search';

    layout
    {
        area(rolecenter)
        {
            group(Control5079207)
            {
                ShowCaption = false;
                part(Control5079204; "Webshop Activities")
                {
                }
                systempart(Control5079205; Outlook)
                {
                    Visible = false;
                }
                systempart(Control5079202; MyNotes)
                {
                }
            }
            group(Control5079203)
            {
                ShowCaption = false;
                part(Control5079200; "My Items")
                {
                }
                part(Control5079201; "My Customers")
                {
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
                action("Item Search")
                {
                    Caption = 'Item Search';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    RunObject = Page "Item Search";
                }
                action("Customer Search")
                {
                    Caption = 'Customer Search';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    RunObject = Page "Customer Search";
                }
                action("Items b&y colours and sizes")
                {
                    Caption = 'Items b&y colours and sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "Inventory Matrix";
                }
                action("Item Availibilitymatrix")
                {
                    Caption = 'Item Availibilitymatrix';
                    Image = ItemAvailability;
                    RunObject = Page "Item Availability Matrix";
                }
                action("Item Properties Cockpit")
                {
                    Caption = 'Item Properties Cockpit';
                    Image = OpportunitiesList;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Report "Calc Item Check Properties";
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Webshop Setup")
                {
                    Caption = 'Webshop Setup';
                    Image = Setup;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    RunObject = Page "Webshop Setup";
                }
            }
            group(History)
            {
                Caption = 'History';
                action(Navigate)
                {
                    Caption = 'Navigate';
                    Image = Navigate;
                    RunObject = Page Navigate;
                }
            }
        }
        area(reporting)
        {
        }
        area(embedding)
        {
            action("Webshop Items")
            {
                Caption = 'Webshop Items';
                RunObject = Page "Webshop Item List";
            }
            action("Webshop Documents")
            {
                Caption = 'Webshop Documents';
                RunObject = Page "Webshop Documents";
            }
            action("Webshop Contacts")
            {
                Caption = 'Webshop Contacts';
                RunObject = Page "Webshop Contacts";
            }
        }
        area(sections)
        {
            group("Master Data")
            {
                Caption = 'Master Data';
                Image = SNInfo;
                action("Webshop Channels")
                {
                    Caption = 'Webshop Channels';
                    RunObject = Page "Webshop Channel";
                }
                action("Webshop Categories")
                {
                    Caption = 'Webshop Categories';
                    RunObject = Page "Webshop Categories";
                }
                action("Dynamic Attributes")
                {
                    Caption = 'Dynamic Attributes';
                    RunObject = Page "Dynamic Attributes";
                }
                action("Free Text Attributes")
                {
                    Caption = 'Free Text Attributes';
                    RunObject = Page "Free Text Attributes";
                }
                action(Items)
                {
                    Caption = 'Items';
                    RunObject = Page "Webshop Item List";
                }
                action(Division)
                {
                    Caption = 'Division';
                    RunObject = Page Division;
                }
                action("Main Waregroup")
                {
                    Caption = 'Main Waregroup';
                    RunObject = Page "Main Waregroup";
                }
                action("Item Categories")
                {
                    Caption = 'Item Categories';
                    RunObject = Page "Item Categories";
                }
                action("Webshop Colours")
                {
                    Caption = 'Webshop Colours';
                    RunObject = Page "Webshop Colours";
                }
                action("Webshop Vendor Colours")
                {
                    Caption = 'Webshop Vendor Colours';
                    RunObject = Page "Webshop Vendor Colours";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Webshop Change Queue")
                {
                    Caption = 'Webshop Change Queue';
                    RunObject = Page "Webshop Change Queue";
                }
                action("Webshop Event Journal")
                {
                    Caption = 'Webshop Event Journal';
                    RunObject = Page "Webshop Event Journal";
                }
                action("Webshop Document Archive")
                {
                    Caption = 'Webshop Document Archive';
                    RunObject = Page "Webshop Documents Archive";
                }
                action("Webshop Contacts Archive")
                {
                    Caption = 'Webshop Contacts Archive';
                    RunObject = Page "Webshop Contacts Archive";
                }
                action("Webshop Order Histories")
                {
                    Caption = 'Webshop Order Histories';
                    RunObject = Page "Webshop Order Histories";
                }
                action("Posted Sales Shipments")
                {
                    Caption = 'Posted Sales Shipments';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Whse. Shipments")
                {
                    Caption = 'Posted Whse. Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                }
                action("Posted Sales Invoices")
                {
                    Caption = 'Posted Sales Invoices';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Return Receipts")
                {
                    Caption = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
                }
                action("Posted Sales Credit Memos")
                {
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                }
            }
            group(Setup)
            {
                Caption = 'Setup';
                Image = Setup;
                action("Webshop Shipping Agent IDs")
                {
                    Caption = 'Webshop Shipping Agent IDs';
                    RunObject = Page "Webshop Shipping Agent IDs";
                }
                action("Webshop Payment IDs")
                {
                    Caption = 'Webshop Payment IDs';
                    RunObject = Page "Webshop Payment IDs";
                }
                action("Webshop Country/Regions")
                {
                    Caption = 'Webshop Country/Regions';
                    RunObject = Page "Webshop Country/Regions";
                }
                action("HTTP Setup")
                {
                    Caption = 'HTTP Setup';
                    RunObject = Page "HTTP Setup List";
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
                action("Control Lines EDI")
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

