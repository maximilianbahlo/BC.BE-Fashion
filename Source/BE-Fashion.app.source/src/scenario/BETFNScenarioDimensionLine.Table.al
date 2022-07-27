/// <summary>
/// [scenario]
/// Modules: 
/// </summary>
table 5138658 "BET FN Scenario Dimension Line"
{
    Caption = 'Scenario Dimension Line';
    DrillDownPageID = "BET FN Scenario Dimension Line";
    LookupPageID = "BET FN Scenario Dimension Line";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Scenario Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Scenario Code';
            Description = 'Szenario';
        }
        field(2; "Dimension Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Dimension Code';
            Description = 'Dimension';
        }
        field(3; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(4; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(5; Active; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';

            trigger OnValidate()
            var
                ScenarioDimension_LT: Record "BET FN Scenario Dimension";
            begin
                ScenarioDimension_LT.Reset();
                if ScenarioDimension_LT.Get("Scenario Code", "Dimension Code") then
                    if ScenarioDimension_LT.Dateline then begin
                        Active := xRec.Active;
                        exit;
                    end;

                if not Active then
                    Percentage := 0;
                CalcPercentage();
            end;
        }
        field(6; "Sorting No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sorting No.';
            Description = 'speziell für Monate, da Datum in Codefeld';
        }
        field(10; Weight; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Weight';

            trigger OnValidate()
            begin
                if Active then
                    CalcPercentage();
            end;
        }
        field(11; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Percentage';
        }
        field(12; "Avg. Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Avg. Price';
            Description = 'für Ermittlung v. Mengen';
        }
    }

    keys
    {
        key(Key1; "Scenario Code", "Dimension Code", "Code")
        {
            Clustered = true;
            SumIndexFields = Percentage;
        }
        key(Key2; Active)
        {
            SumIndexFields = Percentage, Weight;
        }
        key(Key3; "Sorting No.")
        {
        }
    }

    fieldgroups
    {
    }

    procedure CalcPercentage()
    var
        ScenarioDimLine_LT: Record "BET FN Scenario Dimension Line";
        WeightTotal_L: Decimal;
        PercentTotal_L: Decimal;
    begin
        ScenarioDimLine_LT.Reset();
        ScenarioDimLine_LT.SetRange("Scenario Code", "Scenario Code");
        ScenarioDimLine_LT.SetRange("Dimension Code", "Dimension Code");
        ScenarioDimLine_LT.SetRange(Active, true);
        ScenarioDimLine_LT.SetFilter(Code, '<>%1', Code);

        WeightTotal_L := 0;

        if ScenarioDimLine_LT.Find('-') then
            repeat
                WeightTotal_L += ScenarioDimLine_LT.Weight;
            until ScenarioDimLine_LT.Next() = 0;
        if Active then
            WeightTotal_L += Weight;

        PercentTotal_L := 0;

        if ScenarioDimLine_LT.Find('-') then
            repeat
                if WeightTotal_L = 0 then
                    ScenarioDimLine_LT.Percentage := 0
                else
                    ScenarioDimLine_LT.Percentage := ScenarioDimLine_LT.Weight / WeightTotal_L * 100;
                ScenarioDimLine_LT.Modify();
                PercentTotal_L += ScenarioDimLine_LT.Percentage;
            until ScenarioDimLine_LT.Next() = 0;

        if (WeightTotal_L + Weight) = 0 then
            Percentage := 0
        else
            Percentage := 100 - PercentTotal_L;
    end;
}

