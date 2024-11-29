/// <summary>
/// [Job%2520queue]
/// Modules: 
/// </summary>
tableextension 5232676 "BET FN Job Queue Entry Ext" extends "Job Queue Entry"
{
    // Fashion not (Benachrichtigung)
    // 
    // BEDAV FL 24.04.15 RunJobQueueManually
    // BEDAV SF 16.03.16 new field 5079304 -->Alte Daten löschen
    // BEDAV TB 13.07.16 #703 Anpassung Aufruf von Reports in RunJobQueueManually
    // beterna USC 10.11.17 #1025 Fehlerbenachrichtigung
    // beterna CLI 17.05.19 Code-Isolierung: Fkt. "RunJobQueueManually_FN" gelöscht da diese nicht verwendet wird
    // beterna KWE 15.08.2019 - FN-Code aus "InsertLogEntry" in COD5407643 ausgelagert

    fields
    {
        field(5079300; "BET FN Error Notification"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Notification';
            Description = 'FN NOT';
            TableRelation = "BET FN Notification Use Setup".Code where("Type of Use" = const("Job Queue"));
            ToolTip = 'Specifies the Code of the Error Notification.';
        }
        field(5079301; "BET FN Success Notification"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Success Notification';
            Description = 'FN NOT';
            TableRelation = "BET FN Notification Use Setup".Code where("Type of Use" = const("Job Queue"));
            ToolTip = 'Specifies the Code of the Success Notification.';
        }
        field(5079302; "BET FN Next Start Calculation"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Next Start Calculation';
            ToolTip = 'Specifies the Start of the next Calculation.';
            trigger OnValidate()
            var
                EmptyDF_L: DateFormula;
            begin
                // Fashion NOT...
                if "BET FN Next Start Calculation" <> EmptyDF_L then begin
                    "Run on Mondays" := false;
                    "Run on Tuesdays" := false;
                    "Run on Wednesdays" := false;
                    "Run on Thursdays" := false;
                    "Run on Fridays" := false;
                    "Run on Saturdays" := false;
                    "Run on Sundays" := false;
                    Validate("No. of Minutes between Runs", 0);
                    "Recurring Job" := true;
                end;
                // ...Fashion NOT
            end;
        }
        field(5079303; "BET FN No of Sec betw Runs"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Seconds between Runs';
            ToolTip = 'Specifies the Number of Seconds between Runs.';
            trigger OnValidate()
            begin
                if "BET FN No of Sec betw Runs" <> 0 then
                    TestField("No. of Minutes between Runs", 0);

                SetRecurringField_BETFN();
            end;
        }
        field(5079304; "BET FN Del Date Form Job Q L"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Date Formular Job Queue Log Entry';
            Description = 'FN BEDAV SF 16.03.16';
            ToolTip = 'Specifies the period after which the log entries are deleted.';
        }
    }

    local procedure SetRecurringField_BETFN()
    var
        UserSessionJobsCannotBeRecurringErr: Label 'You cannot set up recurring user session job queue entries.';
    begin
        "Recurring Job" :=
          "Run on Mondays" or "Run on Tuesdays" or "Run on Wednesdays" or "Run on Thursdays" or
          "Run on Fridays" or "Run on Saturdays" or "Run on Sundays" or (Format("Next Run Date Formula") <> '');

        if "Recurring Job" and "Run in User Session" then
            Error(UserSessionJobsCannotBeRecurringErr);
    end;
}
