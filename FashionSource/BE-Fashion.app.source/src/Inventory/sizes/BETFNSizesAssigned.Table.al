/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079208 "BET FN Sizes Assigned"
{
    // Fashion EKM

    Caption = 'Sizes Assigned';
    DataCaptionFields = "Size Run", Size;
    DrillDownPageId = "BET FN Sizes Assigned";
    LookupPageId = "BET FN Sizes Assigned";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Size Run Group" = r,
                      tabledata "BET FN Size Runs Total" = r,
                      tabledata "BET FN Sizes Assigned" = rm,
                      tabledata "BET FN Sizes Total" = r;

    fields
    {
        field(1; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            NotBlank = true;
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(2; Size; Code[10])
        {
            Caption = 'Size Code';
            NotBlank = true;
            TableRelation = "BET FN Sizes Total";
            ToolTip = 'Specifies the Size.';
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
            Caption = 'Sequence';
            ToolTip = 'Specifies the sequence of the size in the size run.';
        }
        field(4; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(12; "Statistic Size Run"; Code[10])
        {
            Caption = 'Statistic Size Run';
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Statistic Size Run.';
        }
        field(13; "Statistic Size"; Code[10])
        {
            Caption = 'Statistic Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Statistic Size Run"));
            ToolTip = 'Specifies the Statistic Size.';
        }
        field(20; "Print Size"; Code[10])
        {
            Caption = 'Print Size';
            ToolTip = 'Specifies the Size that is printed on reports.';
        }
        field(5; "Capture Disabled"; Boolean)
        {
            Caption = 'Capture Disabled';

            trigger OnValidate()
            begin
                UpdateSizesAssignedByGroup(Rec, FieldNo("Capture Disabled"));  // Fashion EKM
            end;
        }
        field(6; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            TableRelation = "BET FN Size Run Group";
        }
        field(7; "Short Description"; Text[30])
        {
            Caption = 'Short Description';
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

    /// <summary>
    /// CheckForSizeRunGroup.
    /// </summary>
    /// <param name="SizesAssigned_PT">Record "BET FN Sizes Assigned".</param>
    /// <param name="AlterationType_P">Option Insert,Modify,Delete.</param>
    procedure CheckForSizeRunGroup(SizesAssigned_PT: Record "BET FN Sizes Assigned"; AlterationType_P: Option Insert,Modify,Delete)
    var
        SizeRunGroup_LT: Record "BET FN Size Run Group";
        SizesRunsTotal_LT: Record "BET FN Size Runs Total";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        TempSizesAssigned_LTT: Record "BET FN Sizes Assigned" temporary;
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
    end;

    /// <summary>
    /// UpdateSizesAssignedByGroup.
    /// </summary>
    /// <param name="SizesAssigned_PT">VAR Record "BET FN Sizes Assigned".</param>
    /// <param name="FieldNo_P">Integer.</param>
    procedure UpdateSizesAssignedByGroup(var SizesAssigned_PT: Record "BET FN Sizes Assigned"; FieldNo_P: Integer)
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
    begin
        // Fashion EKM
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetRange("Size Run Group", SizesAssigned_PT."Size Run Group");
        SizesAssigned_LT.SetRange(Size, SizesAssigned_PT.Size);
        SizesAssigned_LT.SetFilter("Size Run", '<>%1', SizesAssigned_PT."Size Run");
        if SizesAssigned_LT.FindSet(true) then
            case FieldNo_P of
                FieldNo("Capture Disabled"):
                    SizesAssigned_LT.ModifyAll("Capture Disabled", SizesAssigned_PT."Capture Disabled");
            end;
    end;
}

