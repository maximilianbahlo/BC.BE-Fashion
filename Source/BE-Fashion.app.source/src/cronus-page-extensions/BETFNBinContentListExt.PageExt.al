/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407688 "BET FN Bin Content List Ext" extends "Bin Contents List"
{
    layout
    {
        addafter("Zone Code")
        {
            field("BET FN Zone Description"; Rec."BET FN Zone Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Zone Description.';
            }
        }
        addafter("Bin Code")
        {
            field("BET FN Bin Description"; Rec."BET FN Bin Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Description.';
            }
        }
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
            field("BET FN Item Description"; Rec."BET FN Item Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Description.';
            }
        }
        addafter("Variant Code")
        {
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("BET FN First EAN"; Rec."BET FN First EAN")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the First EAN.';
            }
            field("BET FN Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }
        }
        addlast(Control1)
        {
            field("BET FN Last Physical Invt Date"; Rec."BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Date of the Last Physical Inventory.';
            }
            field("BET FN Last Physical Invt User"; Rec."BET FN Last Physical Invt User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the User of the Last Physical Inventory.';
            }
            field("BET FN Last Physical Invt Time"; Rec."BET FN Last Physical Invt Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Time of the Last Physical Inventory.';
            }
            field("BET FN Registering Date"; Rec."BET FN Registering Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Date.';
            }
        }
    }

}
