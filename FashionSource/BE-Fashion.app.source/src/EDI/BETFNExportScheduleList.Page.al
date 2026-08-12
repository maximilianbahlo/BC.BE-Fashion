/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407764 "BET FN Export Schedule List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    Caption = 'Export Schedules';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Export Schedule";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Export Schedule" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Recurrence; Rec.Recurrence)
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37884 Pending - Replaced by enum: use Interval instead (Removed-On-Version)';
                    ObsoleteTag = '26.0';

                    trigger OnValidate()
                    begin
                        DaysEditable_G := (Rec.Recurrence = Rec.Recurrence::Week);
                    end;
                }
                field(Interval; Rec.Interval)
                {
                    trigger OnValidate()
                    begin
                        DaysEditable_G := (Rec.Interval = Rec.Interval::Week);
                    end;
                }
                field("Export on Mondays"; Rec."Export on Mondays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Tuesdays"; Rec."Export on Tuesdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Wednesdays"; Rec."Export on Wednesdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Thursdays"; Rec."Export on Thursdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Fridays"; Rec."Export on Fridays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Saturdays"; Rec."Export on Saturdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Sundays"; Rec."Export on Sundays")
                {
                    Editable = DaysEditable_G;
                }
                field("Earliest Export Date"; Rec."Earliest Export Date")
                {
                    ToolTip = 'Specifies the earliest export date.';
                }
                field("Last Export Date"; Rec."Last Export Date")
                {
                }
                field("Use for OUT SLSRPT"; Rec."Use for OUT SLSRPT")
                {
                    ToolTip = 'Specifies if export schedule is used for OUT SLSRPT-documents.';
                }
                field("Use for OUT INVRPT"; Rec."Use for OUT INVRPT")
                {
                    ToolTip = 'Specifies if export schedule is used for OUT INVRPT-documents.';
                }
                field("Use for INVRPT Full Export"; Rec."Use for INVRPT Full Export")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Calculate next export date")
            {
                Caption = 'Calculate next export date';
                ToolTip = 'Calculate next export date.';
                Image = CalculateHierarchy;
                Visible = false;

                trigger OnAction()
                begin
                    Rec.CalculateNextExport(Rec);
                end;
            }
            action("Process Line")
            {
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
        DaysEditable_G := (Rec.Interval = Rec.Interval::Week);
    end;

    trigger OnAfterGetRecord()
    begin
    end;

    var
        ExportScheduleMgt_GC: Codeunit "BET FN Export Schedule Mgt";
        DaysEditable_G: Boolean;
}