/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407688 "BET FN Bin Content List Ext" extends "Bin Contents List"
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

        modify(Dedicated)
        {
            Visible = false;
        }

        modify(Fixed)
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
            field("BET FN Item Description"; Rec."BET FN Item Description")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Variant Code")
        {
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN First EAN"; Rec."BET FN First EAN")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN First GTIN, swtich to the new field immediately';
                ObsoleteTag = '26.3';
            }
            field("BET FN First GTIN"; Rec."BET FN First GTIN")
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
        addlast(Control1)
        {
            field("BET FN Last Physical Invt Date"; Rec."BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Last Physical Invt User"; Rec."BET FN Last Physical Invt User")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Last Physical Invt Time"; Rec."BET FN Last Physical Invt Time")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Registering Date"; Rec."BET FN Registering Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
