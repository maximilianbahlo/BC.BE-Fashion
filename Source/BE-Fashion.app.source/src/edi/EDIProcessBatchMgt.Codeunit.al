/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407701 "EDI Process Batch Mgt."
{

    trigger OnRun()
    var
        INPRICATHeader_LT: Record "IN PRICAT Header";
        INORDRSPHeader_LT: Record "IN ORDRSP Header";
        INDESADVHeader_LT: Record "IN DESADV Header";
        ININVOICHeader_LT: Record "IN INVOIC Header";
        INORDERSHeader_LT: Record "IN ORDERS Header";
        EDISetup_LT: Record "EDI Setup";
        INPRICATMgt_LC: Codeunit "IN PRICAT Mgt.";
        INORDRSPMgt_LC: Codeunit "IN ORDRSP Mgt.";
        INDESADVMgt_LC: Codeunit "IN DESADV Mgt.";
        ININVOICMgt_LC: Codeunit "IN INVOIC Mgt.";
        INORDERSMgt_LC: Codeunit "IN ORDERS Mgt.";
        MessageTypeNotAllowedErr: Label 'Message Type not allowed.';
    begin
        EDISetup_LT.Get();

        case SourceType_G of
            EDISetup_LT."PRICAT Message Name":
                begin
                    INPRICATMgt_LC.SetHideDialog(HideDialog_G);
                    INPRICATMgt_LC.ProcessBatchInPricat(INPRICATHeader_LT, true, FromImport_G);
                end;
            EDISetup_LT."ORDRSP Message name":
                begin
                    INORDRSPMgt_LC.SetHideDialog(HideDialog_G);
                    INORDRSPMgt_LC.BatchProcessInORDRSP(INORDRSPHeader_LT, FromImport_G);
                end;
            EDISetup_LT."DESADV Message name":
                begin
                    INDESADVMgt_LC.SetHideDialog(HideDialog_G);
                    INDESADVMgt_LC.BatchProcessInDESADV(INDESADVHeader_LT, FromImport_G);
                end;
            EDISetup_LT."INVOIC Message name":
                begin
                    ININVOICHeader_LT.SetRange("Document created", false);
                    ININVOICMgt_LC.SetHideDialog(HideDialog_G);
                    ININVOICMgt_LC.BatchProcessInINVOIC(ININVOICHeader_LT, FromImport_G);
                end;
            EDISetup_LT."ORDERS Message name":
                begin
                    INORDERSMgt_LC.SetHideDialog(HideDialog_G);
                    INORDERSMgt_LC.BatchProcessInORDERS(INORDERSHeader_LT, FromImport_G);
                end;
            else
                Error(MessageTypeNotAllowedErr);
        end;
    end;

    var
        SourceType_G: Text[6];
        FromImport_G: Boolean;
        HideDialog_G: Boolean;

    [Scope('OnPrem')]
    procedure SetSourceType(SourceType_P: Text[6]; FromImport_P: Boolean; HideDialog_P: Boolean)
    begin
        SourceType_G := SourceType_P;
        FromImport_G := FromImport_P;
        HideDialog_G := HideDialog_P;
    end;
}

