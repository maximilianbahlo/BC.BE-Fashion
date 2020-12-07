/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079213 "BET FN Size Run Group"
{
    Caption = 'Size Run Group';
    DrillDownPageID = "BET FN Size Run Groups";
    LookupPageID = "BET FN Size Run Groups";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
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

    var
        CalledBySizeRun_G: Code[10];

    [Scope('OnPrem')]
    procedure CheckSizeRunGroup(SizeRunGroup_PT: Record "BET FN Size Run Group"; var SizesAssignedTemp_PT: Record "BET FN Sizes Assigned")
    var
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        EndLoop_L: Boolean;
        EndLoopComp_L: Boolean;
        ConsistencyErr: Label '%1 %2 is not consistent.', Comment = '%1, %2';
    begin
        SizeRunsTotal_LT.Reset();
        SizeRunsTotal_LT.SetRange("Size Run Group", SizeRunGroup_PT.Code);

        if CalledBySizeRun_G <> '' then
            SizeRunsTotal_LT.SetFilter(Code, '<>%1', CalledBySizeRun_G);

        if SizeRunsTotal_LT.Find('-') then
            repeat
                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
                SizesAssigned_LT.SetRange("Size Run", SizeRunsTotal_LT.Code);
                if SizesAssigned_LT.Find('-') then begin
                    SizesAssignedTemp_PT.Reset();
                    SizesAssignedTemp_PT.SetCurrentKey("Size Run", Sequence, Size);
                    SizesAssignedTemp_PT.Find('-');
                    repeat
                        if SizesAssigned_LT.Size <> SizesAssignedTemp_PT.Size then
                            Error(ConsistencyErr, SizeRunGroup_PT.TableCaption(), SizeRunGroup_PT.Code);
                        EndLoop_L := SizesAssigned_LT.Next() = 0;
                        EndLoopComp_L := SizesAssignedTemp_PT.Next() = 0;
                    until EndLoop_L or EndLoopComp_L;
                    if EndLoop_L <> EndLoopComp_L then
                        Error(ConsistencyErr, SizeRunGroup_PT.TableCaption(), SizeRunGroup_PT.Code);
                end;
            until SizeRunsTotal_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateSizesAssignedComp(var SizesAssignedTemp_PT: Record "BET FN Sizes Assigned"; SizeRunCode_P: Code[10])
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
    begin
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetRange("Size Run", SizeRunCode_P);
        if SizesAssigned_LT.Find('-') then
            repeat
                SizesAssignedTemp_PT.Init();
                SizesAssignedTemp_PT.TransferFields(SizesAssigned_LT);
                SizesAssignedTemp_PT.Insert();
            until SizesAssigned_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure AlterSizesAssignedComp(var SizesAssignedTemp_PT: Record "BET FN Sizes Assigned"; CurrentSizesAssigned_PT: Record "BET FN Sizes Assigned"; AlterationType_P: Option insert,modify,delete)
    begin
        case AlterationType_P of
            AlterationType_P::insert:
                begin
                    SizesAssignedTemp_PT.Init();
                    SizesAssignedTemp_PT.TransferFields(CurrentSizesAssigned_PT);
                    SizesAssignedTemp_PT.Insert();
                end;
            AlterationType_P::modify:
                begin
                    SizesAssignedTemp_PT.Get(CurrentSizesAssigned_PT."Size Run", CurrentSizesAssigned_PT.Size);
                    SizesAssignedTemp_PT.TransferFields(CurrentSizesAssigned_PT);
                    SizesAssignedTemp_PT.Modify();
                end;
            AlterationType_P::delete:
                begin
                    SizesAssignedTemp_PT.Get(CurrentSizesAssigned_PT."Size Run", CurrentSizesAssigned_PT.Size);
                    SizesAssignedTemp_PT.Delete();
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetCalledBySizeRun(SizeRunCode_P: Code[10])
    begin
        CalledBySizeRun_G := SizeRunCode_P;
    end;
}

