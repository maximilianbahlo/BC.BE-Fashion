namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

enum 5618864 "Matrix Line Type"
{
    Extensible = true;
    Access = Public;
    Caption = 'Matrix Line Type';

    value(0; " ") { Caption = ' ', Locked = true; }
    value(1; Quantity) { Caption = 'Quantity'; }
    value(2; "Quantity (Total)") { Caption = 'Quantity (Total)'; }
    value(3; Location) { Caption = 'Location'; }
    value(4; Size) { Caption = 'Size'; }
    value(5; "Item Lot") { Caption = 'Item Lot'; }
    value(6; Colour) { Caption = 'Colour'; } //only for saving fields on colour level
    value(7; "Distribution Remainder") { Caption = 'Distribution Remainder'; }
    value(8; "Quantity to Distribute") { Caption = 'Quantity to Distribute'; }
    value(9; "Distribution Hold") { Caption = 'Distribution Hold'; }
}
