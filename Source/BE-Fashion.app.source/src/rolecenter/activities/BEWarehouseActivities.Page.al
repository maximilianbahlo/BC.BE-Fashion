page 5232653 "BE.Warehouse Activities"
{
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    //                      CueGroup ControlActions RunpageMode korrigiert

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BE.Warehouse Cue";

    layout
    {
        area(content)
        {
            cuegroup("Orders & Advices")
            {
                Caption = 'Orders & Advices';
                field("Purchase Orders"; "Purchase Orders")
                {
                    Tooltip = 'Specifies the value of the Purchase Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Order List";
                }
                field(Advices; Advices)
                {
                    Tooltip = 'Specifies the value of the Advices field.';
                    ApplicationArea = All;
                }

                actions
                {
                    action("New Advic")
                    {
                        ApplicationArea = All;
                        Caption = 'New Advic';
                        Tooltip = 'New Advic';
                        RunObject = Page Advice;
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Warehouse Receipt")
            {
                Caption = 'Warehouse Receipt';
                field("Whse. Receipt Documents"; "Whse. Receipt Documents")
                {
                    Tooltip = 'Specifies the value of the Whse. Receipt Documents field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Receipts";
                }
            }
            cuegroup("Warehouse Shipment")
            {
                Caption = 'Warehouse Shipment';
                field("Whse. Shipments Documents"; "Whse. Shipments Documents")
                {
                    Tooltip = 'Specifies the value of the Whse. Shipments Documents field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                }
            }
            cuegroup(Transfers)
            {
                Caption = 'Transfers';
                field("From Transfer Orders"; "From Transfer Orders")
                {
                    Tooltip = 'Specifies the value of the From Transfer Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Transfer Orders";
                }
                field("To Transfer Orders"; "To Transfer Orders")
                {
                    Tooltip = 'Specifies the value of the To Transfer Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Transfer Orders";
                }
                field("Whse. Activities"; "Whse. Activities")
                {
                    Tooltip = 'Specifies the value of the Whse. Activities field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Movements";
                }

                actions
                {
                    action(NewTransfer)
                    {
                        ApplicationArea = All;
                        Caption = 'New Transfer Document';
                        Tooltip = 'New Transfer Document';
                        RunObject = Page "Transfer Order";
                        RunPageMode = Create;
                    }
                    action(NewAcitivity)
                    {
                        ApplicationArea = All;
                        Caption = 'New Activity Document';
                        Tooltip = 'New Activity Document';
                        RunObject = Page "Warehouse Movement";
                        RunPageMode = Create;
                    }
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

