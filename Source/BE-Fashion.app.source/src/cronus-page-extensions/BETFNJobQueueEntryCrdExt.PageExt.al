/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079247 "BET FN Job Queue Entry Crd Ext" extends "Job Queue Entry Card"
{
    layout
    {
        addafter("No. of Minutes between Runs")
        {
            field("No. of Seconds between Runs"; Rec."No. of Seconds between Runs")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Number of Seconds between Runs.';
            }
            field("Next Start Calculation"; Rec."Next Start Calculation")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Start of the next Calculation.';
            }
            field("Delete Date Formular Job Q. L."; Rec."Delete Date Formular Job Q. L.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the period after which the log entries are deleted.';
            }
        }

        addafter(Recurrence)
        {
            group(Notification)
            {
                Caption = 'Notification';
            }
        }

        addfirst(Notification)
        {
            field("Error Notification"; Rec."Error Notification")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Code of the Error Notification.';
            }
            field("Notify On Success"; Rec."Notify On Success")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if a notification will be created after a sucessfully run.';
            }
            field("Success Notification"; Rec."Success Notification")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Code of the Success Notification.';
            }
        }

        movelast(Notification; "Inactivity Timeout Period", Control33, Control31, Control22)
    }
}
