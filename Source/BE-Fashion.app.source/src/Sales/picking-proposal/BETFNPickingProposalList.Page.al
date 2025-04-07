/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232715 "BET FN Picking Proposal List"
{

    ApplicationArea = All;
    Caption = 'Picking Proposals';
    CardPageId = "BET FN Picking Proposal";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Picking Proposal Header";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079211)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field("No. fixed shipment date"; Rec."No. fixed shipment date")
                {
                    BlankZero = true;
                    Visible = false;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by User"; Rec."Created by User")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(Description; Rec.Description)
                {
                }
                field(Status; Rec.Status)
                {
                    Style = Attention;
                    StyleExpr = StatusAttention;
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Qty. not allocated"; Rec."Qty. not allocated")
                {
                }
                field("Pick. Prop. Template Code"; Rec."Pick. Prop. Template Code")
                {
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

