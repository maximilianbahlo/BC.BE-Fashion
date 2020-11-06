/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407821 "Posted Trans. Rcpt. Subf. Ext" extends "Posted Transfer Rcpt. Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
                Visible = false;
            }
        }
    }
}
