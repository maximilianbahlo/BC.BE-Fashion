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
                }
                // part(Control5079200; "Master Data Activities")
                // {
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
                part(Aufgabewarteschlangenposten; "My Job Queue")
                {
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
                    Caption = 'Fashion Setup';
                    Image = Setup;
                    RunObject = Page "Fashion Setup";
                }
                action("PDM Setup")
                {
                    Caption = 'PDM Setup';
                    Image = Setup;
                    RunObject = Page "PDM Setup";
                }
                action("Manufacturing Setup")
                {
                    Caption = 'Manufacturing Setup';
                    Image = Setup;
                    RunObject = Page "Manufacturing Setup";
                }
                action("Notification Use Setup View")
                {
                    Caption = 'Notification Use Setup View';
                    Image = Setup;
                    RunObject = Page "Notification Use Setup View";
                }
                action("SMTP Mail Setup")
                {
                    Caption = 'SMTP Mail Setup';
                    Promoted = true;
                    RunObject = Page "SMTP Mail Setup";
                }
                action("Report PDF Path Storages")
                {
                    Caption = 'Report PDF Path Storages';
                    RunObject = Page "Report PDF Path Storages";
                }
                action("Controll Line Company Setup")
                {
                    Caption = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = Page "Control Line Company Setup";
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
                action("Job Queue Statistic")
                {
                    Caption = 'Job Queue Statistic';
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
                    Caption = 'Control Lines NAS';
                    RunObject = Page "Control Lines Job Queue";
                }
                action("Job Queue Categories")
                {
                    Caption = 'Job Queue Categories';
                    RunObject = Page "Job Queue Category List";
                }
                action("Job Queue Entries")
                {
                    Caption = 'Job Queue Entries';
                    RunObject = Page "Job Queue Entries";
                }
                action(Action5079245)
                {
                    Caption = 'Job Queue Statistic';
                    Image = Statistics;
                    RunObject = Page "Job Queue Statistic";
                }
            }
            group(User)
            {
                Caption = 'User';
                action(Action5079243)
                {
                    Caption = 'User';
                    RunObject = Page Users;
                }
                action("User Setup")
                {
                    Caption = 'User Setup';
                    RunObject = Page "User Setup";
                }
                action("User Personalization")
                {
                    Caption = 'User Personalization';
                    RunObject = Page "User Personalization List";
                }
                action("Warehouse Employee")
                {
                    Caption = 'Warehouse Employee';
                    RunObject = Page "Warehouse Employees";
                }
                action("Salespersons / Purchasers")
                {
                    Caption = 'Salespersons / Purchasers';
                    RunObject = Page "Salespersons/Purchasers";
                }
                action(Employee)
                {
                    Caption = 'Employee';
                    RunObject = Page "Employee List";
                }
                action(Profiles)
                {
                    Caption = 'Profiles';
                    RunObject = Page "Profile List";
                }
                action("ermission Sets")
                {
                    Caption = 'ermission Sets';
                    RunObject = Page "Permission Sets";
                }
                action("Active Sessions")
                {
                    Caption = 'Active Sessions';
                    RunObject = Page "Active Session List";
                }
            }
            group("Printer Selection")
            {
                Caption = 'Printer Selection';
                action(Action5079234)
                {
                    Caption = 'Printer Selection';
                    RunObject = Page "Printer Selections";
                }
                action("Label Types")
                {
                    Caption = 'Label Types';
                    RunObject = Page "Label Type";
                }
            }
            group(Intercompany)
            {
                Caption = 'Intercompany';
                Visible = false;
                action("Control Lines IC")
                {
                    Caption = 'Control Lines IC';
                    RunObject = Page "Control Lines IC";
                }
                action("IC Partner")
                {
                    Caption = 'IC Partner';
                    RunObject = Page "IC Partner List";
                }
                action("IC Chart of Accounts")
                {
                    Caption = 'IC Chart of Accounts';
                    RunObject = Page "IC Chart of Accounts";
                }
                action("IC Dimensions")
                {
                    Caption = 'IC Dimensions';
                    RunObject = Page "IC Dimensions";
                }
                action("IC General Journals")
                {
                    Caption = 'IC General Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Intercompany),
                                        Recurring = CONST(false));
                }
                action(Vendors)
                {
                    Caption = 'Vendors';
                    RunObject = Page "Vendor List";
                }
                action("Purchase Invoice List")
                {
                    Caption = 'Purchase Invoice List';
                    RunObject = Page "Purchase Invoices";
                }
                action("Purchase Return Order List")
                {
                    Caption = 'Purchase Return Order List';
                    RunObject = Page "Purchase Return Orders";
                }
                action(Customers)
                {
                    Caption = 'Customers';
                    RunObject = Page "Customer List";
                }
                action("Sales Invoice List")
                {
                    Caption = 'Sales Invoice List';
                    RunObject = Page "Sales Invoice List";
                }
                action("Sales Return Order List")
                {
                    Caption = 'Sales Return Order List';
                    RunObject = Page "Sales Return Orders";
                }
                action("Handled IC Inbox Transactions")
                {
                    Caption = 'Handled IC Inbox Transactions';
                    RunObject = Page "Handled IC Inbox Transactions";
                }
                action("Handled IC Outbox Transactions")
                {
                    Caption = 'Handled IC Outbox Transactions';
                    RunObject = Page "Handled IC Outbox Transactions";
                }
            }
            group("User Management")
            {
                Caption = 'User Management';
                Image = Setup;
                action(Action5079277)
                {
                    Caption = 'User Setup';
                    RunObject = Page "User Setup";
                }
                action(Action5079276)
                {
                    Caption = 'User Personalization';
                    RunObject = Page "User Personalization List";
                }
                action(Action5079275)
                {
                    Caption = 'Profiles';
                    RunObject = Page "Profile List";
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
                action(Action5079212)
                {
                    Caption = 'Control Lines IC';
                    RunObject = Page "Control Lines IC";
                }
                action(Action5079213)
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
            group("Import/Export")
            {
                Caption = 'Import/Export';
                action("Import/Export Paths")
                {
                    Caption = 'Import/Export Paths';
                    RunObject = Page "Import/Export Paths";
                }
            }
        }
    }
}

