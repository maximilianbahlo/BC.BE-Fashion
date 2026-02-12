/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
table 5594092 "BET FN Deficiency Tmplt Header"
{
    Caption = 'Deficiency Template Header';
    DrillDownPageId = "BET FN Deficiency Tmplt List";
    LookupPageId = "BET FN Deficiency Tmplt List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Deficiency Tmplt Header" = r,
                      tabledata "BET FN Deficiency Tmplt Line" = rd,
                      tabledata "BET FN Fashion Setup" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup.Get();
                    NoSeries.TestManual(FashionSetup."Deficiency Tmplt Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(7; "Default Template"; Boolean)
        {
            Caption = 'Default Template';
            ToolTip = 'Specifies the Default Template.';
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
            if NoSeries.AreRelated(FashionSetup."Deficiency Tmplt Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup."Deficiency Tmplt Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    var
        FashionSetup: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(): Boolean
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Deficiency Tmplt Nos.");
        if NoSeries.LookupRelatedNoSeries(FashionSetup."Deficiency Tmplt Nos.", xRec."No. Series", "No. Series") then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;
}

