/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407741 "Pstd. Phys. Inv. Rec. Sub. Ext" extends "Posted Phys. Invt. Rec. Subf."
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
