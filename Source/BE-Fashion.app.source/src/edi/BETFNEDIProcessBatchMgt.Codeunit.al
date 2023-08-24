/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407701 "BET FN EDI Process Batch Mgt"
{

    trigger OnRun()
    var
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        EDISetup_LT: Record "BET FN EDI Setup";
        ININVOICMgt_LC: Codeunit "BET FN IN INVOIC Mgt";
        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
        RecordVariant: Variant;
        MessageTypeNotAllowedErr: Label 'Message Type not allowed.';
    begin
        EDISetup_LT.Get();

        case SourceType_G of
            EDISetup_LT."PRICAT Message Name":
                begin
                    /*
                    INPRICATMgt_LC.SetHideDialog(HideDialog_G);
                    INPRICATMgt_LC.ProcessBatchInPricat(INPRICATHeader_LT, true, FromImport_G);
                    */
                    RecordVariant := INPRICATHeader_LT;
                    BETFNINEDIMessageMgt.Process(EDISetup_LT."PRICAT Message Name", RecordVariant, true, FromImport_G, HideDialog_G);
                end;
            EDISetup_LT."ORDRSP Message name":
                begin
                    /*
                    INORDRSPMgt_LC.SetHideDialog(HideDialog_G);
                    INORDRSPMgt_LC.BatchProcessInORDRSP(INORDRSPHeader_LT, FromImport_G);
                    */
                    RecordVariant := INORDRSPHeader_LT;
                    BETFNINEDIMessageMgt.Process(EDISetup_LT."ORDRSP Message name", RecordVariant, true, FromImport_G, HideDialog_G);
                end;
            EDISetup_LT."DESADV Message name":
                begin
                    /*
                    INDESADVMgt_LC.SetHideDialog(HideDialog_G);
                    INDESADVMgt_LC.BatchProcessInDESADV(INDESADVHeader_LT, FromImport_G);
                    */
                    RecordVariant := INDESADVHeader_LT;
                    BETFNINEDIMessageMgt.Process(EDISetup_LT."DESADV Message name", RecordVariant, true, FromImport_G, HideDialog_G);
                end;
            EDISetup_LT."INVOIC Message name":
                begin
                    ININVOICHeader_LT.SetRange("Document created", false);
                    /*
                    ININVOICMgt_LC.SetHideDialog(HideDialog_G);
                    ININVOICMgt_LC.BatchProcessInINVOIC(ININVOICHeader_LT, FromImport_G);
                    */
                    RecordVariant := ININVOICHeader_LT;
                    BETFNINEDIMessageMgt.Process(EDISetup_LT."INVOIC Message name", RecordVariant, true, FromImport_G, HideDialog_G);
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

    procedure SetSourceType(SourceType_P: Text[6]; FromImport_P: Boolean; HideDialog_P: Boolean)
    begin
        SourceType_G := SourceType_P;
        FromImport_G := FromImport_P;
        HideDialog_G := HideDialog_P;
    end;
}