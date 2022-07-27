/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
table 5407653 "BET FN Logistic Correction Hdr"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna MTH 15.08.18 div. Optimierungen #1186
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 2 No. Series
    // beterna THK 05.05.20 - Validierung in "Location Code" gekürzt - stellplatzgeführte Lagerorte möglich

    Caption = 'Logistic Correction Header';
    DrillDownPageID = "BET FN Logistic Corrections";
    LookupPageID = "BET FN Logistic Corrections";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            var
                NoSeriesMgt_LC: Codeunit NoSeriesManagement;
            begin
                FashionSetup_GT.Get();
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.TestField("Logistic Corr. Nos.");
                    NoSeriesMgt_LC.TestManual(FashionSetup_GT."Logistic Corr. Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;

            trigger OnValidate()
            var
                Location_LT: Record Location;
            begin
                if (xRec."Location Code" <> "Location Code") then
                    UpdateLines(FieldCaption("Location Code"), CurrFieldNo <> 0);

            end;
        }
        field(5; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';

            trigger OnValidate()
            begin
                UpdateLines(FieldCaption("Posting Date"), false);
            end;
        }
        field(6; "Entry Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry Type';
            OptionCaption = 'Positive Adjmt.,Negative Adjmt.';
            OptionMembers = "Positive Adjmt.","Negative Adjmt.";

            trigger OnValidate()
            begin
                UpdateLines(FieldCaption("Entry Type"), false);
            end;
        }
        field(7; "Document Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Date';
        }
        field(8; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(9; "Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
        }
        field(10; "Created by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Errichtet von';
        }
        field(11; "Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Reason Code';
            TableRelation = "Reason Code";

            trigger OnValidate()
            begin
                UpdateLines(FieldCaption("Reason Code"), CurrFieldNo <> 0);
            end;
        }
        field(12; "Gen. Bus. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Business Posting Group";
        }
        field(13; "Dimension Set ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDocDim();
            end;
        }
        field(14; "Shortcut Dimension 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
            end;
        }
        field(15; "Shortcut Dimension 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
            end;
        }
        field(50; "Qty. Positive Adjustment"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Logistic Correction Ln".Quantity WHERE("Document No." = FIELD("No."),
                                                                         "Entry Type" = CONST("Positive Adjmt.")));
            Caption = 'Qty. Positive Adjustment';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Qty. Negative Adjustment"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Logistic Correction Ln".Quantity WHERE("Document No." = FIELD("No."),
                                                                         "Entry Type" = CONST("Negative Adjmt.")));
            Caption = 'Qty. Negative Adjustment';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(101; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(102; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Type", "Source Subtype", "Source No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
    begin
        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", "No.");
        LogisticCorrectionLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        FashionSetup_GT.Get();
        if "No." = '' then begin
            TestNoSeries();
            NoSeriesMgt_LC.InitSeries(GetNoSeriesCode(), xRec."No. Series", 0D, "No.", "No. Series");
        end;

        "Document Date" := WorkDate();
        "Posting Date" := WorkDate();
        "Creation Date" := WorkDate();
        "Creation Time" := Time();
        "Created by User" := UserId();

        //beterna MTH 15.08.18...
        FashionSetup_GT.TestField("Logistic Corr. Reason Code");
        FashionSetup_GT.TestField("Logistic Corr. PostingGroup");
        //...beterna MTH 15.08.18

        "Reason Code" := FashionSetup_GT."Logistic Corr. Reason Code";
        "Gen. Bus. Posting Group" := FashionSetup_GT."Logistic Corr. PostingGroup";
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        LogisticCorrectionHeader_GT: Record "BET FN Logistic Correction Hdr";

    local procedure TestNoSeries()
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Logistic Corr. Nos.");
    end;

    local procedure GetNoSeriesCode(): Code[20]
    begin
        TestNoSeries();
        exit(FashionSetup_GT."Logistic Corr. Nos.");
    end;

    procedure AssistEdit(OldLogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"): Boolean
    var
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        LogisticCorrectionHeader_GT := Rec;
        TestNoSeries();
        if NoSeriesMgt_LC.SelectSeries(
             GetNoSeriesCode(), OldLogisticCorrectionHeader_PT."No. Series", LogisticCorrectionHeader_GT."No. Series")
        then begin
            NoSeriesMgt_LC.SetSeries(LogisticCorrectionHeader_GT."No.");
            Rec := LogisticCorrectionHeader_GT;
            exit(true);
        end;

    end;

    local procedure UpdateLines(ChangedFieldName_P: Text[100]; AskQuestion_P: Boolean)
    var
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        UpdateLinesQst: Label 'You have changed Field %1.\Update Lines?', Comment = '%1';
    begin
        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", "No.");
        if not LogisticCorrectionLine_LT.IsEmpty() then begin
            if AskQuestion_P then
                if not Confirm(UpdateLinesQst, true, ChangedFieldName_P) then
                    exit;
            case ChangedFieldName_P of
                FieldCaption("Posting Date"):
                    LogisticCorrectionLine_LT.ModifyAll("Posting Date", "Posting Date");
                FieldCaption("Location Code"):
                    LogisticCorrectionLine_LT.ModifyAll("Location Code", "Location Code");
                FieldCaption("Reason Code"):
                    LogisticCorrectionLine_LT.ModifyAll("Reason Code", "Reason Code");
                FieldCaption("Entry Type"):
                    LogisticCorrectionLine_LT.ModifyAll("Entry Type", "Entry Type");
            end;
        end;
    end;

    local procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
        OldDimSetID_L: Integer;
    begin
        OldDimSetID_L := "Dimension Set ID";
        DimMgt_LC.ValidateShortcutDimValues(FieldNumber, ShortcutDimCode, "Dimension Set ID");

        if OldDimSetID_L <> "Dimension Set ID" then begin
            Modify();
            if LinesExist() then
                UpdateAllLineDim("Dimension Set ID", OldDimSetID_L);
        end;
    end;

    procedure ShowDocDim()
    var
        DimMgt_LC: Codeunit DimensionManagement;
        OldDimSetID_L: Integer;
    begin
        OldDimSetID_L := "Dimension Set ID";
        "Dimension Set ID" := DimMgt_LC.EditDimensionSet("Dimension Set ID", StrSubstNo('%1 %2', TableCaption(), "No."),
                                                          "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");

        if OldDimSetID_L <> "Dimension Set ID" then begin
            Modify();
            if LinesExist() then
                UpdateAllLineDim("Dimension Set ID", OldDimSetID_L);
        end;
    end;

    local procedure LinesExist(): Boolean
    var
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
    begin
        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", "No.");
        exit(not LogisticCorrectionLine_LT.IsEmpty());
    end;

    local procedure UpdateAllLineDim(NewParentDimSetID_P: Integer; OldParentDimSetID_P: Integer)
    var
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        DimMgt_LC: Codeunit DimensionManagement;
        NewDimSetID_L: Integer;
        UpdateLinesQst: Label 'You may have changed a dimension.\\Do you want to update the lines?';
    begin
        // Update all lines with changed dimensions.
        if NewParentDimSetID_P = OldParentDimSetID_P then
            exit;

        if not Confirm(UpdateLinesQst) then
            exit;

        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", "No.");
        if LogisticCorrectionLine_LT.FindSet(true, false) then
            repeat
                NewDimSetID_L := DimMgt_LC.GetDeltaDimSetID(LogisticCorrectionLine_LT."Dimension Set ID", NewParentDimSetID_P, OldParentDimSetID_P);
                if LogisticCorrectionLine_LT."Dimension Set ID" <> NewDimSetID_L then begin
                    LogisticCorrectionLine_LT."Dimension Set ID" := NewDimSetID_L;
                    DimMgt_LC.UpdateGlobalDimFromDimSetID(LogisticCorrectionLine_LT."Dimension Set ID",
                                                          LogisticCorrectionLine_LT."Shortcut Dimension 1 Code",
                                                          LogisticCorrectionLine_LT."Shortcut Dimension 2 Code");
                    LogisticCorrectionLine_LT.Modify();
                end;
            until LogisticCorrectionLine_LT.Next() = 0;
    end;
}

