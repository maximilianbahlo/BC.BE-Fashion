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
        area(Content)
        {
            cuegroup("Sales Orders")
            {
                Caption = 'Sales Orders';
                field("Sales Orders - All"; Rec."BET FN Sales Orders Open")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Order List";
                    ToolTip = 'Specifies the value of the Orders - Open field.';
                }
                field("Sales Orders - Overdue"; Rec."BET FN Sales Orders Overdue")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Order List";
                    ToolTip = 'Specifies the value of the Sales Orders - Overdue field.';
                }
                field("Whse.Ship.Prepayment to Create"; Rec."BET FN Whse Shpt Prepmt To Crt")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Shipment List";
                    // LookupPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse.Ship.Prepayment to Create field.';
                }
                field("Whse.Ship.Prepayment not Payed"; Rec."BET FN Whse Shpt Prepmt NotPyd")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Shipment List";
                    // LookupPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse.Ship.Prepayment not Payed field.';
                }
            }
            cuegroup(Shipments)
            {
                Caption = 'Shipments';
                field("Whse. Shipments - All"; Rec."BET FN Whse Shpt All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse. Shipments - All field.', Comment = '.';
                }
                field("Whse. Shipments - Open"; Rec."BET FN Whse Shpt Open")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse. Shipments - Open field.', Comment = '.';
                }
                field("Whse. Shipments - Overdue"; Rec."BET FN Whse Shpt Overdued")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse. Shipments - Overdue field.', Comment = '.';
                }
            }
            cuegroup(Invoices)
            {
                Caption = 'Invoices';
                field("Sales Invoices - All"; Rec."BET FN Sales Invoices All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Invoice List";
                    ToolTip = 'Specifies the value of the Sales Invoices - All field.';
                }
                field("Inv. need Freight Cost Check"; Rec."BET FN Invoice Nd Frt Cst Chk")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Invoice List";
                    ToolTip = 'Specifies the value of the Inv. need Freight Cost Check field.';
                }
                field("Shipped Not Invoiced"; Rec."BET FN Shipped Not Invoiced")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Posted Sales Shipments";
                    ToolTip = 'Specifies the value of the Shipped Not Invoiced field.';
                }
            }
            cuegroup("Returns and Cr. Memos")
            {
                Caption = 'Returns and Cr. Memos';

                field("Sales Return Orders - All"; Rec."BET FN Sales Return Order All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Return Order List";
                    ToolTip = 'Specifies the value of the Sales Return Order - All field.';
                }
                field("Sales Return Orders - Open"; Rec."Sales Return Orders - Open")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Return Order List";
                    ToolTip = 'Specifies the value of the Sales Return Orders - Open field.';
                }
                field("Sales Credit Memos - All"; Rec."BET FN Sales Credit Memo All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Credit Memos";
                    ToolTip = 'Specifies the value of the Sales Credit Memos - All field.';
                }
                field("Return Receipts Not Credited"; Rec."BET FN Re. Rec. not Credited")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Posted Return Receipts";
                    ToolTip = 'Specifies the value of the Return Receipts Not Credited field';
                }
            }
            cuegroup(Print)
            {
                Caption = 'Print';
                field("Posted Invoices to Print"; Rec."BET FN Posted Invoices To Prt")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Posted Sales Invoices";
                    LookupPageId = "Posted Sales Invoices";
                    ToolTip = 'Specifies the value of the Posted Invoices to Print field.';
                }
                field("Posted Cr.Memos to Print"; Rec."BET FN Posted Cr Memos To Prt")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Posted Sales Credit Memos";
                    LookupPageId = "Posted Sales Credit Memos";
                    ToolTip = 'Specifies the value of the Posted Credit Memos to Print field.';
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
            action("New Sales Order")
            {
                ApplicationArea = All;
                Caption = 'New Sales Order';
                Image = NewOrder;
                RunObject = page "Sales Order";
                RunPageMode = Create;
                ToolTip = 'New Sales Order';
            }
            action("New Customer")
            {
                ApplicationArea = All;
                Caption = 'New Customer';
                Image = NewCustomer;
                RunObject = page "Customer Card";
                RunPageMode = Create;
                ToolTip = 'New Customer';
            }
            action("New Sales Invoices")
            {
                ApplicationArea = All;
                Caption = 'New Sales Invoices';
                Image = NewSalesInvoice;
                RunObject = page "Sales Invoice";
                RunPageMode = Create;
                ToolTip = 'New Sales Invoices';
            }
            action("New Return Order")
            {
                ApplicationArea = All;
                Caption = 'New Return Order';
                Image = ReturnOrder;
                RunObject = page "Sales Return Order";
                RunPageMode = Create;
                ToolTip = 'New Return Order';
            }
            action("New Sales Credit Memo")
            {
                ApplicationArea = All;
                Caption = 'New Sales Credit Memo';
                Image = SalesCreditMemo;
                RunObject = page "Sales Credit Memo";
                RunPageMode = Create;
                ToolTip = 'New Sales Credit Memo';
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        Rec.SetFilter("BET FN Overdue Date Filter", '<%1', WorkDate());

        // [license]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

