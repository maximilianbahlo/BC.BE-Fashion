/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407746 "Posted Purchase Receipt Ext" extends "Posted Purchase Receipt"
{
    layout
    {
        addlast(Invoicing)
        {
            field("Amount (LCY)"; "Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field(Amount; Amount)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }
    }
}
