/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407734 "BET FN Pstd Phys Invt OrdS Ext" extends "Posted Phys. Invt. Order Subf."
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }
    }
}
