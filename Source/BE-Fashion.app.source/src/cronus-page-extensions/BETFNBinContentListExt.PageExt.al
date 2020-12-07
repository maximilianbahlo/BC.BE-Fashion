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
            field("Zone Description"; "BET FN Zone Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Zone Description.';
            }
        }
        addafter("Bin Code")
        {
            field("Bin Description"; "BET FN Bin Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Description.';
            }
        }
        addafter("Item No.")
        {
            field("Item No. 2"; "BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
            field("Item Description"; "BET FN Item Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Description.';
            }
        }
        addafter("Variant Code")
        {
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("First EAN"; "BET FN First EAN")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the First EAN.';
            }
            field("Item Category Code"; "BET FN Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }
        }
        addlast(Control1)
        {
            field("Last Phys. Inv. Date"; "BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Date of the Last Physical Inventory.';
            }
            field("Last Phys. Inv. User"; "BET FN Last Physical Invt User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the User of the Last Physical Inventory.';
            }
            field("Last Phys. Inv. Time"; "BET FN Last Physical Invt Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Time of the Last Physical Inventory.';
            }
            field("Registering Date"; "BET FN Registering Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Date.';
            }
        }
    }

}
