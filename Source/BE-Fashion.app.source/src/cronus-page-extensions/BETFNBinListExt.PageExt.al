/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407689 "BET FN Bin List Ext" extends "Bin List"
{
    layout
    {
        addafter(Description)
        {
            field("Zone Description"; Rec."BET FN Zone Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Zone Description.';
            }
            field("Bin Level 1"; Rec."BET FN Bin Level 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 1.';
            }
            field("Bin Level 2"; Rec."BET FN Bin Level 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 2.';
            }
            field("Bin Level 3"; Rec."BET FN Bin Level 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 3.';
            }
            field("Bin Level 4"; Rec."BET FN Bin Level 4")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 4.';
            }
            field("Bin Level 5"; Rec."BET FN Bin Level 5")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 5.';
            }
            field("Bin Level 6"; Rec."BET FN Bin Level 6")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bin Level 6.';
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
            field("No. of Whse. Shpt. Doc. ass."; Rec."BET FN No Of Whse Shpt Doc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies number of assigned warehouse shipments.';
            }
        }
    }
}
