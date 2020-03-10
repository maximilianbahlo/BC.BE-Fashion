pageextension 5407687 "Bin Contents Ext" extends "Bin Contents"
{
    layout
    {
        addafter("Zone Code")
        {
            field("Zone Description"; "Zone Description")
            {
            }
        }
        addafter("Bin Code")
        {
            field("Bin Description"; "Bin Description")
            {
            }
        }
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
            }
        }
        addafter("Variant Code")
        {
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field(Colour; Colour)
            {
            }
            field("Colour Description"; "Colour Description")
            {
            }
            field("Item Category Code"; "Item Category Code")
            {
            }
        }
        addbefore("Fixed")
        {
            field("Negative Whse. Act. Line"; NegativeWhseActLine_G)
            {
                BlankZero = true;
                Caption = 'Exp. Neg. (Whse. Act.)';
                DecimalPlaces = 0 : 2;
            }
            field("Negative Transfer Line"; NegatveTransferiLine_G)
            {
                BlankZero = true;
                Caption = 'Exp. Neg. (Transfer H.)';
                DecimalPlaces = 0 : 2;
            }
            field("Positive Whse. Act. Line"; PositiveWhseActLine_G)
            {
                BlankZero = true;
                Caption = 'Exp. Pos. (Whse. Act.)';
                DecimalPlaces = 0 : 2;
            }
            field("Positive Transfer Line"; PositiveTransferiLine_G)
            {
                BlankZero = true;
                Caption = 'Exp. Pos. (Transfer H.)';
                DecimalPlaces = 0 : 2;
            }
            field("Physical Inventory"; PhysicalInventory_G)
            {
                BlankZero = true;
                Caption = 'physically Inventory';
                DecimalPlaces = 0 : 2;
                Style = Strong;
                StyleExpr = TRUE;
            }
        }
        addafter("Fixed")
        {
            field("Last Phys. Inv. Date"; "Last Phys. Inv. Date")
            {
            }
            field("Last Phys. Inv. User"; "Last Phys. Inv. User")
            {
            }
            field("Last Phys. Inv. Time"; "Last Phys. Inv. Time")
            {
            }
            field("Registering Date"; "Registering Date")
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        CalcWHSKeydataMgt_LC: Codeunit "Calc. WHS Keydata Mgt.";
    begin
        CalcWHSKeydataMgt_LC.CalcValues(Rec, NegativeWhseActLine_G, NegatveTransferiLine_G, PositiveWhseActLine_G, PositiveTransferiLine_G, PhysicalInventory_G);
    end;

    var
        NegativeWhseActLine_G: Decimal;
        NegatveTransferiLine_G: Decimal;
        PositiveWhseActLine_G: Decimal;
        PositiveTransferiLine_G: Decimal;
        PhysicalInventory_G: Decimal;
}
