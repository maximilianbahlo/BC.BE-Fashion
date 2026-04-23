/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232613 "BET FN Business Manager Activs"
{
    // Form 9073
    // 
    //                      CueGroup ControlActions RunpageMode korrigiert

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Fashion Cue";
    Extensible = true;

    layout
    {
        area(Content)
        {
            cuegroup(Purchase)
            {
                Caption = 'Purchase';
                field("Open Purchase Orders"; Rec."Open Purchase Orders")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Order List";
                }
                field("Released Purchase Orders"; Rec."Released Purchase Orders")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Order List";
                }
            }
            cuegroup(Warehouse)
            {
                Caption = 'Warehouse';
                field(Arrivals; Rec.Arrivals)
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Quotes";
                }
                field("Posted Receipts - Today"; Rec."Posted Receipts - Today")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Order List";
                }
            }
            cuegroup(Receivables)
            {
                Caption = 'Receivables';
                field("Overdue Sales Invoices"; Rec."Overdue Sales Invoices")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Customer Ledger Entries";
                }
                field("SOs Shipped Not Invoiced"; Rec."SOs Shipped Not Invoiced")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Order List";
                }
                field("Customers - Blocked"; Rec."Customers - Blocked")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Customer List";
                }
            }
            cuegroup(Payables)
            {
                Caption = 'Payables';
                field("Purchase Invoices Due Today"; Rec."Purchase Invoices Due Today")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Vendor Ledger Entries";
                }
                field("Vendors - Payment on Hold"; Rec."Vendors - Payment on Hold")
                {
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
            action("New Vendor")
            {
                ApplicationArea = All;
                Caption = 'New Vendor';
                ToolTip = 'New Vendor';
                Image = Vendor;
                RunObject = page "Vendor Card";
                RunPageMode = Create;
            }
            action("New Purchase Order")
            {
                ApplicationArea = All;
                Caption = 'New Purchase Order';
                ToolTip = 'New Purchase Order';
                Image = Purchase;
                RunObject = page "Purchase Order";
                RunPageMode = Create;
            }
            action("Order Planning")
            {
                ApplicationArea = All;
                Caption = 'Order Planning';
                ToolTip = 'Order Planning';
                Image = PlannedOrder;
                RunObject = page "Order Planning";
                RunPageMode = Create;
            }
            action("Production Forecast")
            {
                ApplicationArea = All;
                Caption = 'Production Forecast';
                ToolTip = 'Production Forecast';
                Image = Forecast;
                RunObject = page "Demand Forecast Card";
                RunPageMode = Create;
            }
            action("New Warehouse Receipt")
            {
                ApplicationArea = All;
                Caption = 'New Warehouse Receipt';
                ToolTip = 'New Warehouse Receipt';
                Image = NewWarehouseReceipt;
                RunObject = page "Warehouse Receipt";
                RunPageMode = Create;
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
                Image = Bank;
                RunObject = page "Bank Acc. Reconciliation";
            }
        }
    }

    trigger OnOpenPage()
    var
        WMSManagement: Codeunit "WMS Management";
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
        Rec.SetFilter("Location Filter WHS", WMSManagement.GetWarehouseEmployeeLocationFilter(CopyStr(UserId(), 1, 50)));
    end;
}

