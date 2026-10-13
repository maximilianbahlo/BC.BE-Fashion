namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.AuditCodes;

codeunit 5241199 "Create Posting Setup"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = rm,
        tabledata "Reason Code" = ri;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        SharedLabelProvider: Codeunit "Shared Label Provider";
        AVISDIFFTok: Label 'AVISDIFF', Locked = true, MaxLength = 10;
        AVISDIFFDescriptionLbl: Label 'Different Advice';
        KBSRAWTok: Label 'KBS-RAW', Locked = true, MaxLength = 10;
        KBSRAWDescriptionLbl: Label 'KBS RAW';


    trigger OnRun()
    begin
        ConfigureFashionSetupPostingOptions();
        CreateDiffAdviceReasonCodeGroups();
        CreateKBSRAWReasonCodeGroups();
        SetupAdviceProcess();
    end;

    local procedure ConfigureFashionSetupPostingOptions()
    begin
        // update Fashion Setup
        if not BETFNFashionSetup.Get() then
            exit;
        BETFNFashionSetup.Validate("Single Ident Allowed", true);
        // Set to true here (CreateSetupData phase) so Cronus can post
        BETFNFashionSetup.Validate("PostWithemptGen.Bus.PosGr.allo", true);
        BETFNFashionSetup.Validate("Use Order Type (Variable) Sal.", false);
        BETFNFashionSetup.Modify(false);
    end;

    local procedure SetupAdviceProcess()
    begin
        if not BETFNFashionSetup.Get() then
            exit;
        BETFNFashionSetup.Validate("Dif. AdviceGenB. Posting Group", SharedLabelProvider.GetInlandLbl());
        BETFNFashionSetup.Validate("Dif. Advice Reason Code", AVISDIFFTok);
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

    local procedure CreateDiffAdviceReasonCodeGroups(): Code[20]
    var
        DiffrentAvisReasonCode: Record "Reason Code";
    begin
        Clear(DiffrentAvisReasonCode);
        CreateDiffAdviceReasonCodeGroup(DiffrentAvisReasonCode, AVISDIFFTok, AVISDIFFDescriptionLbl);
        exit(AVISDIFFTok);
    end;

    procedure CreateKBSRAWReasonCodeGroups(): Code[20]
    var
        ReasonCode: Record "Reason Code";
    begin
        Clear(ReasonCode);
        CreateDiffAdviceReasonCodeGroup(ReasonCode, KBSRAWTok, KBSRAWDescriptionLbl);
        exit(KBSRAWTok);
    end;
}