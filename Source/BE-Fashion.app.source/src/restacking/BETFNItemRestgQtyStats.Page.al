/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581078 "BET FN Item Restg Qty Stats"
{
    Caption = 'Item Restacking Quantity Statistics';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Item Restg Qty Stat";
    SourceTableTemporary = true;
    UsageCategory = Documents;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Code"; Rec.Code)
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Code field.';
                }
                field(Grouping; Rec.Grouping)
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Grouping field.';
                }
                field(Direction; Rec.Direction)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Direction field.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Give Away/Receiving Quantity field.';
                }
                field("Inventory old"; Rec."Inventory old")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Inventory old field.';
                }
                field("Inventory new"; Rec."Inventory new")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Inventory new field.';
                }
                field("To Location Count"; Rec."To Location Count")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Count Receipt Locations field.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("<Action1117300008>")
            {
                Caption = 'Functions';
                // action("Edit Quantities")
                // {
                //     Caption = 'Edit Quantities';
                //     Image = EditAdjustments;
                //     Promoted = true;
                //     PromotedCategory = Process;
                //     PromotedIsBig = true;
                //     ApplicationArea = All;
                //     ToolTip = 'Edit Quantities.';

                //     trigger OnAction()
                //     begin
                //         //EditQty;
                //     end;
                // }
                action("Calculate Values")
                {
                    Caption = 'Calculate Values';
                    Image = Calculate;
                    ApplicationArea = All;
                    ToolTip = 'Calculate Values.';

                    trigger OnAction()
                    begin
                        Calculate(DocumentNo_G, FromLocation_G);
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if DocumentNo_G <> '' then
            Calculate(DocumentNo_G, FromLocation_G);
    end;

    var
        DocumentNo_G: Code[20];
        FromLocation_G: Boolean;

    [Scope('OnPrem')]
    procedure SetParameter(DocumentNo_P: Code[20]; FromLocation_P: Boolean)
    begin
        DocumentNo_G := DocumentNo_P;
        FromLocation_G := FromLocation_P;
    end;

    [Scope('OnPrem')]
    procedure Calculate(DocumentNo_P: Code[20]; FromLocation_P: Boolean)
    var
        BETFNItemRestgInboundQty_LT: Record "BET FN Item Restg Inbound Qty";
        BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
        BETFNDialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CalcStat_Lbl: Label 'Calculate Statistic...\';
    begin
        if DocumentNo_P = '' then
            exit;

        Rec.Reset();
        Rec.DeleteAll();

        BETFNItemRestgInboundQty_LT.Reset();
        BETFNItemRestgInboundQty_LT.SetRange("Document No.", DocumentNo_P);
        BETFNItemRestgInboundQty_LT.SetRange("To Ignore", false);
        if BETFNItemRestgInboundQty_LT.Find('-') then begin
            BETFNDialogMgt_LC.OpenDialog(BETFNItemRestgInboundQty_LT.Count, CalcStat_Lbl);
            repeat
                BETFNDialogMgt_LC.UpdateDialog(100);
                BETFNItemRestgMgt_LC.WriteEntry(Rec, BETFNItemRestgInboundQty_LT, FromLocation_P);
            until BETFNItemRestgInboundQty_LT.Next() = 0;
            BETFNDialogMgt_LC.CloseDialog();
        end;
    end;
}

