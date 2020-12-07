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
            field("Error Notification sent"; "Error Notification sent")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Error Notification was sent.';
                Editable = false;
            }
            field("Success Notification sent"; "Success Notification sent")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Success Notification was sent.';
                Editable = false;
            }
        }
    }
}
