/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079208 "BET FN Sizes Assigned"
{
    // Fashion EKM
    // beterna ROP 07.06.18 #1141, Anp. CheckForSizeRunGroup

    Caption = 'Sizes Assigned';
    DataCaptionFields = "Size Run", Size;
    DrillDownPageID = "BET FN Sizes Assigned";
    LookupPageID = "BET FN Sizes Assigned";

    fields
    {
        field(1; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            NotBlank = true;
            TableRelation = "BET FN Size Runs Total";
        }
        field(2; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            NotBlank = true;
            TableRelation = "BET FN Sizes Total";

            trigger OnValidate()
            var
                SizesTotal_LT: Record "BET FN Sizes Total";
            begin
                if SizesTotal_LT.Get(Size) then begin
                    Sequence := SizesTotal_LT.Sequence;
                    if (SizesTotal_LT.Description <> '') and
                       (Description = '') then
                        Description := SizesTotal_LT.Description;
                end;

                "Statistic Size Run" := "Size Run";
                "Statistic Size" := Size;
            end;
        }
        field(3; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
        }
        field(4; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(12; "Statistic Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Size Run';
            TableRelation = "BET FN Size Runs Total";
        }
        field(13; "Statistic Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Statistic Size Run"));
        }
        field(20; "Print Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Print Size';
            Description = 'BEDAV USC 20.05.14';
        }
        field(65200; "Capture Disabled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Capture Disabled';
            Description = 'Fashion EKM';

            trigger OnValidate()
            begin
                UpdateSizesAssignedByGroup(Rec, FieldNo("Capture Disabled"));  // Fashion EKM
            end;
        }
        field(65201; "Size Run Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Group';
            Description = 'Fashion EKM';
            TableRelation = "BET FN Size Run Group";
        }
        field(65202; "Short Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Short Description';
            Description = 'Fashion EKM';
        }
    }

    keys
    {
        key(Key1; "Size Run", Size)
        {
            Clustered = true;
        }
        key(Key2; "Size Run", Sequence, Size)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        FashCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        CheckForSizeRunGroup(Rec, 2);

        RecRefToCheck_LTR.GetTable(Rec);
        FashCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;

    trigger OnInsert()
    begin
        CheckForSizeRunGroup(Rec, 0);
    end;

    trigger OnModify()
    begin
        CheckForSizeRunGroup(Rec, 1);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    [Scope('OnPrem')]
    procedure CheckForSizeRunGroup(SizesAssigned_PT: Record "BET FN Sizes Assigned"; AlterationType_P: Option Insert,Modify,Delete)
    var
        SizeRunGroup_LT: Record "BET FN Size Run Group";
        TempSizesAssigned_LTT: Record "BET FN Sizes Assigned" temporary;
        SizesRunsTotal_LT: Record "BET FN Size Runs Total";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        Cnt_L: Integer;
        CannotAssignMoreErr: Label 'More than %1 %2 can not be assigned.', Comment = '%1, %2';
        SizesErr: Label 'Sizes';
    begin
        SizesRunsTotal_LT.Get(SizesAssigned_PT."Size Run");
        if SizesRunsTotal_LT."Size Run Group" <> '' then begin
            SizeRunGroup_LT.Get(SizesRunsTotal_LT."Size Run Group");
            SizeRunGroup_LT.CreateSizesAssignedComp(TempSizesAssigned_LTT, SizesRunsTotal_LT.Code);
            SizeRunGroup_LT.AlterSizesAssignedComp(TempSizesAssigned_LTT, Rec, AlterationType_P);
            SizeRunGroup_LT.CheckSizeRunGroup(SizeRunGroup_LT, TempSizesAssigned_LTT);
        end;

        //FN ROP 07.06.18...
        case AlterationType_P of
            AlterationType_P::Insert:
                begin
                    SizesAssigned_LT.Reset();

                    SizesAssigned_LT.SetRange("Size Run", SizesAssigned_PT."Size Run");
                    Cnt_L := 40;
                    if SizesAssigned_LT.Count() >= Cnt_L then
                        Error(CannotAssignMoreErr, Cnt_L, SizesErr);
                end;
        end;
        // ...FN ROP 07.06.18
    end;

    [Scope('OnPrem')]
    procedure UpdateSizesAssignedByGroup(var SizesAssigned_PT: Record "BET FN Sizes Assigned"; FieldNo_P: Integer)
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
    begin
        // Fashion EKM
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetRange("Size Run Group", SizesAssigned_PT."Size Run Group");
        SizesAssigned_LT.SetRange(Size, SizesAssigned_PT.Size);
        SizesAssigned_LT.SetFilter("Size Run", '<>%1', SizesAssigned_PT."Size Run");
        if SizesAssigned_LT.FindSet(true, false) then
            case FieldNo_P of
                FieldNo("Capture Disabled"):
                    SizesAssigned_LT.ModifyAll("Capture Disabled", SizesAssigned_PT."Capture Disabled");
            end;
    end;
}

