/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
table 5079278 "BET FN Branch Ranking Lines"
{
    Caption = 'Branch Ranking Lines';
    DataCaptionFields = "Code";
    DrillDownPageId = "BET FN Branch Ranking Lines";
    LookupPageId = "BET FN Branch Ranking Lines";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(3; Ranking; Decimal)
        {
            Caption = 'Ranking';

            trigger OnValidate()
            begin
                CalculatePercent();
            end;
        }
        field(4; "Share %"; Decimal)
        {
            Caption = 'Share %';
            DecimalPlaces = 5 : 5;
            Editable = false;
        }
        field(5; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(6; Category; Option)
        {
            Caption = 'Category';
            OptionCaption = ' ,F,A,B,L,E,D';
            OptionMembers = " ",F,A,B,L,E,D;
        }
        field(7; "Direct Shipment"; Boolean)
        {
            Caption = 'Direct Shipment';
            Description = 'Feld für die Verteilung';
        }
        field(8; "Last Document No."; Code[20])
        {
            Caption = 'Last Document No.';
        }
        field(9; Name; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; Sequence; Integer)
        {
            Caption = 'Sequence';
        }
        field(100; "Location Active"; Boolean)
        {

            CalcFormula = lookup(Location."BET FN Active" where(Code = field("Location Code")));
            Caption = 'Location Activ';
            Description = 'MTH 29.06.15';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Code", "Location Code")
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

    /// <summary>
    /// CalculatePercent.
    /// </summary>
    procedure CalculatePercent()
    var
        BranchRankingLines_LT: Record "BET FN Branch Ranking Lines";
        PercTotal_L: Decimal;
        RankTotal_L: Decimal;
    begin
        BranchRankingLines_LT.Reset();
        BranchRankingLines_LT.SetRange(Code, Code);
        BranchRankingLines_LT.SetFilter("Location Code", '<>%1', "Location Code");
        RankTotal_L := 0;
        if BranchRankingLines_LT.Find('-') then
            repeat
                RankTotal_L := RankTotal_L + BranchRankingLines_LT.Ranking;
            until BranchRankingLines_LT.Next() = 0;
        RankTotal_L := RankTotal_L + Ranking;
        PercTotal_L := 0;
        if BranchRankingLines_LT.Find('-') then
            repeat
                if RankTotal_L = 0 then
                    BranchRankingLines_LT."Share %" := 0
                else
                    BranchRankingLines_LT."Share %" := BranchRankingLines_LT.Ranking / RankTotal_L * 100;
                BranchRankingLines_LT.Modify();
                PercTotal_L := PercTotal_L + BranchRankingLines_LT."Share %";
            until BranchRankingLines_LT.Next() = 0;
        if (RankTotal_L + Ranking) = 0 then
            "Share %" := 0
        else
            "Share %" := 100 - PercTotal_L;
    end;
}

