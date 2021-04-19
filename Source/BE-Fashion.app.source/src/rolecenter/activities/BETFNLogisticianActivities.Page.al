/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232610 "BET FN Logistician Activities"
{
    // Fashion Scan Kommissionierung
    // BEDAV CLI 18.12.15 Action Page Picking Proposal -> neue Page hinterlegt
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    // beterna KWE 10.07.19 - Action PhysicalWarehouseReceipt entfernt

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Logistician Cue";

    layout
    {
        area(content)
        {
            cuegroup(Inbound)
            {
                Caption = 'Inbound';
                field("Advices - All"; Rec."Advices - All")
                {

                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Advice List";
                    ToolTip = 'Specifies the value of the Advices - Alle field';
                }
                field("Warehouse Receipts - All"; Rec."Warehouse Receipts - All")
                {

                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Receipts";
                    ToolTip = 'Specifies the value of the Warehouse Receipts - All field';
                }

                actions
                {
                    action("Physical Whse. Receipt")
                    {
                        Caption = 'Physical Whse. Receipt';
                        ToolTip = 'Physical Whse. Receipt';
                        ApplicationArea = All;

                        trigger OnAction()
                        var
                            AdviceInformationBufferMDE_LTT: Record "BET FN Advc Info Buffer MDE" temporary;
                        begin
                            AdviceInformationBufferMDE_LTT.CreateAndShowBufferForPurchaseOrdersAndAdvices(true);
                        end;
                    }
                }
            }
            cuegroup(Outbound)
            {
                Caption = 'Outbound';
                field("Warehouse Shipments - All"; Rec."Warehouse Shipments - All")
                {

                    ApplicationArea = All;
                    DrillDown = true;
                    DrillDownPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Warehouse Receipts - All field';

                }
                field("Whse.Ship.Prepayment to Create"; Rec."Whse.Ship.Prepayment to Create")
                {

                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                    LookupPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse.Ship.Prepayment to Create field';

                }
                field("Whse.Ship.Prepayment not Payed"; Rec."Whse.Ship.Prepayment not Payed")
                {

                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                    LookupPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse.Ship.Prepayment not Payed field';

                }
            }
            cuegroup("Label Print Jobs")
            {
                Caption = 'Label Print Jobs';
                field("Label Print Jobs - All"; Rec."Label Print Jobs - All")
                {

                    ApplicationArea = All;
                    Caption = 'All';
                    DrillDownPageID = "BET FN Label Print Jobs";
                    ToolTip = 'Specifies the value of the All field';

                }
            }
            cuegroup("Quality Checks")
            {
                Caption = 'Quality Checks';
                field("Not Relased QC Documents"; Rec."Not Relased QC Documents")
                {

                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Quality Checksum";
                    LookupPageID = "BET FN Quality Checksum";
                    ToolTip = 'Specifies the value of the Not Relased QC Documents field';

                }
                field("Not Finished QC Documents"; Rec."Not Finished QC Documents")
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
            action("New Warehouse Receipt")
            {
                ApplicationArea = All;
                Caption = 'New Warehouse Receipt';
                Tooltip = 'New Warehouse Receipt';
                Image = NewWarehouseReceipt;
                RunObject = Page "Warehouse Receipt";
                RunPageMode = Create;
            }
            action("New Picking Proposal")
            {
                ApplicationArea = All;
                Caption = 'New Picking Proposal';
                Tooltip = 'New Picking Proposal';
                Image = PickLines;
                RunObject = Page "BET FN Picking Proposal";
                RunPageMode = Create;
            }
            action(Picking)
            {
                ApplicationArea = All;
                Caption = 'Picking';
                Tooltip = 'Picking';
                Image = InventoryPick;
                RunObject = Page "BET FN Scanpage";
            }
            action("New Label Print Job")
            {
                ApplicationArea = All;
                Caption = 'New Label Print Job';
                Tooltip = 'New Label Print Job';
                Image = New;
                RunObject = Page "BET FN Label Print Job";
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
    end;
}

