/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407901 "Sales List Ext" extends "Sales List"
{
    layout
    {
        modify("No.")
        {
            StyleExpr = NoStyle_G;
        }

        addafter("No.")
        {
            field("Block Order"; "Block Order")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the sales order is a Block Order.';
            }
            field("Attached to Block Order No."; "Attached to Block Order No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Doument No. of the Block Order where this Sales Order is attached to.';
            }
        }

        addafter("Sell-to Customer Name")
        {
            field("Order Season"; "Order Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Season.';
            }
            field("Order Type (variable)"; "Order Type (variable)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Type (variable).';
            }
            field("Shipment Date"; "Shipment Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Date.';
                StyleExpr = ShipDateStyle_G;
            }
        }

        addafter(Status)
        {
            field("Outstanding Order Quantity"; "Outstanding Order Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Outstanding Order Quantity.';
                DecimalPlaces = 0 : 2;
            }
            field("Net Outstanding Order Amount"; "Net Outstanding Order Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Net Outstanding Order Amount.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        NoStyle_G := SalesHeaderFunctions_LC.SetNoStyle_FN(Rec);
        ShipDateStyle_G := SalesHeaderFunctions_LC.SetShipDateStyle_FN(Rec);
    end;

    var
        [InDataSet]
        NoStyle_G: Text;
        [InDataSet]
        ShipDateStyle_G: Text;
}
