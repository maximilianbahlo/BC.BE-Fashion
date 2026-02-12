/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407704 "BET FN EDI Import Message"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Setup" = r;

    trigger OnRun()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        //INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
        //ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
        //INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
        //INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
        //INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
        //ININVOICMgt_LC: Codeunit "BET FN IN INVOIC Mgt";
        //INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
    begin
        if FileName_G = '' then
            exit;

        EDISetup_LT.Get();

        case SourceType_G of
            EDISetup_LT."PRICAT Message Name":
                //INPRICATMgt_LC.SetHideDialog(HideDialog_G);
                //INPRICATMgt_LC.ImportFromFile(FileName_G);
                BETFNINEDIMessageMgt.Import(EDISetup_LT."PRICAT Message Name", FileName_G, HideDialog_G);
            EDISetup_LT."ORDRSP Message name":
                //INORDRSPMgt_LC.SetHideDialog(HideDialog_G);
                //INORDRSPMgt_LC.ImportFromFile(FileName_G);
                BETFNINEDIMessageMgt.Import(EDISetup_LT."ORDRSP Message name", FileName_G, HideDialog_G);
            EDISetup_LT."DESADV Message name":
                //INDESADVMgt_LC.SetHideDialog(HideDialog_G);
                //INDESADVMgt_LC.ImportFromFile(FileName_G);
                BETFNINEDIMessageMgt.Import(EDISetup_LT."DESADV Message name", FileName_G, HideDialog_G);
            EDISetup_LT."SLSRPT Message name":
                // !! INSLSRPTMgt_LC.SetHideDialog(HideDialog_G);
                //INSLSRPTMgt_LC.ImportFromFile(FileName_G);
                BETFNINEDIMessageMgt.Import(EDISetup_LT."SLSRPT Message name", FileName_G, HideDialog_G);
            EDISetup_LT."INVRPT Message name":
                // !! ININVRPTMgt_LC.SetHideDialog(HideDialog_G);
                //ININVRPTMgt_LC.ImportFromFile(FileName_G);
                BETFNINEDIMessageMgt.Import(EDISetup_LT."INVRPT Message name", FileName_G, HideDialog_G);
            EDISetup_LT."ORDERS Message name":
                //INORDERSMgt_LC.SetHideDialog(HideDialog_G);
                //INORDERSMgt_LC.ImportFromFile2(FileName_G);
                BETFNINEDIMessageMgt.Import(EDISetup_LT."ORDERS Message name", FileName_G, HideDialog_G);
            EDISetup_LT."INVOIC Message name":
                BETFNINEDIMessageMgt.Import(EDISetup_LT."INVOIC Message name", FileName_G, HideDialog_G);
#pragma warning disable AL0432 // Task#37394             
            EDISetup_LT."REMADV Message Name":
#pragma warning restore AL0432 // Task#37394
                Error('Verboten');
            // INREMADVMgt_LC.ImportFromFile(FileName_G);

            else
                OnEDIImportMessageOnRunElseCase(SourceType_G, FileName_G, HideDialog_G);
        end;
    end;

    var
        HideDialog_G: Boolean;
        FileName_G: Text[2048];
        SourceType_G: Text;

    procedure SetInEdiSourceType(SourceType_P: Text)
    begin
        SourceType_G := SourceType_P;
    end;

    procedure SetFileName(FileName_P: Text)
    begin
        FileName_G := CopyStr(FileName_P, 1, MaxStrLen(FileName_G));
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnEDIImportMessageOnRunElseCase(SourceType: Text; FileName: Text; HideDialog: Boolean)
    begin
    end;
}