/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407687 "BET FN Bin Contents Ext" extends "Bin Contents"
{
    layout
    {
        addafter("Zone Code")
        {
            field("Zone Description"; Rec."BET FN Zone Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Zone Description.';
            }
        }
        addafter("Bin Code")
        {
            field("Bin Description"; Rec."BET FN Bin Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Description.';
            }
        }
        addafter("Item No.")
        {
            field("Item No. 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }
        addafter("Variant Code")
        {
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }
        }
        addbefore("Fixed")
        {
            field("Negative Whse. Act. Line"; NegativeWhseActLine_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Negative Whse. Act. Line.';
                BlankZero = true;
                Caption = 'Exp. Neg. (Whse. Act.)';
                DecimalPlaces = 0 : 2;
            }
            field("Negative Transfer Line"; NegatveTransferiLine_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Negative Transfer Line.';
                BlankZero = true;
                Caption = 'Exp. Neg. (Transfer H.)';
                DecimalPlaces = 0 : 2;
            }
            field("Positive Whse. Act. Line"; PositiveWhseActLine_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Positive Whse. Act. Line.';
                BlankZero = true;
                Caption = 'Exp. Pos. (Whse. Act.)';
                DecimalPlaces = 0 : 2;
            }
            field("Positive Transfer Line"; PositiveTransferiLine_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Positive Transfer Line.';
                BlankZero = true;
                Caption = 'Exp. Pos. (Transfer H.)';
                DecimalPlaces = 0 : 2;
            }
            field("Physical Inventory"; PhysicalInventory_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Physical Inventory.';
                BlankZero = true;
                Caption = 'physically Inventory';
                DecimalPlaces = 0 : 2;
                Style = Strong;
                StyleExpr = TRUE;
            }
        }
        addafter("Fixed")
        {
            field("Last Phys. Inv. Date"; Rec."BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Last Phys. Inv. Date.';
            }
            field("Last Phys. Inv. User"; Rec."BET FN Last Physical Invt User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Last Phys. Inv. User.';
            }
            field("Last Phys. Inv. Time"; Rec."BET FN Last Physical Invt Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Last Phys. Inv. Time.';
            }
            field("Registering Date"; Rec."BET FN Registering Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Date.';
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        CalcWHSKeydataMgt_LC: Codeunit "BET FN Calc Whse Keydata Mgt";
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
