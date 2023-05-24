/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407764 "BET FN Export Schedule List"
{
    // BEDAV AS FD 18.07.16 - Editierbarkeit in Übersicht OnAfterGetCurrRecord!

    ApplicationArea = All;
    Caption = 'Export Schedules';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Export Schedule";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Recurrence; Rec.Recurrence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Recurrence.';

                    trigger OnValidate()
                    begin
                        DaysEditable_G := (Rec.Recurrence = Rec.Recurrence::Week);
                    end;
                }
                field("Export on Mondays"; Rec."Export on Mondays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Mondays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Tuesdays"; Rec."Export on Tuesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Tuesdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Wednesdays"; Rec."Export on Wednesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Wednesdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Thursdays"; Rec."Export on Thursdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Thursdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Fridays"; Rec."Export on Fridays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Fridays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Saturdays"; Rec."Export on Saturdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Saturdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Sundays"; Rec."Export on Sundays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Sundays.';
                    Editable = DaysEditable_G;
                }
                field("Earliest Export Date"; Rec."Earliest Export Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the earliest export date.';
                }
                field("Last Export Date"; Rec."Last Export Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the last export date.';
                }
                field("Use for OUT SLSRPT"; Rec."Use for OUT SLSRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if export schedule is used for OUT SLSRPT-documents.';
                }
                field("Use for OUT INVRPT"; Rec."Use for OUT INVRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if export schedule is used for OUT INVRPT-documents.';
                }
                field("Use for INVRPT Full Export"; Rec."Use for INVRPT Full Export")
                {
                    ToolTip = 'Specifies the value of the Use for INVRPT Full Export field.';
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
                Caption = 'Calculate next export date';
                Tooltip = 'Calculate next export date';
                Image = CalculateHierarchy;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Calculate next export date';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                begin
                    Rec.CalculateNextExport(Rec);
                end;
            }
            action("Calculate next export date")
            {
                ApplicationArea = All;
                Caption = 'Calculate next export date';
                Tooltip = 'Calculate next export date.';
                Image = CalculateHierarchy;
                Visible = false;

                trigger OnAction()
                begin
                    Rec.CalculateNextExport(Rec);
                end;
            }
            action("Verarbeite Zeile")
            {
                ApplicationArea = All;
                ToolTip = 'Process Line';
                Image = CalculateLines;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Process Line';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;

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
            action("Process Line")
            {
                ApplicationArea = All;
                Caption = 'Process Line';
                ToolTip = 'Process Line.';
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
        DaysEditable_G := (Rec.Recurrence = Rec.Recurrence::Week); // BEDAV AS FD 18.07.16
    end;

    trigger OnAfterGetRecord()
    begin
        // DaysEditable_G := (Recurrence = Recurrence::Week); // BEDAV AS FD 18.07.16
    end;

    var
        ExportScheduleMgt_GC: Codeunit "BET FN Export Schedule Mgt";
        DaysEditable_G: Boolean;
}