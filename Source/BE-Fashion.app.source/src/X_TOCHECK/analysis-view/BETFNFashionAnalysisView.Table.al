/// <summary>
/// [analysis-view]
/// Modules: 
/// </summary>
table 5079342 "BET FN Fashion Analysis View"
{
    Caption = 'Item Analysis View';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    Permissions = tabledata "Analysis View Filter" = rd,
                      tabledata "BET FN Fashion Analy View Ent" = rmid,
                      tabledata "Dimension" = r,
                      tabledata "G/L Entry" = r,
                      tabledata "Selected Dimension" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Name; Text[50])
        {
            Caption = 'Name';
        }
        field(4; "Last Entry No."; Integer)
        {
            Caption = 'Last Entry No.';
        }
        field(5; "Last Budget Entry No."; Integer)
        {
            Caption = 'Last Budget Entry No.';
        }
        field(6; "Last Date Updated"; Date)
        {
            Caption = 'Last Date Updated';
        }
        field(7; "Update on Posting"; Boolean)
        {
            Caption = 'Update on Posting';
        }
        field(8; Blocked; Boolean)
        {
            Caption = 'Blocked';

            trigger OnValidate()
            begin
                if (Blocked = false) and ("Refresh When Unblocked" = true) then begin
                    ValidateDelete2(CopyStr(FieldCaption(Blocked), 1, 100));
                    AnalysisViewReset();
                    "Refresh When Unblocked" := false;
                end;
            end;
        }
        field(11; "Starting Date"; Date)
        {
            Caption = 'Starting Date';

            trigger OnValidate()
            begin
                TestField(Blocked, false);
                if ("Last Entry No." <> 0) and ("Starting Date" <> xRec."Starting Date") then begin
                    ValidateDelete2(FieldCaption("Starting Date"));
                    AnalysisViewReset();
                end;
            end;
        }
        field(12; "Date Compression"; Option)
        {
            Caption = 'Date Compression';
            OptionCaption = 'None,Day,Week,Month,Quarter,Year,Period';
            OptionMembers = None,Day,Week,Month,Quarter,Year,Period;

            trigger OnValidate()
            begin
                TestField(Blocked, false);
                if ("Last Entry No." <> 0) and ("Date Compression" <> xRec."Date Compression") then begin
                    ValidateDelete2(FieldCaption("Date Compression"));
                    AnalysisViewReset();
                end;
            end;
        }
        field(13; "Dimension 1 Code"; Code[20])
        {
            Caption = 'Dimension 1 Code';
            TableRelation = Dimension;

            trigger OnValidate()
            begin
                TestField(Blocked, false);
                if Dim_GT.CheckIfDimUsed("Dimension 1 Code", 13, '', Code, 0) then
                    Error(DimensionCanOnlyBeUsedOnceErr, Dim_GT.GetCheckDimErr());
                ModifyDim2(FieldCaption("Dimension 1 Code"), "Dimension 1 Code", xRec."Dimension 1 Code");
                Modify();
            end;
        }
        field(14; "Dimension 2 Code"; Code[20])
        {
            Caption = 'Dimension 2 Code';
            TableRelation = Dimension;

            trigger OnValidate()
            begin
                TestField(Blocked, false);
                if Dim_GT.CheckIfDimUsed("Dimension 2 Code", 14, '', Code, 0) then
                    Error(DimensionCanOnlyBeUsedOnceErr, Dim_GT.GetCheckDimErr());
                ModifyDim2(FieldCaption("Dimension 2 Code"), "Dimension 2 Code", xRec."Dimension 2 Code");
                Modify();
            end;
        }
        field(15; "Dimension 3 Code"; Code[20])
        {
            Caption = 'Dimension 3 Code';
            TableRelation = Dimension;

            trigger OnValidate()
            begin
                TestField(Blocked, false);
                if Dim_GT.CheckIfDimUsed("Dimension 3 Code", 15, '', Code, 0) then
                    Error(DimensionCanOnlyBeUsedOnceErr, Dim_GT.GetCheckDimErr());
                ModifyDim2(FieldCaption("Dimension 3 Code"), "Dimension 3 Code", xRec."Dimension 3 Code");
                Modify();
            end;
        }
        field(16; "Dimension 4 Code"; Code[20])
        {
            Caption = 'Dimension 4 Code';
            TableRelation = Dimension;

            trigger OnValidate()
            begin
                TestField(Blocked, false);
                if Dim_GT.CheckIfDimUsed("Dimension 4 Code", 16, '', Code, 0) then
                    Error(DimensionCanOnlyBeUsedOnceErr, Dim_GT.GetCheckDimErr());
                ModifyDim2(FieldCaption("Dimension 4 Code"), "Dimension 4 Code", xRec."Dimension 4 Code");
                Modify();
            end;
        }
        field(18; "Refresh When Unblocked"; Boolean)
        {
            Caption = 'Refresh When Unblocked';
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
        AnalysisViewFilter: Record "Analysis View Filter";
    begin
        AnalysisViewReset();
        AnalysisViewFilter.SetRange("Analysis View Code", Code);
        AnalysisViewFilter.DeleteAll();
    end;

    var
        AnalysisViewEntry_GT: Record "BET FN Fashion Analy View Ent";
        NewAnalysisViewEntry_GT: Record "BET FN Fashion Analy View Ent";
        Dim_GT: Record Dimension;
        DimensionCanOnlyBeUsedOnceErr: Label '%1\You cannot use the same dimension twice in the same analysis view.', Comment = '%1';
        DimensionInUseErr: Label 'The dimension %1 is used in the analysis view %2 %3.', Comment = '%1, %2, %3';
        UpdateHasBeenInterruptedErr: Label 'The update has been interrupted in response to the warning.';

    procedure AnalysisViewReset()
    var
        AnalysisViewEntry_LT: Record "BET FN Fashion Analy View Ent";
    begin
        AnalysisViewEntry_LT.SetRange("Analysis View Code", Code);
        AnalysisViewEntry_LT.DeleteAll();
        "Last Entry No." := 0;
        "Last Date Updated" := 0D;
    end;

    procedure CheckDimensionsAreRetained(ObjectType_P: Integer; ObjectID_P: Integer)
    begin
        Reset();
        if Find('-') then
            repeat
                CheckDimIsRetained(ObjectType_P, ObjectID_P, "Dimension 1 Code", Code, Name);
                CheckDimIsRetained(ObjectType_P, ObjectID_P, "Dimension 2 Code", Code, Name);
                CheckDimIsRetained(ObjectType_P, ObjectID_P, "Dimension 3 Code", Code, Name);
                CheckDimIsRetained(ObjectType_P, ObjectID_P, "Dimension 4 Code", Code, Name);
            until Next() = 0;
    end;

    local procedure CheckDimIsRetained(ObjectType_P: Integer; ObjectID_P: Integer; DimCode_P: Code[20]; AnalysisViewCode_P: Code[10]; AnalysisViewName_P: Text[50])
    var
        SelectedDim_LT: Record "Selected Dimension";
        YouMustRetainDimensionErr: Label ' You must therefore retain the dimension to keep consistency between the analysis view and the G/L entries.';
        ErrorMsgErr: Text;
    begin
        if DimCode_P <> '' then
            if not SelectedDim_LT.Get(UserId(), ObjectType_P, ObjectID_P, '', DimCode_P) then begin
                ErrorMsgErr := DimensionInUseErr + YouMustRetainDimensionErr;
                Error(ErrorMsgErr, DimCode_P, AnalysisViewCode_P, AnalysisViewName_P);
            end;
    end;

    procedure InsertAnalysisViewEntry()
    begin
        if not NewAnalysisViewEntry_GT.Insert() then begin
            NewAnalysisViewEntry_GT.Find();
            NewAnalysisViewEntry_GT.Amount := NewAnalysisViewEntry_GT.Amount + AnalysisViewEntry_GT.Amount;
            NewAnalysisViewEntry_GT.Modify();
        end;
    end;

    [Obsolete('#32291 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    procedure ModifyDim(DimFieldName_P: Text[100]; DimValue_P: Code[20]; xDimValue_P: Code[20])
    begin
        if ("Last Entry No." <> 0) and (DimValue_P <> xDimValue_P) then begin
            if DimValue_P <> '' then begin
                ValidateDelete2(DimFieldName_P);
                AnalysisViewReset();
            end;
            if DimValue_P = '' then begin
                ValidateModify2(DimFieldName_P);
                case DimFieldName_P of
                    FieldCaption("Dimension 1 Code"):

                        AnalysisViewEntry_GT.SetFilter("Dimension 1 Value Code", '<>%1', '');
                    FieldCaption("Dimension 2 Code"):

                        AnalysisViewEntry_GT.SetFilter("Dimension 2 Value Code", '<>%1', '');
                    FieldCaption("Dimension 3 Code"):

                        AnalysisViewEntry_GT.SetFilter("Dimension 3 Value Code", '<>%1', '');
                    FieldCaption("Dimension 4 Code"):

                        AnalysisViewEntry_GT.SetFilter("Dimension 4 Value Code", '<>%1', '');
                end;
                AnalysisViewEntry_GT.SetRange("Analysis View Code", Code);
                if AnalysisViewEntry_GT.Find('-') then
                    repeat
                        AnalysisViewEntry_GT.Delete();
                        NewAnalysisViewEntry_GT := AnalysisViewEntry_GT;
                        case DimFieldName_P of
                            FieldCaption("Dimension 1 Code"):
                                NewAnalysisViewEntry_GT."Dimension 1 Value Code" := '';
                            FieldCaption("Dimension 2 Code"):
                                NewAnalysisViewEntry_GT."Dimension 2 Value Code" := '';
                            FieldCaption("Dimension 3 Code"):
                                NewAnalysisViewEntry_GT."Dimension 3 Value Code" := '';
                            FieldCaption("Dimension 4 Code"):
                                NewAnalysisViewEntry_GT."Dimension 4 Value Code" := '';
                        end;
                        InsertAnalysisViewEntry();
                    until AnalysisViewEntry_GT.Next() = 0;
            end;
        end;
    end;

    procedure ModifyDim2(DimFieldCaption: Text; DimValue_P: Code[20]; xDimValue_P: Code[20])
    begin
        if ("Last Entry No." <> 0) and (DimValue_P <> xDimValue_P) then begin
            if DimValue_P <> '' then begin
                ValidateDelete2(DimFieldCaption);
                AnalysisViewReset();
            end;
            if DimValue_P = '' then begin
                ValidateModify2(DimFieldCaption);
                case DimFieldCaption of
                    FieldCaption("Dimension 1 Code"):

                        AnalysisViewEntry_GT.SetFilter("Dimension 1 Value Code", '<>%1', '');
                    FieldCaption("Dimension 2 Code"):

                        AnalysisViewEntry_GT.SetFilter("Dimension 2 Value Code", '<>%1', '');
                    FieldCaption("Dimension 3 Code"):

                        AnalysisViewEntry_GT.SetFilter("Dimension 3 Value Code", '<>%1', '');
                    FieldCaption("Dimension 4 Code"):

                        AnalysisViewEntry_GT.SetFilter("Dimension 4 Value Code", '<>%1', '');
                end;
                AnalysisViewEntry_GT.SetRange("Analysis View Code", Code);
                if AnalysisViewEntry_GT.Find('-') then
                    repeat
                        AnalysisViewEntry_GT.Delete();
                        NewAnalysisViewEntry_GT := AnalysisViewEntry_GT;
                        case DimFieldCaption of
                            FieldCaption("Dimension 1 Code"):
                                NewAnalysisViewEntry_GT."Dimension 1 Value Code" := '';
                            FieldCaption("Dimension 2 Code"):
                                NewAnalysisViewEntry_GT."Dimension 2 Value Code" := '';
                            FieldCaption("Dimension 3 Code"):
                                NewAnalysisViewEntry_GT."Dimension 3 Value Code" := '';
                            FieldCaption("Dimension 4 Code"):
                                NewAnalysisViewEntry_GT."Dimension 4 Value Code" := '';
                        end;
                        InsertAnalysisViewEntry();
                    until AnalysisViewEntry_GT.Next() = 0;
            end;
        end;
    end;

    procedure UpdateLastEntryNo()
    var
        GLEntry_LT: Record "G/L Entry";
    begin
        if GLEntry_LT.FindLast() then begin
            SetRange(Blocked, false);
            if Find('-') then
                repeat
                    "Last Entry No." := GLEntry_LT."Entry No.";
                    Modify();
                until Next() = 0;
            SetRange(Blocked);
        end;
    end;

    [Obsolete('#32291 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    procedure ValidateDelete(FieldName_P: Text[100])
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ChangeContentQst: Label 'If you change the contents of the %1 field, the analysis view entries will be deleted.', Comment = '%1';
        EnterNewValueQst: Label '\You will have to update again.\\Do you want to enter a new value in the %1 field?', Comment = '%1';
        Question_L: Text[250];
    begin
        Question_L := StrSubstNo(
          ChangeContentQst +
          EnterNewValueQst, FieldName_P);
        if not ConfirmManagement.GetResponse(Question_L, true) then
            Error(UpdateHasBeenInterruptedErr);
    end;

    procedure ValidateDelete2(FieldCaption: Text)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ChangeContentQst: Label 'If you change the contents of the %1 field, the analysis view entries will be deleted.', Comment = '%1';
        EnterNewValueQst: Label '\You will have to update again.\\Do you want to enter a new value in the %1 field?', Comment = '%1';
        Question_L: Text[250];
    begin
        Question_L := StrSubstNo(
          ChangeContentQst +
          EnterNewValueQst, FieldCaption);
        if not ConfirmManagement.GetResponse(Question_L, true) then
            Error(UpdateHasBeenInterruptedErr);
    end;

    [Obsolete('#32291 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    procedure ValidateModify(FieldName_P: Text[100])
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ChangeContentsQst: Label 'If you change the contents of the %1 field, the analysis view entries will be changed as well.\\', Comment = '%1';
        EnterNewValueQst: Label 'Do you want to enter a new value in the %1 field?', Comment = '%1';
        Question_L: Text[250];
    begin
        Question_L := StrSubstNo(
          ChangeContentsQst +
          EnterNewValueQst, FieldName_P);
        if not ConfirmManagement.GetResponse(Question_L, true) then
            Error(UpdateHasBeenInterruptedErr);
    end;

    procedure ValidateModify2(FieldCaption: Text)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ChangeContentsQst: Label 'If you change the contents of the %1 field, the analysis view entries will be changed as well.\\', Comment = '%1';
        EnterNewValueQst: Label 'Do you want to enter a new value in the %1 field?', Comment = '%1';
        Question_L: Text[250];
    begin
        Question_L := StrSubstNo(
          ChangeContentsQst +
          EnterNewValueQst, FieldCaption);
        if not ConfirmManagement.GetResponse(Question_L, true) then
            Error(UpdateHasBeenInterruptedErr);
    end;
}

