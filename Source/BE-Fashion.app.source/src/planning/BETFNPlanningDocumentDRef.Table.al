/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138647 "BET FN Planning Document D Ref"
{
    Caption = 'Planning Doc. Date Reference';
    DrillDownPageID = "BET FN Planning Document D Ref";
    LookupPageID = "BET FN Planning Document D Ref";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Planning Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Document No.';
            NotBlank = true;
            TableRelation = "BET FN Planning Document";
        }
        field(2; Date; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(3; "Reference Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Reference Date';
        }
        field(1003; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Percentage';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1005; Weight; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Weight';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';

            trigger OnValidate()
            begin
#pragma warning disable AL0432
                CheckPercentage();
#pragma warning restore AL0432
            end;
        }
    }

    keys
    {
        key(Key1; "Planning Document No.", Date)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    [Obsolete('Pending removal', '22.3')]
    procedure CheckPercentage()
    var
        PlanDocDateRef_LT: Record "BET FN Planning Document D Ref";
        WeightTotal_L: Decimal;
        PercentTotal_L: Decimal;
    begin
        PlanDocDateRef_LT.Reset();
        PlanDocDateRef_LT.SetRange("Planning Document No.", "Planning Document No.");
        PlanDocDateRef_LT.SetFilter(Date, '<>%1', Date);

        WeightTotal_L := 0;

        if PlanDocDateRef_LT.Find('-') then
            repeat
                WeightTotal_L += PlanDocDateRef_LT.Weight;
            until PlanDocDateRef_LT.Next() = 0;
        WeightTotal_L += Weight;

        PercentTotal_L := 0;

        if PlanDocDateRef_LT.Find('-') then
            repeat
                if WeightTotal_L = 0 then
                    PlanDocDateRef_LT.Percentage := 0
                else
                    PlanDocDateRef_LT.Percentage := PlanDocDateRef_LT.Weight / WeightTotal_L * 100;
                PlanDocDateRef_LT.Modify();
                PercentTotal_L += PlanDocDateRef_LT.Percentage;
            until PlanDocDateRef_LT.Next() = 0;

        if (WeightTotal_L + Weight) = 0 then
            Percentage := 0
        else
            Percentage := 100 - PercentTotal_L;
    end;
}

