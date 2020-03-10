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
                    DrillDownPageID = "Sales Order List";
                }
                field("Sales Orders - Overdue"; "Sales Orders - Overdue")
                {
                    DrillDownPageID = "Sales Order List";
                }
                field("Whse.Ship.Prepayment to Create"; "Whse.Ship.Prepayment to Create")
                {
                    DrillDownPageID = "Warehouse Shipment List";
                    LookupPageID = "Warehouse Shipment List";
                }
                field("Whse.Ship.Prepayment not Payed"; "Whse.Ship.Prepayment not Payed")
                {
                    DrillDownPageID = "Warehouse Shipment List";
                    LookupPageID = "Warehouse Shipment List";
                }

                actions
                {
                    action("New Sales Order")
                    {
                        Caption = 'New Sales Order';
                        RunObject = Page "Sales Order";
                        RunPageMode = Create;
                    }
                    action("New Customer")
                    {
                        Caption = 'New Customer';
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
                    DrillDownPageID = "Sales Invoice List";
                }
                field("Sales Return Orders - Open"; "Sales Return Orders - Open")
                {
                    DrillDownPageID = "Sales Return Order List";
                }
                field("Sales Credit Memos - Open"; "Sales Credit Memos - Open")
                {
                    DrillDownPageID = "Sales Credit Memos";
                }
                field("Inv. need Freight Cost Check"; "Inv. need Freight Cost Check")
                {
                    DrillDownPageID = "Sales Invoice List";
                }
                field("Shipped Not Invoiced"; "Shipped Not Invoiced")
                {
                    DrillDownPageID = "Posted Sales Shipments";
                }

                actions
                {
                    action("New Sales Invoices")
                    {
                        Caption = 'New Sales Invoices';
                        RunObject = Page "Sales Invoice";
                        RunPageMode = Create;
                    }
                    action("New Return Order")
                    {
                        Caption = 'New Return Order';
                        RunObject = Page "Sales Return Order";
                        RunPageMode = Create;
                    }
                    action("New Sales Credit Memo")
                    {
                        Caption = 'New Sales Credit Memo';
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
                    DrillDownPageID = "Posted Sales Invoices";
                    LookupPageID = "Posted Sales Invoices";
                }
                field("Posted Cr.Memos to Print"; "Posted Cr.Memos to Print")
                {
                    DrillDownPageID = "Posted Sales Credit Memos";
                    LookupPageID = "Posted Sales Credit Memos";
                }

                actions
                {
                    action(Action5079205)
                    {
                        Caption = 'New Sales Invoices';
                        RunObject = Page "Sales Invoice";
                        RunPageMode = Create;
                    }
                    action(Action5079206)
                    {
                        Caption = 'New Return Order';
                        RunObject = Page "Sales Return Order";
                        RunPageMode = Create;
                    }
                    action(Action5079207)
                    {
                        Caption = 'New Sales Credit Memo';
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
                    DrillDownPageID = "Quality Checks";
                    LookupPageID = "Quality Checks";
                }
                field("Not Finished QC Documents"; "Not Finished QC Documents")
                {
                    DrillDownPageID = "Quality Checks";
                    LookupPageID = "Quality Checks";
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

        SetFilter("Overdue Date Filter", '<%1', WorkDate());
    end;
}

