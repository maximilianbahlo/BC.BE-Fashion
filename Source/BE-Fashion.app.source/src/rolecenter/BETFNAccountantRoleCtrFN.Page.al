/// <summary>
/// [rolecenter]
/// Modules: 
/// </summary>
page 5232604 "BET FN Accountant Role Ctr FN"
{
    Caption = 'Accountant Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724808)
            {
                ShowCaption = false;
                part(Control1905946108; "BET FN Accountant Activs FN")
                {
                    ApplicationArea = All;
                }
                systempart(Control1901420308; Outlook)
                {
                    ApplicationArea = All;
                }
                systempart(Control1901377608; MyNotes)
                {
                    ApplicationArea = All;
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control1907692008; "My Customers")
                {
                    ApplicationArea = All;
                }
                part(Control1902476008; "My Vendors")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action(Statement)
            {
                ApplicationArea = All;
                Caption = 'Statement';
                Tooltip = 'Statement';
                RunObject = Report Statement;
            }
            separator(Action1119402035)
            {
            }
            action("Customer - Order Summary")
            {
                ApplicationArea = All;
                Caption = 'Customer - Order Summary';
                Tooltip = 'Customer - Order Summary';
                RunObject = Report "Customer - Order Summary";
            }
            action("Customer - Top 10 List")
            {
                ApplicationArea = All;
                Caption = 'Customer - Top 10 List';
                Tooltip = 'Customer - Top 10 List';
                RunObject = Report "Customer - Top 10 List";
            }
            action("Customer/Item Sales")
            {
                ApplicationArea = All;
                Caption = 'Customer/Item Sales';
                Tooltip = 'Customer/Item Sales';
                RunObject = Report "Customer/Item Sales";
            }
            separator(Action1119402039)
            {
            }
            action("Salesperson - Sales Statistics")
            {
                ApplicationArea = All;
                Caption = 'Salesperson - Sales Statistics';
                Tooltip = 'Salesperson - Sales Statistics';
                RunObject = Report "Salesperson - Sales Statistics";
            }
            action("Price List")
            {
                ApplicationArea = All;
                Caption = 'Price List';
                Tooltip = 'Price List';
                RunObject = Report "Price List";
            }
            separator(Action1119402042)
            {
            }
            action("Inventory - Sales Back Orders")
            {
                ApplicationArea = All;
                Caption = 'Inventory - Sales Back Orders';
                Tooltip = 'Inventory - Sales Back Orders';
                RunObject = Report "Inventory - Sales Back Orders";
            }
            separator(Action1119402044)
            {
            }
            action("G/L Trial Balance")
            {
                ApplicationArea = All;
                Caption = 'G/L Trial Balance';
                Tooltip = 'G/L Trial Balance';
                RunObject = Report "Trial Balance";
            }
            action("Trial Balance by Period")
            {
                ApplicationArea = All;
                Caption = 'Trial Balance by Period';
                Tooltip = 'Trial Balance by Period';
                RunObject = Report "Trial Balance by Period";
            }
            action("Closing Trial Balance")
            {
                ApplicationArea = All;
                Caption = 'Closing Trial Balance';
                Tooltip = 'Closing Trial Balance';
                RunObject = Report "Closing Trial Balance";
            }
            action("G/L Total-Balance")
            {
                ApplicationArea = All;
                Caption = 'G/L Total-Balance';
                Tooltip = 'G/L Total-Balance';
                RunObject = Report "G/L Total-Balance";
            }
            separator(Action1119402049)
            {
            }
            action("Aged Accounts Receivable")
            {
                ApplicationArea = All;
                Caption = 'Aged Accounts Receivable';
                Tooltip = 'Aged Accounts Receivable';
                RunObject = Report "Aged Accounts Receivable";
            }
            action("Aged Accounts Payable")
            {
                ApplicationArea = All;
                Caption = 'Aged Accounts Payable';
                Tooltip = 'Aged Accounts Payable';
                RunObject = Report "Aged Accounts Payable";
            }
            action("Reconcile Cust. and Vend. Accs")
            {
                ApplicationArea = All;
                Caption = 'Reconcile Cust. and Vend. Accs';
                Tooltip = 'Reconcile Cust. and Vend. Accs';
                RunObject = Report "Reconcile Cust. and Vend. Accs";
            }
            action("Customer Total-Balance")
            {
                ApplicationArea = All;
                Caption = 'Customer Total-Balance';
                Tooltip = 'Customer Total-Balance';
                RunObject = Report "Customer Total-Balance";
            }
            action("Vendor Total-Balance")
            {
                ApplicationArea = All;
                Caption = 'Vendor Total-Balance';
                Tooltip = 'Vendor Total-Balance';
                RunObject = Report "Vendor Total-Balance";
            }
            separator(Action1119402055)
            {
            }
            action("VAT Registration No. Check")
            {
                ApplicationArea = All;
                Caption = 'VAT Registration No. Check';
                Tooltip = 'VAT Registration No. Check';
                RunObject = Report "VAT Registration No. Check";
            }
            action("VAT Exceptions")
            {
                ApplicationArea = All;
                Caption = 'VAT Exceptions';
                Tooltip = 'VAT Exceptions';
                RunObject = Report "VAT Exceptions";
            }
            action("VAT Statement")
            {
                ApplicationArea = All;
                Caption = 'VAT Statement';
                Tooltip = 'VAT Statement';
                RunObject = Report "VAT Statement Germany";
            }
            action("VAT - VIES Declaration Tax Auth")
            {
                ApplicationArea = All;
                Caption = 'VAT - VIES Declaration Tax Auth';
                Tooltip = 'VAT - VIES Declaration Tax Auth';
                RunObject = Report "VAT-Vies Declaration Tax - DE";
            }
            action("VAT - VIES Declaration Disk")
            {
                ApplicationArea = All;
                Caption = 'VAT - VIES Declaration Disk';
                Tooltip = 'VAT - VIES Declaration Disk';
                RunObject = Report "VAT- VIES Declaration Disk";
            }
            action("EC Sales List")
            {
                ApplicationArea = All;
                Caption = 'EC Sales List';
                Tooltip = 'EC Sales List';
                RunObject = Report "EC Sales List";
            }
        }
        area(embedding)
        {
            action(Stores)
            {
                ApplicationArea = All;
                Caption = 'Stores';
                Tooltip = 'Stores';
                RunObject = Page "Location List";
            }
        }
        area(sections)
        {
            group("User Management")
            {
                Caption = 'User Management';
                Image = Setup;
                action(Profiles)
                {
                    ApplicationArea = All;
                    Caption = 'Profiles';
                    Tooltip = 'Profiles';
                    RunObject = Page "Profile List";
                }
                action("User Personalization")
                {
                    ApplicationArea = All;
                    Caption = 'User Personalizations';
                    Tooltip = 'User Personalizations';
                    RunObject = Page "User Personalization List";
                }
            }
        }
        area(processing)
        {
            separator(New)
            {
                Caption = 'New';
                IsHeader = true;
            }
            action(Customer)
            {
                ApplicationArea = All;
                Caption = 'Customer';
                Tooltip = 'Customer';
                RunObject = Page "Customer Card";
            }
            action("Sales Order")
            {
                ApplicationArea = All;
                Caption = 'Sales Order';
                Tooltip = 'Sales Order';
                Image = Document;
                RunObject = Page "Sales Order";
            }
            action("Sales Credit Memo")
            {
                ApplicationArea = All;
                Caption = 'Sales Credit Memo';
                Tooltip = 'Sales Credit Memo';
                Image = CreditMemo;
                RunObject = Page "Sales Credit Memo";
            }
            action("Sales Reminder")
            {
                ApplicationArea = All;
                Caption = 'Sales Reminder';
                Tooltip = 'Sales Reminder';
                RunObject = Page Reminder;
            }
            separator(Action1119402011)
            {
            }
            action(Vendor)
            {
                ApplicationArea = All;
                Caption = 'Vendor';
                Tooltip = 'Vendor';
                RunObject = Page "Vendor Card";
            }
            action("Purchase Order")
            {
                ApplicationArea = All;
                Caption = 'Purchase Order';
                Tooltip = 'Purchase Order';
                Image = Document;
                RunObject = Page "Purchase Order";
            }
            separator(Tasks)
            {
                Caption = 'Tasks';
                IsHeader = true;
            }
            action("Cash Receipt Journal")
            {
                ApplicationArea = All;
                Caption = 'Cash Receipt Journal';
                Tooltip = 'Cash Receipt Journal';
                Image = CashReceiptJournal;
                RunObject = Page "Cash Receipt Journal";
            }
            action("Vendor Payment Journal")
            {
                ApplicationArea = All;
                Caption = 'Vendor Payment Journal';
                Tooltip = 'Vendor Payment Journal';
                RunObject = Page "Payment Journal";
            }
            action("Sales Price Worksheet")
            {
                ApplicationArea = All;
                Caption = 'Sales Price Worksheet';
                Tooltip = 'Sales Price Worksheet';
                RunObject = Page "Sales Price Worksheet";
            }
            action("Sales Prices")
            {
                ApplicationArea = All;
                Caption = 'Sales Prices';
                Tooltip = 'Sales Prices';
                Image = SalesPrices;
                RunObject = Page "Sales Prices";
            }
            action("Sales Line Discounts")
            {
                ApplicationArea = All;
                Caption = 'Sales Line Discounts';
                Tooltip = 'Sales Line Discounts';
                Image = SalesLineDisc;
                RunObject = Page "Sales Line Discounts";
            }
            separator(Action1119402020)
            {
            }
            action("Bank Account Reconciliation")
            {
                ApplicationArea = All;
                Caption = 'Bank Account Reconciliation';
                Tooltip = 'Bank Account Reconciliation';
                RunObject = Page "Bank Acc. Reconciliation";
            }
            action("Adjust Exchange Rates")
            {
                ApplicationArea = All;
                Caption = 'Adjust Exchange Rates';
                Tooltip = 'Adjust Exchange Rates';
                Ellipsis = true;
                Image = AdjustExchangeRates;
                RunObject = Report "Adjust Exchange Rates";
            }
            action("Adjust Item Costs/Prices")
            {
                ApplicationArea = All;
                Caption = 'Adjust Item Costs/Prices';
                Tooltip = 'Adjust Item Costs/Prices';
                Image = AdjustItemCost;
                RunObject = Report "Adjust Item Costs/Prices";
            }
            action("Adjust Cost - Item Entries")
            {
                ApplicationArea = All;
                Caption = 'Adjust Cost - Item Entries';
                Tooltip = 'Adjust Cost - Item Entries';
                Image = AdjustEntries;
                RunObject = Report "Adjust Cost - Item Entries";
            }
            action("Post Inventory Cost to G/L")
            {
                ApplicationArea = All;
                Caption = 'Post Inventory Cost to G/L';
                Tooltip = 'Post Inventory Cost to G/L';
                Ellipsis = true;
                RunObject = Report "Post Inventory Cost to G/L";
            }
            action("Calc. and Post VAT Settlement")
            {
                ApplicationArea = All;
                Caption = 'Calc. and Post VAT Settlement';
                Tooltip = 'Calc. and Post VAT Settlement';
                Ellipsis = true;
                RunObject = Report "Calc. and Post VAT Settlement";
            }
            action("GDPdU Export")
            {
                ApplicationArea = All;
                Caption = 'GDPdU Export';
                Tooltip = 'GDPdU Export';
                RunObject = Report "Export Business Data";
            }
            separator(Administration)
            {
                Caption = 'Administration';
                IsHeader = true;
            }
            action("General Ledger Setup")
            {
                ApplicationArea = All;
                Caption = 'General Ledger Setup';
                Tooltip = 'General Ledger Setup';
                RunObject = Page "General Ledger Setup";
            }
            action("Sales && Receivables Setup")
            {
                ApplicationArea = All;
                Caption = 'Sales && Receivables Setup';
                Tooltip = 'Sales && Receivables Setup';
                RunObject = Page "Sales & Receivables Setup";
            }
            separator(History)
            {
                Caption = 'History';
                IsHeader = true;
            }
            action(Navigate)
            {
                ApplicationArea = All;
                Caption = 'Navigate';
                Tooltip = 'Navigate';
                Image = Navigate;
                RunObject = Page Navigate;
            }
            group("Control Lines")
            {
                Caption = 'Control Lines';
                action("Control Lines WWS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines WWS';
                    Tooltip = 'Control Lines WWS';
                    Image = Line;
                    RunObject = Page "BET FN Control Lines WWS";
                }
                action("Control Lines EDI")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines EDI';
                    Tooltip = 'Control Lines EDI';
                    Image = Line;
                    RunObject = Page "BET FN Control Lines EDI";
                }
                action("Control Lines IC")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines IC';
                    Tooltip = 'Control Lines IC';
                    Image = Line;
                    RunObject = Page "BET FN Control Lines IC";
                }
                action("Control Lines NAS")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines NAS';
                    Tooltip = 'Control Lines NAS';
                    Image = Line;
                    RunObject = Page "BET FN Control Lines Job Queue";
                }
                action("Control Lines FICO")
                {
                    ApplicationArea = All;
                    Caption = 'Control Lines FICO';
                    Tooltip = 'Control Lines FICO';
                    Image = Line;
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

