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

                    ApplicationArea = All;
                    DrillDownPageID = "Advice List";
                    ToolTip = 'Specifies the value of the Advices - Alle field';
                }
                field("Warehouse Receipts - All"; "Warehouse Receipts - All")
                {

                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Receipts";
                    ToolTip = 'Specifies the value of the Warehouse Receipts - All field';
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

                    ApplicationArea = All;
                    DrillDown = true;
                    DrillDownPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Warehouse Receipts - All field';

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

                    ApplicationArea = All;
                    Caption = 'All';
                    DrillDownPageID = "Label Print Jobs";
                    ToolTip = 'Specifies the value of the All field';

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
    end;
}

