pageextension 5079248 "Job Queue Log Entries Ext" extends "Job Queue Log Entries"
{
    layout
    {
        addafter("Job Queue Category Code")
        {
            field("Error Notification sent"; "Error Notification sent")
            {
                Editable = false;
            }
            field("Success Notification sent"; "Success Notification sent")
            {
                Editable = false;
            }
        }
    }
}
