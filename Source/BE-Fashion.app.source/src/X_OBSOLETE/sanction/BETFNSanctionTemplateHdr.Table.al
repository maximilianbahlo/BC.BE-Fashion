/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
table 5407667 "BET FN Sanction Template Hdr"
{
    Caption = 'Sanction Template Header';
    // DrillDownPageID = "BET FN Sanction Template List";
    // LookupPageID = "BET FN Sanction Template List";
    ObsoleteState = Removed;
    ObsoleteReason = 'Removed';
    ObsoleteTag = '23.0';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeries.TestManual(FashionSetup_GT."Sanction Templ. Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(7; "Default Template"; Boolean)
        {
            Caption = 'Default Template';

            // trigger OnValidate()
            // var
            //     SanctionTemplateHeader_LT: Record "BET FN Sanction Template Hdr";
            //     DefaultTemplateAlreadyDefinedErr: Label 'Es wurde bereits eine Standardvorlage definiert.';
            // begin
            //     if "Default Template" then begin
            //         SanctionTemplateHeader_LT.Reset();
            //         SanctionTemplateHeader_LT.SetRange("Default Template", true);
            //         SanctionTemplateHeader_LT.SetFilter("No.", '<>%1', "No.");
            //         if not SanctionTemplateHeader_LT.IsEmpty() then
            //             Error(DefaultTemplateAlreadyDefinedErr);
            //     end;
            // end;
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
            if NoSeries.AreRelated(FashionSetup_GT."Sanction Templ. Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Sanction Templ. Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(): Boolean
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Sanction Templ. Nos.");
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT."Sanction Templ. Nos.", xRec."No. Series", "No. Series") then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;
}

