page 5232604 "Accountant Role Center FN"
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
                part(Control1905946108; "Accountant Activities FN")
                {
                }
                systempart(Control1901420308; Outlook)
                {
                }
                systempart(Control1901377608; MyNotes)
                {
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control1907692008; "My Customers")
                {
                }
                part(Control1902476008; "My Vendors")
                {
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
                Caption = 'Statement';
                RunObject = Report Statement;
            }
            separator(Action1119402035)
            {
            }
            action("Customer - Order Summary")
            {
                Caption = 'Customer - Order Summary';
                RunObject = Report "Customer - Order Summary";
            }
            action("Customer - Top 10 List")
            {
                Caption = 'Customer - Top 10 List';
                RunObject = Report "Customer - Top 10 List";
            }
            action("Customer/Item Sales")
            {
                Caption = 'Customer/Item Sales';
                RunObject = Report "Customer/Item Sales";
            }
            separator(Action1119402039)
            {
            }
            action("Salesperson - Sales Statistics")
            {
                Caption = 'Salesperson - Sales Statistics';
                RunObject = Report "Salesperson - Sales Statistics";
            }
            action("Price List")
            {
                Caption = 'Price List';
                RunObject = Report "Price List";
            }
            separator(Action1119402042)
            {
            }
            action("Inventory - Sales Back Orders")
            {
                Caption = 'Inventory - Sales Back Orders';
                RunObject = Report "Inventory - Sales Back Orders";
            }
            separator(Action1119402044)
            {
            }
            action("G/L Trial Balance")
            {
                Caption = 'G/L Trial Balance';
                RunObject = Report "Trial Balance";
            }
            action("Trial Balance by Period")
            {
                Caption = 'Trial Balance by Period';
                RunObject = Report "Trial Balance by Period";
            }
            action("Closing Trial Balance")
            {
                Caption = 'Closing Trial Balance';
                RunObject = Report "Closing Trial Balance";
            }
            action("G/L Total-Balance")
            {
                Caption = 'G/L Total-Balance';
                RunObject = Report "G/L Total-Balance";
            }
            separator(Action1119402049)
            {
            }
            action("Aged Accounts Receivable")
            {
                Caption = 'Aged Accounts Receivable';
                RunObject = Report "Aged Accounts Receivable";
            }
            action("Aged Accounts Payable")
            {
                Caption = 'Aged Accounts Payable';
                RunObject = Report "Aged Accounts Payable";
            }
            action("Reconcile Cust. and Vend. Accs")
            {
                Caption = 'Reconcile Cust. and Vend. Accs';
                RunObject = Report "Reconcile Cust. and Vend. Accs";
            }
            action("Customer Total-Balance")
            {
                Caption = 'Customer Total-Balance';
                RunObject = Report "Customer Total-Balance";
            }
            action("Vendor Total-Balance")
            {
                Caption = 'Vendor Total-Balance';
                RunObject = Report "Vendor Total-Balance";
            }
            separator(Action1119402055)
            {
            }
            action("VAT Registration No. Check")
            {
                Caption = 'VAT Registration No. Check';
                RunObject = Report "VAT Registration No. Check";
            }
            action("VAT Exceptions")
            {
                Caption = 'VAT Exceptions';
                RunObject = Report "VAT Exceptions";
            }
            action("VAT Statement")
            {
                Caption = 'VAT Statement';
                RunObject = Report "VAT Statement Germany";
            }
            //action("Sales VAT Adv. Not. Acc. Proof")
            //{
            //    Caption = 'Sales VAT Adv. Not. Acc. Proof';
            //    RunObject = Report Report11009;
            //}
            action("VAT - VIES Declaration Tax Auth")
            {
                Caption = 'VAT - VIES Declaration Tax Auth';
                RunObject = Report "VAT-Vies Declaration Tax - DE";
            }
            action("VAT - VIES Declaration Disk")
            {
                Caption = 'VAT - VIES Declaration Disk';
                RunObject = Report "VAT- VIES Declaration Disk";
            }
            action("EC Sales List")
            {
                Caption = 'EC Sales List';
                RunObject = Report "EC Sales List";
            }
        }
        area(embedding)
        {
            action(Stores)
            {
                Caption = 'Stores';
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
                    Caption = 'Profiles';
                    RunObject = Page "Profile List";
                }
                action("User Personalization")
                {
                    Caption = 'User Personalization';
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
                Caption = 'Customer';
                RunObject = Page "Customer Card";
            }
            action("Sales Order")
            {
                Caption = 'Sales Order';
                Image = Document;
                RunObject = Page "Sales Order";
            }
            action("Sales Credit Memo")
            {
                Caption = 'Sales Credit Memo';
                Image = CreditMemo;
                RunObject = Page "Sales Credit Memo";
            }
            action("Sales Reminder")
            {
                Caption = 'Sales Reminder';
                RunObject = Page Reminder;
            }
            separator(Action1119402011)
            {
            }
            action(Vendor)
            {
                Caption = 'Vendor';
                RunObject = Page "Vendor Card";
            }
            action("Purchase Order")
            {
                Caption = 'Purchase Order';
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
                Caption = 'Cash Receipt Journal';
                Image = CashReceiptJournal;
                RunObject = Page "Cash Receipt Journal";
            }
            action("Vendor Payment Journal")
            {
                Caption = 'Vendor Payment Journal';
                RunObject = Page "Payment Journal";
            }
            action("Sales Price Worksheet")
            {
                Caption = 'Sales Price Worksheet';
                RunObject = Page "Sales Price Worksheet";
            }
            action("Sales Prices")
            {
                Caption = 'Sales Prices';
                Image = SalesPrices;
                RunObject = Page "Sales Prices";
            }
            action("Sales Line Discounts")
            {
                Caption = 'Sales Line Discounts';
                Image = SalesLineDisc;
                RunObject = Page "Sales Line Discounts";
            }
            separator(Action1119402020)
            {
            }
            action("Bank Account Reconciliation")
            {
                Caption = 'Bank Account Reconciliation';
                RunObject = Page "Bank Acc. Reconciliation";
            }
            action("Adjust Exchange Rates")
            {
                Caption = 'Adjust Exchange Rates';
                Ellipsis = true;
                Image = AdjustExchangeRates;
                RunObject = Report "Adjust Exchange Rates";
            }
            action("Adjust Item Costs/Prices")
            {
                Caption = 'Adjust Item Costs/Prices';
                Image = AdjustItemCost;
                RunObject = Report "Adjust Item Costs/Prices";
            }
            action("Adjust Cost - Item Entries")
            {
                Caption = 'Adjust Cost - Item Entries';
                Image = AdjustEntries;
                RunObject = Report "Adjust Cost - Item Entries";
            }
            action("Post Inventory Cost to G/L")
            {
                Caption = 'Post Inventory Cost to G/L';
                Ellipsis = true;
                RunObject = Report "Post Inventory Cost to G/L";
            }
            action("Calc. and Post VAT Settlement")
            {
                Caption = 'Calc. and Post VAT Settlement';
                Ellipsis = true;
                RunObject = Report "Calc. and Post VAT Settlement";
            }
            action("GDPdU Export")
            {
                Caption = 'GDPdU Export';
                RunObject = Report "Export Business Data";
            }
            separator(Administration)
            {
                Caption = 'Administration';
                IsHeader = true;
            }
            action("General Ledger Setup")
            {
                Caption = 'General Ledger Setup';
                RunObject = Page "General Ledger Setup";
            }
            action("Sales && Receivables Setup")
            {
                Caption = 'Sales && Receivables Setup';
                RunObject = Page "Sales & Receivables Setup";
            }
            //action("Electronic VAT Decl. Setup")
            //{
            //    Caption = 'Electronic VAT Decl. Setup';
            //    RunObject = Page Page11019;
            //}
            separator(History)
            {
                Caption = 'History';
                IsHeader = true;
            }
            action(Navigate)
            {
                Caption = 'Navigate';
                Image = Navigate;
                RunObject = Page Navigate;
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

