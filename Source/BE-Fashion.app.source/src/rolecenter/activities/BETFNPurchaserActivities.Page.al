/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232609 "BET FN Purchaser Activities"
{
    // Form 9073
    // 
    // BEDAV LT 20.04.15 Field "Received Not Invoiced"
    // BEDAV USC 01.07.15 "Overdue Date Filter" in OnOpenPage-Trigger setzen
    // BEDAV SF 10.03.16. Funktionsaufruf Lieferdifferenzen
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Purchase Cue";

    layout
    {
        area(Content)
        {
            cuegroup("Purchase and Advice")
            {
                Caption = 'Purchases and Advices';
                field("Purchase Orders - Open"; Rec."BET FN Purchase Orders Open")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Order List";
                    ToolTip = 'Specifies the value of the Purchase Orders - Open field.';
                }
                // !! this field may only be used if there are few data records in the purchase line table !!
                field("Purchase Orders - Overdue"; Rec."BET FN Purchase Orders Overdue")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Order List";
                    ToolTip = 'Specifies the value of the Purchase Orders - Overdue field.';
                }
                field("Purchase Orders - Pending Approval"; Rec."BET FN Purch Ord Pend Approval")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Order List";
                    ToolTip = 'Specifies the value of the Purchase Orders - Pending Approval field.';
                }
                field("Component Providing"; Rec."BET FN Component Providing")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Component Providing Lt";
                    ToolTip = 'Specifies the value of the Component Providing - Not Registered field.';
                }
                field("Advices - All"; Rec."BET FN Advices All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Advice List";
                    ToolTip = 'Specifies the value of the Advices - All field.';
                }
                field("Advices - Overdue"; Rec."BET FN Advices Overdue")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Advice List";
                    ToolTip = 'Specifies the value of the Advices - Overdue field.';
                }
            }
            cuegroup("Warehouse Receipts")
            {
                Caption = 'Warehouse Receipts';
                field("Warehouse Receipts - All"; Rec."BET FN Warehouse Receipts All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Receipts";
                    ToolTip = 'Specifies the value of the Warehouse Receipts - All field.';
                }
            }
            cuegroup("Order Proposals")
            {
                Caption = 'Order Proposals';
                field("Order Proposals - Open"; Rec."BET FN Order Proposal Open")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Order Proposal List";
                    ToolTip = 'Specifies the value of the Order Proposals - Open field.';
                }
                field("Order Proposals - Ordered"; Rec."BET FN Order Proposal Ordered")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Order Proposal List";
                    ToolTip = 'Specifies the value of the Order Proposals - Ordered field.';
                }
            }
            cuegroup(Invoices)
            {
                Caption = 'Invoices';
                field("Purchase Invoices - All"; Rec."BET FN Purchase Invoices All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Invoices";
                    ToolTip = 'Specifies the value of the Purchase Invoices - All field.';
                }
                field("Received Not Invoiced"; Rec."BET FN Received Not Invoiced")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Posted Purchase Receipts";
                    ToolTip = 'Specifies the value of the Received Not Invoiced field.';
                }
            }
            cuegroup("Returns and Cr. Memos")
            {
                Caption = 'Returns and Cr. Memos';
                field("Purchase Return Orders - All"; Rec."Purchase Return Orders - All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Return Order List";
                    ToolTip = 'Specifies the value of the Purchase Return Orders - All field.';
                }
                field("Purchase Return Orders - Open"; Rec."BET FN Purch Return Ords Open")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Return Order List";
                    ToolTip = 'Specifies the value of the Purchase Return Orders - Open field.';
                }
                field("Purchase Credit Memos - All"; Rec."BET FN Purchase Cr Memos All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Credit Memos";
                    ToolTip = 'Specifies the value of the Purchase Credit Memos - All field.';
                }
            }
            cuegroup("Quality Checks")
            {
                Caption = 'Quality Checks';
                field("Not Relased QC Documents"; Rec."BET FN Not Released QC Docs")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Quality Checksum";
                    LookupPageId = "BET FN Quality Checksum";
                    ToolTip = 'Specifies the value of the Not Relased QC Documents field.';
                }
                field("Not Finished QC Documents"; Rec."BET FN Not Finished QC Docs")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Quality Checksum";
                    LookupPageId = "BET FN Quality Checksum";
                    ToolTip = 'Specifies the value of the Not Finished QC Documents field.';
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
                ToolTip = 'Set Up Cues';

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
                Image = Vendor;
                RunObject = page "Vendor Card";
                RunPageMode = Create;
                ToolTip = 'New Vendor';
            }
            action("New Item")
            {
                ApplicationArea = All;
                Caption = 'New Item';
                Image = NewItem;
                RunObject = page "Item Card";
                RunPageMode = Create;
                ToolTip = 'New Item';
            }
            action("New Purchase Order")
            {
                ApplicationArea = All;
                Caption = 'New Purchase Order';
                Image = NewOrder;
                RunObject = page "Purchase Order";
                RunPageMode = Create;
                ToolTip = 'New Purchase Order';
            }
            action("Calc Receipt Differences")
            {
                ApplicationArea = All;
                Caption = 'Calc Receipt Differences';
                Image = Calculate;
                RunObject = page "BET FN Receipt Difference";
                ToolTip = 'Calc Receipt Differences';
            }
            action("New Purchase Invoice")
            {
                ApplicationArea = All;
                Caption = 'New Purchase Invoice';
                Image = NewPurchaseInvoice;
                RunObject = page "Purchase Invoice";
                RunPageMode = Create;
                ToolTip = 'New Purchase Invoice';
            }
            action("New Purchase Return Order")
            {
                ApplicationArea = All;
                Caption = 'New Purchase Return Order';
                Image = ReturnOrder;
                RunObject = page "Purchase Return Order List";
                RunPageMode = Create;
                ToolTip = 'New Purchase Return Order';
            }
            action("New Credit Memo")
            {
                ApplicationArea = All;
                Caption = 'New Credit Memo';
                Image = CreateCreditMemo;
                RunObject = page "Purchase Credit Memos";
                RunPageMode = Create;
                ToolTip = 'New Credit Memo';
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

        Rec.SetFilter("BET FN Overdue Date Filter", '<%1', WorkDate());  // BEDAV USC 01.07.15
    end;
}

