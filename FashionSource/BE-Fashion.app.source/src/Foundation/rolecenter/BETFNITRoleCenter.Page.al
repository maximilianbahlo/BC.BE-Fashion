/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5407550 "BET FN IT Role Center"
{
    // 
    //                   ExpandedType  SubTypeName      CaptionML
    //                   0        Action      <Page 670>DEU=Aufgabenwarteschlangen;ENU=Job Queues
    // 
    //                   Partpage entfernt, da Page 5407554 nicht mehr existiert
    //                   ExpandedTypeSubTypeSourceExprNameCaption
    //                   0PartPage<Page5407554><Page5407554>
    // 
    // 

    Caption = 'IT Role Center';
    PageType = RoleCenter;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(RoleCenter)
        {
            group(Control5079208)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#48254 Pending removal - Legacy role center group replaced by ""BET FN IT Activities"" and scheduled for removal in version 30.5.';
                ObsoleteTag = '27.5';
                Visible = false;
                ShowCaption = false;
            }
            group(Control5079204)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#48254 Pending removal - Legacy role center group replaced by ""BET FN IT Activities"" and scheduled for removal in version 30.5.';
                ObsoleteTag = '27.5';
                ShowCaption = false;
                Visible = false;
            }

            part(Control5079207; "BET FN IT Activities")
            {
            }
            systempart(Control5079206; MyNotes)
            {
            }
            systempart(Control5079205; Outlook)
            {
                Enabled = false;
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
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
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
                    AccessByPermission = tabledata "BET FN Control Line" = r;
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
            }
            group("Function")
            {
                Caption = 'Function';
            }
        }
        area(Reporting)
        {
        }
        area(Embedding)
        {
        }
        area(Sections)
        {
            group("NAS Job Queues")
            {
                Caption = 'NAS Job Queues';
                action("Control Lines NAS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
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
            }
            group(User)
            {
                Caption = 'User';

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
                    AccessByPermission = tabledata "BET FN Control Line" = r;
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

                action("User Setup2")
                {
                    Caption = 'User Setup';
                    ToolTip = 'User Setup.';
                    RunObject = page "User Setup";
                }
                action("User Settings List")
                {
                    Caption = 'User Settings';
                    ToolTip = 'User Settings.';
                    RunObject = page "User Settings List";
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
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    Caption = 'Control Lines WWS';
                    ToolTip = 'Control Lines WWS';
                    RunObject = page "BET FN Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    Caption = 'Control Lines EDI';
                    ToolTip = 'Control Lines EDI';
                    RunObject = page "BET FN Control Lines EDI";
                }
                action("Control Lines IC2")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    Caption = 'Control Lines IC';
                    ToolTip = 'Control Lines IC.';
                    RunObject = page "BET FN Control Lines IC";
                }
                action("Control Lines NAS2")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    Caption = 'Control Lines NAS';
                    ToolTip = 'Control Lines NAS.';
                    RunObject = page "BET FN Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    Caption = 'Control Lines FICO';
                    ToolTip = 'Control Lines FICO';
                    RunObject = page "BET FN Control Lines Fico";
                }
                action("Control Line Company Setup")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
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
                    AccessByPermission = tabledata "BET FN Import Export Path" = r;
                    Caption = 'Import/Export Paths';
                    ToolTip = 'Import/Export Paths';
                    RunObject = page "BET FN Import Export Paths";
                }
            }
        }
    }
}

