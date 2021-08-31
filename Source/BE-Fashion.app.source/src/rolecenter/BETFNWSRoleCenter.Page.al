/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5407556 "BET FN WS Role Center"
{
    // [be-commerce]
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
                part(Control5079204; "BET FN WS Activities")
                {
                    ApplicationArea = All;
                }
                systempart(Control5079205; Outlook)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                systempart(Control5079202; MyNotes)
                {
                    ApplicationArea = All;
                }
            }
            group(Control5079203)
            {
                ShowCaption = false;
                part(Control5079200; "My Items")
                {
                    ApplicationArea = All;
                }
                part(Control5079201; "My Customers")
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
                action("Item Search")
                {
                    ApplicationArea = All;
                    Caption = 'Item Search';
                    Tooltip = 'Item Search';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN Item Search";
                }
                action("Customer Search")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Search';
                    Tooltip = 'Customer Search';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN Customer Search";
                }
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items b&y colours and sizes';
                    Tooltip = 'Items b&y colours and sizes';
                    Image = ItemTrackingLines;
                    RunObject = Page "BET FN Inventory Matrix";
                }
                action("Item Availibilitymatrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availibility Matrix';
                    Tooltip = 'View the availability for an item.';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN Item Availability Mtx";
                }
                action("Item Properties Cockpit")
                {
                    ApplicationArea = All;
                    Caption = 'Item Properties Cockpit';
                    Tooltip = 'Item Properties Cockpit';
                    Image = OpportunitiesList;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Report "BET FN Calc Item Chk Props";
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Webshop Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Setup';
                    Tooltip = 'Webshop Setup';
                    Image = Setup;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN WS Setup";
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
            }
        }
        area(reporting)
        {
        }
        area(embedding)
        {
            action("Webshop Items")
            {
                ApplicationArea = All;
                Caption = 'Webshop Items';
                Tooltip = 'Webshop Items';
                RunObject = Page "BET FN WS Items";
            }
            action("Webshop Documents")
            {
                ApplicationArea = All;
                Caption = 'Webshop Documents';
                Tooltip = 'Webshop Documents';
                RunObject = Page "BET FN WS Documents";
            }
            action("Webshop Contacts")
            {
                ApplicationArea = All;
                Caption = 'Webshop Contacts';
                Tooltip = 'Webshop Contacts';
                RunObject = Page "BET FN WS Contacts";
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
                    ApplicationArea = All;
                    Caption = 'Webshop Channels';
                    Tooltip = 'Webshop Channels';
                    RunObject = Page "BET FN WS Channels";
                }
                action("Webshop Categories")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Categories';
                    Tooltip = 'Webshop Categories';
                    RunObject = Page "BET FN WS Categories";
                }
                action("Dynamic Attributes")
                {
                    ApplicationArea = All;
                    Caption = 'Dynamic Attributes';
                    Tooltip = 'Dynamic Attributes';
                    RunObject = Page "BET FN Dynamic Attributes";
                }
                action("Free Text Attributes")
                {
                    ApplicationArea = All;
                    Caption = 'Free Text Attributes';
                    Tooltip = 'Free Text Attributes';
                    RunObject = Page "BET FN Free Text Attributes";
                }
                action(Items)
                {
                    ApplicationArea = All;
                    Caption = 'Items';
                    Tooltip = 'Items';
                    RunObject = Page "BET FN WS Items";
                }
                action(Division)
                {
                    ApplicationArea = All;
                    Caption = 'Divisions';
                    Tooltip = 'Divisions';
                    RunObject = Page "BET FN Division";
                }
                action("Main Waregroup")
                {
                    ApplicationArea = All;
                    Caption = 'Main Waregroups';
                    Tooltip = 'Main Waregroups';
                    RunObject = Page "BET FN Main Waregroup";
                }
                action("Item Categories")
                {
                    ApplicationArea = All;
                    Caption = 'Item Categories';
                    Tooltip = 'Item Categories';
                    RunObject = Page "Item Categories";
                }
                action("Webshop Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Colours';
                    Tooltip = 'Webshop Colours';
                    RunObject = Page "BET FN WS Colours";
                }
                action("Webshop Vendor Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Vendor Colours';
                    Tooltip = 'Webshop Vendor Colours';
                    RunObject = Page "BET FN WS Vendor Colours";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Webshop Change Queue")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Change Queue';
                    Tooltip = 'Webshop Change Queue';
                    RunObject = Page "BET FN WS Change Queue";
                }
                action("Webshop Event Journal")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Event Journal';
                    Tooltip = 'Webshop Event Journal';
                    RunObject = Page "BET FN WS Event Journal";
                }
                action("Webshop Document Archive")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Document Archive';
                    Tooltip = 'Webshop Document Archive';
                    RunObject = Page "BET FN WS Documents Archive";
                }
                action("Webshop Contacts Archive")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Contacts Archive';
                    Tooltip = 'Webshop Contacts Archive';
                    RunObject = Page "BET FN WS Contacts Archive";
                }
                action("Webshop Order Histories")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Order Histories';
                    Tooltip = 'Webshop Order Histories';
                    RunObject = Page "BET FN WS Order Histories";
                }
                action("Posted Sales Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipments';
                    Tooltip = 'Open the list of posted sales shipments.';
                    RunObject = Page "Posted Sales Shipments";
                }
                action("Posted Whse. Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Shipments';
                    Tooltip = 'Posted Whse. Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                }
                action("Posted Sales Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Invoices';
                    Tooltip = 'Open the list of posted sales credit memos.';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Return Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Receipts';
                    Tooltip = 'Posted Return Receipts';
                    RunObject = Page "Posted Return Receipts";
                }
                action("Posted Sales Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Credit Memos';
                    Tooltip = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                }
            }
            group(Setup)
            {
                Caption = 'Setup';
                Image = Setup;
                action("Webshop Shipping Agent IDs")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Shipping Agent IDs';
                    Tooltip = 'Webshop Shipping Agent IDs';
                    RunObject = Page "BET FN WS Shipping Agent IDs";
                }
                action("Webshop Payment IDs")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Payment IDs';
                    Tooltip = 'Webshop Payment IDs';
                    RunObject = Page "BET FN WS Payment IDs";
                }
                action("Webshop Country/Regions")
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Country/Regions';
                    Tooltip = 'Webshop Country/Regions';
                    RunObject = Page "BET FN WS Country Regions";
                }
                action("HTTP Setup")
                {
                    ApplicationArea = All;
                    Caption = 'HTTP Setup';
                    Tooltip = 'HTTP Setup';
                    RunObject = Page "BET FN Http Setups";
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
            }
        }
    }
}

