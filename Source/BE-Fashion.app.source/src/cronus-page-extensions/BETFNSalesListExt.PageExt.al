/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407901 "BET FN Sales List Ext" extends "Sales List"
{
    layout
    {
        modify("No.")
        {
            StyleExpr = NoStyle_G;
        }

        addafter("No.")
        {
            field("BET FN Block Order"; Rec."BET FN Block Order")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the sales order is a Block Order.';
            }
            field("BET FN Attached To Blk Ord No"; Rec."BET FN Attached To Blk Ord No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Doument No. of the Block Order where this Sales Order is attached to.';
            }
        }

        addafter("Sell-to Customer Name")
        {
            field("BET FN Order Season"; Rec."BET FN Order Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Season.';
            }
            field("BET FN Order Type Variable"; Rec."BET FN Order Type Variable")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Type (variable).';
            }
            field("BET FN Shipment Date"; Rec."Shipment Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Date.';
                StyleExpr = ShipDateStyle_G;
            }
        }

        addafter(Status)
        {
            field("BET FN Outstanding Order Qty"; Rec."BET FN Outstanding Order Qty")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Outstanding Order Quantity.';
                DecimalPlaces = 0 : 2;
            }
            field("BET FN Net Outstanding Ord Amt"; Rec."BET FN Net Outstanding Ord Amt")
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
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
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
