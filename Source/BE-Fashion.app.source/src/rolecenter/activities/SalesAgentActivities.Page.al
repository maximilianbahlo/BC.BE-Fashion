page 5232608 "Sales Agent Activities"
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
                field("Sales Orders - All"; "Sales Orders - All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Order List";
                    ToolTip = 'Specifies the value of the Sales Orders - All field';
                }
                field("Sales Orders - Overdue"; "Sales Orders - Overdue")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Order List";
                    ToolTip = 'Specifies the value of the Sales Orders - Overdue field';
                }
                field("Whse.Ship.Prepayment to Create"; "Whse.Ship.Prepayment to Create")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                    LookupPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse.Ship.Prepayment to Create field';
                }
                field("Whse.Ship.Prepayment not Payed"; "Whse.Ship.Prepayment not Payed")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                    LookupPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse.Ship.Prepayment not Payed field';
                }

                actions
                {
                    action("New Sales Order")
                    {
                        ApplicationArea = All;
                        Caption = 'New Sales Order';
                        Tooltip = 'New Sales Order';
                        RunObject = Page "Sales Order";
                        RunPageMode = Create;
                    }
                    action("New Customer")
                    {
                        ApplicationArea = All;
                        Caption = 'New Customer';
                        Tooltip = 'New Customer';
                        RunObject = Page "Customer Card";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Invoices)
            {
                Caption = 'Invoices';
                field("Sales Invoices - All"; "Sales Invoices - All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Invoice List";
                    ToolTip = 'Specifies the value of the Sales Invoices - All field';
                }
                field("Sales Return Orders - Open"; "Sales Return Orders - Open")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Return Order List";
                    ToolTip = 'Specifies the value of the Sales Return Orders - Open field';
                }
                field("Sales Credit Memos - Open"; "Sales Credit Memos - Open")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Credit Memos";
                    ToolTip = 'Specifies the value of the Sales Credit Memos - Open field';
                }
                field("Inv. need Freight Cost Check"; "Inv. need Freight Cost Check")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Invoice List";
                    ToolTip = 'Specifies the value of the Inv. need Freight Cost Check field';
                }
                field("Shipped Not Invoiced"; "Shipped Not Invoiced")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Sales Shipments";
                    ToolTip = 'Specifies the value of the Shipped Not Invoiced field';
                }

                actions
                {
                    action("New Sales Invoices")
                    {
                        ApplicationArea = All;
                        Caption = 'New Sales Invoices';
                        Tooltip = 'New Sales Invoices';
                        RunObject = Page "Sales Invoice";
                        RunPageMode = Create;
                    }
                    action("New Return Order")
                    {
                        ApplicationArea = All;
                        Caption = 'New Return Order';
                        Tooltip = 'New Return Order';
                        RunObject = Page "Sales Return Order";
                        RunPageMode = Create;
                    }
                    action("New Sales Credit Memo")
                    {
                        ApplicationArea = All;
                        Caption = 'New Sales Credit Memo';
                        Tooltip = 'New Sales Credit Memo';
                        RunObject = Page "Sales Credit Memo";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Print)
            {
                Caption = 'Print';
                field("Posted Invoices to Print"; "Posted Invoices to Print")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Sales Invoices";
                    LookupPageID = "Posted Sales Invoices";
                    ToolTip = 'Specifies the value of the Posted Invoices to Print field';
                }
                field("Posted Cr.Memos to Print"; "Posted Cr.Memos to Print")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Sales Credit Memos";
                    LookupPageID = "Posted Sales Credit Memos";
                    ToolTip = 'Specifies the value of the Posted Cr.Memos to Print field';
                }

                actions
                {
                    action(Action5079205)
                    {
                        ApplicationArea = All;
                        Caption = 'New Sales Invoices';
                        Tooltip = 'New Sales Invoices';
                        RunObject = Page "Sales Invoice";
                        RunPageMode = Create;
                    }
                    action(Action5079206)
                    {
                        ApplicationArea = All;
                        Caption = 'New Return Order';
                        Tooltip = 'New Return Order';
                        RunObject = Page "Sales Return Order";
                        RunPageMode = Create;
                    }
                    action(Action5079207)
                    {
                        ApplicationArea = All;
                        Caption = 'New Sales Credit Memo';
                        Tooltip = 'New Sales Credit Memo';
                        RunObject = Page "Sales Credit Memo";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Quality Checks")
            {
                Caption = 'Quality Checks';
                field("Not Relased QC Documents"; "Not Relased QC Documents")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Quality Checks";
                    LookupPageID = "Quality Checks";
                    ToolTip = 'Specifies the value of the Not Relased QC Documents field';
                }
                field("Not Finished QC Documents"; "Not Finished QC Documents")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Quality Checks";
                    LookupPageID = "Quality Checks";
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
        }
    }

    trigger OnOpenPage()
    begin
        Reset();
        if not Get() then begin
            Init();
            Insert();
        end;

        SetFilter("Overdue Date Filter", '<%1', WorkDate());
    end;
}

