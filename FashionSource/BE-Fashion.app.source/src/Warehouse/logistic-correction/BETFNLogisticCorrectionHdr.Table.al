/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
table 5407653 "BET FN Logistic Correction Hdr"
{
    Caption = 'Logistic Correction Header';
    DrillDownPageId = "BET FN Logistic Corrections";
    LookupPageId = "BET FN Logistic Corrections";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Logistic Correction Ln" = rmd;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            var
                NoSeries: Codeunit "No. Series";
            begin
                FashionSetup_GT.Get();
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.TestField("Logistic Corr. Nos.");
                    NoSeries.TestManual(FashionSetup_GT."Logistic Corr. Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
            trigger OnValidate()
            var
                BETFNLogisticCorrectionMgt: Codeunit "BET FN Logistic Correction Mgt";
            begin
                if (xRec."Location Code" <> "Location Code") then begin
                    CheckTrackingContextChange(FieldCaption("Location Code"));
                    UpdateLines(FieldCaption("Location Code"), CurrFieldNo <> 0);
                    BETFNLogisticCorrectionMgt.AssignShadowStockPostingGroups(Rec);
                end;
            end;
        }
        field(5; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
            trigger OnValidate()
            begin
                UpdateLines(FieldCaption("Posting Date"), false);
            end;
        }
        field(6; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            OptionCaption = 'Positive Adjmt.,Negative Adjmt.';
            OptionMembers = "Positive Adjmt.","Negative Adjmt.";
            ToolTip = 'Specifies the Entry Type.';
            trigger OnValidate()
            var
                BETFNLogisticCorrectionMgt: Codeunit "BET FN Logistic Correction Mgt";
            begin
                if "Entry Type" <> xRec."Entry Type" then
                    CheckTrackingContextChange(FieldCaption("Entry Type"));
                UpdateLines(FieldCaption("Entry Type"), false);
                BETFNLogisticCorrectionMgt.AssignShadowStockPostingGroups(Rec);
            end;
        }
        field(7; "Document Date"; Date)
        {
            Caption = 'Document Date';
            ToolTip = 'Specifies the Document Date.';
        }
        field(8; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(9; "Creation Time"; Time)
        {
            Caption = 'Creation Time';
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Time.';
        }
        field(10; "Created by User"; Code[50])
        {
            Caption = 'Errichtet von';
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creating User.';
        }
        field(11; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Reason Code.';
            trigger OnValidate()
            begin
                UpdateLines(FieldCaption("Reason Code"), CurrFieldNo <> 0);
            end;
        }
        field(12; "Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the General Business Posting Group.';
            trigger OnValidate()
            begin
                UpdateLines(FieldCaption("Gen. Bus. Posting Group"), CurrFieldNo <> 0);
            end;
        }
        field(13; "Dimension Set ID"; Integer)
        {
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
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            ToolTip = 'Specifies the Shortcut Dimension 1 Code.';
            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
            end;
        }
        field(15; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            ToolTip = 'Specifies the Shortcut Dimension 2 Code.';
            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
            end;
        }
        field(50; "Qty. Positive Adjustment"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Logistic Correction Ln".Quantity where("Document No." = field("No."),
                                                                         "Entry Type" = const("Positive Adjmt.")));
            Caption = 'Qty. Positive Adjustment';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the positive adjustment quantity.';
        }
        field(51; "Qty. Negative Adjustment"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Logistic Correction Ln".Quantity where("Document No." = field("No."),
                                                                         "Entry Type" = const("Negative Adjmt.")));
            Caption = 'Qty. Negative Adjustment';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the negative adjustment quantity .';
        }
        field(100; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(101; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(102; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(16; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
            ToolTip = 'Specifies the status of the logistic correction document.';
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
        NoSeries: Codeunit "No. Series";
    begin
        FashionSetup_GT.Get();
        if "No." = '' then begin
            TestNoSeries();
            if NoSeries.AreRelated(GetNoSeriesCode(), xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := GetNoSeriesCode();
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Document Date" := WorkDate();
        "Posting Date" := WorkDate();

        FashionSetup_GT.TestField("Logistic Corr. Reason Code");
        FashionSetup_GT.TestField("Logistic Corr. PostingGroup");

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
        NoSeries: Codeunit "No. Series";
    begin
        LogisticCorrectionHeader_GT := Rec;
        TestNoSeries();
        if NoSeries.LookupRelatedNoSeries(
             GetNoSeriesCode(), OldLogisticCorrectionHeader_PT."No. Series", LogisticCorrectionHeader_GT."No. Series")
        then begin
            Rec := LogisticCorrectionHeader_GT;
            Rec."No." := NoSeries.GetNextNo(LogisticCorrectionHeader_GT."No. Series");
            exit(true);
        end;

    end;

    local procedure CheckTrackingContextChange(ChangedFieldCaption: Text)
    var
        CorrectionLine: Record "BET FN Logistic Correction Ln";
        TrackingContextErr: Label 'Correction %1 contains assigned tracking. Remove or recreate the affected line assignments before changing %2.', Comment = '%1 = correction no., %2 = changed field';
    begin
        CorrectionLine.SetRange("Document No.", "No.");
        CorrectionLine.SetFilter("Serial No.", '<>%1', '');
        if not CorrectionLine.IsEmpty() then
            Error(TrackingContextErr, "No.", ChangedFieldCaption);
        CorrectionLine.SetRange("Serial No.");
        CorrectionLine.SetFilter("Lot No.", '<>%1', '');
        if not CorrectionLine.IsEmpty() then
            Error(TrackingContextErr, "No.", ChangedFieldCaption);
    end;

    local procedure UpdateLines(ChangedFieldName_P: Text; AskQuestion_P: Boolean)
    var
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        ConfirmManagement: Codeunit "Confirm Management";
        UpdateLinesQst: Label 'You have changed Field %1.\Update Lines?', Comment = '%1';
    begin
        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", "No.");
        if not LogisticCorrectionLine_LT.IsEmpty() then begin
            if AskQuestion_P then
                if not ConfirmManagement.GetResponse(StrSubstNo(UpdateLinesQst, ChangedFieldName_P), true) then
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
                FieldCaption("Gen. Bus. Posting Group"):
                    LogisticCorrectionLine_LT.ModifyAll("Gen. Bus. Posting Group", "Gen. Bus. Posting Group");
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
        "Dimension Set ID" := DimMgt_LC.EditDimensionSet("Dimension Set ID", CopyStr(StrSubstNo('%1 %2', TableCaption(), "No."), 1, 250),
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
        ConfirmManagement: Codeunit "Confirm Management";
        DimMgt_LC: Codeunit DimensionManagement;
        NewDimSetID_L: Integer;
        UpdateLinesQst: Label 'You may have changed a dimension.\\Do you want to update the lines?';
    begin
        // Update all lines with changed dimensions.
        if NewParentDimSetID_P = OldParentDimSetID_P then
            exit;

        if not ConfirmManagement.GetResponse(UpdateLinesQst, false) then
            exit;

        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", "No.");
        if LogisticCorrectionLine_LT.FindSet(true) then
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

