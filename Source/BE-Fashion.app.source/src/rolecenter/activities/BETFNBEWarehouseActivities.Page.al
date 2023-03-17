/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232653 "BET FN BE Warehouse Activities"
{
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    //                      CueGroup ControlActions RunpageMode korrigiert

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN BE Warehouse Cue";

    layout
    {
        area(content)
        {
            cuegroup("Orders & Advices")
            {
                Caption = 'Orders & Advices';
                field("Purchase Orders"; Rec."Purchase Orders")
                {
                    Tooltip = 'Specifies the value of the Purchase Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Order List";
                }
                field(Advices; Rec.Advices)
                {
                    Tooltip = 'Specifies the value of the Advices field.';
                    ApplicationArea = All;
                }
            }
            cuegroup("Warehouse Receipt")
            {
                Caption = 'Warehouse Receipt';
                field("Whse. Receipt Documents"; Rec."Whse. Receipt Documents")
                {
                    Tooltip = 'Specifies the value of the Whse. Receipt Documents field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Receipts";
                }
            }
            cuegroup("Warehouse Shipment")
            {
                Caption = 'Warehouse Shipment';
                field("Whse. Shipments Documents"; Rec."Whse. Shipments Documents")
                {
                    Tooltip = 'Specifies the value of the Whse. Shipments Documents field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                }
            }
            cuegroup(Transfers)
            {
                Caption = 'Transfers';
                field("From Transfer Orders"; Rec."From Transfer Orders")
                {
                    Tooltip = 'Specifies the value of the Transfer Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Transfer Orders";
                }
                field("To Transfer Orders"; Rec."To Transfer Orders")
                {
                    Tooltip = 'Specifies the value of the Transfer Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Transfer Orders";
                }
                field("Whse. Activities"; Rec."Whse. Activities")
                {
                    Tooltip = 'Specifies the value of the Whse. Activities field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Movements";
                }
            }
            cuegroup(Others)
            {
                Caption = 'Others';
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
                    CueSetup_LC: Codeunit "Cues And KPIs";
                    CueRecordRef_L: RecordRef;
                begin
                    CueRecordRef_L.GetTable(Rec);
                    CueSetup_LC.OpenCustomizePageForCurrentUser(CueRecordRef_L.Number());
                end;
            }
            action("New Advic")
            {
                ApplicationArea = All;
                Caption = 'New Advic';
                Tooltip = 'New Advic';
                Image = New;
                RunObject = Page "BET FN Advice";
                RunPageMode = Create;
            }
            action(NewTransfer)
            {
                ApplicationArea = All;
                Caption = 'New Transfer Document';
                Tooltip = 'New Transfer Document';
                Image = NewTransferOrder;
                RunObject = Page "Transfer Order";
                RunPageMode = Create;
            }
            action(NewAcitivity)
            {
                ApplicationArea = All;
                Caption = 'New Activity Document';
                Tooltip = 'New Activity Document';
                Image = New;
                RunObject = Page "Warehouse Movement";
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

