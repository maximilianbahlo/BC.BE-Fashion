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
            field("BET FN No. of Seconds between Runs"; Rec."BET FN No of Sec betw Runs")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Number of Seconds between Runs.';
            }
            field("BET FN Next Start Calculation"; Rec."BET FN Next Start Calculation")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Start of the next Calculation.';
            }
            field("BET FN Delete Date Formular Job Q. L."; Rec."BET FN Del Date Form Job Q L")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the period after which the log entries are deleted.';
            }
        }

        addafter(Recurrence)
        {
            group("BET FN Notification")
            {
                Caption = 'Notification';
                field("BET FN Error Notification"; Rec."BET FN Error Notification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code of the Error Notification.';
                }
                field("BET FN Notify On Success"; Rec."Notify On Success")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a notification will be created after a sucessfully run.';
                }
                field("BET FN Success Notification"; Rec."BET FN Success Notification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code of the Success Notification.';
                }
            }
        }
    }
}
