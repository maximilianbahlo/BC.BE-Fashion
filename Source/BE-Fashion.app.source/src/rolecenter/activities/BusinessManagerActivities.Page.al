page 5232613 "Business Manager Activities"
{
    // Form 9073
    // 
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    //                      CueGroup ControlActions RunpageMode korrigiert

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Fashion Cue";

    layout
    {
        area(content)
        {
            cuegroup(Purchase)
            {
                Caption = 'Purchase';
                field("Open Purchase Orders"; "Open Purchase Orders")
                {
                    DrillDownPageID = "Purchase Order List";
                }
                field("Released Purchase Orders"; "Released Purchase Orders")
                {
                    DrillDownPageID = "Purchase Order List";
                }

                actions
                {
                    action("New Vendor")
                    {
                        Caption = 'New Vendor';
                        RunObject = Page "Vendor Card";
                        RunPageMode = Create;
                    }
                    action("New Purchase Order")
                    {
                        Caption = 'New Purchase Order';
                        RunObject = Page "Purchase Order";
                        RunPageMode = Create;
                    }
                    action("Order Planning")
                    {
                        Caption = 'Order Planning';
                        RunObject = Page "Order Planning";
                        RunPageMode = Create;
                    }
                    action("Production Forecast")
                    {
                        Caption = 'Production Forecast';
                        RunObject = Page "Demand Forecast";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Warehouse)
            {
                Caption = 'Warehouse';
                field(Arrivals; Arrivals)
                {
                    DrillDownPageID = "Sales Quotes";
                }
                field("Posted Receipts - Today"; "Posted Receipts - Today")
                {
                    DrillDownPageID = "Sales Order List";
                }

                actions
                {
                    action("New Warehouse Receipt")
                    {
                        Caption = 'New Warehouse Receipt';
                        RunObject = Page "Warehouse Receipt";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Receivables)
            {
                Caption = 'Receivables';
                field("Overdue Sales Invoices"; "Overdue Sales Invoices")
                {
                    DrillDownPageID = "Customer Ledger Entries";
                }
                field("SOs Shipped Not Invoiced"; "SOs Shipped Not Invoiced")
                {
                    DrillDownPageID = "Sales Order List";
                }
                field("Customers - Blocked"; "Customers - Blocked")
                {
                    DrillDownPageID = "Customer List";
                }

                actions
                {
                    action("Edit Cash Receipt Journal")
                    {
                        Caption = 'Edit Cash Receipt Journal';
                        RunObject = Page "Cash Receipt Journal";
                    }
                    action(Navigate)
                    {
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
                    DrillDownPageID = "Vendor Ledger Entries";
                }
                field("Vendors - Payment on Hold"; "Vendors - Payment on Hold")
                {
                    DrillDownPageID = "Vendor List";
                }

                actions
                {
                    action("Edit Payment Journal")
                    {
                        Caption = 'Edit Payment Journal';
                        RunObject = Page "Payment Journal";
                    }
                    action("Edit Bank Acc. Reconciliation")
                    {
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

