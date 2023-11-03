/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5407550 "BET FN IT Role Center"
{
    // BEDAV OL BSF 28.07.2014 - aus EB übernommen, MDM+Intercompany hinzugefügt
    // BEDAV LT 26.03.15 Benutzer: Lagermitarbeiter, Verkäufer/Einkäufer, Mitarbeiter; Druckauswahl komplett
    // 
    // BEDAV HW 08.09.16 Aktion entfernt, direkt über Aktion Kategorien für Aufgabenwarteschlangen in Gruppe NAS
    //                   ExpandedType  SubTypeName      CaptionML
    //                   0        Action      <Page 670>DEU=Aufgabenwarteschlangen;ENU=Job Queues
    // 
    //                   Partpage entfernt, da Page 5407554 nicht mehr existiert
    //                   ExpandedTypeSubTypeSourceExprNameCaption
    //                   0PartPage<Page5407554><Page5407554>
    // 
    // #347 BEDAV FL 01.12.16 - Kontrollzeilen + Setup
    // 
    // BEDAV YB 22.02.2017 Ticket  874 - eigene Menügruppe "Kontrollzeilen" erweitern um "Kontrollzeilen Mandanteneinrichtung"
    // beterna USC 22.01.18 #1077 - Page für die Verwaltung der zentralen Schnittstellenpfade eingefügt
    // beterna KWE 10.07.19 - Actions Benutzer & AD Benutzer entfernt

    Caption = 'IT Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control5079208)
            {
                ShowCaption = false;
                part(Control5079207; "BET FN IT Activities")
                {
                    ApplicationArea = All;
                }
                // part(Control5079200; "Master Data Activities")
                // {
                //    ApplicationArea = All;
                // }
                systempart(Control5079206; MyNotes)
                {
                    ApplicationArea = All;
                }
                systempart(Control5079205; Outlook)
                {
                    ApplicationArea = All;
                    Enabled = false;
                    Visible = false;
                }
            }
            group(Control5079204)
            {
                ShowCaption = false;
                Visible = false;
            }

            part(Aufgabewarteschlangenposten; "My Job Queue")
            {
                ApplicationArea = All;
                Caption = 'Job Queue Entries';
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
            group(Administration)
            {
                Caption = 'Administration';
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'BE-terna Fashion Setup';
                    Tooltip = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = Page "BET FN Fashion Setup";
                }
                action("PDM Setup")
                {
                    ApplicationArea = All;
                    Caption = 'PDM Setup';
                    Tooltip = 'PDM Setup';
                    Image = Setup;
                    RunObject = Page "BET FN PDM Setup";
                }
                action("Manufacturing Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Manufacturing Setup';
                    Tooltip = 'Manufacturing Setup';
                    Image = Setup;
                    RunObject = Page "Manufacturing Setup";
                }
                action("Notification Use Setup View")
                {
                    ApplicationArea = All;
                    Caption = 'Notification Use Setup View';
                    Tooltip = 'Notification Use Setup View';
                    Image = Setup;
                    RunObject = Page "BET FN Notif Use Setup View";
                }
                action("Controll Line Company Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Tooltip = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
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
                action("Job Queue Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Job Queue Statistic';
                    Tooltip = 'Job Queue Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Job Queue Statistic";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#27632 - Job Queue Statistic will be removed.';
                    ObsoleteTag = '22.5';
                    Visible = false;
                    Enabled = false;
                }
            }
            group("Function")
            {
                Caption = 'Function';
            }
        }
        area(reporting)
        {
        }
        area(embedding)
        {
        }
        area(sections)
        {
            group("NAS Job Queues")
            {
                Caption = 'NAS Job Queues';
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    Tooltip = 'Control Lines NAS';
                    RunObject = Page "BET FN Control Lines Job Queue";
                }
                action("Job Queue Categories")
                {
                    ApplicationArea = All;
                    Caption = 'Job Queue Categories';
                    Tooltip = 'Job Queue Categories';
                    RunObject = Page "Job Queue Category List";
                }
                action("Job Queue Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Job Queue Entries';
                    Tooltip = 'Job Queue Entries';
                    RunObject = Page "Job Queue Entries";
                }
                action(Action5079245)
                {
                    ApplicationArea = All;
                    Caption = 'Job Queue Statistic';
                    Tooltip = 'Job Queue Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Job Queue Statistic";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Job Queue Statistic2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Job Queue Statistic2")
                {
                    ApplicationArea = All;
                    Caption = 'Job Queue Statistic';
                    Tooltip = 'Job Queue Statistic.';
                    Image = Statistics;
                    RunObject = Page "BET FN Job Queue Statistic";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#27632 - Job Queue Statistic will be removed.';
                    ObsoleteTag = '22.5';
                    Visible = false;
                    Enabled = false;
                }
            }
            group(User)
            {
                Caption = 'User';
                action(Action5079243)
                {
                    ApplicationArea = All;
                    Caption = 'User';
                    Tooltip = 'User';
                    RunObject = Page Users;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action User2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(User2)
                {
                    ApplicationArea = All;
                    Caption = 'User';
                    Tooltip = 'User.';
                    RunObject = Page Users;
                }
                action("User Setup")
                {
                    ApplicationArea = All;
                    Caption = 'User Setup';
                    Tooltip = 'User Setup';
                    RunObject = Page "User Setup";
                }
                action("User Settings")
                {
                    ApplicationArea = All;
                    Caption = 'User Settings';
                    Tooltip = 'User Settings';
                    RunObject = Page "User Settings List";
                }
                action("Warehouse Employee")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Employee';
                    Tooltip = 'Warehouse Employee';
                    RunObject = Page "Warehouse Employees";
                }
                action("Salespersons / Purchasers")
                {
                    ApplicationArea = All;
                    Caption = 'Salespersons / Purchasers';
                    Tooltip = 'Salespersons / Purchasers';
                    RunObject = Page "Salespersons/Purchasers";
                }
                action(Employee)
                {
                    ApplicationArea = All;
                    Caption = 'Employee';
                    Tooltip = 'Employee';
                    RunObject = Page "Employee List";
                }
                action(Profiles)
                {
                    ApplicationArea = All;
                    Caption = 'Profiles';
                    Tooltip = 'Profiles';
                    RunObject = Page "Profile List";
                }
                action("ermission Sets")
                {
                    ApplicationArea = All;
                    Caption = 'Permission Sets';
                    Tooltip = 'Permission Sets';
                    RunObject = Page "Permission Sets";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Permission Sets';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Permission Sets")
                {
                    ApplicationArea = All;
                    Caption = 'Permission Sets';
                    Tooltip = 'Permission Sets.';
                    RunObject = Page "Permission Sets";
                }
                action("Active Sessions")
                {
                    ApplicationArea = All;
                    Caption = 'Active Sessions';
                    Tooltip = 'Active Sessions';
                    RunObject = Page "Concurrent Session List";
                }
            }
            group("Printer Selection")
            {
                Caption = 'Printer Selection';
                action(Action5079234)
                {
                    ApplicationArea = All;
                    Caption = 'Printer Selection';
                    Tooltip = 'Printer Selection';
                    RunObject = Page "Printer Selections";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Printer Selection2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Printer Selection2")
                {
                    ApplicationArea = All;
                    Caption = 'Printer Selection';
                    Tooltip = 'Printer Selection.';
                    RunObject = Page "Printer Selections";
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    Tooltip = 'Label Types';
                    RunObject = Page "BET FN Label Type";
                }
            }
            group(Intercompany)
            {
                Caption = 'Intercompany';
                Visible = false;
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    Tooltip = 'Control Lines IC';
                    RunObject = Page "BET FN Control Lines IC";
                }
                action("IC Partner")
                {
                    ApplicationArea = All;
                    Caption = 'IC Partner';
                    Tooltip = 'IC Partner';
                    RunObject = Page "IC Partner List";
                }
                action("IC Chart of Accounts")
                {
                    ApplicationArea = All;
                    Caption = 'IC Chart of Accounts';
                    Tooltip = 'IC Chart of Accounts';
                    RunObject = Page "IC Chart of Accounts";
                }
                action("IC Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'IC Dimensions';
                    Tooltip = 'IC Dimensions';
                    RunObject = Page "IC Dimensions";
                }
                action("IC General Journals")
                {
                    ApplicationArea = All;
                    Caption = 'IC General Journals';
                    Tooltip = 'IC General Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = where("Template Type" = const(Intercompany),
                                        Recurring = const(false));
                }
                action(Vendors)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    RunObject = Page "Vendor List";
                }
                action("Purchase Invoice List")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Invoices';
                    Tooltip = 'Purchase Invoices';
                    RunObject = Page "Purchase Invoices";
                }
                action("Purchase Return Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Return Orders';
                    Tooltip = 'Purchase Return Orders';
                    RunObject = Page "Purchase Return Orders";
                }
                action(Customers)
                {
                    ApplicationArea = All;
                    Caption = 'Customers';
                    Tooltip = 'Customers';
                    RunObject = Page "Customer List";
                }
                action("Sales Invoice List")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Invoices';
                    Tooltip = 'Sales Invoices';
                    RunObject = Page "Sales Invoice List";
                }
                action("Sales Return Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Return Orders';
                    Tooltip = 'Sales Return Orders';
                    RunObject = Page "Sales Return Orders";
                }
                action("Handled IC Inbox Transactions")
                {
                    ApplicationArea = All;
                    Caption = 'Handled IC Inbox Transactions';
                    Tooltip = 'Handled IC Inbox Transactions';
                    RunObject = Page "Handled IC Inbox Transactions";
                }
                action("Handled IC Outbox Transactions")
                {
                    ApplicationArea = All;
                    Caption = 'Handled IC Outbox Transactions';
                    Tooltip = 'Handled IC Outbox Transactions';
                    RunObject = Page "Handled IC Outbox Transactions";
                }
            }
            group("User Management")
            {
                Caption = 'User Management';
                Image = Setup;
                action(Action5079277)
                {
                    ApplicationArea = All;
                    Caption = 'User Setup';
                    Tooltip = 'User Setup';
                    RunObject = Page "User Setup";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action User Setup2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("User Setup2")
                {
                    ApplicationArea = All;
                    Caption = 'User Setup';
                    Tooltip = 'User Setup.';
                    RunObject = Page "User Setup";
                }
                action(Action5079276)
                {
                    ApplicationArea = All;
                    Caption = 'User Settings';
                    Tooltip = 'User Settings';
                    RunObject = Page "User Settings List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action User Settings List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("User Settings List")
                {
                    ApplicationArea = All;
                    Caption = 'User Settings';
                    Tooltip = 'User Settings.';
                    RunObject = Page "User Settings List";
                }
                action(Action5079275)
                {
                    ApplicationArea = All;
                    Caption = 'Profiles';
                    Tooltip = 'Profiles';
                    RunObject = Page "Profile List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Profile List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Profile List")
                {
                    ApplicationArea = All;
                    Caption = 'Profiles';
                    Tooltip = 'Profiles.';
                    RunObject = Page "Profile List";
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
                action(Action5079212)
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    Tooltip = 'Control Lines IC';
                    RunObject = Page "BET FN Control Lines IC";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Control Lines IC2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Control Lines IC2")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    Tooltip = 'Control Lines IC.';
                    RunObject = Page "BET FN Control Lines IC";
                }
                action(Action5079213)
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    Tooltip = 'Control Lines NAS';
                    RunObject = Page "BET FN Control Lines Job Queue";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Control Lines NAS2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Control Lines NAS2")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    Tooltip = 'Control Lines NAS.';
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
                    Caption = 'Control Line Company Setup';
                    Tooltip = 'Control Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Control Line Company Setup';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Control Line Company Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Control Line Company Setup';
                    Tooltip = 'Control Line Company Setup.';
                    Image = SetupList;
                    RunObject = Page "BET FN Control Line Co Setup";
                }
            }
            group("Import/Export")
            {
                Caption = 'Import/Export';
                action("Import/Export Paths")
                {
                    ApplicationArea = All;
                    Caption = 'Import/Export Paths';
                    Tooltip = 'Import/Export Paths';
                    RunObject = Page "BET FN Import Export Paths";
                }
            }
        }
    }
}

