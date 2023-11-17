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
            field("BET FN Zone Description"; Rec."BET FN Zone Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Zone Description.';
            }
            field("BET FN Bin Level 1"; Rec."BET FN Bin Level 1")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bin Level 1.';
            }
            field("BET FN Bin Level 2"; Rec."BET FN Bin Level 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bin Level 2.';
            }
            field("BET FN Bin Level 3"; Rec."BET FN Bin Level 3")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bin Level 3.';
            }
            field("BET FN Bin Level 4"; Rec."BET FN Bin Level 4")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bin Level 4.';
            }
            field("BET FN Bin Level 5"; Rec."BET FN Bin Level 5")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bin Level 5.';
            }
            field("BET FN Bin Level 6"; Rec."BET FN Bin Level 6")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bin Level 6.';
            }
        }
        addlast(Control1)
        {
            field("BET FN Last Physical Invt Date"; Rec."BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Date of the Last Physical Inventory.';
            }
            field("BET FN Last Physical Invt User"; Rec."BET FN Last Physical Invt User")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the User of the Last Physical Inventory.';
            }
            field("BET FN Last Physical Invt Time"; Rec."BET FN Last Physical Invt Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Time of the Last Physical Inventory.';
            }
#pragma warning disable AL0432
            field("BET FN No Of Whse Shpt Doc"; Rec."BET FN No Of Whse Shpt Doc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies number of assigned warehouse shipments.';
                ObsoleteState = Pending;
                ObsoleteReason = 'field BET FN 2MP Pick From Bin removed';
                ObsoleteTag = '23.0';
                Visible = false;
            }
#pragma warning restore AL0432
        }
    }
}
