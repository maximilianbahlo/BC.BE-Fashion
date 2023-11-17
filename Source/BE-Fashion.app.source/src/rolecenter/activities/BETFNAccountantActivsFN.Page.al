/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232611 "BET FN Accountant Activs FN"
{
    // Form 9073
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Fashion Cue";

    layout
    {
        area(Content)
        {
            cuegroup(Receivables)
            {
                Caption = 'Receivables';
                field("Overdue Sales Invoices"; Rec."Overdue Sales Invoices")
                {
                    ToolTip = 'Specifies the value of the Overdue Sales Invoices field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Customer Ledger Entries";
                }
                field("SOs Shipped Not Invoiced"; Rec."SOs Shipped Not Invoiced")
                {
                    ToolTip = 'Specifies the value of the SOs Shipped Not Invoiced field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Order List";
                }
                field("Customers - Blocked"; Rec."Customers - Blocked")
                {
                    ToolTip = 'Specifies the value of the Customers - Blocked field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Customer List";
                }
            }
            cuegroup(Payables)
            {
                Caption = 'Payables';
                field("Purchase Invoices Due Today"; Rec."Purchase Invoices Due Today")
                {
                    ToolTip = 'Specifies the value of the Purchase Invoices Due Today field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Vendor Ledger Entries";
                }
                field("Vendors - Payment on Hold"; Rec."Vendors - Payment on Hold")
                {
                    ToolTip = 'Specifies the value of the Vendors - Payment on Hold field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Vendor List";
                }
            }
        }
    }

    actions
    {
        area(Processing)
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
            action("Edit Cash Receipt Journal")
            {
                ApplicationArea = All;
                Caption = 'Edit Cash Receipt Journal';
                ToolTip = 'Edit Cash Receipt Journal';
                Image = EditJournal;
                RunObject = page "Cash Receipt Journal";
            }
            action(Navigate)
            {
                ApplicationArea = All;
                Caption = 'Navigate';
                ToolTip = 'Navigate';
                Image = Navigate;
                RunObject = page Navigate;
            }
            action("Edit Payment Journal")
            {
                ApplicationArea = All;
                Caption = 'Edit Payment Journal';
                ToolTip = 'Edit Payment Journal';
                Image = EditJournal;
                RunObject = page "Payment Journal";
            }
            action("Edit Bank Acc. Reconciliation")
            {
                ApplicationArea = All;
                Caption = 'Edit Bank Acc. Reconciliation';
                ToolTip = 'Edit Bank Acc. Reconciliation';
                Image = BankAccountRec;
                RunObject = page "Bank Acc. Reconciliation";
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}

