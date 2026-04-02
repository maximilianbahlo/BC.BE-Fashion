/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079213 "BET FN Size Run Group"
{
    Caption = 'Size Run Group';
    DrillDownPageId = "BET FN Size Run Groups";
    LookupPageId = "BET FN Size Run Groups";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Size Runs Total" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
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

    /// <summary>
    /// CheckSizeRunGroup.
    /// </summary>
    /// <param name="SizeRunGroup_PT">Record "BET FN Size Run Group".</param>
    /// <param name="SizesAssignedTemp_PT">VAR Record "BET FN Sizes Assigned".</param>
    procedure CheckSizeRunGroup(SizeRunGroup_PT: Record "BET FN Size Run Group"; var SizesAssignedTemp_PT: Record "BET FN Sizes Assigned")
    var
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        EndLoop_L: Boolean;
        EndLoopComp_L: Boolean;
        ConsistencyValueErr: Label 'Size inconsistency in %1 %2. In size run %3 at sequence %4, found size %5, but reference size run %6 has size %7.', Comment = '%1 = Table caption, %2 = Size run group code, %3 = Compared size run code, %4 = Sequence, %5 = Found size code, %6 = Reference size run code, %7 = Expected/reference size code';
        ConsistencyCountErr: Label 'Size inconsistency in %1 %2. Size run %3 has a different number of assigned sizes than reference size run %4.', Comment = '%1 = Table caption, %2 = Size run group code, %3 = Compared size run code, %4 = Reference size run code';
    begin
        if FashionSetup_LT.Get() then
            if FashionSetup_LT."Skip Size Run Grp Cons. Check" then
                exit;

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
                            Error(ConsistencyValueErr,
                              SizeRunGroup_PT.TableCaption(),
                              SizeRunGroup_PT.Code,
                              SizesAssigned_LT."Size Run",
                              SizesAssigned_LT.Sequence,
                              SizesAssigned_LT.Size,
                              SizesAssignedTemp_PT."Size Run",
                              SizesAssignedTemp_PT.Size);
                        EndLoop_L := SizesAssigned_LT.Next() = 0;
                        EndLoopComp_L := SizesAssignedTemp_PT.Next() = 0;
                    until EndLoop_L or EndLoopComp_L;
                    if EndLoop_L <> EndLoopComp_L then
                        Error(ConsistencyCountErr,
                          SizeRunGroup_PT.TableCaption(),
                          SizeRunGroup_PT.Code,
                          SizesAssigned_LT."Size Run",
                          SizesAssignedTemp_PT."Size Run");
                end;
            until SizeRunsTotal_LT.Next() = 0;
    end;

    /// <summary>
    /// CreateSizesAssignedComp.
    /// </summary>
    /// <param name="SizesAssignedTemp_PT">VAR Record "BET FN Sizes Assigned".</param>
    /// <param name="SizeRunCode_P">Code[10].</param>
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

    /// <summary>
    /// AlterSizesAssignedComp.
    /// </summary>
    /// <param name="SizesAssignedTemp_PT">VAR Record "BET FN Sizes Assigned".</param>
    /// <param name="CurrentSizesAssigned_PT">Record "BET FN Sizes Assigned".</param>
    /// <param name="AlterationType_P">Option insert,modify,delete.</param>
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

    /// <summary>
    /// SetCalledBySizeRun.
    /// </summary>
    /// <param name="SizeRunCode_P">Code[10].</param>
    procedure SetCalledBySizeRun(SizeRunCode_P: Code[10])
    begin
        CalledBySizeRun_G := SizeRunCode_P;
    end;
}

