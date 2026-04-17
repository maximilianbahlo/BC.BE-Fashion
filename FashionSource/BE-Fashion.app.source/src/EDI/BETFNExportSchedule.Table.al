/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407708 "BET FN Export Schedule"
{
    Caption = 'Export Schedule';
    DrillDownPageId = "BET FN Export Schedule List";
    LookupPageId = "BET FN Export Schedule List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Export Schedule" = rm;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(6; Recurrence; Option)
        {
            Caption = 'Recurrence';
            InitValue = Week;
            OptionCaption = 'Day,Week,Monthly First,Year';
            OptionMembers = Day,Week,"Monthly First",Year;
            ToolTip = 'Specifies the Recurrence.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37884 Pending - Replaced by enum: use Interval instead (Removed-On-Version)';
            ObsoleteTag = '26.0';
        }
        field(60; Interval; Enum "BET FN EDI Interval")
        {
            Caption = 'Interval';
            InitValue = Week;
            ToolTip = 'Specifies the Interval.';
        }
        field(7; "Export on Mondays"; Boolean)
        {
            Caption = 'Export on Mondays';
            InitValue = true;
            ToolTip = 'Specifies if the Export is active on Mondays.';
        }
        field(8; "Export on Tuesdays"; Boolean)
        {
            Caption = 'Export on Tuesdays';
            ToolTip = 'Specifies if the Export is active on Tuesdays.';
        }
        field(9; "Export on Wednesdays"; Boolean)
        {
            Caption = 'Export on Wednesdays';
            ToolTip = 'Specifies if the Export is active on Wednesdays.';
        }
        field(10; "Export on Thursdays"; Boolean)
        {
            Caption = 'Export on Thursdays';
            ToolTip = 'Specifies if the Export is active on Thursdays.';
        }
        field(11; "Export on Fridays"; Boolean)
        {
            Caption = 'Export on Fridays';
            ToolTip = 'Specifies if the Export is active on Fridays.';
        }
        field(12; "Export on Saturdays"; Boolean)
        {
            Caption = 'Export on Saturdays';
            ToolTip = 'Specifies if the Export is active on Saturdays.';
        }
        field(13; "Export on Sundays"; Boolean)
        {
            Caption = 'Export on Sundays';
            ToolTip = 'Specifies if the Export is active on Sundays.';
        }
        field(14; "Earliest Export Date"; Date)
        {
            Caption = 'Earliest Export Date';
            ToolTip = 'Specifies if the earliest export date.';
        }
        field(15; "Last Export Date"; Date)
        {
            Caption = 'Last Export Date';
            ToolTip = 'Specifies the last export date.';
        }
        field(16; "Use for OUT SLSRPT"; Boolean)
        {
            Caption = 'OUT SLSRPT';
            ToolTip = 'Specifies if used for OUT SLSRPT.';
        }
        field(17; "Use for OUT INVRPT"; Boolean)
        {
            Caption = 'OUT INVRPT';
            ToolTip = 'Specifies if used for OUT INVRPT.';
        }
        field(18; "Use for INVRPT Full Export"; Boolean)
        {
            Caption = 'Use for INVRPT Full Export';
            ToolTip = 'Specifies the value of the Use for INVRPT Full Export field.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; Description)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DrillDown; "Code", Description)
        {
        }
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Umbenennen nicht erlaubt.';
    begin
        Error(RenameNotAllowedErr);
    end;

    procedure CalculateNextExport(EDIExportSchedule_PT: Record "BET FN Export Schedule")
    var
        EDIExportSchedule_LT: Record "BET FN Export Schedule";
        RecRef_LRR: RecordRef;
        BoolBuffer_L: Boolean;
        CurrWeekDay_L: Integer;
        i: Integer;
        NoOfDays_L: Integer;
        EarliestExportDateFormularTxt: Label '<+%1D>', Comment = ' %1 = number of days';
    begin
        EDIExportSchedule_LT.Reset();
        EDIExportSchedule_LT.SetRange(Code, EDIExportSchedule_PT.Code);
        EDIExportSchedule_LT.FindSet(true);
        case EDIExportSchedule_LT.Interval of
            EDIExportSchedule_LT.Interval::Day:
                EDIExportSchedule_LT."Earliest Export Date" := CalcDate('<+1D>', WorkDate());
            EDIExportSchedule_LT.Interval::Week:
                begin
                    CurrWeekDay_L := Date2DWY(WorkDate(), 1);
                    NoOfDays_L := 0;
                    RecRef_LRR.GetTable(EDIExportSchedule_LT);
                    for i := CurrWeekDay_L + 1 to 7 do begin
                        Evaluate(BoolBuffer_L, Format(RecRef_LRR.Field(EDIExportSchedule_LT.FieldNo("Export on Mondays") - 1 + i)));
                        NoOfDays_L += 1;

                        if BoolBuffer_L then
                            i := 7;
                    end;

                    if not BoolBuffer_L then
                        for i := 1 to CurrWeekDay_L - 1 do begin
                            Evaluate(BoolBuffer_L, Format(RecRef_LRR.Field(EDIExportSchedule_LT.FieldNo("Export on Mondays") - 1 + i)));
                            NoOfDays_L += 1;

                            if BoolBuffer_L then
                                i := CurrWeekDay_L;
                        end;

                    if not BoolBuffer_L then
                        EDIExportSchedule_LT."Earliest Export Date" := CalcDate('<+1W>', WorkDate()) //Falls keine Steuerung auf Tagesebene
                    else
                        EDIExportSchedule_LT."Earliest Export Date" := CalcDate(StrSubstNo(EarliestExportDateFormularTxt, NoOfDays_L), WorkDate())
                end;
            EDIExportSchedule_LT.Interval::"Monthly First":
                EDIExportSchedule_LT."Earliest Export Date" := CalcDate('<CM+1D>', WorkDate());
            EDIExportSchedule_LT.Interval::Year:
                EDIExportSchedule_LT."Earliest Export Date" := CalcDate('<+1Y>', WorkDate());
        end;
        EDIExportSchedule_LT."Last Export Date" := WorkDate();
        OnCalcNextExportOnBeforeModifySchedule(EDIExportSchedule_LT);
        EDIExportSchedule_LT.Modify();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcNextExportOnBeforeModifySchedule(var ExportSchedule: Record "BET FN Export Schedule")
    begin
    end;
}