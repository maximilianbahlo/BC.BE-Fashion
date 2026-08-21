/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5232709 "BET FN Control Lines IC"
{
    AccessByPermission = tabledata "BET FN Control Line" = R;
    ApplicationArea = All;
    Caption = 'Control Lines IC';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Control Line";
    UsageCategory = Lists;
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
                field("IC Error"; Rec."IC Error")
                {
                    Style = Unfavorable;
                    StyleExpr = true;
                    trigger OnDrillDown()
                    var
                        ICInboxTransaction: Record "IC Inbox Transaction";
                        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
                        RecordRef: RecordRef;
                    begin
                        ICInboxTransaction.Reset();
                        ICInboxTransaction.SetRange("BET FN Has Error", true);
                        Clear(RecordRef);
                        RecordRef.GetTable(ICInboxTransaction);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IC Queue"; Rec."IC Queue")
                {
                    Style = Unfavorable;
                    StyleExpr = true;
                    trigger OnDrillDown()
                    var
                        ICInboxTransaction: Record "IC Inbox Transaction";
                        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
                        RecordRef: RecordRef;
                    begin
                        ICInboxTransaction.Reset();
                        ICInboxTransaction.SetRange("BET FN Has Error", false);
                        Clear(RecordRef);
                        RecordRef.GetTable(ICInboxTransaction);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IC Handled Transactions"; Rec."IC Handled Transactions")
                {
                    trigger OnDrillDown()
                    var
                        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
                        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
                        RecordRef: RecordRef;
                    begin
                        HandledICInboxTrans_LT.Reset();
                        Clear(RecordRef);
                        RecordRef.GetTable(HandledICInboxTrans_LT);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
                    end;
                }
                field("IC Canceled Transactions"; Rec."IC Canceled Transactions")
                {
                    Style = Unfavorable;
                    StyleExpr = true;
                    trigger OnDrillDown()
                    var
                        ICInboxTransaction: Record "IC Inbox Transaction";
                        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
                        RecordRef: RecordRef;
                    begin
                        ICInboxTransaction.Reset();
                        ICInboxTransaction.SetRange("Line Action", ICInboxTransaction."Line Action"::Cancel);
                        Clear(RecordRef);
                        RecordRef.GetTable(ICInboxTransaction);
                        BETFNControlLinesMgt.DrillDownControLines(RecordRef, Rec);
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
                    Rec.CreateICControlLines(Rec, true);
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
        Rec.CreateICControlLines(Rec, true);
    end;





}

