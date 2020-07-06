page 5232611 "Accountant Activities FN"
{
    // Form 9073
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Fashion Cue";

    layout
    {
        area(content)
        {
            cuegroup(Receivables)
            {
                Caption = 'Receivables';
                field("Overdue Sales Invoices"; "Overdue Sales Invoices")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Customer Ledger Entries";
                }
                field("SOs Shipped Not Invoiced"; "SOs Shipped Not Invoiced")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Order List";
                }
                field("Customers - Blocked"; "Customers - Blocked")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Customer List";
                }

                actions
                {
                    action("Edit Cash Receipt Journal")
                    {
                        ApplicationArea = All;
                        Caption = 'Edit Cash Receipt Journal';
                        RunObject = Page "Cash Receipt Journal";
                    }
                    action(Navigate)
                    {
                        ApplicationArea = All;
                        Caption = 'Navigate';
                        RunObject = Page Navigate;
                    }
                }
            }
            cuegroup(Payables)
            {
                Caption = 'Payables';
                field("Purchase Invoices Due Today"; "Purchase Invoices Due Today")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Vendor Ledger Entries";
                }
                field("Vendors - Payment on Hold"; "Vendors - Payment on Hold")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Vendor List";
                }

                actions
                {
                    action("Edit Payment Journal")
                    {
                        ApplicationArea = All;
                        Caption = 'Edit Payment Journal';
                        RunObject = Page "Payment Journal";
                    }
                    action("Edit Bank Acc. Reconciliation")
                    {
                        ApplicationArea = All;
                        Caption = 'Edit Bank Acc. Reconciliation';
                        RunObject = Page "Bank Acc. Reconciliation";
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Set Up Cues")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Set Up Cues';
                Image = Setup;
                ToolTip = 'Set up the cues (status tiles) related to the role.';

                trigger OnAction()
                var
                    CuesAndKPIs_LC: Codeunit "Cues And KPIs";
                    CueRecordRef_L: RecordRef;
                begin
                    CueRecordRef_L.GetTable(Rec);
                    CuesAndKPIs_LC.OpenCustomizePageForCurrentUser(CueRecordRef_L.Number());
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Reset();
        if not Get() then begin
            Init();
            Insert();
        end;
    end;
}

