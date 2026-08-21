/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5079437 "BET FN Control Lines Fico"
{
    AccessByPermission = tabledata "BET FN Control Line" = R;
    ApplicationArea = All;
    Caption = 'Control Lines FICO';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Control Line";
    UsageCategory = Tasks;
    SourceTableTemporary = true;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Company; Rec.Company)
                {
                }
                field("Allow Posting From"; Rec."Allow Posting From")
                {
                    trigger OnDrillDown()
                    var
                        GeneralLedgerSetup: Record "General Ledger Setup";
                        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
                        RecordRef: RecordRef;

                    begin
                        GeneralLedgerSetup.Reset();

                        Clear(RecordRef);
                        RecordRef.GetTable(GeneralLedgerSetup);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Posted Sales Shipments", RecordRef);
                    end;
                }
                field("Allow Posting To"; Rec."Allow Posting To")
                {
                    trigger OnDrillDown()
                    var
                        GeneralLedgerSetup: Record "General Ledger Setup";
                        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
                        RecordRef: RecordRef;

                    begin
                        GeneralLedgerSetup.Reset();

                        Clear(RecordRef);
                        RecordRef.GetTable(GeneralLedgerSetup);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Posted Sales Shipments", RecordRef);
                    end;
                }
                field("Last Open Inv. Period Name"; Rec."Last Open Inv. Period Name")
                {
                    trigger OnDrillDown()
                    var
                        InventoryPeriod: Record "Inventory Period";
                        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
                        RecordRef: RecordRef;

                    begin
                        InventoryPeriod.Reset();

                        Clear(RecordRef);
                        RecordRef.GetTable(InventoryPeriod);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Posted Sales Shipments", RecordRef);
                    end;
                }
                field("Last Open Inv. Period End Date"; Rec."Last Open Inv. Period End Date")
                {
                    trigger OnDrillDown()
                    var
                        InventoryPeriod: Record "Inventory Period";
                        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
                        RecordRef: RecordRef;

                    begin
                        InventoryPeriod.Reset();

                        Clear(RecordRef);
                        RecordRef.GetTable(InventoryPeriod);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Posted Sales Shipments", RecordRef);
                    end;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079206; Links)
            {
                Visible = false;
            }
            systempart(Control5079207; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Update View")
            {
                Caption = 'Update View';
                ToolTip = 'Update View';
                Image = Recalculate;

                trigger OnAction()
                begin
                    Rec.CreateFICOControlLines(Rec, true);
                end;
            }
        }
        area(Navigation)
        {
            action("Controll Line Company Setup")
            {
                Caption = 'Controll Line Company Setup';
                ToolTip = 'Controll Line Company Setup';
                Image = SetupLines;
                RunObject = page "BET FN Control Line Co Setup";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Update View_Promoted"; "Update View")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.CreateFICOControlLines(Rec, true);
    end;
}

