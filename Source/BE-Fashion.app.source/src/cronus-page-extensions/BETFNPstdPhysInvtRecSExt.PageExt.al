/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407741 "BET FN Pstd Phys Invt RecS Ext" extends "Posted Phys. Invt. Rec. Subf."
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the No. 2.';
            }
        }
    }
}
