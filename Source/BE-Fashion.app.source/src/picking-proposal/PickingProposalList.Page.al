page 5232715 "Picking Proposal List"
{
    // BEDAV FLB 02.01.09 Status
    // BEDAV LT 15.03.09 Status OnFormat
    // beterna MTH 26.09.18 Feld "Pick. Prop. Template Code"

    Caption = 'Picking Proposals';
    CardPageID = "Picking Proposal";
    Editable = false;
    PageType = List;
    SourceTable = "Picking Proposal Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control5079211)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("No. fixed shipment date"; "No. fixed shipment date")
                {
                    BlankZero = true;
                    Visible = false;
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Created by User"; "Created by User")
                {
                }
                field(Description; Description)
                {
                }
                field(Status; Status)
                {
                    Style = Attention;
                    StyleExpr = StatusAttention;
                }
                field(Quantity; Quantity)
                {
                }
                field("Qty. not allocated"; "Qty. not allocated")
                {
                }
                field("Pick. Prop. Template Code"; "Pick. Prop. Template Code")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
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
        [InDataSet]
        StatusAttention: Boolean;

    local procedure StatusOnFormat()
    begin
        if Status <> Status::Finished then
            StatusAttention := true
        else
            StatusAttention := false;
    end;
}

