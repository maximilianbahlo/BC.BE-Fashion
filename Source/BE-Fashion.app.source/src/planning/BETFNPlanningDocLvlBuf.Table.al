/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138645 "BET FN Planning Doc Lvl Buf"
{
    Caption = 'Planning Document Level Buffer';
    DrillDownPageID = "BET FN Planning Doc Lvl Buf";
    LookupPageID = "BET FN Planning Doc Lvl Buf";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Planning Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Document No.';
            TableRelation = "BET FN Planning Document";
        }
        field(2; "Planning Document Level"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Document Level';
        }
        field(1000; "Index Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Index Code';
        }
        field(1001; "Index Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Index Description';
        }
        field(1003; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Percentage';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1007; Active; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';
        }
        field(1008; Weight; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Weight';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';

            trigger OnValidate()
            begin
#pragma warning disable AL0432
                CheckPercentage(true);
#pragma warning restore AL0432
            end;
        }
        field(1009; Dummy; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Dummy';
        }
    }

    keys
    {
#pragma warning disable AL0432
        key(Key1; "Planning Document No.", "Planning Document Level", "Index Code")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
            SumIndexFields = Weight;
        }
#pragma warning restore AL0432
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        TestField("Index Code");
    end;

    [Obsolete('Pending removal', '22.3')]
    procedure CheckPercentage(UseRecWeight_P: Boolean)
    var
        LevelBuffer_LT: Record "BET FN Planning Doc Lvl Buf";
        WeightTotal_L: Decimal;
        PercentTotal_L: Decimal;
    begin
        LevelBuffer_LT.Reset();
        LevelBuffer_LT.SetRange("Planning Document No.", "Planning Document No.");
        LevelBuffer_LT.SetRange("Planning Document Level", "Planning Document Level");
        LevelBuffer_LT.SetRange(Active, true);
        LevelBuffer_LT.SetFilter("Index Code", '<>%1', "Index Code");

        WeightTotal_L := 0;

        if LevelBuffer_LT.Find('-') then
            repeat
                WeightTotal_L += LevelBuffer_LT.Weight;
            until LevelBuffer_LT.Next() = 0;

        if UseRecWeight_P then
            WeightTotal_L += Weight;

        PercentTotal_L := 0;

        if LevelBuffer_LT.FindSet() then
            repeat
                if WeightTotal_L = 0 then
                    LevelBuffer_LT.Percentage := 0
                else
                    LevelBuffer_LT.Percentage := LevelBuffer_LT.Weight / WeightTotal_L * 100;
                LevelBuffer_LT.Modify();
                PercentTotal_L += LevelBuffer_LT.Percentage;
            until LevelBuffer_LT.Next() = 0;

        if (WeightTotal_L + Weight) = 0 then
            Percentage := 0
        else
            if Active then
                Percentage := 100 - PercentTotal_L
            else
                Percentage := 0;
        Commit();
        Modify(false);
    end;
}

