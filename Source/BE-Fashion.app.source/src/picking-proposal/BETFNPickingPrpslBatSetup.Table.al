/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5407839 "BET FN Picking Prpsl Bat Setup"
{
    // beterna MTH 01.10.18 Objekt erstellt

    Caption = 'Picking Proposal Batch Setup';
    DrillDownPageID = "BET FN PickgPrpsl Bat Setup Lt";
    LookupPageID = "BET FN PickgPrpsl Bat Setup Lt";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(5; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; "Order Type (variable) Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable) Filter';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Sale));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(11; "Shipment Date Formula"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Formula';

            trigger OnValidate()
            begin
            end;
        }
        field(12; "Location Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Filter';
            TableRelation = Location;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(13; "Sell-to Customer Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer Filter';
            TableRelation = Customer;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(14; "Customer Group Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Group Filter';
            TableRelation = "BET FN Customer Group";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(15; "Salesperson Code Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Salesperson Code Filter';
            TableRelation = "Salesperson/Purchaser";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(16; "Shipping Agent Code Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code Filter';
            TableRelation = "Shipping Agent";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(17; "Shipment Method Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Method Code Filter';
            TableRelation = "Shipment Method";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(18; "Currency Code Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code Filter';
            TableRelation = Currency;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(19; "Ship-to Country Code Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code Filter';
            TableRelation = "Country/Region";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(20; "Order Priority Filter"; Text[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Priority Filter';

            trigger OnValidate()
            var
                CheckText_L: Text;
                TestInt_L: Integer;
            begin
                if "Order Priority Filter" <> '' then begin
                    if StrPos("Order Priority Filter", '..') <> 0 then
                        CheckText_L := DelChr("Order Priority Filter", '=', '.')
                    else
                        CheckText_L := "Order Priority Filter";

                    Evaluate(TestInt_L, CheckText_L);
                    if TestInt_L < 0 then
                        Error('');
                end;
            end;
        }
        field(100; Interval; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Interval';
            InitValue = Daily;
            OptionCaption = 'Daily,Weekly,Decade,Monthly';
            OptionMembers = Daily,Weekly,Decade,Monthly;

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(101; "Special Day"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Spezial Day';
            OptionCaption = '1.,2.,3.,4.,5.,6.,7.,8.,9.,10.,11.,12.,13.,14.,15.,16.,17.,18.,19.,20.,21.,22.,23.,24.,25.,26.,27.,28.,29.,30.,31.';
            OptionMembers = "1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30","31";

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(102; "Monthly Interval"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Monthly Interval';
            OptionCaption = 'First Day,Last Day,Special Day,Mid and end of month';
            OptionMembers = "First Day","Last Day","Special Day",MidEndMonth;

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(103; NextDocumentDate; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Next Document Date';
            Editable = false;
        }
        field(104; Monday; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Monday';

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(105; Tuesday; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Tuesday';

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(106; Wednesday; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Wednesday';

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(107; Thursday; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Thursday';

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(108; Friday; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Friday';

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(109; Saturday; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Saturday';

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(110; Sunday; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sunday';

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(111; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            InitValue = Customer;
            OptionCaption = 'Customer,Template';
            OptionMembers = Customer,Template;
        }
        field(112; "Create Whse.Ship for till %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Create Whse.Ship for till %';
            MaxValue = 100;
            MinValue = 0;
        }
        field(120; Active; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';

            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(121; "Processing Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Processing Type';
            OptionCaption = 'Allocation Proposal,Alloc. Prop. & Create Whse. Shipments';
            OptionMembers = "Allocation Proposal","Alloc. Prop. and Create Whse. Shipments";
        }
        field(122; Sequence; Integer)
        {

            Caption = 'Sequence';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(200; "Last Executing"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Last executing';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; Sequence)
        {
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure SetDocumentDate(var PickingProposalBatchSetup_PT: Record "BET FN Picking Prpsl Bat Setup")
    begin
        CalcDates(PickingProposalBatchSetup_PT, WorkDate(), PickingProposalBatchSetup_PT.NextDocumentDate);
        PickingProposalBatchSetup_PT.Modify(false);
    end;

    [Scope('OnPrem')]
    procedure IncreaseDocumentDate(var PickingProposalBatchSetup_PT: Record "BET FN Picking Prpsl Bat Setup")
    begin
        CalcDates(PickingProposalBatchSetup_PT, PickingProposalBatchSetup_PT.NextDocumentDate + 1, PickingProposalBatchSetup_PT.NextDocumentDate);
        PickingProposalBatchSetup_PT.Modify(false);
    end;

    [Scope('OnPrem')]
    procedure CalcDates(PickingProposalBatchSetup_PT: Record "BET FN Picking Prpsl Bat Setup"; Date_P: Date; var NextDocDate_P: Date): Date
    var
        Day_L: Integer;
        Calctext_L: Text[250];
        UnknownIntervalErr: Label 'Unknown Interval';
    begin
        case PickingProposalBatchSetup_PT.Interval of
            Interval::Daily:
                NextDocDate_P := Date_P;
            Interval::Weekly:
                begin
                    if not Monday and
                       not Tuesday and
                       not Wednesday and
                       not Thursday and
                       not Friday and
                       not Saturday and
                       not Sunday
                    then
                        NextDocDate_P := 0D
                    else
                        NextDocDate_P := Date_P;

                    if NextDocDate_P <> 0D then begin
                        NextDocDate_P := 0D;
                        repeat
                            Day_L := Date2DWY(Date_P, 1);
                            case true of
                                (Day_L = 1) and Monday,
                              (Day_L = 2) and Tuesday,
                              (Day_L = 3) and Wednesday,
                              (Day_L = 4) and Thursday,
                              (Day_L = 5) and Friday,
                              (Day_L = 6) and Saturday,
                              (Day_L = 7) and Sunday:
                                    NextDocDate_P := Date_P;
                                else
                                    Date_P := Date_P + 1;
                            end;
                        until (Date_P >= CalcDate('<+7D>', Date_P)) or (NextDocDate_P <> 0D);
                        NextDocDate_P := Date_P;
                    end;
                end;
            Interval::Decade:
                begin
                    Day_L := Date2DMY(Date_P, 1);
                    case true of
                        ((Day_L >= 20) and (Date2DMY(Date_P, 2) = 2)):
                            NextDocDate_P := CalcDate('<1M>', DMY2Date(10, Date2DMY(Date_P, 2), Date2DMY(Date_P, 3)));
                        Day_L < 10:
                            NextDocDate_P := DMY2Date(10, Date2DMY(Date_P, 2), Date2DMY(Date_P, 3));
                        Day_L < 20:
                            NextDocDate_P := DMY2Date(20, Date2DMY(Date_P, 2), Date2DMY(Date_P, 3));
                        Day_L < 30:
                            NextDocDate_P := DMY2Date(30, Date2DMY(Date_P, 2), Date2DMY(Date_P, 3));
                        else
                            NextDocDate_P := CalcDate('<1M>', DMY2Date(10, Date2DMY(Date_P, 2), Date2DMY(Date_P, 3)));
                    end;
                end;
            Interval::Monthly:
                case PickingProposalBatchSetup_PT."Monthly Interval" of
                    "Monthly Interval"::"Last Day":
                        NextDocDate_P := CalcDate('<CM>', Date_P);
                    "Monthly Interval"::"First Day":
                        begin
                            NextDocDate_P := CalcDate('<-CM>', Date_P);
                            if NextDocDate_P < Date_P then
                                NextDocDate_P := CalcDate('<+1M>', NextDocDate_P);
                        end;
                    "Monthly Interval"::"Special Day":
                        begin
                            Calctext_L := '<-CM+' + DelChr(Format(PickingProposalBatchSetup_PT."Special Day"), '=', '.') + 'D-1D>';
                            NextDocDate_P := CalcDate(Calctext_L, Date_P);
                            if NextDocDate_P < Date_P then
                                NextDocDate_P := CalcDate('<+1M>', NextDocDate_P);
                        end;
                    "Monthly Interval"::MidEndMonth:
                        begin
                            Day_L := Date2DMY(Date_P, 1);
                            case true of
                                (Day_L < 14):
                                    NextDocDate_P := DMY2Date(14, Date2DMY(Date_P, 2), Date2DMY(Date_P, 3));
                                else
                                    NextDocDate_P := CalcDate('<CM>', Date_P);
                            end;
                        end;
                    else
                        Error(UnknownIntervalErr);
                end;
            else
                Error(UnknownIntervalErr);
        end;
    end;
}

