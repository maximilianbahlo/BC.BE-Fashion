/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407734 "Pstd. Phys. Inv. Ord. Sub. Ext" extends "Posted Phys. Invt. Order Subf."
{
    layout
    {
        addafter("Item No.")
        {
            field("No. 2"; "No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }
    }
}
