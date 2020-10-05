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
                    Tooltip = 'Specifies the value of the Open Purchase Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Order List";
                }
                field("Released Purchase Orders"; "Released Purchase Orders")
                {
                    Tooltip = 'Specifies the value of the Released Purchase Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Order List";
                }

                actions
                {
                    action("New Vendor")
                    {
                        ApplicationArea = All;
                        Caption = 'New Vendor';
                        Tooltip = 'New Vendor';
                        RunObject = Page "Vendor Card";
                        RunPageMode = Create;
                    }
                    action("New Purchase Order")
                    {
                        ApplicationArea = All;
                        Caption = 'New Purchase Order';
                        Tooltip = 'New Purchase Order';
                        RunObject = Page "Purchase Order";
                        RunPageMode = Create;
                    }
                    action("Order Planning")
                    {
                        ApplicationArea = All;
                        Caption = 'Order Planning';
                        Tooltip = 'Order Planning';
                        RunObject = Page "Order Planning";
                        RunPageMode = Create;
                    }
                    action("Production Forecast")
                    {
                        ApplicationArea = All;
                        Caption = 'Production Forecast';
                        Tooltip = 'Production Forecast';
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
                    Tooltip = 'Specifies the value of the Arrivals field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Quotes";
                }
                field("Posted Receipts - Today"; "Posted Receipts - Today")
                {
                    Tooltip = 'Specifies the value of the Posted Receipts - Today field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Order List";
                }

                actions
                {
                    action("New Warehouse Receipt")
                    {
                        ApplicationArea = All;
                        Caption = 'New Warehouse Receipt';
                        Tooltip = 'New Warehouse Receipt';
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
                    Tooltip = 'Specifies the value of the Overdue Sales Invoices field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Customer Ledger Entries";
                }
                field("SOs Shipped Not Invoiced"; "SOs Shipped Not Invoiced")
                {
                    Tooltip = 'Specifies the value of the SOs Shipped Not Invoiced field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Order List";
                }
                field("Customers - Blocked"; "Customers - Blocked")
                {
                    Tooltip = 'Specifies the value of the Customers - Blocked field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Customer List";
                }

                actions
                {
                    action("Edit Cash Receipt Journal")
                    {
                        ApplicationArea = All;
                        Caption = 'Edit Cash Receipt Journal';
                        Tooltip = 'Edit Cash Receipt Journal';
                        RunObject = Page "Cash Receipt Journal";
                    }
                    action(Navigate)
                    {
                        ApplicationArea = All;
                        Caption = 'Navigate';
                        Tooltip = 'Navigate';
                        RunObject = Page Navigate;
                    }
                }
            }
            cuegroup(Payables)
            {
                Caption = 'Payables';
                field("Purchase Invoices Due Today"; "Purchase Invoices Due Today")
                {
                    Tooltip = 'Specifies the value of the Purchase Invoices Due Today field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Vendor Ledger Entries";
                }
                field("Vendors - Payment on Hold"; "Vendors - Payment on Hold")
                {
                    Tooltip = 'Specifies the value of the Vendors - Payment on Hold field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Vendor List";
                }

                actions
                {
                    action("Edit Payment Journal")
                    {
                        ApplicationArea = All;
                        Caption = 'Edit Payment Journal';
                        Tooltip = 'Edit Payment Journal';
                        RunObject = Page "Payment Journal";
                    }
                    action("Edit Bank Acc. Reconciliation")
                    {
                        ApplicationArea = All;
                        Caption = 'Edit Bank Acc. Reconciliation';
                        Tooltip = 'Edit Bank Acc. Reconciliation';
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

