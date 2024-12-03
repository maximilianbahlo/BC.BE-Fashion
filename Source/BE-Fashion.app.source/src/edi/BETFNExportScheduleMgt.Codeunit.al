/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407706 "BET FN Export Schedule Mgt"
{
    // beterna TSC 22.08.2017 Anp. OUT INVRPT mit Korrekturbuchung


    trigger OnRun()
    var
        ExportSchedule_LT: Record "BET FN Export Schedule";
    begin
        ExportSchedule_LT.Reset();
        ProcessExportSchedule(ExportSchedule_LT);
    end;

    procedure ProcessExportSchedule(var ExportSchedule_PT: Record "BET FN Export Schedule")
    begin
        ExportSchedule_PT.SetRange("Earliest Export Date", 0D, WorkDate());

        // erst mal prüfen, ob es einen INVRPT-Vollexport geben soll, diese müssen vor der eigentlichen INVRPT-Verarbeitung berechnet werden
        ExportSchedule_PT.SetRange("Use for INVRPT Full Export", true);

        if ExportSchedule_PT.FindSet(true) then
            repeat
                ProcessOutInvrptFullExport(ExportSchedule_PT.Code);
                ExportSchedule_PT.CalculateNextExport(ExportSchedule_PT);
            until ExportSchedule_PT.Next() = 0;

        ExportSchedule_PT.SetRange("Use for INVRPT Full Export", false);

        if ExportSchedule_PT.FindSet(true) then
            repeat
                if ExportSchedule_PT."Use for OUT SLSRPT" then
                    ProcessOutSlsrpt(ExportSchedule_PT);
                if ExportSchedule_PT."Use for OUT INVRPT" then
                    ProcessOutInvrpt(ExportSchedule_PT.Code, ExportSchedule_PT."Earliest Export Date");
                ExportSchedule_PT.CalculateNextExport(ExportSchedule_PT);
            until ExportSchedule_PT.Next() = 0;
    end;

    local procedure ProcessOutSlsrpt(var ExportSchedule_PT: Record "BET FN Export Schedule")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIExportHeader_LT: Record "BET FN EDI Export Header";
        TempEDIExportHeader_LTT: Record "BET FN EDI Export Header" temporary;
        EDIPartner_LT: Record "BET FN EDI Partner";
        OUTSLSRPTMgt_LC: Codeunit "BET FN OUT SLSRPT Mgt";
        CalcSLSRPTExportEntryList_LQ: Query "BET FN Calc SLSRPT Expt Ent Lt";
    begin
        Clear(OUTSLSRPTMgt_LC);

        TempEDIExportHeader_LTT.DeleteAll();

        // 1. Prüfen, ob für den Zeitraum auch OUT SLSRPT Posten existieren und Belege anlegen
        Clear(CalcSLSRPTExportEntryList_LQ);

        CalcSLSRPTExportEntryList_LQ.SetRange(ExportScheduleCode_Filter, ExportSchedule_PT.Code);

        CalcSLSRPTExportEntryList_LQ.SetRange(CreateOUTSLSRPT_Filter, true);
        CalcSLSRPTExportEntryList_LQ.SetRange(PostingDate_Filter, 0D, ExportSchedule_PT."Earliest Export Date");
        CalcSLSRPTExportEntryList_LQ.SetRange(OUTSLSRPTExported_Filter, false);
        CalcSLSRPTExportEntryList_LQ.SetRange(OUTSLSRPTCreated_Filter, false);
        CalcSLSRPTExportEntryList_LQ.SetRange(EDIExportDocumentCrea_Filter, false);
        CalcSLSRPTExportEntryList_LQ.SetRange(EDIExportEntryType_Filter, EDIExportEntry_LT."EDI Export Entry Type"::"OUT SLSRPT");
        CalcSLSRPTExportEntryList_LQ.Open();
        while CalcSLSRPTExportEntryList_LQ.Read() do begin

            if not EDIPartner_LT.Get(CalcSLSRPTExportEntryList_LQ.EdiPartnerCode) then
                Clear(EDIPartner_LT);

            TempEDIExportHeader_LTT.Reset();
            TempEDIExportHeader_LTT.SetRange("EDI Partner Code", CalcSLSRPTExportEntryList_LQ.EdiPartnerCode);
            TempEDIExportHeader_LTT.SetRange("Vendor No.", CalcSLSRPTExportEntryList_LQ.VendorNo);
            TempEDIExportHeader_LTT.SetRange("Location Code", CalcSLSRPTExportEntryList_LQ.LocationCode);
            TempEDIExportHeader_LTT.SetRange("Posting Date From", CalcSLSRPTExportEntryList_LQ.PostingDate);
            TempEDIExportHeader_LTT.SetRange("Posting Date To", CalcSLSRPTExportEntryList_LQ.PostingDate);
            OnProcessOutSlsrptBeforeTempExpHdrFindFirst(ExportSchedule_PT, TempEDIExportHeader_LTT, CalcSLSRPTExportEntryList_LQ);
            if not TempEDIExportHeader_LTT.FindFirst() then begin
                EDIExportHeader_LT.Init();
                EDIExportHeader_LT."No." := '';
                EDIExportHeader_LT.Insert(true);

                EDIExportHeader_LT."EDI Partner Code" := CalcSLSRPTExportEntryList_LQ.EdiPartnerCode;
                EDIExportHeader_LT."Vendor No." := CalcSLSRPTExportEntryList_LQ.VendorNo;
                EDIExportHeader_LT."Location Code" := CalcSLSRPTExportEntryList_LQ.LocationCode;
                EDIExportHeader_LT."Posting Date From" := CalcSLSRPTExportEntryList_LQ.PostingDate;
                EDIExportHeader_LT."Posting Date To" := CalcSLSRPTExportEntryList_LQ.PostingDate;
                EDIExportHeader_LT."Document Type" := EDIExportHeader_LT."Document Type"::"OUT SLSRPT";

                EDIExportHeader_LT.Modify();

                TempEDIExportHeader_LTT.Init();
                TempEDIExportHeader_LTT.TransferFields(EDIExportHeader_LT);
                TempEDIExportHeader_LTT.Insert();

            end;

            OnProcessOutSlsrptOnAfterTempExpHdrFindFirst(ExportSchedule_PT, TempEDIExportHeader_LTT, CalcSLSRPTExportEntryList_LQ);

        end;

        TempEDIExportHeader_LTT.Reset();
        if TempEDIExportHeader_LTT.FindSet() then
            repeat
                EDIExportHeader_LT.Get(TempEDIExportHeader_LTT."No.");

                // 2. Posten holen
                CalcAndCreateSlsrptEntriesForExport(EDIExportHeader_LT);

                // 3. Export Entry schreiben
                CreateExportHandlerEntry(EDIExportHeader_LT);
            until TempEDIExportHeader_LTT.Next() = 0;
    end;

    procedure CalcAndCreateSlsrptEntriesForExport(EDIExportHeader_PT: Record "BET FN EDI Export Header")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIExportLine_LT: Record "BET FN EDI Export Line";
        CalcSLSRPTEntriyList_LQ: Query "BET FN Calculate SLSRPT Entrs";
        NextLineNo_L: Integer;
    begin
        Clear(CalcSLSRPTEntriyList_LQ);
        CalcSLSRPTEntriyList_LQ.SetRange(EDIExportEntryType_Filter, EDIExportEntry_LT."EDI Export Entry Type"::"OUT SLSRPT");
        CalcSLSRPTEntriyList_LQ.SetRange(ItemLedgerEntryType_Filter, EDIExportEntry_LT."Item Ledger Entry Type"::Sale);
        CalcSLSRPTEntriyList_LQ.SetFilter(LocationCode_Filter, EDIExportHeader_PT."Location Code");
        CalcSLSRPTEntriyList_LQ.SetFilter(VendorNo_Filter, EDIExportHeader_PT."Vendor No.");
        CalcSLSRPTEntriyList_LQ.SetFilter(EDIPartnerCode_Filter, EDIExportHeader_PT."EDI Partner Code");
        CalcSLSRPTEntriyList_LQ.SetRange(PostingDate_Filter, EDIExportHeader_PT."Posting Date From", EDIExportHeader_PT."Posting Date To");
        CalcSLSRPTEntriyList_LQ.SetRange(OUTDocumentCreated_Filter, false);
        CalcSLSRPTEntriyList_LQ.SetRange(EDIExportDocumentCrea_Filter, false);
        if EDIExportHeader_PT.Brand <> '' then
            CalcSLSRPTEntriyList_LQ.SetRange(Brand_Filter, EDIExportHeader_PT.Brand);

        CalcSLSRPTEntriyList_LQ.Open();

        NextLineNo_L := 10000;  // mit Zeilennr. 10000 beginnen, nicht mit 0

        while CalcSLSRPTEntriyList_LQ.Read() do begin
            EDIExportEntry_LT.Get(CalcSLSRPTEntriyList_LQ.EntryNo);

            EDIExportLine_LT.Init();
            EDIExportLine_LT."Document No." := EDIExportHeader_PT."No.";
            EDIExportLine_LT."Line No." := NextLineNo_L;
            NextLineNo_L := NextLineNo_L + 10000;

            EDIExportLine_LT."Posting Date" := EDIExportEntry_LT."Posting Date";
            EDIExportLine_LT."Item No." := EDIExportEntry_LT."Item No.";
            EDIExportLine_LT."Variant Code" := EDIExportEntry_LT."Variant Code";
#pragma warning disable AL0432
            EDIExportLine_LT."Vendor Item No." := EDIExportEntry_LT."Vendor Item No.";
#pragma warning restore AL0432
            EDIExportLine_LT."Vendor Item No. 50" := EDIExportEntry_LT."Vendor Item No. 50";
            EDIExportLine_LT."Size Run" := EDIExportEntry_LT."Size Run";
            EDIExportLine_LT.Size := EDIExportEntry_LT.Size;
            EDIExportLine_LT.Colour := EDIExportEntry_LT.Colour;
            EDIExportLine_LT."EDI Partner Code" := EDIExportEntry_LT."EDI Partner Code";
            EDIExportLine_LT.EAN := EDIExportEntry_LT.EAN;
            EDIExportLine_LT."Realized Gross Sales Price" := EDIExportEntry_LT."Realized Gross Sales Price";
            EDIExportLine_LT.Quantity := EDIExportEntry_LT.Quantity;
            EDIExportLine_LT."Location Code" := EDIExportEntry_LT."Location Code";

            EDIExportLine_LT."Source Type" := Database::"BET FN EDI Export Entry";
            EDIExportLine_LT."Source Entry No." := EDIExportEntry_LT."Entry No.";

            OnBeforeInsertEDIExportLineForSlsRpt(EDIExportEntry_LT, EDIExportLine_LT);

            EDIExportLine_LT.Insert();

            EDIExportEntry_LT."EDI Export Document Created" := true;
            EDIExportEntry_LT."EDI Export Document No." := EDIExportHeader_PT."No.";
            EDIExportEntry_LT.Modify();

        end;
    end;

    local procedure ProcessOutInvrpt(ExportScheduleCode_P: Code[10]; EarliestExportDate_P: Date)
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIExportHeader_LT: Record "BET FN EDI Export Header";
        TempEDIExportHeader_LTT: Record "BET FN EDI Export Header" temporary;
        EDIPartner_LT: Record "BET FN EDI Partner";
        OUTSLSRPTMgt_LC: Codeunit "BET FN OUT SLSRPT Mgt";
        CalcEDIExportEntryList_LQ: Query "BET FN Calc INVRPT Expt Ent Lt";
    begin
        Clear(OUTSLSRPTMgt_LC);

        TempEDIExportHeader_LTT.DeleteAll();

        // 1. Prüfen, ob für den Zeitraum auch OUT INVRPT Posten existieren und Belege anlegen
        Clear(CalcEDIExportEntryList_LQ);

        CalcEDIExportEntryList_LQ.SetRange(ExportScheduleCode_Filter, ExportScheduleCode_P);

        if EarliestExportDate_P <> 0D then
            CalcEDIExportEntryList_LQ.SetRange(PostingDate_Filter, 0D, EarliestExportDate_P);

        // does not work this way, these 3 check marks can be set individually
        /*        
        CalcEDIExportEntryList_LQ.SetRange(CreateOUTINVRPTTransfer_Filter, true);
        CalcEDIExportEntryList_LQ.SetRange(CreateOUTINVRPTInventory_Filte, true);
        CalcEDIExportEntryList_LQ.SetRange(CreateOUTINVRPTAdjustment_Filt, true); //beterna TSC 22.08.2017
        */
        CalcEDIExportEntryList_LQ.SetRange(EDIExportDocumentCrea_Filter, false);
        CalcEDIExportEntryList_LQ.SetRange(OUTSLSRPTExported_Filter, false);
        CalcEDIExportEntryList_LQ.SetRange(OUTSLSRPTCreated_Filter, false);
        CalcEDIExportEntryList_LQ.SetRange(EDIExportEntryType_Filter, EDIExportEntry_LT."EDI Export Entry Type"::"OUT INVRPT");
        CalcEDIExportEntryList_LQ.Open();

        while CalcEDIExportEntryList_LQ.Read() do
            // it is sufficient to set one of the check marks, the out invrpt entries are created based on these check marks
            if CalcEDIExportEntryList_LQ.CreateOUTINVRPTAdjustment or CalcEDIExportEntryList_LQ.CreateOUTINVRPTInventory or CalcEDIExportEntryList_LQ.CreateOUTINVRPTTransfer then begin
                if not EDIPartner_LT.Get(CalcEDIExportEntryList_LQ.EdiPartnerCode) then
                    Clear(EDIPartner_LT);

                TempEDIExportHeader_LTT.Reset();
                TempEDIExportHeader_LTT.SetRange("EDI Partner Code", CalcEDIExportEntryList_LQ.EdiPartnerCode);
                TempEDIExportHeader_LTT.SetRange("Vendor No.", CalcEDIExportEntryList_LQ.VendorNo);

                TempEDIExportHeader_LTT.SetRange("OUT INVRPT Document Type", CalcEDIExportEntryList_LQ.OUTINVRPTDocumentType);
                TempEDIExportHeader_LTT.SetRange("OUT INVRPT Document No.", CalcEDIExportEntryList_LQ.DocumentNo);
                TempEDIExportHeader_LTT.SetRange("OUT INVRPT Type", CalcEDIExportEntryList_LQ.OUTINVRPTType);

                //beterna TSC 22.08.2017...
                case CalcEDIExportEntryList_LQ.OUTINVRPTType of
                    EDIExportEntry_LT."OUT INVRPT Type"::Inventory:
                        TempEDIExportHeader_LTT.SetRange("Location Code", CalcEDIExportEntryList_LQ.LocationCode);
                    EDIExportEntry_LT."OUT INVRPT Type"::Transfer:
                        begin
                            TempEDIExportHeader_LTT.SetRange("Transfer from Location Code", CalcEDIExportEntryList_LQ.TransferfromCode);
                            TempEDIExportHeader_LTT.SetRange("Transfer To Location Code", CalcEDIExportEntryList_LQ.TransfertoCode);
                        end;
                    EDIExportEntry_LT."OUT INVRPT Type"::Adjustment:
                        TempEDIExportHeader_LTT.SetRange("Location Code", CalcEDIExportEntryList_LQ.LocationCode);
                end;

                /*statt:
                if CalcEDIExportEntryList_LQ.OUTINVRPTType = EDIExportEntry_LT."OUT INVRPT Type"::Inventory then begin
                  TempEDIExportHeader_LTT.SetRange("Location Code",CalcEDIExportEntryList_LQ.LocationCode);
                end else begin
                  TempEDIExportHeader_LTT.SetRange("Transfer from Location Code",CalcEDIExportEntryList_LQ.TransferfromCode);
                  TempEDIExportHeader_LTT.SetRange("Transfer To Location Code",CalcEDIExportEntryList_LQ.TransfertoCode);
                end;
                */
                //...beterna TSC 22.08.2017

                TempEDIExportHeader_LTT.SetRange("Posting Date From", CalcEDIExportEntryList_LQ.PostingDate);
                TempEDIExportHeader_LTT.SetRange("Posting Date To", CalcEDIExportEntryList_LQ.PostingDate);
                if not TempEDIExportHeader_LTT.FindFirst() then begin

                    EDIExportHeader_LT.Init();
                    EDIExportHeader_LT."No." := '';
                    EDIExportHeader_LT.Insert(true);

                    EDIExportHeader_LT."EDI Partner Code" := CalcEDIExportEntryList_LQ.EdiPartnerCode;
                    EDIExportHeader_LT."Vendor No." := CalcEDIExportEntryList_LQ.VendorNo;

                    EDIExportHeader_LT."Posting Date From" := CalcEDIExportEntryList_LQ.PostingDate;
                    EDIExportHeader_LT."Posting Date To" := CalcEDIExportEntryList_LQ.PostingDate;

                    EDIExportHeader_LT."Document Type" := EDIExportHeader_LT."Document Type"::"OUT INVRPT";
                    EDIExportHeader_LT."OUT INVRPT Document Type" := CalcEDIExportEntryList_LQ.OUTINVRPTDocumentType;
                    EDIExportHeader_LT."OUT INVRPT Document No." := CalcEDIExportEntryList_LQ.DocumentNo;
                    EDIExportHeader_LT."OUT INVRPT Type" := CalcEDIExportEntryList_LQ.OUTINVRPTType;

                    //beterna TSC 22.08.2017...
                    case CalcEDIExportEntryList_LQ.OUTINVRPTType of
                        EDIExportEntry_LT."OUT INVRPT Type"::Inventory:
                            begin
                                EDIExportHeader_LT."Location Code" := CalcEDIExportEntryList_LQ.LocationCode;
                                EDIExportHeader_LT."Inventory Location Code" := CalcEDIExportEntryList_LQ.LocationCode;
                            end;

                        EDIExportEntry_LT."OUT INVRPT Type"::Transfer:
                            begin
                                EDIExportHeader_LT."Transfer from Location Code" := CalcEDIExportEntryList_LQ.TransferfromCode;
                                EDIExportHeader_LT."Transfer To Location Code" := CalcEDIExportEntryList_LQ.TransfertoCode;
                            end;
                        EDIExportEntry_LT."OUT INVRPT Type"::Adjustment:
                            begin
                                EDIExportHeader_LT."Location Code" := CalcEDIExportEntryList_LQ.LocationCode;
                                EDIExportHeader_LT."Inventory Location Code" := CalcEDIExportEntryList_LQ.LocationCode;
                            end;
                    end;

                    /*statt:
                    if CalcEDIExportEntryList_LQ.OUTINVRPTType = EDIExportEntry_LT."OUT INVRPT Type"::Inventory then begin
                      EDIExportHeader_LT."Location Code" := CalcEDIExportEntryList_LQ.LocationCode;
                    end else begin
                      EDIExportHeader_LT."Transfer from Location Code" := CalcEDIExportEntryList_LQ.TransferfromCode;
                      EDIExportHeader_LT."Transfer To Location Code" := CalcEDIExportEntryList_LQ.TransfertoCode;
                    end;
                    */
                    //...beterna TSC 22.08.2017

                    EDIExportHeader_LT.Modify();

                    TempEDIExportHeader_LTT.Init();
                    TempEDIExportHeader_LTT.TransferFields(EDIExportHeader_LT);
                    TempEDIExportHeader_LTT.Insert();
                end;
            end;

        TempEDIExportHeader_LTT.Reset();
        if TempEDIExportHeader_LTT.FindSet() then
            repeat
                EDIExportHeader_LT.Get(TempEDIExportHeader_LTT."No.");

                // 2. Posten holen
                CalcAndCreateInvrptEntriesForExport(EDIExportHeader_LT);

                // 3. Export Entry schreiben
                CreateExportHandlerEntry(EDIExportHeader_LT);
            until TempEDIExportHeader_LTT.Next() = 0;

    end;

    procedure CalcAndCreateInvrptEntriesForExport(EDIExportHeader_PT: Record "BET FN EDI Export Header")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIExportLine_LT: Record "BET FN EDI Export Line";
        CalcSLSRPTEntriyList_LQ: Query "BET FN Calculate SLSRPT Entrs";
        NextLineNo_L: Integer;
    begin
        Clear(CalcSLSRPTEntriyList_LQ);

        CalcSLSRPTEntriyList_LQ.SetRange(EDIExportEntryType_Filter, EDIExportEntry_LT."EDI Export Entry Type"::"OUT INVRPT");
        CalcSLSRPTEntriyList_LQ.SetRange(OUTINVRPTType_Filter, EDIExportHeader_PT."OUT INVRPT Type");
        CalcSLSRPTEntriyList_LQ.SetRange(DocumentNo_Filter, EDIExportHeader_PT."OUT INVRPT Document No.");

        //beterna TSC 22.08.2017...
        case EDIExportHeader_PT."OUT INVRPT Type" of
            EDIExportHeader_PT."OUT INVRPT Type"::Inventory:
                CalcSLSRPTEntriyList_LQ.SetRange(LocationCode_Filter, EDIExportHeader_PT."Location Code");
            EDIExportHeader_PT."OUT INVRPT Type"::Transfer:
                begin
                    CalcSLSRPTEntriyList_LQ.SetRange(TransferfromCode_Filter, EDIExportHeader_PT."Transfer from Location Code");
                    CalcSLSRPTEntriyList_LQ.SetRange(TransfertoCode_Filter, EDIExportHeader_PT."Transfer To Location Code");
                end;
            EDIExportHeader_PT."OUT INVRPT Type"::Adjustment:
                CalcSLSRPTEntriyList_LQ.SetRange(LocationCode_Filter, EDIExportHeader_PT."Location Code");
        end;

        /*statt
        if EDIExportHeader_PT."OUT INVRPT Type" = EDIExportHeader_PT."OUT INVRPT Type"::Inventory then begin
          CalcSLSRPTEntriyList_LQ.SetRange(LocationCode_Filter,EDIExportHeader_PT."Location Code");
        end else begin
          CalcSLSRPTEntriyList_LQ.SetRange(TransferfromCode_Filter,EDIExportHeader_PT."Transfer from Location Code");
          CalcSLSRPTEntriyList_LQ.SetRange(TransfertoCode_Filter,EDIExportHeader_PT."Transfer To Location Code");
        end;
        */
        //...beterna TSC 22.08.2017

        CalcSLSRPTEntriyList_LQ.SetFilter(VendorNo_Filter, EDIExportHeader_PT."Vendor No.");
        CalcSLSRPTEntriyList_LQ.SetFilter(EDIPartnerCode_Filter, EDIExportHeader_PT."EDI Partner Code");
        CalcSLSRPTEntriyList_LQ.SetRange(PostingDate_Filter, EDIExportHeader_PT."Posting Date From", EDIExportHeader_PT."Posting Date To");
        CalcSLSRPTEntriyList_LQ.SetRange(OUTDocumentCreated_Filter, false);
        CalcSLSRPTEntriyList_LQ.SetRange(EDIExportDocumentCrea_Filter, false);
        if EDIExportHeader_PT.Brand <> '' then
            CalcSLSRPTEntriyList_LQ.SetRange(Brand_Filter, EDIExportHeader_PT.Brand);

        CalcSLSRPTEntriyList_LQ.Open();

        NextLineNo_L := 10000;

        while CalcSLSRPTEntriyList_LQ.Read() do begin
            EDIExportEntry_LT.Get(CalcSLSRPTEntriyList_LQ.EntryNo);

            EDIExportLine_LT.Init();

            EDIExportLine_LT."Document No." := EDIExportHeader_PT."No.";
            EDIExportLine_LT."Line No." := NextLineNo_L;
            NextLineNo_L := NextLineNo_L + 10000;

            EDIExportLine_LT."Posting Date" := EDIExportEntry_LT."Posting Date";
            EDIExportLine_LT."Item No." := EDIExportEntry_LT."Item No.";
            EDIExportLine_LT."Variant Code" := EDIExportEntry_LT."Variant Code";
#pragma warning disable AL0432
            EDIExportLine_LT."Vendor Item No." := EDIExportEntry_LT."Vendor Item No.";
#pragma warning restore AL0432
            EDIExportLine_LT."Vendor Item No. 50" := EDIExportEntry_LT."Vendor Item No. 50";
            EDIExportLine_LT."Size Run" := EDIExportEntry_LT."Size Run";
            EDIExportLine_LT.Size := EDIExportEntry_LT.Size;
            EDIExportLine_LT.Colour := EDIExportEntry_LT.Colour;
            EDIExportLine_LT."EDI Partner Code" := EDIExportEntry_LT."EDI Partner Code";
            EDIExportLine_LT.EAN := EDIExportEntry_LT.EAN;

            //beterna TSC 22.08.2017...
            //EDIExportLine_LT.Quantity := Abs(EDIExportEntry_LT.Quantity);

            case EDIExportHeader_PT."OUT INVRPT Type" of
                EDIExportHeader_PT."OUT INVRPT Type"::Transfer:
                    EDIExportLine_LT.Quantity := Abs(EDIExportEntry_LT.Quantity);
                EDIExportHeader_PT."OUT INVRPT Type"::Inventory:
                    EDIExportLine_LT.Quantity := EDIExportEntry_LT.Quantity;
                EDIExportHeader_PT."OUT INVRPT Type"::Adjustment:
                    EDIExportLine_LT.Quantity := EDIExportEntry_LT.Quantity;
            end;
            //...beterna TSC 22.08.2017

            EDIExportLine_LT."Source Type" := Database::"BET FN EDI Export Entry";
            EDIExportLine_LT."Source Entry No." := EDIExportEntry_LT."Entry No.";

            EDIExportLine_LT.Insert();

            EDIExportEntry_LT."EDI Export Document Created" := true;
            EDIExportEntry_LT."EDI Export Document No." := EDIExportHeader_PT."No.";
            EDIExportEntry_LT.Modify();
        end;

    end;

    procedure CreateExportHandlerEntry(var EDIExportHeader_PT: Record "BET FN EDI Export Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        Clear(EDIExportMgt_LC);
        if EDIExportHeader_PT."Document Type" = EDIExportHeader_PT."Document Type"::"OUT SLSRPT" then
            EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"BET FN EDI Export Header",
                                                        EDIExportHeader_PT."Document Type",
                                                        EDIExportHeader_PT."No.",
                                                        EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT",
                                                        EDIExportHandler_LT,
                                                        EDIExportHandler_LT.Status::Create,
                                                        false,
                                                        0);

        if EDIExportHeader_PT."Document Type" = EDIExportHeader_PT."Document Type"::"OUT INVRPT" then
            EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"BET FN EDI Export Header",
                                                        EDIExportHeader_PT."Document Type",
                                                        EDIExportHeader_PT."No.",
                                                        EDIExportHandler_LT."EDI Document Type"::"OUT INVRPT",
                                                        EDIExportHandler_LT,
                                                        EDIExportHandler_LT.Status::Create,
                                                        false,
                                                        0);


        EDIExportHeader_PT."EDI Export Entry Created" := true;
        EDIExportHeader_PT."EDI Export Handler Entry No." := EDIExportHandler_LT."Entry No.";
        EDIExportHeader_PT.Modify();
    end;

    local procedure ProcessOutInvrptFullExport(ExportScheduleCode: Code[10])
    var
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOUTINVRPTMgt: Codeunit "BET FN OUT INVRPT Mgt";
        BETFNINVRPTFullExpVend: Query "BET FN INVRPT Full Exp. Vend.";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeProcessOutInvrptFullExport(ExportScheduleCode, IsHandled);

        if IsHandled then
            exit;

        Clear(BETFNINVRPTFullExpVend);
        BETFNINVRPTFullExpVend.SetRange(CreateOUTINVRPTInventory, true);
        BETFNINVRPTFullExpVend.SetRange(FullExportCalcSchedule, ExportScheduleCode);
        BETFNINVRPTFullExpVend.SetRange(OUTINVRPTFullExport, true);
        BETFNINVRPTFullExpVend.Open();

        while BETFNINVRPTFullExpVend.Read() do begin
            BETFNEDIPartner.Get(BETFNINVRPTFullExpVend.EDIPartnerCode); // must exist
            BETFNOUTINVRPTMgt.CreateEDIExportEntriesForFullExport(BETFNEDIPartner, BETFNINVRPTFullExpVend.VendorNo);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessOutInvrptFullExport(ExportScheduleCode: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertEDIExportLineForSlsRpt(BETFNEDIExportEntry: Record "BET FN EDI Export Entry"; var BETFNEDIExportLine: Record "BET FN EDI Export Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessOutSlsrptBeforeTempExpHdrFindFirst(BETFNExportSchedule: Record "BET FN Export Schedule"; var TempEDIExportHeader: Record "BET FN EDI Export Header" temporary; BETFNCalcSLSRPTExpEntLt: Query "BET FN Calc SLSRPT Expt Ent Lt")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessOutSlsrptOnAfterTempExpHdrFindFirst(ExportSchedule: Record "BET FN Export Schedule"; var TempEDIExportHeader: Record "BET FN EDI Export Header" temporary; BETFNCalcSLSRPTExptEntLt: Query "BET FN Calc SLSRPT Expt Ent Lt")
    begin
    end;
}