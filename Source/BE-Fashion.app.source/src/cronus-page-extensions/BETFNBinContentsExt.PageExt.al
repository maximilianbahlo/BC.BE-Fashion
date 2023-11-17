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
            field("BET FN Zone Description"; Rec."BET FN Zone Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Zone Description.';
            }
        }
        addafter("Bin Code")
        {
            field("BET FN Bin Description"; Rec."BET FN Bin Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bin Description.';
            }
        }
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item No. 2.';
            }
        }
        addafter("Variant Code")
        {
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
            }
            field("BET FN Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item Category Code.';
            }
        }
        addbefore("Fixed")
        {
            field("BET FN Negative Whse. Act. Line"; NegativeWhseActLine_G)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Negative Whse. Act. Line.';
                BlankZero = true;
                Caption = 'Exp. Neg. (Whse. Act.)';
                DecimalPlaces = 0 : 2;
            }
            field("BET FN Negative Transfer Line"; NegatveTransferiLine_G)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Negative Transfer Line.';
                BlankZero = true;
                Caption = 'Exp. Neg. (Transfer H.)';
                DecimalPlaces = 0 : 2;
            }
            field("BET FN Positive Whse. Act. Line"; PositiveWhseActLine_G)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Positive Whse. Act. Line.';
                BlankZero = true;
                Caption = 'Exp. Pos. (Whse. Act.)';
                DecimalPlaces = 0 : 2;
            }
            field("BET FN Positive Transfer Line"; PositiveTransferiLine_G)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Positive Transfer Line.';
                BlankZero = true;
                Caption = 'Exp. Pos. (Transfer H.)';
                DecimalPlaces = 0 : 2;
            }
            field("BET FN Physical Inventory"; PhysicalInventory_G)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Physical Inventory.';
                BlankZero = true;
                Caption = 'physically Inventory';
                DecimalPlaces = 0 : 2;
                Style = Strong;
                StyleExpr = true;
            }
        }
        addafter("Fixed")
        {
            field("BET FN Last Physical Invt Date"; Rec."BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Last Phys. Inv. Date.';
            }
            field("BET FN Last Physical Invt User"; Rec."BET FN Last Physical Invt User")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Last Phys. Inv. User.';
            }
            field("BET FN Last Physical Invt Time"; Rec."BET FN Last Physical Invt Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Last Phys. Inv. Time.';
            }
            field("BET FN Registering Date"; Rec."BET FN Registering Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Registering Date.';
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
        PhysicalInventory_G: Decimal;
        PositiveTransferiLine_G: Decimal;
        PositiveWhseActLine_G: Decimal;
}
