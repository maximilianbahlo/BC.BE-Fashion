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
            field("Item Description"; Rec."BET FN Item Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Description.';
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
            field("First EAN"; Rec."BET FN First EAN")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the First EAN.';
            }
            field("Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }
        }
        addlast(Control1)
        {
            field("Last Phys. Inv. Date"; Rec."BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Date of the Last Physical Inventory.';
            }
            field("Last Phys. Inv. User"; Rec."BET FN Last Physical Invt User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the User of the Last Physical Inventory.';
            }
            field("Last Phys. Inv. Time"; Rec."BET FN Last Physical Invt Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Time of the Last Physical Inventory.';
            }
            field("Registering Date"; Rec."BET FN Registering Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Date.';
            }
        }
    }

}
