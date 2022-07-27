/// <summary>
/// [analysis-view]
/// Modules: 
/// </summary>
table 5079340 "BET FN Fashion Analy View Ent"
{
    Caption = 'Analysis View Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Analysis View Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Analysis View Code';
            NotBlank = true;
            TableRelation = "BET FN Fashion Analysis View".Code;
        }
        field(3; "Item Entry Type"; Code[40])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Entry Type';
            TableRelation = "BET FN Fashion Ansis View Txt"."Item Analysis View Code";
        }
        field(4; "Dimension 1 Value Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = GetCaptionClass(1);
            Caption = 'Dimension 1 Value Code';
        }
        field(5; "Dimension 2 Value Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = GetCaptionClass(2);
            Caption = 'Dimension 2 Value Code';
        }
        field(6; "Dimension 3 Value Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = GetCaptionClass(3);
            Caption = 'Dimension 3 Value Code';
        }
        field(7; "Dimension 4 Value Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = GetCaptionClass(4);
            Caption = 'Dimension 4 Value Code';
        }
        field(8; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(9; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(10; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Amount';
        }
    }

    keys
    {
        key(Key1; "Analysis View Code", "Item Entry Type", "Dimension 1 Value Code", "Dimension 2 Value Code", "Dimension 3 Value Code", "Dimension 4 Value Code", "Posting Date", "Entry No.")
        {
            Clustered = true;
            SumIndexFields = Amount;
        }
    }

    fieldgroups
    {
    }

    var
        AnalysisView_GT: Record "BET FN Fashion Analysis View";

    procedure GetCaptionClass(AnalysisViewDimType_P: Integer): Text[250]
    var
        Dimension1ValueCodeTxt: Label '1,5,,Dimension 1 Value Code';
        Dimension2ValueCodeTxt: Label '1,5,,Dimension 2 Value Code';
        Dimension3ValueCodeTxt: Label '1,5,,Dimension 3 Value Code';
        Dimension4ValueCodeTxt: Label '1,5,,Dimension 4 Value Code';
    begin
        if AnalysisView_GT.Code <> "Analysis View Code" then
            AnalysisView_GT.Get("Analysis View Code");
        case AnalysisViewDimType_P of
            1:
                begin
                    if AnalysisView_GT."Dimension 1 Code" <> '' then
                        exit('1,5,' + AnalysisView_GT."Dimension 1 Code")
                    else
                        exit(Dimension1ValueCodeTxt);
                end;
            2:
                begin
                    if AnalysisView_GT."Dimension 2 Code" <> '' then
                        exit('1,5,' + AnalysisView_GT."Dimension 2 Code")
                    else
                        exit(Dimension2ValueCodeTxt);
                end;
            3:
                begin
                    if AnalysisView_GT."Dimension 3 Code" <> '' then
                        exit('1,5,' + AnalysisView_GT."Dimension 3 Code")
                    else
                        exit(Dimension3ValueCodeTxt);
                end;
            4:
                begin
                    if AnalysisView_GT."Dimension 4 Code" <> '' then
                        exit('1,5,' + AnalysisView_GT."Dimension 4 Code")
                    else
                        exit(Dimension4ValueCodeTxt);
                end;
        end;
    end;
}

