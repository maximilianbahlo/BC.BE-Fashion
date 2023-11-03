/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
table 5079277 "BET FN Branch Ranking"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Branch Ranking';
    DataCaptionFields = "Code";
    DrillDownPageID = "BET FN Branch Ranking";
    LookupPageID = "BET FN Branch Ranking";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(4; "No. of Branches"; Integer)
        {

            CalcFormula = count("BET FN Branch Ranking Lines" where(Code = field(Code)));
            Caption = 'Nos. Branches';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BranchRankingLines_LT: Record "BET FN Branch Ranking Lines";
    begin
        BranchRankingLines_LT.SetRange(Code, Code);
        BranchRankingLines_LT.DeleteAll();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

