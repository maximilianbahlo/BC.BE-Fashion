/// <summary>
/// [chart]
/// Modules: 
/// </summary>
table 5407512 "BET FN User Chart Period Setup"
{
    Access = Public;

    Caption = 'User Chart Period Setup';
    DataClassification = CustomerContent;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Business Chart Buffer" = r;

    fields
    {
        field(1; "User ID"; Text[132])
        {
            Caption = 'User ID';
            Editable = false;
            NotBlank = true;
        }
        field(31; "Start Date"; Date)
        {
            Caption = 'Start Date';

            trigger OnValidate()
            begin
                TestField("Start Date");
            end;
        }
        field(41; "Period Length"; Option)
        {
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

    procedure SetPeriodLength(PeriodLength_P: Option)
    begin
        Get(UserId());
        "Period Length" := PeriodLength_P;
        Modify(true);
    end;
}

