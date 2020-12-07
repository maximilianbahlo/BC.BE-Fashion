/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232716 "BET FN Picking Proposal Stats"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Picking Proposal Statistics';
    Editable = false;
    PageType = Card;
    SourceTable = "BET FN Picking Proposal Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Source Quantity"; "Source Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Quantity.';
                }
                field("Outst. Qty. in Whse. Shipment"; "Outst. Qty. in Whse. Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Qty. in Warehouse Shipments.';
                }
                field("Qty. not allocated"; "Qty. not allocated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the not allocated Quantity.';
                    Style = Attention;
                    StyleExpr = "Qty. not allocatedAttention";
                }
                field("Whse. Shipments"; "Whse. Shipments")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Warehouse Shipments.';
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

