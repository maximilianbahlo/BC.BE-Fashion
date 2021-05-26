/// <summary>
/// [Job%2520queue]
/// Modules: 
/// </summary>
tableextension 5232675 "BET FN Job Queue Log Entry Ext" extends "Job Queue Log Entry"
{
    // Fashion NOT (Benachrichtigung)

    fields
    {
        field(5079300; "BET FN Error Notification"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Notification';
            Description = 'FN NOT';
            TableRelation = "BET FN Notification Use Setup".Code WHERE("Type of Use" = CONST("Job Queue"));
        }
        field(5079301; "BET FN Success Notification"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Success Notification';
            Description = 'FN NOT';
            TableRelation = "BET FN Notification Use Setup".Code WHERE("Type of Use" = CONST("Job Queue"));
        }
        field(5079302; "BET FN Error Notification sent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Notification sent';
            Description = 'FN NOT';
        }
        field(5079303; "BET FN Succ Notification sent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Success Notification sent';
            Description = 'FN NOT';
        }
    }
}
