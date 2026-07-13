namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Foundation.NoSeries;
using Microsoft.Foundation.UOM;

codeunit 5240899 "Create Posting Setup"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = RM,
        tabledata "Reason Code" = RI;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        SharedLabelProvider: Codeunit "Shared Label Provider";
        AVISDIFFLbl: Label 'AVISDIFF', MaxLength = 10;
        AVISDIFFDescriptionLbl: Label 'Different Advice';


    trigger OnRun()
    begin
        ConfigureFashionSetupPostingOptions();
        CreateDiffAdviceReasonCodeGroups();
        SetupAdviceProcess();
    end;

    local procedure ConfigureFashionSetupPostingOptions()
    begin
        // update Fashion Setup
        if not BETFNFashionSetup.Get() then
            exit;
        BETFNFashionSetup.Validate("PostWithemptGen.Bus.PosGr.allo", true);
        BETFNFashionSetup.Validate("Non Gross Sales Price necess.", true);
        BETFNFashionSetup.Validate(PostWithEmptVATBusPosGrAllowed, true);
        BETFNFashionSetup.Validate("Single Ident Allowed", true);
        BETFNFashionSetup.Modify(false);
    end;

    local procedure SetupAdviceProcess()
    begin
        if not BETFNFashionSetup.Get() then
            exit;
        BETFNFashionSetup.Validate("Dif. AdviceGenB. Posting Group", SharedLabelProvider.GetInlandLbl());
        BETFNFashionSetup.Validate("Dif. Advice Reason Code", AVISDIFFLbl);
        BETFNFashionSetup.Modify(false);
    end;

    local procedure CreateDiffAdviceReasonCodeGroup(var DiffrentAvisReasonCode: Record "Reason Code"; Code: Code[10]; Description: Text[100])
    begin
        if DiffrentAvisReasonCode.Get(Code) then
            exit;
        DiffrentAvisReasonCode.Init();
        DiffrentAvisReasonCode.Validate("Code", Code);
        DiffrentAvisReasonCode.Validate("Description", Description);
        DiffrentAvisReasonCode.Insert(false);
    end;

    local procedure CreateDiffAdviceReasonCodeGroups()
    var
        DiffrentAvisReasonCode: Record "Reason Code";
    begin
        Clear(DiffrentAvisReasonCode);
        CreateDiffAdviceReasonCodeGroup(DiffrentAvisReasonCode, AVISDIFFLbl, AVISDIFFDescriptionLbl);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Fashion Setup", OnAfterInsertEvent, '', false, false)]
    local procedure OnAfterInsertFashionSetup(var Rec: Record "BET FN Fashion Setup")
    begin
        Rec.Validate("Non Gross Sales Price necess.", true); //So Cronus runs through, while initializing demo data
        Rec.Validate(PostWithEmptVATBusPosGrAllowed, true);
        Rec.Modify(false);
    end;
}
