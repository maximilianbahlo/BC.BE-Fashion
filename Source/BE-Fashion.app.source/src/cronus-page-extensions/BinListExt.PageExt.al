/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407689 "Bin List Ext" extends "Bin List"
{
    layout
    {
        addafter(Description)
        {
            field("Zone Description"; "Zone Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Zone Description.';
            }
            field("Bin Level 1"; "Bin Level 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 1.';
            }
            field("Bin Level 2"; "Bin Level 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 2.';
            }
            field("Bin Level 3"; "Bin Level 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 3.';
            }
            field("Bin Level 4"; "Bin Level 4")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 4.';
            }
            field("Bin Level 5"; "Bin Level 5")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 5.';
            }
            field("Bin Level 6"; "Bin Level 6")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 6.';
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
            field("No. of Whse. Shpt. Doc. ass."; "No. of Whse. Shpt. Doc. ass.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies number of assigned warehouse shipments.';
            }
        }
    }
}
