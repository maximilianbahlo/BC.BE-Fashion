/// <summary>
/// [Job%2520queue]
/// Modules: 
/// </summary>
tableextension 5232675 "BET FN Job Queue Log Entry Ext" extends "Job Queue Log Entry"
{
    // Fashion not (Benachrichtigung)

    fields
    {
        field(5079300; "BET FN Error Notification"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Notification';
            TableRelation = "BET FN Notification Use Setup".Code where("Type of Use" = const("Job Queue"));
        }
        field(5079301; "BET FN Success Notification"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Success Notification';
            TableRelation = "BET FN Notification Use Setup".Code where("Type of Use" = const("Job Queue"));
        }
        field(5079302; "BET FN Error Notification sent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Notification sent';
            ToolTip = 'Specifies if the Error Notification was sent.';
        }
        field(5079303; "BET FN Succ Notification sent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Success Notification sent';
            ToolTip = 'Specifies if the Success Notification was sent.';
        }
    }
}
