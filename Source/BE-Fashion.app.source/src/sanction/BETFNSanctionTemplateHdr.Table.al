/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
table 5407667 "BET FN Sanction Template Hdr"
{
    Caption = 'Sanction Template Header';
    DrillDownPageID = "BET FN Sanction Template List";
    LookupPageID = "BET FN Sanction Template List";
    ObsoleteState = Pending;
    ObsoleteReason = '#18560 Pending removal - table will be replaced by new table BET FN Deficiency Tmplt Header';
    ObsoleteTag = '20.2';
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
                    FashionSetup_GT.Get();
                    NoSeriesMgt_GC.TestManual(FashionSetup_GT."Sanction Templ. Nos.");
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
                SanctionTemplateHeader_LT: Record "BET FN Sanction Template Hdr";
                DefaultTemplateAlreadyDefinedErr: Label 'Es wurde bereits eine Standardvorlage definiert.';
            begin
                if "Default Template" then begin
                    SanctionTemplateHeader_LT.Reset();
                    SanctionTemplateHeader_LT.SetRange("Default Template", true);
                    SanctionTemplateHeader_LT.SetFilter("No.", '<>%1', "No.");
                    if not SanctionTemplateHeader_LT.IsEmpty() then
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
        SanctTemplLine_LT: Record "BET FN Sanction Template Line";
    begin
        SanctTemplLine_LT.Reset();
        SanctTemplLine_LT.SetRange("Document No.", "No.");
        SanctTemplLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Sanction Templ. Nos.");
            NoSeriesMgt_GC.InitSeries(FashionSetup_GT."Sanction Templ. Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;

    procedure AssistEdit(): Boolean
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Sanction Templ. Nos.");
        if NoSeriesMgt_GC.SelectSeries(FashionSetup_GT."Sanction Templ. Nos.", xRec."No. Series", "No. Series") then begin
            NoSeriesMgt_GC.SetSeries("No.");
            exit(true);
        end;
    end;
}

