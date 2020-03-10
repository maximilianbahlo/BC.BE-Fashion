tableextension 5232675 "Job Queue Log Entry Ext" extends "Job Queue Log Entry"
{
    // Fashion NOT (Benachrichtigung)

    fields
    {
        field(5079300; "Error Notification"; Code[10])
        {
            Caption = 'Error Notification';
            Description = 'FN NOT';
            TableRelation = "Notification Use Setup".Code WHERE("Type of Use" = CONST("Job Queue"));
        }
        field(5079301; "Success Notification"; Code[10])
        {
            Caption = 'Success Notification';
            Description = 'FN NOT';
            TableRelation = "Notification Use Setup".Code WHERE("Type of Use" = CONST("Job Queue"));
        }
        field(5079302; "Error Notification sent"; Boolean)
        {
            Caption = 'Error Notification sent';
            Description = 'FN NOT';
        }
        field(5079303; "Success Notification sent"; Boolean)
        {
            Caption = 'Success Notification sent';
            Description = 'FN NOT';
        }
    }
}
