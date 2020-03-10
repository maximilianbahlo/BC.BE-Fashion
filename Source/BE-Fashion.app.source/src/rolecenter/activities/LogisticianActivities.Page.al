page 5232610 "Logistician Activities"
{
    // Fashion Scan Kommissionierung
    // BEDAV CLI 18.12.15 Action Page Picking Proposal -> neue Page hinterlegt
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    // beterna KWE 10.07.19 - Action PhysicalWarehouseReceipt entfernt

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Logistician Cue";

    layout
    {
        area(content)
        {
            cuegroup(Inbound)
            {
                Caption = 'Inbound';
                field("Advices - All"; "Advices - All")
                {
                    DrillDownPageID = "Advice List";
                }
                field("Warehouse Receipts - All"; "Warehouse Receipts - All")
                {
                    DrillDownPageID = "Warehouse Receipts";
                }

                actions
                {
                    action("New Warehouse Receipt")
                    {
                        Caption = 'New Warehouse Receipt';
                        RunObject = Page "Warehouse Receipt";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Outbound)
            {
                Caption = 'Outbound';
                field("Warehouse Shipments - All"; "Warehouse Shipments - All")
                {
                    DrillDown = true;
                    DrillDownPageID = "Warehouse Shipment List";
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
                    action("New Picking Proposal")
                    {
                        Caption = 'New Picking Proposal';
                        RunObject = Page "Picking Proposal";
                        RunPageMode = Create;
                    }
                    action(Picking)
                    {
                        Caption = 'Picking';
                        RunObject = Page Scanpage;
                    }
                }
            }
            cuegroup(Printjobs)
            {
                Caption = 'Printjobs';
                field("Printjobs - All"; "Printjobs - All")
                {
                    DrillDownPageID = "Printjob List";
                }

                actions
                {
                    action("New Printjob")
                    {
                        Caption = 'New Printjob';
                        RunObject = Page Printjob;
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
    end;
}

