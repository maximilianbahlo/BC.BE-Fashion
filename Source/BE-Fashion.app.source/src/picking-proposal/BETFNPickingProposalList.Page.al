/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232715 "BET FN Picking Proposal List"
{
    // BEDAV FLB 02.01.09 Status
    // BEDAV LT 15.03.09 Status OnFormat
    // beterna MTH 26.09.18 Feld "Pick. Prop. Template Code"

    ApplicationArea = All;
    Caption = 'Picking Proposals';
    CardPageId = "BET FN Picking Proposal";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Picking Proposal Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control5079211)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("No. fixed shipment date"; Rec."No. fixed shipment date")
                {
                    ToolTip = 'Specifies the number of fixed warehouse shipment dates.';
                    BlankZero = true;
                    Visible = false;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ToolTip = 'Specifies the creating user.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                    Style = Attention;
                    StyleExpr = StatusAttention;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Qty. not allocated"; Rec."Qty. not allocated")
                {
                    ToolTip = 'Specifies the quantity that is not allocated.';
                }
                field("Pick. Prop. Template Code"; Rec."Pick. Prop. Template Code")
                {
                    ToolTip = 'Specifies the Picking Proposal Template Code.';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        StatusOnFormat();
    end;

    var
        StatusAttention: Boolean;

    local procedure StatusOnFormat()
    begin
        if Rec.Status <> Rec.Status::Finished then
            StatusAttention := true
        else
            StatusAttention := false;
    end;
}

