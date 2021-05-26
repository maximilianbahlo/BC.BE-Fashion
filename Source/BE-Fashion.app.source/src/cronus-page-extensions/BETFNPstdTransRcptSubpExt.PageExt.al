/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407821 "BET FN Pstd TransRcpt Subp Ext" extends "Posted Transfer Rcpt. Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
                Visible = false;
            }
        }
    }
}
