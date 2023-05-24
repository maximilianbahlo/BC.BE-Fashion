/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407708 "BET FN Export Schedule"
{
    Caption = 'Export Schedule';
    DrillDownPageID = "BET FN Export Schedule List";
    LookupPageID = "BET FN Export Schedule List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(3; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(6; Recurrence; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Recurrence';
            InitValue = Week;
            OptionCaption = 'Day,Week,Monthly First,Year';
            OptionMembers = Day,Week,"Monthly First",Year;
        }
        field(7; "Export on Mondays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Export on Mondays';
            InitValue = true;
        }
        field(8; "Export on Tuesdays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Export on Tuesdays';
        }
        field(9; "Export on Wednesdays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Export on Wednesdays';
        }
        field(10; "Export on Thursdays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Export on Thursdays';
        }
        field(11; "Export on Fridays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Export on Fridays';
        }
        field(12; "Export on Saturdays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Export on Saturdays';
        }
        field(13; "Export on Sundays"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Export on Sundays';
        }
        field(14; "Earliest Export Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Earliest Export Date';
        }
        field(15; "Last Export Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Export Date';
        }
        field(16; "Use for OUT SLSRPT"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'OUT SLSRPT';
        }
        field(17; "Use for OUT INVRPT"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'OUT INVRPT';
        }
        field(18; "Use for INVRPT Full Export"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use for INVRPT Full Export';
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
        CurrWeekDay_L: Integer;
        BoolBuffer_L: Boolean;
        NoOfDays_L: Integer;
        i: Integer;
    begin
        EDIExportSchedule_LT.Reset();
        EDIExportSchedule_LT.SetRange(Code, EDIExportSchedule_PT.Code);
        EDIExportSchedule_LT.FindSet(true, false);
        case EDIExportSchedule_LT.Recurrence of
            EDIExportSchedule_LT.Recurrence::Day:
                EDIExportSchedule_LT."Earliest Export Date" := CalcDate('<+1D>', WorkDate());
            EDIExportSchedule_LT.Recurrence::Week:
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

                    if not BoolBuffer_L then begin
                        for i := 1 to CurrWeekDay_L - 1 do begin
                            Evaluate(BoolBuffer_L, Format(RecRef_LRR.Field(EDIExportSchedule_LT.FieldNo("Export on Mondays") - 1 + i)));
                            NoOfDays_L += 1;

                            if BoolBuffer_L then
                                i := CurrWeekDay_L;
                        end;
                    end;

                    if not BoolBuffer_L then
                        EDIExportSchedule_LT."Earliest Export Date" := CalcDate('<+1W>', WorkDate()) //Falls keine Steuerung auf Tagesebene
                    else
                        EDIExportSchedule_LT."Earliest Export Date" := CalcDate(StrSubstNo('<+%1D>', NoOfDays_L), WorkDate())
                end;
            EDIExportSchedule_LT.Recurrence::"Monthly First":
                EDIExportSchedule_LT."Earliest Export Date" := CalcDate('<CM+1D>', WorkDate());
            EDIExportSchedule_LT.Recurrence::Year:
                EDIExportSchedule_LT."Earliest Export Date" := CalcDate('<+1Y>', WorkDate());
        end;
        EDIExportSchedule_LT."Last Export Date" := WorkDate();
        EDIExportSchedule_LT.Modify();
    end;
}