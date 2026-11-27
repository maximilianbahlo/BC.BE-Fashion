namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;

codeunit 91042 "Commission Scenario"
{
    Access = Internal;
    Permissions =
    tabledata "BET FN Agent" = i,
    tabledata Commission = i;

    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryRandom: Codeunit "Library - Random";

    /// <summary>
    /// Create commission
    /// </summary>
    /// <param name="BETFNCommission"></param>
    procedure CreateCommission(var BETFNCommission: Record "Commission")
    begin
        CreateCommission(BETFNCommission, CopyStr(LibraryRandom.RandText(MaxStrLen(BETFNCommission.Description)), 1, MaxStrLen(BETFNCommission.Description)));
    end;

    procedure CreateCommission(var BETFNCommission: Record "Commission"; CommissionDescription: Text[50])
    begin
        BETFNCommission.Init();
        BETFNCommission.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNCommission.FieldNo(Code), Database::"Commission"));
        BETFNCommission.Validate(Description, CommissionDescription);
        BETFNCommission.Insert(false);
    end;

    procedure CreateAgentWithoutCommission(var BETFNAgent: Record "BET FN Agent")
    begin
        BETFNAgent.Init();
        BETFNAgent.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNAgent.FieldNo(Code), Database::"BET FN Agent"));
        BETFNAgent.Validate(Description, 'Commission validation agent');
        BETFNAgent.Validate("Personal Accounting", false);
        BETFNAgent.Insert(false);
    end;

    /// <summary>
    /// Create Agent
    /// </summary>
    /// <param name="BETFNAgent"></param>
    procedure CreateAgent(var BETFNAgent: Record "BET FN Agent")
    var
        BETFNCommission: Record "Commission";
    begin
        CreateCommission(BETFNCommission);

        BETFNAgent.Init();
        BETFNAgent.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNAgent.FieldNo(Code), Database::"BET FN Agent"));
        BETFNAgent.Validate(Description, CopyStr(LibraryRandom.RandText(MaxStrLen(BETFNAgent.Description)), 1, MaxStrLen(BETFNAgent.Description)));
#pragma warning disable PC0037 // OnValidate makes rate and code mutually exclusive; existing tests rely on both being set.
        BETFNAgent."BETFN Commission Rate" := LibraryRandom.RandInt(99);
        BETFNAgent."BETFN Commission Code" := BETFNCommission.Code;
#pragma warning restore PC0037
        BETFNAgent.Validate("Personal Accounting", true);
        BETFNAgent.Insert(false);
    end;
}