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
    ApplicationArea = All;

    layout
    {
        area(rolecenter)
        {
            group(Control5079208)
            {
                ShowCaption = false;
                part(Control5079207; "BET FN IT Activities")
                {
                }
                // part(Control5079200; "Master Data Activities")
                // {
                //    ApplicationArea = All;
                // }
                systempart(Control5079206; MyNotes)
                {
                }
                systempart(Control5079205; Outlook)
                {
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
                Caption = 'Job Queue Entries';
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
            }
            group(Administration)
            {
                Caption = 'Administration';
                action("Fashion Setup")
                {
                    Caption = 'BE-terna Fashion Setup';
                    ToolTip = 'BE-terna Fashion Setup';
                    Image = Setup;
                    RunObject = page "BET FN Fashion Setup";
                }
                action("PDM Setup")
                {
                    Caption = 'PDM Setup';
                    ToolTip = 'PDM Setup';
                    Image = Setup;
                    RunObject = page "BET FN PDM Setup";
                }
                action("Manufacturing Setup")
                {
                    Caption = 'Manufacturing Setup';
                    ToolTip = 'Manufacturing Setup';
                    Image = Setup;
                    RunObject = page "Manufacturing Setup";
                }
                action("Notification Use Setup View")
                {
                    Caption = 'Notification Use Setup View';
                    ToolTip = 'Notification Use Setup View';
                    Image = Setup;
                    RunObject = page "BET FN Notif Use Setup View";
                }
                action("Controll Line Company Setup")
                {
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                }
            }
            group(History)
            {
                Caption = 'History';
                action(Navigate)
                {
                    Caption = 'Navigate';
                    ToolTip = 'Navigate';
                    Image = Navigate;
                    RunObject = page Navigate;
                }
                action("Job Queue Statistic")
                {
                    Caption = 'Job Queue Statistic';
                    ToolTip = 'Job Queue Statistic';
                    Image = Statistics;
                    RunObject = page "BET FN Job Queue Statistic";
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
        area(Reporting)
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
                    Caption = 'Control Lines NAS';
                    ToolTip = 'Control Lines NAS';
                    RunObject = page "BET FN Control Lines Job Queue";
                }
                action("Job Queue Categories")
                {
                    Caption = 'Job Queue Categories';
                    ToolTip = 'Job Queue Categories';
                    RunObject = page "Job Queue Category List";
                }
                action("Job Queue Entries")
                {
                    Caption = 'Job Queue Entries';
                    ToolTip = 'Job Queue Entries';
                    RunObject = page "Job Queue Entries";
                }
                action(Action5079245)
                {
                    Caption = 'Job Queue Statistic';
                    ToolTip = 'Job Queue Statistic';
                    Image = Statistics;
                    RunObject = page "BET FN Job Queue Statistic";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Job Queue Statistic2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Job Queue Statistic2")
                {
                    Caption = 'Job Queue Statistic';
                    ToolTip = 'Job Queue Statistic.';
                    Image = Statistics;
                    RunObject = page "BET FN Job Queue Statistic";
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
                    Caption = 'User';
                    ToolTip = 'User';
                    RunObject = page Users;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action User2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action(User2)
                {
                    Caption = 'User';
                    ToolTip = 'User.';
                    RunObject = page Users;
                }
                action("User Setup")
                {
                    Caption = 'User Setup';
                    ToolTip = 'User Setup';
                    RunObject = page "User Setup";
                }
                action("User Settings")
                {
                    Caption = 'User Settings';
                    ToolTip = 'User Settings';
                    RunObject = page "User Settings List";
                }
                action("Warehouse Employee")
                {
                    Caption = 'Warehouse Employee';
                    ToolTip = 'Warehouse Employee';
                    RunObject = page "Warehouse Employees";
                }
                action("Salespersons / Purchasers")
                {
                    Caption = 'Salespersons / Purchasers';
                    ToolTip = 'Salespersons / Purchasers';
                    RunObject = page "Salespersons/Purchasers";
                }
                action(Employee)
                {
                    Caption = 'Employee';
                    ToolTip = 'Employee';
                    RunObject = page "Employee List";
                }
                action(Profiles)
                {
                    Caption = 'Profiles';
                    ToolTip = 'Profiles';
                    RunObject = page "Profile List";
                }
                action("ermission Sets")
                {
                    Caption = 'Permission Sets';
                    ToolTip = 'Permission Sets';
                    RunObject = page "Permission Sets";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Permission Sets';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Permission Sets")
                {
                    Caption = 'Permission Sets';
                    ToolTip = 'Permission Sets.';
                    RunObject = page "Permission Sets";
                }
                action("Active Sessions")
                {
                    Caption = 'Active Sessions';
                    ToolTip = 'Active Sessions';
                    RunObject = page "Concurrent Session List";
                }
            }
            group("Printer Selection")
            {
                Caption = 'Printer Selection';
                action(Action5079234)
                {
                    Caption = 'Printer Selection';
                    ToolTip = 'Printer Selection';
                    RunObject = page "Printer Selections";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Printer Selection2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Printer Selection2")
                {
                    Caption = 'Printer Selection';
                    ToolTip = 'Printer Selection.';
                    RunObject = page "Printer Selections";
                }
                action("Label Types")
                {
                    Caption = 'Label Types';
                    ToolTip = 'Label Types';
                    RunObject = page "BET FN Label Type";
                }
            }
            group(Intercompany)
            {
                Caption = 'Intercompany';
                Visible = false;
                action("Control Lines IC")
                {
                    Caption = 'Control Lines IC';
                    ToolTip = 'Control Lines IC';
                    RunObject = page "BET FN Control Lines IC";
                }
                action("IC Partner")
                {
                    Caption = 'IC Partner';
                    ToolTip = 'IC Partner';
                    RunObject = page "IC Partner List";
                }
                action("IC Chart of Accounts")
                {
                    Caption = 'IC Chart of Accounts';
                    ToolTip = 'IC Chart of Accounts';
                    RunObject = page "IC Chart of Accounts";
                }
                action("IC Dimensions")
                {
                    Caption = 'IC Dimensions';
                    ToolTip = 'IC Dimensions';
                    RunObject = page "IC Dimensions";
                }
                action("IC General Journals")
                {
                    Caption = 'IC General Journals';
                    ToolTip = 'IC General Journals';
                    RunObject = page "General Journal Batches";
                    RunPageView = where("Template Type" = const(Intercompany),
                                        Recurring = const(false));
                }
                action(Vendors)
                {
                    Caption = 'Vendors';
                    ToolTip = 'Vendors';
                    RunObject = page "Vendor List";
                }
                action("Purchase Invoice List")
                {
                    Caption = 'Purchase Invoices';
                    ToolTip = 'Purchase Invoices';
                    RunObject = page "Purchase Invoices";
                }
                action("Purchase Return Order List")
                {
                    Caption = 'Purchase Return Orders';
                    ToolTip = 'Purchase Return Orders';
                    RunObject = page "Purchase Return Orders";
                }
                action(Customers)
                {
                    Caption = 'Customers';
                    ToolTip = 'Customers';
                    RunObject = page "Customer List";
                }
                action("Sales Invoice List")
                {
                    Caption = 'Sales Invoices';
                    ToolTip = 'Sales Invoices';
                    RunObject = page "Sales Invoice List";
                }
                action("Sales Return Order List")
                {
                    Caption = 'Sales Return Orders';
                    ToolTip = 'Sales Return Orders';
                    RunObject = page "Sales Return Orders";
                }
                action("Handled IC Inbox Transactions")
                {
                    Caption = 'Handled IC Inbox Transactions';
                    ToolTip = 'Handled IC Inbox Transactions';
                    RunObject = page "Handled IC Inbox Transactions";
                }
                action("Handled IC Outbox Transactions")
                {
                    Caption = 'Handled IC Outbox Transactions';
                    ToolTip = 'Handled IC Outbox Transactions';
                    RunObject = page "Handled IC Outbox Transactions";
                }
            }
            group("User Management")
            {
                Caption = 'User Management';
                Image = Setup;
                action(Action5079277)
                {
                    Caption = 'User Setup';
                    ToolTip = 'User Setup';
                    RunObject = page "User Setup";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action User Setup2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("User Setup2")
                {
                    Caption = 'User Setup';
                    ToolTip = 'User Setup.';
                    RunObject = page "User Setup";
                }
                action(Action5079276)
                {
                    Caption = 'User Settings';
                    ToolTip = 'User Settings';
                    RunObject = page "User Settings List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action User Settings List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("User Settings List")
                {
                    Caption = 'User Settings';
                    ToolTip = 'User Settings.';
                    RunObject = page "User Settings List";
                }
                action(Action5079275)
                {
                    Caption = 'Profiles';
                    ToolTip = 'Profiles';
                    RunObject = page "Profile List";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Profile List';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Profile List")
                {
                    Caption = 'Profiles';
                    ToolTip = 'Profiles.';
                    RunObject = page "Profile List";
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
                action("Control Lines EDI")
                {
                    Caption = 'Control Lines EDI';
                    ToolTip = 'Control Lines EDI';
                    RunObject = page "BET FN Control Lines EDI";
                }
                action(Action5079212)
                {
                    Caption = 'Control Lines IC';
                    ToolTip = 'Control Lines IC';
                    RunObject = page "BET FN Control Lines IC";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Control Lines IC2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Control Lines IC2")
                {
                    Caption = 'Control Lines IC';
                    ToolTip = 'Control Lines IC.';
                    RunObject = page "BET FN Control Lines IC";
                }
                action(Action5079213)
                {
                    Caption = 'Control Lines NAS';
                    ToolTip = 'Control Lines NAS';
                    RunObject = page "BET FN Control Lines Job Queue";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Control Lines NAS2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Control Lines NAS2")
                {
                    Caption = 'Control Lines NAS';
                    ToolTip = 'Control Lines NAS.';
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
                    Caption = 'Control Line Company Setup';
                    ToolTip = 'Control Line Company Setup';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Control Line Company Setup';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                action("Control Line Company Setup")
                {
                    Caption = 'Control Line Company Setup';
                    ToolTip = 'Control Line Company Setup.';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                }
            }
            group("Import/Export")
            {
                Caption = 'Import/Export';
                action("Import/Export Paths")
                {
                    Caption = 'Import/Export Paths';
                    ToolTip = 'Import/Export Paths';
                    RunObject = page "BET FN Import Export Paths";
                }
            }
        }
    }
}

