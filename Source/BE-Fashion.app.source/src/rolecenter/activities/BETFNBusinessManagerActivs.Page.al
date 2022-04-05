/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232613 "BET FN Business Manager Activs"
{
    // Form 9073
    // 
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    //                      CueGroup ControlActions RunpageMode korrigiert

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Fashion Cue";

    layout
    {
        area(content)
        {
            cuegroup(Purchase)
            {
                Caption = 'Purchase';
                field("Open Purchase Orders"; Rec."Open Purchase Orders")
                {
                    Tooltip = 'Specifies the value of the Open Purchase Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Order List";
                }
                field("Released Purchase Orders"; Rec."Released Purchase Orders")
                {
                    Tooltip = 'Specifies the value of the Released Purchase Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Order List";
                }
            }
            cuegroup(Warehouse)
            {
                Caption = 'Warehouse';
                field(Arrivals; Rec.Arrivals)
                {
                    Tooltip = 'Specifies the value of the Arrivals field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Quotes";
                }
                field("Posted Receipts - Today"; Rec."Posted Receipts - Today")
                {
                    Tooltip = 'Specifies the value of the Posted Receipts - Today field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Order List";
                }
            }
            cuegroup(Receivables)
            {
                Caption = 'Receivables';
                field("Overdue Sales Invoices"; Rec."Overdue Sales Invoices")
                {
                    Tooltip = 'Specifies the value of the Overdue Sales Invoices field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Customer Ledger Entries";
                }
                field("SOs Shipped Not Invoiced"; Rec."SOs Shipped Not Invoiced")
                {
                    Tooltip = 'Specifies the value of the SOs Shipped Not Invoiced field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Order List";
                }
                field("Customers - Blocked"; Rec."Customers - Blocked")
                {
                    Tooltip = 'Specifies the value of the Customers - Blocked field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Customer List";
                }
            }
            cuegroup(Payables)
            {
                Caption = 'Payables';
                field("Purchase Invoices Due Today"; Rec."Purchase Invoices Due Today")
                {
                    Tooltip = 'Specifies the value of the Purchase Invoices Due Today field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Vendor Ledger Entries";
                }
                field("Vendors - Payment on Hold"; Rec."Vendors - Payment on Hold")
                {
                    Tooltip = 'Specifies the value of the Vendors - Payment on Hold field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Vendor List";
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
            action("New Vendor")
            {
                ApplicationArea = All;
                Caption = 'New Vendor';
                Tooltip = 'New Vendor';
                Image = Vendor;
                RunObject = Page "Vendor Card";
                RunPageMode = Create;
            }
            action("New Purchase Order")
            {
                ApplicationArea = All;
                Caption = 'New Purchase Order';
                Tooltip = 'New Purchase Order';
                Image = Purchase;
                RunObject = Page "Purchase Order";
                RunPageMode = Create;
            }
            action("Order Planning")
            {
                ApplicationArea = All;
                Caption = 'Order Planning';
                Tooltip = 'Order Planning';
                Image = PlannedOrder;
                RunObject = Page "Order Planning";
                RunPageMode = Create;
            }
            action("Production Forecast")
            {
                ApplicationArea = All;
                Caption = 'Production Forecast';
                Tooltip = 'Production Forecast';
                Image = Forecast;
                RunObject = Page "Demand Forecast Card";
                RunPageMode = Create;
            }
            action("New Warehouse Receipt")
            {
                ApplicationArea = All;
                Caption = 'New Warehouse Receipt';
                Tooltip = 'New Warehouse Receipt';
                Image = NewWarehouseReceipt;
                RunObject = Page "Warehouse Receipt";
                RunPageMode = Create;
            }
            action("Edit Cash Receipt Journal")
            {
                ApplicationArea = All;
                Caption = 'Edit Cash Receipt Journal';
                Tooltip = 'Edit Cash Receipt Journal';
                Image = EditJournal;
                RunObject = Page "Cash Receipt Journal";
            }
            action(Navigate)
            {
                ApplicationArea = All;
                Caption = 'Navigate';
                Tooltip = 'Navigate';
                Image = Navigate;
                RunObject = Page Navigate;
            }
            action("Edit Payment Journal")
            {
                ApplicationArea = All;
                Caption = 'Edit Payment Journal';
                Tooltip = 'Edit Payment Journal';
                Image = EditJournal;
                RunObject = Page "Payment Journal";
            }
            action("Edit Bank Acc. Reconciliation")
            {
                ApplicationArea = All;
                Caption = 'Edit Bank Acc. Reconciliation';
                Tooltip = 'Edit Bank Acc. Reconciliation';
                Image = Bank;
                RunObject = Page "Bank Acc. Reconciliation";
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

