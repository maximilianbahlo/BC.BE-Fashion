page 5407550 "IT Role Center"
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
                part(Control5079207; "IT Activities")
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
                part(Aufgabewarteschlangenposten; "My Job Queue")
                {
                    ApplicationArea = All;
                    Caption = 'Aufgabewarteschlangenposten';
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
            group(Administration)
            {
                Caption = 'Administration';
                action("Fashion Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Fashion Setup';
                    Tooltip = 'Fashion Setup';
                    Image = Setup;
                    RunObject = Page "Fashion Setup";
                }
                action("PDM Setup")
                {
                    ApplicationArea = All;
                    Caption = 'PDM Setup';
                    Tooltip = 'PDM Setup';
                    Image = Setup;
                    RunObject = Page "PDM Setup";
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
                    RunObject = Page "Notification Use Setup View";
                }
                action("SMTP Mail Setup")
                {
                    ApplicationArea = All;
                    Caption = 'SMTP Mail Setup';
                    Tooltip = 'SMTP Mail Setup';
                    Image = MailSetup;
                    Promoted = true;
                    RunObject = Page "SMTP Mail Setup";
                }
                action("Report PDF Path Storages")
                {
                    ApplicationArea = All;
                    Caption = 'Report PDF Path Storages';
                    Tooltip = 'Report PDF Path Storages';
                    Image = Report;
                    RunObject = Page "Report PDF Path Storages";
                }
                action("Controll Line Company Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Tooltip = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "Control Line Company Setup";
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
                    RunObject = Page "Job Queue Statistic";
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
                    RunObject = Page "Control Lines Job Queue";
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
                    RunObject = Page "Job Queue Statistic";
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
                }
                action("User Setup")
                {
                    ApplicationArea = All;
                    Caption = 'User Setup';
                    Tooltip = 'User Setup';
                    RunObject = Page "User Setup";
                }
                action("User Personalization")
                {
                    ApplicationArea = All;
                    Caption = 'User Personalization';
                    Tooltip = 'User Personalization';
                    RunObject = Page "User Personalization List";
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
                    Caption = 'ermission Sets';
                    Tooltip = 'ermission Sets';
                    RunObject = Page "Permission Sets";
                }
                action("Active Sessions")
                {
                    ApplicationArea = All;
                    Caption = 'Active Sessions';
                    Tooltip = 'Active Sessions';
                    RunObject = Page "Active Session List";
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
                }
                action("Label Types")
                {
                    ApplicationArea = All;
                    Caption = 'Label Types';
                    Tooltip = 'Label Types';
                    RunObject = Page "Label Type";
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
                    RunObject = Page "Control Lines IC";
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
                    RunPageView = WHERE("Template Type" = CONST(Intercompany),
                                        Recurring = CONST(false));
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
                    Caption = 'Purchase Invoice List';
                    Tooltip = 'Purchase Invoice List';
                    RunObject = Page "Purchase Invoices";
                }
                action("Purchase Return Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Return Order List';
                    Tooltip = 'Purchase Return Order List';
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
                    Caption = 'Sales Invoice List';
                    Tooltip = 'Sales Invoice List';
                    RunObject = Page "Sales Invoice List";
                }
                action("Sales Return Order List")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Return Order List';
                    Tooltip = 'Sales Return Order List';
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
                }
                action(Action5079276)
                {
                    ApplicationArea = All;
                    Caption = 'User Personalization';
                    Tooltip = 'User Personalization';
                    RunObject = Page "User Personalization List";
                }
                action(Action5079275)
                {
                    ApplicationArea = All;
                    Caption = 'Profiles';
                    Tooltip = 'Profiles';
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
                    RunObject = Page "Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    Tooltip = 'Control Lines EDI';
                    RunObject = Page "Control Lines EDI";
                }
                action(Action5079212)
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    Tooltip = 'Control Lines IC';
                    RunObject = Page "Control Lines IC";
                }
                action(Action5079213)
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    Tooltip = 'Control Lines NAS';
                    RunObject = Page "Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    Tooltip = 'Control Lines FICO';
                    RunObject = Page "Control Lines FICO";
                }
                action("<Page Control Line Company Setup>")
                {
                    ApplicationArea = All;
                    Caption = 'Controll Line Company Setup';
                    Tooltip = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "Control Line Company Setup";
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
                    RunObject = Page "Import/Export Paths";
                }
            }
        }
    }
}

