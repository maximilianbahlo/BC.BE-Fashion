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
                    Tooltip = 'Specifies the value of the Advices - All field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Advice List";
                }
                field("Warehouse Receipts - All"; "Warehouse Receipts - All")
                {
                    Tooltip = 'Specifies the value of the Warehouse Receipts - All field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Receipts";
                }

                actions
                {
                    action("New Warehouse Receipt")
                    {
                        ApplicationArea = All;
                        Caption = 'New Warehouse Receipt';
                        Tooltip = 'New Warehouse Receipt';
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
                    Tooltip = 'Specifies the value of the Warehouse Shipments - All field.';
                    ApplicationArea = All;
                    DrillDown = true;
                    DrillDownPageID = "Warehouse Shipment List";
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
                    action("New Picking Proposal")
                    {
                        ApplicationArea = All;
                        Caption = 'New Picking Proposal';
                        Tooltip = 'New Picking Proposal';
                        RunObject = Page "Picking Proposal";
                        RunPageMode = Create;
                    }
                    action(Picking)
                    {
                        ApplicationArea = All;
                        Caption = 'Picking';
                        Tooltip = 'Picking';
                        RunObject = Page Scanpage;
                    }
                }
            }
            cuegroup("Label Print Jobs")
            {
                Caption = 'Label Print Jobs';
                field("Label Print Jobs - All"; "Label Print Jobs - All")
                {
                    Tooltip = 'Specifies the value of the Label Print Jobs - All field.';
                    ApplicationArea = All;
                    Caption = 'All';
                    DrillDownPageID = "Label Print Jobs";
                }

                actions
                {
                    action("New Label Print Job")
                    {
                        ApplicationArea = All;
                        Caption = 'New Label Print Job';
                        Tooltip = 'New Label Print Job';
                        RunObject = Page "Label Print Job";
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
    end;
}

