/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232608 "BET FN Sales Agent Activities"
{
    // Form 9073

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Sales Cue";
    Extensible = true;
    Permissions = tabledata "Sales Header" = r,
                  tabledata "Sales Line" = r;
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
                }
                field("Sales Orders - Overdue"; SalesOrdersOverdueQuery)
                {
                    Caption = 'Sales Orders - Overdue';
                    ToolTip = 'Specifies the number of overdue sales orders.';
                    ApplicationArea = All;
                    DrillDown = true;

                    trigger OnDrillDown()
                    var
                        SalesHeader: Record "Sales Header";
                        SalesLine: Record "Sales Line";
                        SalesOrderList: Page "Sales Order List";
                    begin
                        SalesHeader.Reset();
                        SalesHeader.SetCurrentKey("Shipment Date", Status, "Location Code", "Responsibility Center");
                        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
                        SalesHeader.SetRange("Status", SalesHeader."Status"::Released);
                        SalesHeader.SetFilter("Shipment Date", '<%1', WorkDate());
                        if SalesHeader.FindSet() then
                            repeat
                                SalesLine.Reset();
                                SalesLine.SetCurrentKey("Shipment Date", "Outstanding Quantity");
                                SalesLine.SetRange("Document Type", SalesHeader."Document Type");
                                SalesLine.SetRange("Document No.", SalesHeader."No.");
                                SalesLine.SetFilter("Outstanding Quantity", '>0');
                                if SalesLine.IsEmpty() then
                                    SalesHeader.Mark(false)
                                else
                                    SalesHeader.Mark(true);
                            until SalesHeader.Next() = 0;
                        SalesHeader.MarkedOnly(true);
                        SalesOrderList.SetTableView(SalesHeader);
                        SalesOrderList.Run();
                        SalesHeader.ClearMarks();
                    end;

                }
                field("Whse.Ship.Prepayment to Create"; Rec."BET FN Whse Shpt Prepmt To Crt")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Shipment List";
                }
                field("Whse.Ship.Prepayment not Payed"; Rec."BET FN Whse Shpt Prepmt NotPyd")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Shipment List";
                }
            }
            cuegroup(Shipments)
            {
                Caption = 'Shipments';
                field("Whse. Shipments - All"; Rec."BET FN Whse Shpt All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Shipment List";
                }
                field("Whse. Shipments - Open"; Rec."BET FN Whse Shpt Open")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Shipment List";
                }
                field("Whse. Shipments - Overdue"; Rec."BET FN Whse Shpt Overdued")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Shipment List";
                }
            }
            cuegroup(Invoices)
            {
                Caption = 'Invoices';
                field("Sales Invoices - All"; Rec."BET FN Sales Invoices All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Invoice List";
                }
                field("Inv. need Freight Cost Check"; Rec."BET FN Invoice Nd Frt Cst Chk")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Invoice List";
                }
                field("Shipped Not Invoiced"; Rec."BET FN Shipped Not Invoiced")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Posted Sales Shipments";
                }
            }
            cuegroup("Returns and Cr. Memos")
            {
                Caption = 'Returns and Cr. Memos';

                field("Sales Return Orders - All"; Rec."BET FN Sales Return Order All")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Return Order List";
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
                }
                field("Return Receipts Not Credited"; Rec."BET FN Re. Rec. not Credited")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Posted Return Receipts";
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
                }
                field("Posted Cr.Memos to Print"; Rec."BET FN Posted Cr Memos To Prt")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Posted Sales Credit Memos";
                    LookupPageId = "Posted Sales Credit Memos";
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
                }
                field("Not Finished QC Documents"; Rec."BET FN Not Finished QC Docs")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Quality Checksum";
                    LookupPageId = "BET FN Quality Checksum";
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
        BETFNSalesOrderOverdue: Codeunit "BET FN Sales Order Overdue";
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        WMSManagement: Codeunit "WMS Management";
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        Rec.SetFilter("BET FN Overdue Date Filter", '<%1', WorkDate());
        Rec.SetFilter("BET FN Location Filter WHS", WMSManagement.GetWarehouseEmployeeLocationFilter(CopyStr(UserId(), 1, 50)));

        // [license]
        BETFNLicenseCheckMgt.CheckLicense();

        SalesOrdersOverdueQuery := BETFNSalesOrderOverdue.GetCountOpenHeadersBeforeToday();
    end;

    var
        SalesOrdersOverdueQuery: Integer;
}

