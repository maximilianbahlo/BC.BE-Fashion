/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138645 "BET FN Planning Doc Lvl Buf"
{
    Caption = 'Planning Document Level Buffer';
    DrillDownPageId = "BET FN Planning Doc Lvl Buf";
    LookupPageId = "BET FN Planning Doc Lvl Buf";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Planning Document No."; Code[20])
        {
            Caption = 'Planning Document No.';
            TableRelation = "BET FN Planning Document";
            ToolTip = 'Specifies the Planning Document No.';
        }
        field(2; "Planning Document Level"; Integer)
        {
            Caption = 'Planning Document Level';
            ToolTip = 'Specifies the Planning Document Level.';
        }
        field(1000; "Index Code"; Code[20])
        {
            Caption = 'Index Code';
            ToolTip = 'Specifies the Index Code.';
        }
        field(1001; "Index Description"; Text[50])
        {
            Caption = 'Index Description';
            ToolTip = 'Specifies the Index Description.';
        }
        field(1003; Percentage; Decimal)
        {
            Caption = 'Percentage';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1007; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies the Active.';
        }
        field(1008; Weight; Decimal)
        {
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
            Caption = 'Dummy';
            ToolTip = 'Specifies the Dummy.';
        }
    }

    keys
    {
#pragma warning disable AL0432
        key(Key1; "Planning Document No.", "Planning Document Level", "Index Code")
        {
            Clustered = true;
            MaintainSiftIndex = false;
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

    /// <summary>
    /// CheckPercentage.
    /// </summary>
    /// <param name="UseRecWeight_P">Boolean.</param>
    [Obsolete('Pending removal', '22.3')]
    procedure CheckPercentage(UseRecWeight_P: Boolean)
    var
        LevelBuffer_LT: Record "BET FN Planning Doc Lvl Buf";
        PercentTotal_L: Decimal;
        WeightTotal_L: Decimal;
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

