/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
table 5594092 "BET FN Deficiency Tmplt Header"
{
    Caption = 'Deficiency Template Header';
    DrillDownPageID = "BET FN Deficiency Tmplt List";
    LookupPageID = "BET FN Deficiency Tmplt List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup.Get();
                    NoSeriesMgt.TestManual(FashionSetup."Deficiency Tmplt Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(6; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(7; "Default Template"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Template';

            trigger OnValidate()
            var
                BETFNDeficiencyTmpltHeader: Record "BET FN Deficiency Tmplt Header";
                DefaultTemplateAlreadyDefinedErr: Label 'A default template has already been defined.';
            begin
                if "Default Template" then begin
                    BETFNDeficiencyTmpltHeader.Reset();
                    BETFNDeficiencyTmpltHeader.SetRange("Default Template", true);
                    BETFNDeficiencyTmpltHeader.SetFilter("No.", '<>%1', "No.");
                    if not BETFNDeficiencyTmpltHeader.IsEmpty() then
                        Error(DefaultTemplateAlreadyDefinedErr);
                end;
            end;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNDeficiencyTmpltLine: Record "BET FN Deficiency Tmplt Line";
    begin
        BETFNDeficiencyTmpltLine.Reset();
        BETFNDeficiencyTmpltLine.SetRange("Document No.", "No.");
        BETFNDeficiencyTmpltLine.DeleteAll();
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            FashionSetup.Get();
            FashionSetup.TestField("Deficiency Tmplt Nos.");
            NoSeriesMgt.InitSeries(FashionSetup."Deficiency Tmplt Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;
    end;

    var
        FashionSetup: Record "BET FN Fashion Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;

    procedure AssistEdit(): Boolean
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Deficiency Tmplt Nos.");
        if NoSeriesMgt.SelectSeries(FashionSetup."Deficiency Tmplt Nos.", xRec."No. Series", "No. Series") then begin
            NoSeriesMgt.SetSeries("No.");
            exit(true);
        end;
    end;
}

