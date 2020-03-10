page 5232716 "Picking Proposal Statistics"
{
    Caption = 'Picking Proposal Statistics';
    Editable = false;
    PageType = Card;
    SourceTable = "Picking Proposal Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Quantity; Quantity)
                {
                }
                field("Source Quantity"; "Source Quantity")
                {
                }
                field("Outst. Qty. in Whse. Shipment"; "Outst. Qty. in Whse. Shipment")
                {
                }
                field("Qty. not allocated"; "Qty. not allocated")
                {
                    Style = Attention;
                    StyleExpr = "Qty. not allocatedAttention";
                }
                field("Whse. Shipments"; "Whse. Shipments")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        QtynotallocatedOnFormat();
    end;

    var
        [InDataSet]
        "Qty. not allocatedAttention": Boolean;

    local procedure QtynotallocatedOnFormat()
    begin
        if "Qty. not allocated" <> 0 then
            "Qty. not allocatedAttention" := true
        else
            "Qty. not allocatedAttention" := false;
    end;
}

