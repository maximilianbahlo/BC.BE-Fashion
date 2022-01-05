/// <summary>
/// [combine-documents]
/// Modules: 
/// </summary>
table 5079260 "BET FN Combine Documents Plan."
{
    Caption = 'Combine Documents Planning';
    DataCaptionFields = "Customer No.", "Document Type", Interval;
    DataClassification = CustomerContent;
    DrillDownPageId = "BET FN Combine Doc. Plan. List";
    LookupPageId = "BET FN Combine Doc. Plan. List";

    fields
    {
        field(1; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = Customer;
            ValidateTableRelation = false;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(3; "Document Type"; Option)
        {
            Caption = 'Document Type';
            DataClassification = CustomerContent;
            OptionCaption = 'Shipments,Return Receipts';
            OptionMembers = Shipments,"Return Receipts";
        }
        field(4; Interval; Option)
        {
            Caption = 'Interval';
            DataClassification = CustomerContent;
            OptionCaption = 'Daily,Weekly,Decade,Monthly';
            OptionMembers = Daily,Weekly,Decade,Monthly;

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), "Next Execution Date", "Calculation Until");
            end;
        }
        field(5; "Monthly Interval"; Option)
        {
            Caption = 'Monthly Interval';
            DataClassification = CustomerContent;
            OptionCaption = 'First day,Last day,Specific day,Mid and end of month';
            OptionMembers = "First Day","Last Day","Specific Day","Mid End of Month";

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), "Next Execution Date", "Calculation Until");
            end;
        }
        field(6; "Specific Day"; Option)
        {
            Caption = 'Specific Day';
            DataClassification = CustomerContent;
            OptionCaption = '1.,2.,3.,4.,5.,6.,7.,8.,9.,10.,11.,12.,13.,14.,15.,16.,17.,18.,19.,20.,21.,22.,23.,24.,25.,26.,27.,28.,29.,30.,31.';
            OptionMembers = "1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30","31";

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), "Next Execution Date", "Calculation Until");
            end;
        }
        field(7; "Next Execution Date"; Date)
        {
            Caption = 'Next Execution Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(8; Monday; Boolean)
        {
            Caption = 'Monday';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), "Next Execution Date", "Calculation Until");
            end;
        }
        field(9; Tuesday; Boolean)
        {
            Caption = 'Tuesday';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), "Next Execution Date", "Calculation Until");
            end;
        }
        field(10; Wednesday; Boolean)
        {
            Caption = 'Wednesday';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), "Next Execution Date", "Calculation Until");
            end;
        }
        field(11; Thursday; Boolean)
        {
            Caption = 'Thursday';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), "Next Execution Date", "Calculation Until");
            end;
        }
        field(12; Friday; Boolean)
        {
            Caption = 'Friday';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), "Next Execution Date", "Calculation Until");
            end;
        }
        field(13; Saturday; Boolean)
        {
            Caption = 'Saturday';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), "Next Execution Date", "Calculation Until");
            end;
        }
        field(14; Sunday; Boolean)
        {
            Caption = 'Sunday';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), "Next Execution Date", "Calculation Until");
            end;
        }
        field(15; "Filter Date On"; Option)
        {
            Caption = 'Filter Date On';
            DataClassification = CustomerContent;
            OptionCaption = 'Posting Date,Order Date';
            OptionMembers = "Posting Date","Order Date";
        }
        field(16; "Filter Date Until"; Option)
        {
            Caption = 'Filter Date Until';
            DataClassification = CustomerContent;
            OptionCaption = 'Execution date,End of last month,End of last week';
            OptionMembers = "Execution Date","End of last month","End of last week";

            trigger OnValidate()
            begin
                "Calculation Until" := GetCalcUntilDate(Rec, "Next Execution Date");
            end;
        }
        field(17; "Calculation Until"; Date)
        {
            Caption = 'Calculation Until';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(18; "Automatic Document Posting"; Boolean)
        {
            Caption = 'Automatic Document Posting';
            DataClassification = CustomerContent;
        }
        field(19; "Last Execution"; DateTime)
        {
            Caption = 'Last Execution';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(20; "Customer Name"; Text[100])
        {
            CalcFormula = lookup(Customer.Name where("No." = field("Customer No.")));
            Caption = 'Customer Name';
            Editable = false;
            FieldClass = FlowField;
        }

    }

    keys
    {
        key(PK; "Customer No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    /// <summary>
    /// (Re)sets the Next Execution Date of the record, based on the Workdate.
    /// </summary>
    /// <param name="BETFNCombineDocumentsPlan">Record used to calculate the Next Execution Date.</param>
    procedure SetDocumentDate(var BETFNCombineDocumentsPlan: Record "BET FN Combine Documents Plan.")
    begin
        CalcDates(BETFNCombineDocumentsPlan, WorkDate(), BETFNCombineDocumentsPlan."Next Execution Date", BETFNCombineDocumentsPlan."Calculation Until");
        BETFNCombineDocumentsPlan.Modify(false);
    end;

    /// <summary>
    /// Inscreases the Next Execution Date of the record by one iteration, as if the previous date of execution had passed.
    /// </summary>
    /// <param name="BETFNCombineDocumentsPlan">Record used to calculate the Next Execution Date.</param>
    procedure IncreaseDocumentDate(var BETFNCombineDocumentsPlan: Record "BET FN Combine Documents Plan.")
    begin
        CalcDates(BETFNCombineDocumentsPlan, BETFNCombineDocumentsPlan."Next Execution Date" + 1, BETFNCombineDocumentsPlan."Next Execution Date", BETFNCombineDocumentsPlan."Calculation Until");
        BETFNCombineDocumentsPlan.Modify(false);
    end;

    /// <summary>
    /// Calculates the "Next Execution Date" and "Calculation Until" for the record, based on the reference date.
    /// </summary>
    /// <param name="BETFNCombineDocumentsPlan">Record used to calculate the dates.</param>
    /// <param name="RefDate">Reference Date.</param>
    /// <param name="NextExecutionDate">Calculated "Next Execution Date".</param>
    /// <param name="CalcUntilDate">Calculated "Calculation Until" date.</param>
    local procedure CalcDates(var BETFNCombineDocumentsPlan: Record "BET FN Combine Documents Plan."; RefDate: Date; var NextExecutionDate: Date; var CalcUntilDate: Date)
    var
        Day: Integer;
        CalcText: Text[20];
        UnknownIntervalErr: Label 'Unknown Interval.';
    begin
        case BETFNCombineDocumentsPlan.Interval of
            Interval::Daily:
                NextExecutionDate := RefDate;
            Interval::Weekly:
                begin
                    NextExecutionDate := 0D;
                    if (Monday or Tuesday or Wednesday or Thursday or Friday or Saturday or Sunday) then
                        repeat
                            Day := Date2DWY(RefDate, 1);
                            case true of
                                (Day = 1) and Monday,
                                (Day = 2) and Tuesday,
                                (Day = 3) and Wednesday,
                                (Day = 4) and Thursday,
                                (Day = 5) and Friday,
                                (Day = 6) and Saturday,
                                (Day = 7) and Sunday:
                                    NextExecutionDate := RefDate;
                                else
                                    RefDate := RefDate + 1;
                            end;
                        until (NextExecutionDate <> 0D);
                end;
            Interval::Decade:
                begin
                    Day := Date2DMY(RefDate, 1);
                    case true of
                        ((Day >= 20) and (Date2DMY(RefDate, 2) = 2)):   //february
                            NextExecutionDate := CalcDate('<1M>', DMY2Date(10, Date2DMY(RefDate, 2), Date2DMY(RefDate, 3)));
                        Day < 10:
                            NextExecutionDate := DMY2Date(10, Date2DMY(RefDate, 2), Date2DMY(RefDate, 3));
                        Day < 20:
                            NextExecutionDate := DMY2Date(20, Date2DMY(RefDate, 2), Date2DMY(RefDate, 3));
                        Day < 30:
                            NextExecutionDate := DMY2Date(30, Date2DMY(RefDate, 2), Date2DMY(RefDate, 3));
                        else
                            NextExecutionDate := CalcDate('<1M>', DMY2Date(10, Date2DMY(RefDate, 2), Date2DMY(RefDate, 3)));
                    end;
                end;
            Interval::Monthly:
                case BETFNCombineDocumentsPlan."Monthly Interval" of
                    "Monthly Interval"::"Last Day":
                        NextExecutionDate := CalcDate('<CM>', RefDate);
                    "Monthly Interval"::"First Day":
                        begin
                            NextExecutionDate := CalcDate('<-CM>', RefDate);
                            if NextExecutionDate < RefDate then
                                NextExecutionDate := CalcDate('<+1M>', NextExecutionDate);
                        end;
                    "Monthly Interval"::"Specific Day":
                        begin
                            CalcText := '<-CM+' + DelChr(Format(BETFNCombineDocumentsPlan."Specific Day"), '=', '.') + 'D-1D>';
                            NextExecutionDate := CalcDate(CalcText, RefDate);
                            if NextExecutionDate < RefDate then
                                NextExecutionDate := CalcDate('<+1M>', NextExecutionDate);
                        end;
                    "Monthly Interval"::"Mid End of Month":
                        begin
                            Day := DATE2DMY(RefDate, 1);
                            case true of
                                (Day < 15):
                                    NextExecutionDate := DMY2DATE(15, DATE2DMY(RefDate, 2), DATE2DMY(RefDate, 3));
                                else
                                    NextExecutionDate := CalcDate('<CM>', RefDate);
                            end;
                        end;
                    else
                        Error(UnknownIntervalErr);
                end;
            else
                Error(UnknownIntervalErr);
        end;

        CalcUntilDate := GetCalcUntilDate(BETFNCombineDocumentsPlan, NextExecutionDate);
    end;

    /// <summary>
    /// Calculates and returns the "Calculation Until" field for the record, based on the reference date.
    /// </summary>
    /// <param name="BETFNCombineDocumentsPlan">Record used to calculate the date.</param>
    /// <param name="RefDate">Reference Date.</param>
    /// <returns>Return value calculated from the "Filter Date Until" field and the reference date.</returns>
    local procedure GetCalcUntilDate(BETFNCombineDocumentsPlan: Record "BET FN Combine Documents Plan."; RefDate: Date): Date
    begin
        if RefDate = 0D then
            exit(0D);

        case BETFNCombineDocumentsPlan."Filter Date Until" of
            BETFNCombineDocumentsPlan."Filter Date Until"::"Execution Date":
                exit(RefDate);
            BETFNCombineDocumentsPlan."Filter Date Until"::"End of last month":
                exit(CalcDate('<-CM-1D>', RefDate));
            BETFNCombineDocumentsPlan."Filter Date Until"::"End of last week":
                exit(CalcDate('<-CW-1D>', RefDate));
        end;
    end;
}