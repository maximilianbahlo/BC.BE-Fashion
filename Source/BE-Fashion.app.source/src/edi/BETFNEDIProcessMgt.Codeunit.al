/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407700 "BET FN EDI Process Mgt"
{
    // Erstellung einer möglichst generischen CU zur Verarbeitung aller EDI Nachrichtentypen
    // BEDAV BL 23.12.2016 : Exportfunktionsaufrufe korrigiert (#743)
    //                       Archivierung nach erfolgreichem SLSRPT/INVRPT (#779)


    trigger OnRun()
    var
        InputParameterSourceTypeNotDefinedErr: Label 'Input parameter Source Type %1 not defined.', Comment = '%1';
    begin
        case SourceType_G of
            Database::"BET FN IN PRICAT Line":
                ProcessInPricat(SourceType_G, SourceNo_G, FromImport_G, SourceLineEntryNo_G);
            Database::"BET FN IN ORDRSP Header":
                ProcessInOrdrsp(SourceType_G, SourceNo_G, FromImport_G);
            Database::"BET FN IN DESADV Header":
                ProcessInDesadv(SourceType_G, SourceNo_G, FromImport_G);
            Database::"BET FN IN SLSRPT Header":
                ProcessInSlsrpt(SourceType_G, SourceNo_G, FromImport_G);
            Database::"BET FN IN INVRPT Header":
                ProcessInInvrpt(SourceType_G, SourceNo_G, FromImport_G);
            Database::"BET FN IN INVOIC Header":
                ProcessInInvoic(SourceType_G, SourceNo_G, FromImport_G);
            Database::"BET FN IN ORDERS Header":
                ProcessInOrders(SourceType_G, SourceNo_G, FromImport_G);
            Database::"BET FN OUT ORDERS Header":
                ProcessOutOrders();
            Database::"BET FN OUT SLSRPT Header":
                ProcessOutSlsrpt();
            Database::"BET FN OUT INVRPT Header":
                ProcessOutInvrpt();
            Database::"BET FN OUT PRICAT Header":
                ProcessOutPricat();
            Database::"BET FN OUT ORDRSP Header":
                ProcessOutOrdrsp();
            Database::"BET FN OUT DESADV Header":
                ProcessOutDesadv();
            Database::"BET FN OUT INVOIC Header":
                ProcessOutInvoic();
            Database::"BET FN EDI Export Handler":
                ProcessEdiExportHandler(SourceType_G, SourceLineEntryNo_G);
            Database::"BET FN EDI File Browser":
                ProcessImportMessageType(SourceNo_G, SourceLineEntryNo_G);
            else
                Error(InputParameterSourceTypeNotDefinedErr, SourceType_G);
        end;
    end;

    var
        FromImport_G: Boolean;
        HideDialog_G: Boolean;
        SourceNo_G: Code[20];
        SourceLineEntryNo_G: Integer;
        SourceType_G: Integer;

    local procedure ProcessInPricat(SourceType_P: Integer; SourceNo_P: Code[20]; FromImport_P: Boolean; SourceLineNo_P: Integer)
    var
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
    begin
        INPRICATLine_LT.Get(SourceNo_P, SourceLineNo_P);
        INPRICATMgt_LC.SetHideDialog(HideDialog_G);
        INPRICATMgt_LC.ProcessINPricatLineForItem(INPRICATLine_LT);
    end;

    local procedure ProcessInOrdrsp(SourceType_P: Integer; SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
    begin
        INORDRSPHeader_LT.Get(SourceNo_P);
        INORDRSPMgt_LC.SetHideDialog(HideDialog_G);
        if INORDRSPMgt_LC.ProcessInORDRSP(INORDRSPHeader_LT, FromImport_P) then
            INORDRSPHeader_LT.Delete(true);
    end;

    local procedure ProcessInDesadv(SourceType_P: Integer; SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
    begin
        INDESADVHeader_LT.Get(SourceNo_P);
        INDESADVMgt_LC.SetHideDialog(HideDialog_G);
        INDESADVMgt_LC.ProcessInDESADV(INDESADVHeader_LT, FromImport_P);
    end;

    local procedure ProcessInSlsrpt(SourceType_P: Integer; SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
    begin
        INSLSRPTHeader_LT.Get(SourceNo_P);
        // BEDAV SCH BL 23.12.2016 ...
        INSLSRPTMgt_LC.SetHideDialog(true);
        if INSLSRPTMgt_LC.ProcessInSLSRPT(INSLSRPTHeader_LT, FromImport_P) then
            INSLSRPTHeader_LT.Delete(true);
        //statt: INSLSRPTMgt_LC.ProcessInSLSRPT(INSLSRPTHeader_LT,FromImport_P)
        // ... BEDAV SCH BL 23.12.2016
    end;

    local procedure ProcessInInvrpt(SourceType_P: Integer; SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
    begin
        ININVRPTHeader_LT.Get(SourceNo_P);
        ININVRPTMgt_LC.SetHideDialog(HideDialog_G);
        // BEDAV BL 23.12.2016 ...
        if ININVRPTMgt_LC.ProcessInInvrpt(ININVRPTHeader_LT, FromImport_P) then
            ININVRPTHeader_LT.Delete(true);
        //statt: ININVRPTMgt_LC.ProcessInInvrpt(ININVRPTHeader_LT,FromImport_P);
        // ... BEDAV BL 23.12.2016
    end;

    local procedure ProcessInInvoic(SourceType_P: Integer; SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICMgt_LC: Codeunit "BET FN IN INVOIC Mgt";
    begin
        ININVOICHeader_LT.Get(SourceNo_P);
        ININVOICMgt_LC.SetHideDialog(HideDialog_G);
        ININVOICMgt_LC.ProcessInINVOIC(ININVOICHeader_LT, FromImport_P);
    end;

    local procedure ProcessInOrders(SourceType_P: Integer; SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
    begin
        //BEDAV BL 07.06.2016
        INORDERSHeader_LT.Get(SourceNo_P);
        INORDERSMgt_LC.SetHideDialog(HideDialog_G);
        if INORDERSMgt_LC.ProcessInORDERS(INORDERSHeader_LT, FromImport_P) then
            INORDERSHeader_LT.Delete(true);
    end;

    local procedure ProcessOutOrders()
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
        EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT ORDERS");
        EDIExportMgt_LC.ExportOutOrders(EDIExportHandler_LT);
    end;

    local procedure ProcessOutSlsrpt()
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
        EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT");
        EDIExportMgt_LC.ExportOutSlsrpt(EDIExportHandler_LT);
    end;

    local procedure ProcessOutInvrpt()
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
        EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT INVRPT");
        EDIExportMgt_LC.ExportOutInvrpt(EDIExportHandler_LT);
    end;

    local procedure ProcessOutPricat()
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
        EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT");
        EDIExportMgt_LC.ExportOutPricat(EDIExportHandler_LT);
    end;

    local procedure ProcessOutOrdrsp()
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
        EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT ORDRSP");
        EDIExportMgt_LC.ExportOutOrdrsp(EDIExportHandler_LT); //BEDAV BL 23.12.2016 statt: ExportOutPricat
    end;

    local procedure ProcessOutDesadv()
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
        EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV");
        EDIExportMgt_LC.ExportOutDesadv(EDIExportHandler_LT); //BEDAV BL 23.12.2016 statt: ExportOutPricat
    end;

    local procedure ProcessOutInvoic()
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
        EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC");
        EDIExportMgt_LC.ExportOutInvoic(EDIExportHandler_LT);
    end;

    local procedure ProcessEdiExportHandler(SourceType_P: Integer; SourceEntryNo_P: Integer)
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        NoValidStatusErr: Label 'No valid Status.';
    begin
        EDIExportHandler_LT.Get(SourceEntryNo_P);
        Clear(EDIExportMgt_LC);

        case EDIExportHandler_LT.Status of
            EDIExportHandler_LT.Status::Create:
                EDIExportMgt_LC.ProcessEntryForCreation(EDIExportHandler_LT);
            else
                Error(NoValidStatusErr);
        end;
    end;

    /// <summary>
    /// Startet den Import eines Nachrichtentypes
    /// </summary>
    /// <param name="MessageType"></param>
    /// <param name="FieldNo"></param>
    procedure ProcessImportMessageType(MessageType: Text[6]; FieldNo: Integer)
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIFileBrowserMgt: Codeunit "BET FN EDI File Browser Mgt";
        IsHandled: Boolean;
    begin
        BETFNEDISetup.Get();

        case MessageType of
            BETFNEDISetup."PRICAT Message Name":
                BETFNEDIFileBrowserMgt.StartImportEdiFiles(BETFNEDISetup."PRICAT Message Name");
            BETFNEDISetup."ORDRSP Message name":
                BETFNEDIFileBrowserMgt.StartImportEdiFiles(BETFNEDISetup."ORDRSP Message name");
            BETFNEDISetup."DESADV Message name":
                BETFNEDIFileBrowserMgt.StartImportEdiFiles(BETFNEDISetup."DESADV Message name");
            BETFNEDISetup."SLSRPT Message name":
                BETFNEDIFileBrowserMgt.StartImportEdiFiles(BETFNEDISetup."SLSRPT Message name");
            BETFNEDISetup."INVRPT Message name":
                BETFNEDIFileBrowserMgt.StartImportEdiFiles(BETFNEDISetup."INVRPT Message name");
            BETFNEDISetup."INVOIC Message name":
                BETFNEDIFileBrowserMgt.StartImportEdiFiles(BETFNEDISetup."INVOIC Message name");
            BETFNEDISetup."ORDERS Message name":
                BETFNEDIFileBrowserMgt.StartImportEdiFiles(BETFNEDISetup."ORDERS Message name");
            //BEDAV BL 07.04.2016
            // !! EDISetup_LT."REMADV Message Name": EDIMgt_LC.StartImportEdiFiles(EDISetup_LT."REMADV Message Name");
            else begin
                IsHandled := false;
                OnProcessImportMessageTypeElseCase(MessageType, IsHandled);

                if not IsHandled then
                    BETFNEDIFileBrowserMgt.StartImportEdiFiles('');
            end;
        end;
    end;

    procedure SetParameter(SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineEntryNo_P: Integer; FromImport_P: Boolean; HideDialog_P: Boolean)
    begin
        SourceType_G := SourceType_P;
        SourceNo_G := SourceNo_P;
        FromImport_G := FromImport_P;
        HideDialog_G := HideDialog_P;
        SourceLineEntryNo_G := SourceLineEntryNo_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessImportMessageTypeElseCase(MessageType: Text[6]; var IsHandled: Boolean)
    begin
    end;
}