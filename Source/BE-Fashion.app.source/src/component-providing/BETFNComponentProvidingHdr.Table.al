/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407832 "BET FN Component Providing Hdr"
{
    // beterna MTH 25.07.18 erstellt für Komponentenbeistellung (KBS)

    Caption = 'Component Providing Header';
    DrillDownPageID = "BET FN Component Providing Lt";
    LookupPageID = "BET FN Component Providing Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Description = 'PK';

            trigger OnValidate()
            var
                NoSeriesManagement_LC: Codeunit NoSeriesManagement;
            begin
                if "No." <> xRec."No." then begin
                    NoSeriesManagement_LC.TestManual(GetNoSeriesCode());
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;

            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
            begin
                TestField("Providing Registered", false);

                if "Vendor No." <> xRec."Vendor No." then
                    ErrorIfLinesExists(FieldCaption("Vendor No."));

                if "Vendor No." <> '' then begin
                    Vendor_LT.Get("Vendor No.");
                    Vendor_LT.TestField("BET FN Prodctn Comp Loc Code");
                    "Vendor Component Location Code" := Vendor_LT."BET FN Prodctn Comp Loc Code";
                end else begin
                    "Vendor Component Location Code" := '';
                end;
            end;
        }
        field(11; "Vendor Component Location Code"; Code[10])
        {

            Caption = 'Vendor Component Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(21; "Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date';

            trigger OnValidate()
            begin
                TestField("Providing Registered", false);

                if "Initial Shipment Date" = 0D then
                    "Initial Shipment Date" := "Shipment Date";
            end;
        }
        field(22; "Initial Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Initial Shipment Date';
        }
        field(50; "Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(200; "Providing Registered"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Providing Registered';

            trigger OnValidate()
            var
                ComponentProvidingLine_LT: Record "BET FN Component Providing Ln";
            begin
                ComponentProvidingLine_LT.Reset();
                ComponentProvidingLine_LT.SetRange("Document No.", "No.");
                ComponentProvidingLine_LT.ModifyAll("Providing Registered", "Providing Registered");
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
        ComponentProvidingLine_LT: Record "BET FN Component Providing Ln";
    begin
        TestField("Providing Registered", false);

        ComponentProvidingLine_LT.Reset();
        ComponentProvidingLine_LT.SetRange("Document No.", "No.");
        if not ComponentProvidingLine_LT.IsEmpty() then
            ComponentProvidingLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            TestNoSeries();
            NoSeriesManagement_LC.InitSeries(GetNoSeriesCode(), xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
    end;

    procedure AssistEdit(): Boolean
    var
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        TestNoSeries();
        if NoSeriesMgt_LC.SelectSeries(GetNoSeriesCode(), xRec."No. Series", "No. Series") then begin
            NoSeriesMgt_LC.SetSeries("No.");
            exit(true);
        end;
    end;

    local procedure TestNoSeries(): Boolean
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
    begin
        ProvidingSetup_LT.Get();
        ProvidingSetup_LT.TestField("Component Providing Nos.");
    end;

    local procedure GetNoSeriesCode(): Code[10]
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
    begin
        ProvidingSetup_LT.Get();
        exit(ProvidingSetup_LT."Component Providing Nos.");
    end;

    local procedure ErrorIfLinesExists(ChangedFieldName_P: Text[100])
    var
        ComponentProvidingLine_LT: Record "BET FN Component Providing Ln";
        LinesAlreadyExistingErr: Label 'You must not change %1. Lines already existing.', Comment = '%1';
    begin
        ComponentProvidingLine_LT.Reset();
        ComponentProvidingLine_LT.SetRange("Document No.", "No.");
        if not ComponentProvidingLine_LT.IsEmpty() then
            Error(LinesAlreadyExistingErr, ChangedFieldName_P);
    end;
}

