/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079248 "BET FN Job Queue Log Entrs Ext" extends "Job Queue Log Entries"
{
    layout
    {
        addafter("Job Queue Category Code")
        {
            field("BET FN Error Notification sent"; Rec."BET FN Error Notification sent")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the Error Notification was sent.';
                Editable = false;
            }
            field("BET FN Success Notification sent"; Rec."BET FN Succ Notification sent")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the Success Notification was sent.';
                Editable = false;
            }
        }
    }
}
