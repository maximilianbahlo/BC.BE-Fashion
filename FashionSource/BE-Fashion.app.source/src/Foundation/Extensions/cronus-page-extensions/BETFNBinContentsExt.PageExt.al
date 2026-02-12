/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407687 "BET FN Bin Contents Ext" extends "Bin Contents"
{
    layout
    {
        modify("Zone Code")
        {
            Visible = true;
        }

        modify(Default)
        {
            Visible = false;
        }

        modify("Warehouse Class Code")
        {
            Visible = false;
        }

        modify(Dedicated)
        {
            Visible = false;
        }

        modify("Bin Ranking")
        {
            Visible = false;
        }

        modify("Block Movement")
        {
            Visible = false;
        }

        modify("Min. Qty.")
        {
            Visible = false;
        }

        modify("Max. Qty.")
        {
            Visible = false;
        }

        modify(Fixed)
        {
            Visible = false;
        }

        modify("Cross-Dock Bin")
        {
            Visible = false;
        }

        addafter("Zone Code")
        {
            field("BET FN Zone Description"; Rec."BET FN Zone Description")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Bin Code")
        {
            field("BET FN Bin Description"; Rec."BET FN Bin Description")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                Visible = false;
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
                Visible = false;
            }
            field("BET FN Negative Transfer Line"; NegatveTransferiLine_G)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Negative Transfer Line.';
                BlankZero = true;
                Caption = 'Exp. Neg. (Transfer H.)';
                DecimalPlaces = 0 : 2;
                Visible = false;
            }
            field("BET FN Positive Whse. Act. Line"; PositiveWhseActLine_G)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Positive Whse. Act. Line.';
                BlankZero = true;
                Caption = 'Exp. Pos. (Whse. Act.)';
                DecimalPlaces = 0 : 2;
                Visible = false;
            }
            field("BET FN Positive Transfer Line"; PositiveTransferiLine_G)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Positive Transfer Line.';
                BlankZero = true;
                Caption = 'Exp. Pos. (Transfer H.)';
                DecimalPlaces = 0 : 2;
                Visible = false;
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
                Visible = false;
            }
        }
        addafter("Fixed")
        {
            field("BET FN Last Physical Invt Date"; Rec."BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Last Phys. Inv. Date.';
                Visible = false;
            }
            field("BET FN Last Physical Invt User"; Rec."BET FN Last Physical Invt User")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Last Phys. Inv. User.';
                Visible = false;
            }
            field("BET FN Last Physical Invt Time"; Rec."BET FN Last Physical Invt Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Last Phys. Inv. Time.';
                Visible = false;
            }
            field("BET FN Registering Date"; Rec."BET FN Registering Date")
            {
                ApplicationArea = All;
                Visible = false;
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
