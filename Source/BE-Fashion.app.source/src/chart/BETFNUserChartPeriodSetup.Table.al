/// <summary>
/// [chart]
/// Modules: 
/// </summary>
table 5407512 "BET FN User Chart Period Setup"
{
    // BEDAV FD 16.03.16 New object to manage selected chart periods by user

    Caption = 'User Chart Period Setup';
    LookupPageID = "Account Schedule Chart List";

    fields
    {
        field(1; "User ID"; Text[132])
        {
            DataClassification = CustomerContent;
            Caption = 'User ID';
            Editable = false;
        }
        field(31; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';

            trigger OnValidate()
            begin
                TestField("Start Date");
            end;
        }
        field(41; "Period Length"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Period Length';
            OptionCaption = 'Day,Week,Month,Quarter,Year';
            OptionMembers = Day,Week,Month,Quarter,Year;
        }
    }

    keys
    {
        key(Key1; "User ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure SetPeriod(Which_P: Option " ",Next,Previous)
    var
        BusinessChartBuffer_LT: Record "Business Chart Buffer";
    begin
        if Which_P = Which_P::" " then
            exit;

        Get(UserId());
        BusinessChartBuffer_LT."Period Length" := "Period Length";
        case Which_P of
            Which_P::Previous:
                "Start Date" := CalcDate('<-1D>', BusinessChartBuffer_LT.CalcFromDate("Start Date"));
            Which_P::Next:
                "Start Date" := CalcDate('<1D>', BusinessChartBuffer_LT.CalcToDate("Start Date"));
        end;
        Modify();
    end;

    [Scope('OnPrem')]
    procedure SetPeriodLength(PeriodLength_P: Option)
    begin
        Get(UserId());
        "Period Length" := PeriodLength_P;
        Modify(true);
    end;
}

