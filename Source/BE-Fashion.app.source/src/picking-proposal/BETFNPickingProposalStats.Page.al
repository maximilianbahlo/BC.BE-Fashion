/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232716 "BET FN Picking Proposal Stats"
{

    Caption = 'Picking Proposal Statistics';
    Editable = false;
    PageType = Card;
    SourceTable = "BET FN Picking Proposal Header";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Source Quantity"; Rec."Source Quantity")
                {
                    ToolTip = 'Specifies the Source Quantity.';
                }
                field("Outst. Qty. in Whse. Shipment"; Rec."Outst. Qty. in Whse. Shipment")
                {
                    ToolTip = 'Specifies the Outstanding Qty. in Warehouse Shipments.';
                }
                field("Qty. not allocated"; Rec."Qty. not allocated")
                {
                    ToolTip = 'Specifies the not allocated Quantity.';
                    Style = Attention;
                    StyleExpr = "Qty. not allocatedAttention";
                }
                field("Whse. Shipments"; Rec."Whse. Shipments")
                {
                    ToolTip = 'Specifies the number of Warehouse Shipments.';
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
        "Qty. not allocatedAttention": Boolean;

    local procedure QtynotallocatedOnFormat()
    begin
        if Rec."Qty. not allocated" <> 0 then
            "Qty. not allocatedAttention" := true
        else
            "Qty. not allocatedAttention" := false;
    end;
}

