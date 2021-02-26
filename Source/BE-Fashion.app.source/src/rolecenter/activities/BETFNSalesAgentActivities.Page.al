/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232608 "BET FN Sales Agent Activities"
{
    // Form 9073
    // BEDAV LT 20.04.15 Field "Shipped Not Invoiced"
    // beterna USC 05.07.17 Action "Stapel einrichten" eingebaut (#960)
    // beterna CLI 09.07.2019 #1317 "Geb. Gutschriften zu drucken" --> DrilldownPageID und LookupPageID korrigiert ("Posted Sales Invoices" > "Posted Sales Credit Memos")

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Sales Cue";

    layout
    {
        area(content)
        {
            cuegroup("Sales Orders")
            {
                Caption = 'Sales Orders';
                field("Sales Orders - All"; Rec."BET FN Sales Orders All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Order List";
                    ToolTip = 'Specifies the value of the Sales Orders - All field';
                }
                field("Sales Orders - Overdue"; Rec."BET FN Sales Orders Overdue")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Order List";
                    ToolTip = 'Specifies the value of the Sales Orders - Overdue field';
                }
                field("Whse.Ship.Prepayment to Create"; Rec."BET FN Whse Shpt Prepmt To Crt")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                    LookupPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse.Ship.Prepayment to Create field';
                }
                field("Whse.Ship.Prepayment not Payed"; Rec."BET FN Whse Shpt Prepmt NotPyd")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                    LookupPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse.Ship.Prepayment not Payed field';
                }
            }
            cuegroup(Invoices)
            {
                Caption = 'Invoices';
                field("Sales Invoices - All"; Rec."BET FN Sales Invoices All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Invoice List";
                    ToolTip = 'Specifies the value of the Sales Invoices - All field';
                }
                field("Sales Return Orders - Open"; Rec."Sales Return Orders - Open")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Return Order List";
                    ToolTip = 'Specifies the value of the Sales Return Orders - Open field';
                }
                field("Sales Credit Memos - Open"; Rec."Sales Credit Memos - Open")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Credit Memos";
                    ToolTip = 'Specifies the value of the Sales Credit Memos - Open field';
                }
                field("Inv. need Freight Cost Check"; Rec."BET FN Invoice Nd Frt Cst Chk")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Invoice List";
                    ToolTip = 'Specifies the value of the Inv. need Freight Cost Check field';
                }
                field("Shipped Not Invoiced"; Rec."BET FN Shipped Not Invoiced")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Sales Shipments";
                    ToolTip = 'Specifies the value of the Shipped Not Invoiced field';
                }
            }
            cuegroup(Print)
            {
                Caption = 'Print';
                field("Posted Invoices to Print"; Rec."BET FN Posted Invoices To Prt")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Sales Invoices";
                    LookupPageID = "Posted Sales Invoices";
                    ToolTip = 'Specifies the value of the Posted Invoices to Print field';
                }
                field("Posted Cr.Memos to Print"; Rec."BET FN Posted Cr Memos To Prt")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Sales Credit Memos";
                    LookupPageID = "Posted Sales Credit Memos";
                    ToolTip = 'Specifies the value of the Posted Cr.Memos to Print field';
                }
            }
            cuegroup("Quality Checks")
            {
                Caption = 'Quality Checks';
                field("Not Relased QC Documents"; Rec."BET FN Not Released QC Docs")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Quality Checksum";
                    LookupPageID = "BET FN Quality Checksum";
                    ToolTip = 'Specifies the value of the Not Relased QC Documents field';
                }
                field("Not Finished QC Documents"; Rec."BET FN Not Finished QC Docs")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Quality Checksum";
                    LookupPageID = "BET FN Quality Checksum";
                    ToolTip = 'Specifies the value of the Not Finished QC Documents field';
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
                ToolTip = 'Executes the Set Up Cues action';

                trigger OnAction()
                var
                    CuesAndKPIs_LC: Codeunit "Cues And KPIs";
                    CueRecordRef_L: RecordRef;
                begin
                    CueRecordRef_L.GetTable(Rec);
                    CuesAndKPIs_LC.OpenCustomizePageForCurrentUser(CueRecordRef_L.Number());
                end;
            }
            action("New Sales Order")
            {
                ApplicationArea = All;
                Caption = 'New Sales Order';
                Tooltip = 'New Sales Order';
                Image = NewOrder;
                RunObject = Page "Sales Order";
                RunPageMode = Create;
            }
            action("New Customer")
            {
                ApplicationArea = All;
                Caption = 'New Customer';
                Tooltip = 'New Customer';
                Image = NewCustomer;
                RunObject = Page "Customer Card";
                RunPageMode = Create;
            }
            action("New Sales Invoices")
            {
                ApplicationArea = All;
                Caption = 'New Sales Invoices';
                Tooltip = 'New Sales Invoices';
                Image = NewSalesInvoice;
                RunObject = Page "Sales Invoice";
                RunPageMode = Create;
            }
            action("New Return Order")
            {
                ApplicationArea = All;
                Caption = 'New Return Order';
                Tooltip = 'New Return Order';
                Image = ReturnOrder;
                RunObject = Page "Sales Return Order";
                RunPageMode = Create;
            }
            action("New Sales Credit Memo")
            {
                ApplicationArea = All;
                Caption = 'New Sales Credit Memo';
                Tooltip = 'New Sales Credit Memo';
                Image = SalesCreditMemo;
                RunObject = Page "Sales Credit Memo";
                RunPageMode = Create;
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

        Rec.SetFilter("BET FN Overdue Date Filter", '<%1', WorkDate());
    end;
}

