/// <summary>
/// [cronus-page-extensions]
/// Modules: [email]
/// </summary>
pageextension 5079269 "BET FN Report Selection Sales" extends "Report Selection - Sales"
{
    layout
    {
        addlast(Control1)
        {
            #region [email]
            field("BET FN Attachment Type"; Rec."BET FN Email Attachment Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Email Attachment Type.';
            }
            #endregion [email]
        }
    }
}
