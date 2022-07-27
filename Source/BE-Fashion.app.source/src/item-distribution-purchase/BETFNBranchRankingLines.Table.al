/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
table 5079278 "BET FN Branch Ranking Lines"
{
    Caption = 'Branch Ranking Lines';
    DataCaptionFields = "Code";
    DrillDownPageID = "BET FN Branch Ranking Lines";
    LookupPageID = "BET FN Branch Ranking Lines";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(3; Ranking; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ranking';

            trigger OnValidate()
            begin
                CalculatePercent();
            end;
        }
        field(4; "Share %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Share %';
            DecimalPlaces = 5 : 5;
            Editable = false;
        }
        field(5; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(6; Category; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Category';
            OptionCaption = ' ,F,A,B,L,E,D';
            OptionMembers = " ",F,A,B,L,E,D;
        }
        field(7; "Direct Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Shipment';
            Description = 'Feld für die Verteilung';
        }
        field(8; "Last Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Document No.';
        }
        field(9; Name; Text[100])
        {

            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
        }
        field(100; "Location Active"; Boolean)
        {

            CalcFormula = Lookup(Location."BET FN Active" WHERE(Code = FIELD("Location Code")));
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

    procedure CalculatePercent()
    var
        BranchRankingLines_LT: Record "BET FN Branch Ranking Lines";
        RankTotal_L: Decimal;
        PercTotal_L: Decimal;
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

