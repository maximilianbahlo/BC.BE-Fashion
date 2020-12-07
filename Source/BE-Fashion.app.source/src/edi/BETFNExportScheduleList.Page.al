/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407764 "BET FN Export Schedule List"
{
    // BEDAV AS FD 18.07.16 - Editierbarkeit in Übersicht OnAfterGetCurrRecord!

    ApplicationArea = All;
    Caption = 'Export Schedule List';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Export Schedule";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Recurrence; Recurrence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Recurrence.';

                    trigger OnValidate()
                    begin
                        DaysEditable_G := (Recurrence = Recurrence::Week);
                    end;
                }
                field("Export on Mondays"; "Export on Mondays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Mondays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Tuesdays"; "Export on Tuesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Tuesdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Wednesdays"; "Export on Wednesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Wednesdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Thursdays"; "Export on Thursdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Thursdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Fridays"; "Export on Fridays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Fridays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Saturdays"; "Export on Saturdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Saturdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Sundays"; "Export on Sundays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Sundays.';
                    Editable = DaysEditable_G;
                }
                field("Earliest Export Date"; "Earliest Export Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the earliest export date.';
                }
                field("Last Export Date"; "Last Export Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the last export date.';
                }
                field("Use for OUT SLSRPT"; "Use for OUT SLSRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if export schedule is used for OUT SLSRPT-documents.';
                }
                field("Use for OUT INVRPT"; "Use for OUT INVRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if export schedule is used for OUT INVRPT-documents.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Berechne nächstes Export Datum")
            {
                ApplicationArea = All;
                Caption = 'Berechne nächstes Export Datum';
                Tooltip = 'Berechne nächstes Export Datum';
                Image = CalculateHierarchy;
                Visible = false;

                trigger OnAction()
                begin
                    CalculateNextExport(Rec);
                end;
            }
            action("Verarbeite Zeile")
            {
                ApplicationArea = All;
                ToolTip = 'Process Line';
                Image = CalculateLines;

                trigger OnAction()
                var
                    ExportSchedule_LT: Record "BET FN Export Schedule";
                begin

                    Clear(ExportScheduleMgt_GC);
                    ExportSchedule_LT.Reset();
                    CurrPage.SetSelectionFilter(ExportSchedule_LT);
                    ExportScheduleMgt_GC.ProcessExportSchedule(ExportSchedule_LT);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        DaysEditable_G := (Recurrence = Recurrence::Week); // BEDAV AS FD 18.07.16
    end;

    trigger OnAfterGetRecord()
    begin
        // DaysEditable_G := (Recurrence = Recurrence::Week); // BEDAV AS FD 18.07.16
    end;

    var
        ExportScheduleMgt_GC: Codeunit "BET FN Export Schedule Mgt";
        DaysEditable_G: Boolean;
}

