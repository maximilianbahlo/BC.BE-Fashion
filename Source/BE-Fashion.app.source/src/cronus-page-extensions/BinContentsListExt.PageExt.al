/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407688 "Bin Contents List Ext" extends "Bin Contents List"
{
    layout
    {
        addafter("Zone Code")
        {
            field("Zone Description"; "Zone Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Zone Description.';
            }
        }
        addafter("Bin Code")
        {
            field("Bin Description"; "Bin Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Description.';
            }
        }
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
            field("Item Description"; "Item Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Description.';
            }
        }
        addafter("Variant Code")
        {
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("First EAN"; "First EAN")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the First EAN.';
            }
            field("Item Category Code"; "Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }
        }
        addlast(Control1)
        {
            field("Last Phys. Inv. Date"; "Last Phys. Inv. Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Date of the Last Physical Inventory.';
            }
            field("Last Phys. Inv. User"; "Last Phys. Inv. User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the User of the Last Physical Inventory.';
            }
            field("Last Phys. Inv. Time"; "Last Phys. Inv. Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Time of the Last Physical Inventory.';
            }
            field("Registering Date"; "Registering Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Date.';
            }
        }
    }

}
