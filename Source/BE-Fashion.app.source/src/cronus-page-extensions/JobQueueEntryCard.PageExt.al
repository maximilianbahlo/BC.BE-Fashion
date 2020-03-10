pageextension 5079247 "Job Queue Entry Card Ext" extends "Job Queue Entry Card"
{
    layout
    {
        addafter("No. of Minutes between Runs")
        {
            field("No. of Seconds between Runs"; "No. of Seconds between Runs")
            {
            }
            field("Next Start Calculation"; "Next Start Calculation")
            {
            }
            field("Delete Date Formular Job Q. L."; "Delete Date Formular Job Q. L.")
            {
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
            field("Error Notification"; "Error Notification")
            {
            }
            field("Notify On Success"; "Notify On Success")
            {
            }
            field("Success Notification"; "Success Notification")
            {
            }
        }

        movelast(Notification; "Inactivity Timeout Period", Control33, Control31, Control22)
    }
}
