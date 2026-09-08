/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232604 "BET FN Accountant Role Ctr FN"
{
    Caption = 'Accountant Role Center';
    PageType = RoleCenter;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(RoleCenter)
        {
            group(Control1900724808)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#48254 Pending removal - Legacy placeholder group no longer used in this role center (will be removed in 30.5)';
                ObsoleteTag = '27.5';
                Visible = false;
                ShowCaption = false;
            }
            group(Control1900724708)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#48254 Pending removal - Legacy placeholder group no longer used in this role center (will be removed in 30.5)';
                ObsoleteTag = '27.5';
                ShowCaption = false;
                Visible = false;
            }
            part(Control1905946108; "BET FN Accountant Activs FN")
            {
            }
            systempart(Control1901420308; Outlook)
            {
            }
            systempart(Control1901377608; MyNotes)
            {
            }
            part(Control1907692008; "My Customers")
            {
            }
            part(Control1902476008; "My Vendors")
            {
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action(Statement)
            {
                Caption = 'Statement';
                ToolTip = 'Statement';
                RunObject = report Statement;
            }
            separator(Action1119402035)
            {
            }
            action("Customer - Order Summary")
            {
                Caption = 'Customer - Order Summary';
                ToolTip = 'Customer - Order Summary';
                RunObject = report "Customer - Order Summary";
            }
            action("Customer - Top 10 List")
            {
                Caption = 'Customer - Top 10 List';
                ToolTip = 'Customer - Top 10 List';
#pragma warning disable AL0432
                RunObject = report "Customer - Top 10 List";
#pragma warning restore AL0432
            }
            action("Customer/Item Sales")
            {
                Caption = 'Customer/Item Sales';
                ToolTip = 'Customer/Item Sales';
                RunObject = report "Customer/Item Sales";
            }
            separator(Action1119402039)
            {
            }
            action("Salesperson - Sales Statistics")
            {
                Caption = 'Salesperson - Sales Statistics';
                ToolTip = 'Salesperson - Sales Statistics';
                RunObject = report "Salesperson - Sales Statistics";
            }
            action(SalesPriceLists)
            {
                Caption = 'Sales Price Lists';
                ToolTip = 'View the list of all sales price lists.';
                Image = Sales;
                RunObject = page "Sales Price Lists";
            }
            separator(Action1119402042)
            {
            }
            action("Inventory - Sales Back Orders")
            {
                Caption = 'Inventory - Sales Back Orders';
                ToolTip = 'Inventory - Sales Back Orders';
                RunObject = report "Inventory - Sales Back Orders";
            }
            separator(Action1119402044)
            {
            }
            action("G/L Trial Balance")
            {
                Caption = 'G/L Trial Balance';
                ToolTip = 'G/L Trial Balance';
#pragma warning disable AL0432
                RunObject = report "Trial Balance";
#pragma warning restore AL0432
            }
            action("Trial Balance by Period")
            {
                Caption = 'Trial Balance by Period';
                ToolTip = 'Trial Balance by Period';
                RunObject = report "Trial Balance by Period";
            }
            action("Closing Trial Balance")
            {
                Caption = 'Closing Trial Balance';
                ToolTip = 'Closing Trial Balance';
                RunObject = report "Closing Trial Balance";
            }
            action("G/L Total-Balance")
            {
                Caption = 'G/L Total-Balance';
                ToolTip = 'G/L Total-Balance';
                RunObject = report "G/L Total-Balance";
            }
            separator(Action1119402049)
            {
            }
            action("Aged Accounts Receivable")
            {
                Caption = 'Aged Accounts Receivable';
                ToolTip = 'Aged Accounts Receivable';
#pragma warning disable AL0432
                RunObject = report "Aged Accounts Receivable";
#pragma warning restore AL0432
            }
            action("Aged Accounts Payable")
            {
                Caption = 'Aged Accounts Payable';
                ToolTip = 'Aged Accounts Payable';
#pragma warning disable AL0432
                RunObject = report "Aged Accounts Payable";
#pragma warning restore AL0432
            }
            action("Reconcile Cust. and Vend. Accs")
            {
                Caption = 'Reconcile Cust. and Vend. Accs';
                ToolTip = 'Reconcile Cust. and Vend. Accs';
                RunObject = report "Reconcile Cust. and Vend. Accs";
            }
            action("Customer Total-Balance")
            {
                Caption = 'Customer Total-Balance';
                ToolTip = 'Customer Total-Balance';
                RunObject = report "Customer Total-Balance";
            }
            action("Vendor Total-Balance")
            {
                Caption = 'Vendor Total-Balance';
                ToolTip = 'Vendor Total-Balance';
                RunObject = report "Vendor Total-Balance";
            }
            separator(Action1119402055)
            {
            }
            action("VAT Registration No. Check")
            {
                Caption = 'VAT Registration No. Check';
                ToolTip = 'VAT Registration No. Check';
                RunObject = report "VAT Registration No. Check";
            }
            action("VAT Exceptions")
            {
                Caption = 'VAT Exceptions';
                ToolTip = 'VAT Exceptions';
                RunObject = report "VAT Exceptions";
            }
            action("VAT Statement")
            {
                Caption = 'VAT Statement';
                ToolTip = 'VAT Statement';
                RunObject = report "VAT Statement Germany";
            }
            action("VAT - VIES Declaration Tax Auth")
            {
                Caption = 'VAT - VIES Declaration Tax Auth';
                ToolTip = 'VAT - VIES Declaration Tax Auth';
                RunObject = report "VAT-Vies Declaration Tax - DE";
            }
            action("VAT - VIES Declaration Disk")
            {
                Caption = 'VAT - VIES Declaration Disk';
                ToolTip = 'VAT - VIES Declaration Disk';
                RunObject = report "VAT- VIES Declaration Disk";
            }
            action("EC Sales List")
            {
                Caption = 'EC Sales List';
                ToolTip = 'EC Sales List';
                RunObject = report "EC Sales List";
            }
        }
        area(Embedding)
        {
            action(Stores)
            {
                Caption = 'Stores';
                ToolTip = 'Stores';
                RunObject = page "Location List";
            }
        }
        area(Sections)
        {
            group("User Management")
            {
                Caption = 'User Management';
                Image = Setup;
                action(Profiles)
                {
                    Caption = 'Profiles';
                    ToolTip = 'Profiles';
                    RunObject = page "Profile List";
                }
                action("User Settings")
                {
                    Caption = 'User Settings';
                    ToolTip = 'User Settings';
                    RunObject = page "User Settings List";
                }
            }
        }
        area(Processing)
        {
            separator(New)
            {
                Caption = 'New';
                IsHeader = true;
            }
            action(Customer)
            {
                Caption = 'Customer';
                ToolTip = 'Customer';
                RunObject = page "Customer Card";
            }
            action("Sales Order")
            {
                Caption = 'Sales Order';
                ToolTip = 'Sales Order';
                Image = Document;
                RunObject = page "Sales Order";
            }
            action("Sales Credit Memo")
            {
                Caption = 'Sales Credit Memo';
                ToolTip = 'Sales Credit Memo';
                Image = CreditMemo;
                RunObject = page "Sales Credit Memo";
            }
            action("Sales Reminder")
            {
                Caption = 'Sales Reminder';
                ToolTip = 'Sales Reminder';
                RunObject = page Reminder;
            }
            separator(Action1119402011)
            {
            }
            action(Vendor)
            {
                Caption = 'Vendor';
                ToolTip = 'Vendor';
                RunObject = page "Vendor Card";
            }
            action("Purchase Order")
            {
                Caption = 'Purchase Order';
                ToolTip = 'Purchase Order';
                Image = Document;
                RunObject = page "Purchase Order";
            }
            separator(Tasks)
            {
                Caption = 'Tasks';
                IsHeader = true;
            }
            action("Cash Receipt Journal")
            {
                Caption = 'Cash Receipt Journal';
                ToolTip = 'Cash Receipt Journal';
                Image = CashReceiptJournal;
                RunObject = page "Cash Receipt Journal";
            }
            action("Vendor Payment Journal")
            {
                Caption = 'Vendor Payment Journal';
                ToolTip = 'Vendor Payment Journal';
                RunObject = page "Payment Journal";
            }
            separator(Action1119402020)
            {
            }
            action("Bank Account Reconciliation")
            {
                Caption = 'Bank Account Reconciliation';
                ToolTip = 'Bank Account Reconciliation';
                RunObject = page "Bank Acc. Reconciliation";
            }
            action("Adjust Exchange Rates")
            {
                Caption = 'Adjust Exchange Rates';
                ToolTip = 'Adjust Exchange Rates';
                Ellipsis = true;
                Image = AdjustExchangeRates;
                RunObject = report "Exch. Rate Adjustment";
            }
            action("Adjust Item Costs/Prices")
            {
                Caption = 'Adjust Item Costs/Prices';
                ToolTip = 'Adjust Item Costs/Prices';
                Image = AdjustItemCost;
                RunObject = report "Adjust Item Costs/Prices";
            }
            action("Adjust Cost - Item Entries")
            {
                Caption = 'Adjust Cost - Item Entries';
                ToolTip = 'Adjust Cost - Item Entries';
                Image = AdjustEntries;
                RunObject = report "Adjust Cost - Item Entries";
            }
            action("Post Inventory Cost to G/L")
            {
                Caption = 'Post Inventory Cost to G/L';
                ToolTip = 'Post Inventory Cost to G/L';
                Ellipsis = true;
                RunObject = report "Post Inventory Cost to G/L";
            }
            action("Calc. and Post VAT Settlement")
            {
                Caption = 'Calc. and Post VAT Settlement';
                ToolTip = 'Calc. and Post VAT Settlement';
                Ellipsis = true;
                RunObject = report "Calc. and Post VAT Settlement";
            }
            action("GDPdU Export")
            {
                Caption = 'GDPdU Export';
                ToolTip = 'GDPdU Export';
                RunObject = report "Export Business Data";
            }
            separator(Administration)
            {
                Caption = 'Administration';
                IsHeader = true;
            }
            action("General Ledger Setup")
            {
                Caption = 'General Ledger Setup';
                ToolTip = 'General Ledger Setup';
                RunObject = page "General Ledger Setup";
            }
            action("Sales && Receivables Setup")
            {
                Caption = 'Sales & Receivables Setup';
                ToolTip = 'Sales & Receivables Setup';
                RunObject = page "Sales & Receivables Setup";
            }
            separator(History)
            {
                Caption = 'History';
                IsHeader = true;
            }
            action(Navigate)
            {
                Caption = 'Navigate';
                ToolTip = 'Navigate';
                Image = Navigate;
                RunObject = page Navigate;
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    Caption = 'Control Lines WWS';
                    ToolTip = 'Control Lines WWS';
                    Image = Line;
                    RunObject = page "BET FN Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    Caption = 'Control Lines EDI';
                    ToolTip = 'Control Lines EDI';
                    Image = Line;
                    RunObject = page "BET FN Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    Caption = 'Control Lines IC';
                    ToolTip = 'Control Lines IC';
                    Image = Line;
                    RunObject = page "BET FN Control Lines IC";
                }
                action("Control Lines NAS")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    Caption = 'Control Lines NAS';
                    ToolTip = 'Control Lines NAS';
                    Image = Line;
                    RunObject = page "BET FN Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    Caption = 'Control Lines FICO';
                    ToolTip = 'Control Lines FICO';
                    Image = Line;
                    RunObject = page "BET FN Control Lines Fico";
                }
                action("<Page Control Line Company Setup>")
                {
                    AccessByPermission = tabledata "BET FN Control Line" = r;
                    Caption = 'Controll Line Company Setup';
                    ToolTip = 'Controll Line Company Setup';
                    Image = SetupList;
                    RunObject = page "BET FN Control Line Co Setup";
                }
            }
        }
    }
}

