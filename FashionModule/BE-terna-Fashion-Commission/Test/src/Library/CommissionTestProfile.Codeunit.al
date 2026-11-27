namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Applies an explicit seven-role test profile without persisting test configuration.
/// </summary>
codeunit 91052 "Commission Test Profile"
{
    Access = Internal;
    Permissions = tabledata CommissionSetup = rim;

    var
        AmbiguousProfileErr: Label 'Exactly one commission contract profile is allowed; %1 selections are bound.', Comment = '%1 = Number of bound profile selections';
        ActiveProfileErr: Label 'A commission contract profile is already bound; nested test API selections are not allowed.';
        UnknownRoleErr: Label 'The commission contract profile contains an unknown %1 selection: %2.', Comment = '%1 = Role, %2 = Enum ordinal';

    procedure Apply()
    var
        TempExpectedSetup: Record CommissionSetup temporary;
        ContractApi: Codeunit "Commission Contract Test API";
        CommissionSetupCache: Codeunit CommissionSetupCache;
        SelectionCount: Integer;
    begin
        CommissionSetupCache.InvalidateCache();
        SetStandardRoles(TempExpectedSetup);
        OnSelectProfile(TempExpectedSetup, SelectionCount);
        if SelectionCount = 0 then
            ContractApi.ConfigureExternalProfile(TempExpectedSetup, SelectionCount);
        if SelectionCount > 1 then
            Error(AmbiguousProfileErr, SelectionCount);
        ApplyRoles(TempExpectedSetup);
    end;

    procedure ApplyStandard()
    var
        TempExpectedSetup: Record CommissionSetup temporary;
    begin
        SetStandardRoles(TempExpectedSetup);
        ApplyRoles(TempExpectedSetup);
    end;

    internal procedure AssertUnbound()
    var
        TempExpectedSetup: Record CommissionSetup temporary;
        SelectionCount: Integer;
    begin
        OnSelectProfile(TempExpectedSetup, SelectionCount);
        if SelectionCount <> 0 then
            Error(ActiveProfileErr);
    end;

    internal procedure RestoreRoles(ExpectedSetup: Record CommissionSetup temporary)
    var
        CommissionSetup: Record CommissionSetup;
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
    begin
        CommissionSetup.SetLoadFields("Key");
        if not CommissionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionSetup.TableCaption(), '');
        ApplyRoles(ExpectedSetup);
    end;

    internal procedure CheckRoles(ExpectedSetup: Record CommissionSetup temporary)
    begin
        CheckRole('Calculator', ExpectedSetup."Calculator Type".AsInteger(), ExpectedSetup."Calculator Type".Ordinals());
        CheckRole('Sales Line Manager', ExpectedSetup."Sales Line Mgr Type".AsInteger(), ExpectedSetup."Sales Line Mgr Type".Ordinals());
        CheckRole('Purchase Line Manager', ExpectedSetup."Purchase Line Mgr Type".AsInteger(), ExpectedSetup."Purchase Line Mgr Type".Ordinals());
        CheckRole('Sales Entry Poster', ExpectedSetup."Sales Entry Poster Type".AsInteger(), ExpectedSetup."Sales Entry Poster Type".Ordinals());
        CheckRole('Purchase Entry Poster', ExpectedSetup."Purchase Entry Poster Type".AsInteger(), ExpectedSetup."Purchase Entry Poster Type".Ordinals());
        CheckRole('Sales Document Manager', ExpectedSetup."Sales Document Mgr Type".AsInteger(), ExpectedSetup."Sales Document Mgr Type".Ordinals());
        CheckRole('Purchase Document Manager', ExpectedSetup."Purchase Document Mgr Type".AsInteger(), ExpectedSetup."Purchase Document Mgr Type".Ordinals());
    end;

    procedure RecordCall(Role: Text; Method: Text)
    begin
        OnRoleCalled(Role, Method);
    end;

    local procedure SetStandardRoles(var ExpectedSetup: Record CommissionSetup temporary)
    begin
        ExpectedSetup.Init();
#pragma warning disable PC0037
        ExpectedSetup."Calculator Type" := ExpectedSetup."Calculator Type"::Default;
        ExpectedSetup."Sales Line Mgr Type" := ExpectedSetup."Sales Line Mgr Type"::"Sales Default";
        ExpectedSetup."Purchase Line Mgr Type" := ExpectedSetup."Purchase Line Mgr Type"::"Purchase Default";
        ExpectedSetup."Sales Entry Poster Type" := ExpectedSetup."Sales Entry Poster Type"::"Sales Default";
        ExpectedSetup."Purchase Entry Poster Type" := ExpectedSetup."Purchase Entry Poster Type"::"Purchase Default";
        ExpectedSetup."Sales Document Mgr Type" := ExpectedSetup."Sales Document Mgr Type"::Default;
        ExpectedSetup."Purchase Document Mgr Type" := ExpectedSetup."Purchase Document Mgr Type"::Default;
        ExpectedSetup."Line Mgr Ext. Mode" := ExpectedSetup."Line Mgr Ext. Mode"::Interface;
#pragma warning restore PC0037
    end;

    local procedure ApplyRoles(ExpectedSetup: Record CommissionSetup temporary)
    var
        CommissionSetup: Record CommissionSetup;
        CommissionSetupCache: Codeunit CommissionSetupCache;
    begin
        CheckRoles(ExpectedSetup);

        if not CommissionSetup.Get() then begin
            CommissionSetup.Init();
            CommissionSetup.Insert(true);
        end;
        CommissionSetup.Validate("Calculator Type", ExpectedSetup."Calculator Type");
        CommissionSetup.Validate("Sales Line Mgr Type", ExpectedSetup."Sales Line Mgr Type");
        CommissionSetup.Validate("Purchase Line Mgr Type", ExpectedSetup."Purchase Line Mgr Type");
        CommissionSetup.Validate("Sales Entry Poster Type", ExpectedSetup."Sales Entry Poster Type");
        CommissionSetup.Validate("Purchase Entry Poster Type", ExpectedSetup."Purchase Entry Poster Type");
        CommissionSetup.Validate("Sales Document Mgr Type", ExpectedSetup."Sales Document Mgr Type");
        CommissionSetup.Validate("Purchase Document Mgr Type", ExpectedSetup."Purchase Document Mgr Type");
        CommissionSetup.Validate("Line Mgr Ext. Mode", ExpectedSetup."Line Mgr Ext. Mode");
        CommissionSetup.Modify(true);
        CommissionSetup.TestField("Calculator Type", ExpectedSetup."Calculator Type");
        CommissionSetup.TestField("Sales Line Mgr Type", ExpectedSetup."Sales Line Mgr Type");
        CommissionSetup.TestField("Purchase Line Mgr Type", ExpectedSetup."Purchase Line Mgr Type");
        CommissionSetup.TestField("Sales Entry Poster Type", ExpectedSetup."Sales Entry Poster Type");
        CommissionSetup.TestField("Purchase Entry Poster Type", ExpectedSetup."Purchase Entry Poster Type");
        CommissionSetup.TestField("Sales Document Mgr Type", ExpectedSetup."Sales Document Mgr Type");
        CommissionSetup.TestField("Purchase Document Mgr Type", ExpectedSetup."Purchase Document Mgr Type");
        CommissionSetup.TestField("Line Mgr Ext. Mode", ExpectedSetup."Line Mgr Ext. Mode");
        CommissionSetupCache.InvalidateCache();
    end;

    local procedure CheckRole(Role: Text; Ordinal: Integer; KnownOrdinals: List of [Integer])
    begin
        if not KnownOrdinals.Contains(Ordinal) then
            Error(UnknownRoleErr, Role, Ordinal);
    end;

    [InternalEvent(false)]
    local procedure OnSelectProfile(var ExpectedSetup: Record CommissionSetup temporary; var SelectionCount: Integer)
    begin
    end;

    [InternalEvent(false)]
    local procedure OnRoleCalled(Role: Text; Method: Text)
    begin
    end;
}