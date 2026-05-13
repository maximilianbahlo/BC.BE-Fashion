/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5407839 "BET FN Picking Prpsl Bat Setup"
{

    Caption = 'Picking Proposal Batch Setup';
    DrillDownPageId = "BET FN PickgPrpsl Bat Setup Lt";
    LookupPageId = "BET FN PickgPrpsl Bat Setup Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Picking Prpsl Bat Setup" = rm;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(5; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(10; "Order Type (variable) Filter"; Text[50])
        {
            Caption = 'Order Type (variable) Filter';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Order Type (variable) Filter.';
        }
        field(11; "Shipment Date Formula"; DateFormula)
        {
            Caption = 'Shipment Date Formula';
            ToolTip = 'Specifies the Shipment Date Formula.';
        }
        field(12; "Location Filter"; Text[50])
        {
            Caption = 'Location Filter';
            TableRelation = Location;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Location Filter.';
        }
        field(13; "Sell-to Customer Filter"; Text[50])
        {
            Caption = 'Sell-to Customer Filter';
            TableRelation = Customer;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Sell-to Customer Filter.';
        }
        field(14; "Customer Group Filter"; Text[50])
        {
            Caption = 'Customer Group Filter';
            TableRelation = "BET FN Customer Group";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Customer Group Filter.';
        }
        field(15; "Salesperson Code Filter"; Text[50])
        {
            Caption = 'Salesperson Code Filter';
            TableRelation = "Salesperson/Purchaser";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Salesperson Code Filter.';
        }
        field(16; "Shipping Agent Code Filter"; Text[50])
        {
            Caption = 'Shipping Agent Code Filter';
            TableRelation = "Shipping Agent";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Shipping Agent Code Filter.';
        }
        field(17; "Shipment Method Filter"; Text[50])
        {
            Caption = 'Shipment Method Code Filter';
            TableRelation = "Shipment Method";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Shipment Method Filter.';
        }
        field(18; "Currency Code Filter"; Text[50])
        {
            Caption = 'Currency Code Filter';
            TableRelation = Currency;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Currency Code Filter.';
        }
        field(19; "Ship-to Country Code Filter"; Text[50])
        {
            Caption = 'Ship-to Country/Region Code Filter';
            TableRelation = "Country/Region";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Ship-to Country Code Filter.';
        }
        field(20; "Order Priority Filter"; Text[10])
        {
            Caption = 'Order Priority Filter';
            ToolTip = 'Specifies the Order Priority Filter.';
            trigger OnValidate()
            var
                TestInt_L: Integer;
                CheckText_L: Text;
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
            Caption = 'Interval';
            InitValue = Daily;
            OptionCaption = 'Daily,Weekly,Decade,Monthly';
            OptionMembers = Daily,Weekly,Decade,Monthly;
            ToolTip = 'Specifies the Interval.';
            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(101; "Special Day"; Option)
        {
            Caption = 'Spezial Day';
            OptionCaption = '1.,2.,3.,4.,5.,6.,7.,8.,9.,10.,11.,12.,13.,14.,15.,16.,17.,18.,19.,20.,21.,22.,23.,24.,25.,26.,27.,28.,29.,30.,31.';
            OptionMembers = "1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30","31";
            ToolTip = 'Specifies the Special Day.';
            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(102; "Monthly Interval"; Option)
        {
            Caption = 'Monthly Interval';
            OptionCaption = 'First Day,Last Day,Special Day,Mid and end of month';
            OptionMembers = "First Day","Last Day","Special Day",MidEndMonth;
            ToolTip = 'Specifies the Monthly Interval.';
            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(103; NextDocumentDate; Date)
        {
            Caption = 'Next Document Date';
            Editable = false;
            ToolTip = 'Specifies the NextDocumentDate.';
        }
        field(104; Monday; Boolean)
        {
            Caption = 'Monday';
            ToolTip = 'Specifies the Monday.';
            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(105; Tuesday; Boolean)
        {
            Caption = 'Tuesday';
            ToolTip = 'Specifies the Tuesday.';
            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(106; Wednesday; Boolean)
        {
            Caption = 'Wednesday';
            ToolTip = 'Specifies the Wednesday.';
            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(107; Thursday; Boolean)
        {
            Caption = 'Thursday';
            ToolTip = 'Specifies the Thursday.';
            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(108; Friday; Boolean)
        {
            Caption = 'Friday';
            ToolTip = 'Specifies the Friday.';
            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(109; Saturday; Boolean)
        {
            Caption = 'Saturday';
            ToolTip = 'Specifies the Saturday.';
            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(110; Sunday; Boolean)
        {
            Caption = 'Sunday';
            ToolTip = 'Specifies the Sunday.';
            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(111; Type; Option)
        {
            Caption = 'Type';
            InitValue = Customer;
            OptionCaption = 'Customer,Template';
            OptionMembers = Customer,Template;
        }
        field(112; "Create Whse.Ship for till %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Create Whse.Ship for till %';
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies if create Whse.Ship for till %.';
            ObsoleteState = Pending;
            ObsoleteReason = '#48866 Pending removal - confusing field name, will be moved to "Create Whse.Ship start at %", will be removed in version 30.0.';
            ObsoleteTag = '28.0';

            trigger OnValidate()
            begin
                "Create Whse.Ship start at %" := "Create Whse.Ship for till %";
            end;
        }
        field(120; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies the Active.';
            trigger OnValidate()
            begin
                CalcDates(Rec, WorkDate(), NextDocumentDate);
            end;
        }
        field(121; "Processing Type"; Option)
        {
            Caption = 'Processing Type';
            OptionCaption = 'Allocation Proposal,Alloc. Prop.  Create Whse. Shipments,Alloc. Prop. and Create and Release Whse. Shipments';
            OptionMembers = "Allocation Proposal","Alloc. Prop. and Create Whse. Shipments","Alloc. Prop. and Create and Release Whse. Shipments";
            ToolTip = 'Specifies the Processing Type.';
        }
        field(122; Sequence; Integer)
        {

            Caption = 'Sequence';
            MinValue = 0;
            ToolTip = 'Specifies the order in which active batch setups are executed.';
        }
        field(123; "Create Whse.Ship start at %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Create Whse.Ship start at %';
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the minimum percentage of the outstanding quantity that must be available for shipment before warehouse shipment documents are created.';
        }
        field(124; "Threshold Value"; Decimal)
        {
            BlankZero = true;
            Caption = 'Threshold Value';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the threshold value for delivery accuracy used during picking proposal batch processing.';

            trigger OnValidate()
            begin
                if "Threshold Value" = 0 then
                    "Use Threshold Value" := false;
            end;
        }
        field(125; "Use Threshold Value"; Boolean)
        {
            Caption = 'Use Threshold Value';
            ToolTip = 'Specifies whether the threshold value should be used for picking proposal batch processing.';

            trigger OnValidate()
            var
                ThresholdValueRequiredErr: Label 'Threshold Value must be filled when Use Threshold Value is enabled.';
            begin
                if "Use Threshold Value" and ("Threshold Value" = 0) then
                    Error(ThresholdValueRequiredErr);
            end;
        }
        field(200; "Last Executing"; DateTime)
        {
            Caption = 'Last executing';
            ToolTip = 'Specifies the Last Executing.';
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

    procedure SetDocumentDate(var PickingProposalBatchSetup_PT: Record "BET FN Picking Prpsl Bat Setup")
    begin
        CalcDates(PickingProposalBatchSetup_PT, WorkDate(), PickingProposalBatchSetup_PT.NextDocumentDate);
        PickingProposalBatchSetup_PT.Modify(false);
    end;

    procedure IncreaseDocumentDate(var PickingProposalBatchSetup_PT: Record "BET FN Picking Prpsl Bat Setup")
    begin
        CalcDates(PickingProposalBatchSetup_PT, PickingProposalBatchSetup_PT.NextDocumentDate + 1, PickingProposalBatchSetup_PT.NextDocumentDate);
        PickingProposalBatchSetup_PT.Modify(false);
    end;

    procedure CalcDates(PickingProposalBatchSetup_PT: Record "BET FN Picking Prpsl Bat Setup"; Date_P: Date; var NextDocDate_P: Date): Date
    var
        Day_L: Integer;
        UnknownIntervalErr: Label 'Unknown Interval';
        Calctext_L: Text[250];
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

