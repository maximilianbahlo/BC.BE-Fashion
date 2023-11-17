/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407690 "BET FN Bins Ext" extends Bins
{
    layout
    {
        addbefore("Bin Type Code")
        {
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
            field("BET FN No Of Bin Contents"; Rec."BET FN No Of Bin Contents")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of Bin Contents.';
            }
        }
    }
}
