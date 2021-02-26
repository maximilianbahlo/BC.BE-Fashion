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
    CardPageID = "BET FN Picking Proposal";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Picking Proposal Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control5079211)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("No. fixed shipment date"; Rec."No. fixed shipment date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of fixed warehouse shipment dates.';
                    BlankZero = true;
                    Visible = false;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Style = Attention;
                    StyleExpr = StatusAttention;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Qty. not allocated"; Rec."Qty. not allocated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity that is not allocated.';
                }
                field("Pick. Prop. Template Code"; Rec."Pick. Prop. Template Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picking Proposal Template Code.';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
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
        [InDataSet]
        StatusAttention: Boolean;

    local procedure StatusOnFormat()
    begin
        if Rec.Status <> Rec.Status::Finished then
            StatusAttention := true
        else
            StatusAttention := false;
    end;
}

