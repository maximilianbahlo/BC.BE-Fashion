namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Keeps local role selection and call evidence on the exact manually bound test instance.
/// </summary>
codeunit 91053 "Commission Contract Selection"
{
    Access = Public;
    EventSubscriberInstance = Manual;
    Permissions = tabledata CommissionSetup = r;

    var
        TempSelectedSetup: Record CommissionSetup temporary;
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        Calls: Dictionary of [Text, Integer];
        Configured: Boolean;
        MissingProfileErr: Label 'The configured commission contract profile has not been supplied.';
        MissingCallErr: Label 'The selected commission role %1 did not execute %2.', Comment = '%1 = Role, %2 = Interface method';

    /// <summary>
    /// Configures one calculator and explicitly selects Standard for the other six roles.
    /// </summary>
    /// <param name="CalculatorType">The registered product calculator enum value to test.</param>
    /// <remarks>Stores configuration only; the test API owns binding and real setup changes.</remarks>
    procedure ConfigureCalculator(CalculatorType: Enum CommissionCalculatorType)
    begin
        Configure(CalculatorType,
            Enum::CommissionSalesLineMgrType::"Sales Default",
            Enum::CommissionPurchLineMgrType::"Purchase Default",
            Enum::CommSalesEntryPosterType::"Sales Default",
            Enum::CommPurchEntryPosterType::"Purchase Default",
            Enum::CommSalesDocumentMgrType::Default,
            Enum::CommPurchDocumentMgrType::Default);
    end;

    /// <summary>
    /// Configures all seven roles for a synchronous Commission test API scenario.
    /// </summary>
    /// <param name="CalculatorType">The calculator implementation.</param>
    /// <param name="SalesLineMgrType">The sales line manager implementation.</param>
    /// <param name="PurchaseLineMgrType">The purchase line manager implementation.</param>
    /// <param name="SalesEntryPosterType">The sales entry poster implementation.</param>
    /// <param name="PurchaseEntryPosterType">The purchase entry poster implementation.</param>
    /// <param name="SalesDocumentMgrType">The sales document manager implementation.</param>
    /// <param name="PurchaseDocumentMgrType">The purchase document manager implementation.</param>
    /// <remarks>Uses Interface mode. Do not bind the caller's profile before calling the public API.</remarks>
    procedure Configure(CalculatorType: Enum CommissionCalculatorType; SalesLineMgrType: Enum CommissionSalesLineMgrType; PurchaseLineMgrType: Enum CommissionPurchLineMgrType; SalesEntryPosterType: Enum CommSalesEntryPosterType; PurchaseEntryPosterType: Enum CommPurchEntryPosterType; SalesDocumentMgrType: Enum CommSalesDocumentMgrType; PurchaseDocumentMgrType: Enum CommPurchDocumentMgrType)
    begin
        TempSelectedSetup.Init();
#pragma warning disable PC0037
        TempSelectedSetup."Calculator Type" := CalculatorType;
        TempSelectedSetup."Sales Line Mgr Type" := SalesLineMgrType;
        TempSelectedSetup."Purchase Line Mgr Type" := PurchaseLineMgrType;
        TempSelectedSetup."Sales Entry Poster Type" := SalesEntryPosterType;
        TempSelectedSetup."Purchase Entry Poster Type" := PurchaseEntryPosterType;
        TempSelectedSetup."Sales Document Mgr Type" := SalesDocumentMgrType;
        TempSelectedSetup."Purchase Document Mgr Type" := PurchaseDocumentMgrType;
        TempSelectedSetup."Line Mgr Ext. Mode" := TempSelectedSetup."Line Mgr Ext. Mode"::Interface;
#pragma warning restore PC0037
        Configured := true;
    end;

    internal procedure CopyTo(var TargetSelection: Codeunit "Commission Contract Selection")
    var
        TestProfile: Codeunit "Commission Test Profile";
    begin
        if not Configured then
            Error(MissingProfileErr);
        TestProfile.CheckRoles(TempSelectedSetup);
        TargetSelection.Configure(
            TempSelectedSetup."Calculator Type",
            TempSelectedSetup."Sales Line Mgr Type",
            TempSelectedSetup."Purchase Line Mgr Type",
            TempSelectedSetup."Sales Entry Poster Type",
            TempSelectedSetup."Purchase Entry Poster Type",
            TempSelectedSetup."Sales Document Mgr Type",
            TempSelectedSetup."Purchase Document Mgr Type");
        TargetSelection.ClearCalls();
    end;

    internal procedure ClearCalls()
    begin
        Clear(Calls);
    end;

    internal procedure CallCount(Role: Text; Method: Text): Integer
    var
        Count: Integer;
    begin
        if Calls.Get(Role + '.' + Method, Count) then
            exit(Count);
        exit(0);
    end;

    internal procedure AssertCalled(Role: Text; Method: Text)
    begin
        if CallCount(Role, Method) = 0 then
            Error(MissingCallErr, Role, Method);
    end;

    internal procedure AssertApplied()
    var
        CommissionSetup: Record CommissionSetup;
    begin
        if not Configured then
            Error(MissingProfileErr);
        CommissionSetup.SetLoadFields("Calculator Type", "Sales Line Mgr Type", "Purchase Line Mgr Type", "Sales Entry Poster Type", "Purchase Entry Poster Type", "Sales Document Mgr Type", "Purchase Document Mgr Type", "Line Mgr Ext. Mode");
        if not CommissionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionSetup.TableCaption(), '');
        CommissionSetup.TestField("Calculator Type", TempSelectedSetup."Calculator Type");
        CommissionSetup.TestField("Sales Line Mgr Type", TempSelectedSetup."Sales Line Mgr Type");
        CommissionSetup.TestField("Purchase Line Mgr Type", TempSelectedSetup."Purchase Line Mgr Type");
        CommissionSetup.TestField("Sales Entry Poster Type", TempSelectedSetup."Sales Entry Poster Type");
        CommissionSetup.TestField("Purchase Entry Poster Type", TempSelectedSetup."Purchase Entry Poster Type");
        CommissionSetup.TestField("Sales Document Mgr Type", TempSelectedSetup."Sales Document Mgr Type");
        CommissionSetup.TestField("Purchase Document Mgr Type", TempSelectedSetup."Purchase Document Mgr Type");
        CommissionSetup.TestField("Line Mgr Ext. Mode", CommissionSetup."Line Mgr Ext. Mode"::Interface);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Commission Test Profile", OnSelectProfile, '', false, false)]
    local procedure "Commission Test Profile_OnSelectProfile"(var ExpectedSetup: Record CommissionSetup temporary; var SelectionCount: Integer)
    begin
        if not Configured then
            Error(MissingProfileErr);
        ExpectedSetup := TempSelectedSetup;
        SelectionCount += 1;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Commission Test Profile", OnRoleCalled, '', false, false)]
    local procedure "Commission Test Profile_OnRoleCalled"(Role: Text; Method: Text)
    var
        CallKey: Text;
        Count: Integer;
    begin
        CallKey := Role + '.' + Method;
        if Calls.Get(CallKey, Count) then
            Calls.Set(CallKey, Count + 1)
        else
            Calls.Add(CallKey, 1);
    end;
}