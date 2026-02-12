/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407700 "BET FN EDI Process Mgt"
{
    // Erstellung einer möglichst generischen CU zur Verarbeitung aller EDI Nachrichtentypen
    //                       Archivierung nach erfolgreichem SLSRPT/INVRPT (#779)
    Access = Public;
    Permissions = tabledata "BET FN EDI Export Handler" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN IN DESADV Header" = r,
                      tabledata "BET FN IN INVOIC Header" = r,
                      tabledata "BET FN IN INVRPT Header" = rd,
                      tabledata "BET FN IN ORDERS Header" = rd,
                      tabledata "BET FN IN ORDRSP Header" = rd,
                      tabledata "BET FN IN PRICAT Line" = r,
                      tabledata "BET FN IN SLSRPT Header" = rd;

    trigger OnRun()
    var
        InputParameterSourceTypeNotDefinedErr: Label 'Input parameter Source Type %1 not defined.', Comment = '%1';
    begin
        case SourceType_G of
            Database::"BET FN IN PRICAT Line":
                ProcessInPricat(SourceNo_G, SourceLineEntryNo_G);
            Database::"BET FN IN ORDRSP Header":
                ProcessInOrdrsp(SourceNo_G, FromImport_G);
            Database::"BET FN IN DESADV Header":
                ProcessInDesadv(SourceNo_G, FromImport_G);
            Database::"BET FN IN SLSRPT Header":
                ProcessInSlsrpt(SourceNo_G, FromImport_G);
            Database::"BET FN IN INVRPT Header":
                ProcessInInvrpt(SourceNo_G, FromImport_G);
            Database::"BET FN IN INVOIC Header":
                ProcessInInvoic(SourceNo_G, FromImport_G);
            Database::"BET FN IN ORDERS Header":
                ProcessInOrders(SourceNo_G, FromImport_G);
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
                ProcessEdiExportHandler(SourceLineEntryNo_G);
            Database::"BET FN EDI File Browser":
                ProcessImportMessageType(CopyStr(SourceNo_G, 1, 6), SourceLineEntryNo_G);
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

    local procedure ProcessInPricat(SourceNo_P: Code[20]; SourceLineNo_P: Integer)
    var
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
    begin
        INPRICATLine_LT.Get(SourceNo_P, SourceLineNo_P);
        INPRICATMgt_LC.SetHideDialog(HideDialog_G);
        INPRICATMgt_LC.ProcessINPricatLineForItem(INPRICATLine_LT);
    end;

    local procedure ProcessInOrdrsp(SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
    begin
        INORDRSPHeader_LT.Get(SourceNo_P);
        INORDRSPMgt_LC.SetHideDialog(HideDialog_G);
        if INORDRSPMgt_LC.ProcessInORDRSP(INORDRSPHeader_LT, FromImport_P) then
            INORDRSPHeader_LT.Delete(true);
    end;

    local procedure ProcessInDesadv(SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
    begin
        INDESADVHeader_LT.Get(SourceNo_P);
        INDESADVMgt_LC.SetHideDialog(HideDialog_G);
        INDESADVMgt_LC.ProcessInDESADV(INDESADVHeader_LT, FromImport_P);
    end;

    local procedure ProcessInSlsrpt(SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
    begin
        INSLSRPTHeader_LT.Get(SourceNo_P);
        INSLSRPTMgt_LC.SetHideDialog(true);
        if INSLSRPTMgt_LC.ProcessInSLSRPT(INSLSRPTHeader_LT, FromImport_P) then
            INSLSRPTHeader_LT.Delete(true);
        //statt: INSLSRPTMgt_LC.ProcessInSLSRPT(INSLSRPTHeader_LT,FromImport_P)
    end;

    local procedure ProcessInInvrpt(SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
    begin
        ININVRPTHeader_LT.Get(SourceNo_P);
        ININVRPTMgt_LC.SetHideDialog(HideDialog_G);
        if ININVRPTMgt_LC.ProcessInInvrpt(ININVRPTHeader_LT, FromImport_P) then
            ININVRPTHeader_LT.Delete(true);
        //statt: ININVRPTMgt_LC.ProcessInInvrpt(ININVRPTHeader_LT,FromImport_P);
    end;

    local procedure ProcessInInvoic(SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICMgt_LC: Codeunit "BET FN IN INVOIC Mgt";
    begin
        ININVOICHeader_LT.Get(SourceNo_P);
        ININVOICMgt_LC.SetHideDialog(HideDialog_G);
        ININVOICMgt_LC.ProcessInINVOIC(ININVOICHeader_LT, FromImport_P);
    end;

    local procedure ProcessInOrders(SourceNo_P: Code[20]; FromImport_P: Boolean)
    var
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
    begin
        INORDERSHeader_LT.Get(SourceNo_P);
        INORDERSMgt_LC.SetHideDialog(HideDialog_G);
        if INORDERSMgt_LC.ProcessInORDERS(INORDERSHeader_LT, FromImport_P) then
            INORDERSHeader_LT.Delete(true);
    end;

    local procedure ProcessOutOrders()
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        MessageName: Text[6];
        ErrorText: Text;
        NoMessageNameForEDIDocumentTypeErr: Label 'There is no message name configured for the EDI document type %1.', Comment = '%1 EDI document type';
    begin
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDERS");
        MessageName := BETFNEDIExportMgt.GetMessageNameFromOUTDocumentType(BETFNEDIExportHandler."EDI Document Type"::"OUT ORDERS");

        if MessageName = '' then
            Error(NoMessageNameForEDIDocumentTypeErr, BETFNEDIExportHandler."EDI Document Type"::"OUT ORDERS");

        BETFNOUTEDIMessageMgt.ProcessEntryForExport(MessageName, BETFNEDIExportHandler, true, ErrorText);
    end;

    local procedure ProcessOutSlsrpt()
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        MessageName: Text[6];
        ErrorText: Text;
        NoMessageNameForEDIDocumentTypeErr: Label 'There is no message name configured for the EDI document type %1.', Comment = '%1 EDI document type';
    begin
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT SLSRPT");
        MessageName := BETFNEDIExportMgt.GetMessageNameFromOUTDocumentType(BETFNEDIExportHandler."EDI Document Type"::"OUT SLSRPT");

        if MessageName = '' then
            Error(NoMessageNameForEDIDocumentTypeErr, BETFNEDIExportHandler."EDI Document Type"::"OUT SLSRPT");

        BETFNOUTEDIMessageMgt.ProcessEntryForExport(MessageName, BETFNEDIExportHandler, true, ErrorText);
    end;


    local procedure ProcessOutInvrpt()
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        MessageName: Text[6];
        ErrorText: Text;
        NoMessageNameForEDIDocumentTypeErr: Label 'There is no message name configured for the EDI document type %1.', Comment = '%1 EDI document type';
    begin
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT INVRPT");

        MessageName := BETFNEDIExportMgt.GetMessageNameFromOUTDocumentType(BETFNEDIExportHandler."EDI Document Type"::"OUT INVRPT");

        if MessageName = '' then
            Error(NoMessageNameForEDIDocumentTypeErr, BETFNEDIExportHandler."EDI Document Type"::"OUT INVRPT");

        BETFNOUTEDIMessageMgt.ProcessEntryForExport(MessageName, BETFNEDIExportHandler, true, ErrorText);
    end;

    local procedure ProcessOutPricat()
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        MessageName: Text[6];
        ErrorText: Text;
        NoMessageNameForEDIDocumentTypeErr: Label 'There is no message name configured for the EDI document type %1.', Comment = '%1 EDI document type';
    begin
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT PRICAT");
        //BETFNEDIExportMgt.ExportOutPricat(BETFNEDIExportHandler);
        MessageName := BETFNEDIExportMgt.GetMessageNameFromOUTDocumentType(BETFNEDIExportHandler."EDI Document Type"::"OUT PRICAT");

        if MessageName = '' then
            Error(NoMessageNameForEDIDocumentTypeErr, BETFNEDIExportHandler."EDI Document Type"::"OUT PRICAT");

        BETFNOUTEDIMessageMgt.ProcessEntryForExport(MessageName, BETFNEDIExportHandler, true, ErrorText);

    end;

    local procedure ProcessOutOrdrsp()
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        MessageName: Text[6];
        ErrorText: Text;
        NoMessageNameForEDIDocumentTypeErr: Label 'There is no message name configured for the EDI document type %1.', Comment = '%1 EDI document type';
    begin
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDRSP");
        MessageName := BETFNEDIExportMgt.GetMessageNameFromOUTDocumentType(BETFNEDIExportHandler."EDI Document Type"::"OUT ORDRSP");

        if MessageName = '' then
            Error(NoMessageNameForEDIDocumentTypeErr, BETFNEDIExportHandler."EDI Document Type"::"OUT ORDRSP");

        BETFNOUTEDIMessageMgt.ProcessEntryForExport(MessageName, BETFNEDIExportHandler, true, ErrorText);
    end;

    local procedure ProcessOutDesadv()
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        MessageName: Text[6];
        ErrorText: Text;
        NoMessageNameForEDIDocumentTypeErr: Label 'There is no message name configured for the EDI document type %1.', Comment = '%1 EDI document type';
    begin
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV");
        MessageName := BETFNEDIExportMgt.GetMessageNameFromOUTDocumentType(BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV");

        if MessageName = '' then
            Error(NoMessageNameForEDIDocumentTypeErr, BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV");

        BETFNOUTEDIMessageMgt.ProcessEntryForExport(MessageName, BETFNEDIExportHandler, true, ErrorText);
    end;

    local procedure ProcessOutInvoic()
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        MessageName: Text[6];
        ErrorText: Text;
        NoMessageNameForEDIDocumentTypeErr: Label 'There is no message name configured for the EDI document type %1.', Comment = '%1 EDI document type';
    begin
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT INVOIC");
        MessageName := BETFNEDIExportMgt.GetMessageNameFromOUTDocumentType(BETFNEDIExportHandler."EDI Document Type"::"OUT INVOIC");

        if MessageName = '' then
            Error(NoMessageNameForEDIDocumentTypeErr, BETFNEDIExportHandler."EDI Document Type"::"OUT INVOIC");

        BETFNOUTEDIMessageMgt.ProcessEntryForExport(MessageName, BETFNEDIExportHandler, true, ErrorText);
    end;

    local procedure ProcessEdiExportHandler(SourceEntryNo_P: Integer)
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