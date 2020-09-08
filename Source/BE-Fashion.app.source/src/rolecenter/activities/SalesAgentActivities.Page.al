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
                    Tooltip = 'Specifies the value of the Sales Orders - All field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Order List";
                }
                field("Sales Orders - Overdue"; "Sales Orders - Overdue")
                {
                    Tooltip = 'Specifies the value of the Sales Orders - Overdue field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Order List";
                }
                field("Whse.Ship.Prepayment to Create"; "Whse.Ship.Prepayment to Create")
                {
                    Tooltip = 'Specifies the value of the Whse.Ship.Prepayment to Create field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                    LookupPageID = "Warehouse Shipment List";
                }
                field("Whse.Ship.Prepayment not Payed"; "Whse.Ship.Prepayment not Payed")
                {
                    Tooltip = 'Specifies the value of the Whse.Ship.Prepayment not Payed field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                    LookupPageID = "Warehouse Shipment List";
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
                    Tooltip = 'Specifies the value of the Sales Invoices - All field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Invoice List";
                }
                field("Sales Return Orders - Open"; "Sales Return Orders - Open")
                {
                    Tooltip = 'Specifies the value of the Sales Return Orders - Open field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Return Order List";
                }
                field("Sales Credit Memos - Open"; "Sales Credit Memos - Open")
                {
                    Tooltip = 'Specifies the value of the Sales Credit Memos - Open field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Credit Memos";
                }
                field("Inv. need Freight Cost Check"; "Inv. need Freight Cost Check")
                {
                    Tooltip = 'Specifies the value of the Inv. need Freight Cost Check field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Invoice List";
                }
                field("Shipped Not Invoiced"; "Shipped Not Invoiced")
                {
                    Tooltip = 'Specifies the value of the Shipped Not Invoiced field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Sales Shipments";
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
                    Tooltip = 'Specifies the value of the Posted Invoices to Print field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Sales Invoices";
                    LookupPageID = "Posted Sales Invoices";
                }
                field("Posted Cr.Memos to Print"; "Posted Cr.Memos to Print")
                {
                    Tooltip = 'Specifies the value of the Posted Cr.Memos to Print field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Sales Credit Memos";
                    LookupPageID = "Posted Sales Credit Memos";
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
                    Tooltip = 'Specifies the value of the Not Relased QC Documents field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Quality Checks";
                    LookupPageID = "Quality Checks";
                }
                field("Not Finished QC Documents"; "Not Finished QC Documents")
                {
                    Tooltip = 'Specifies the value of the Not Finished QC Documents field.';
                    ApplicationArea = All;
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

