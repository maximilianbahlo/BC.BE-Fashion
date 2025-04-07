/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5232661 "BET FN OUT RECADV Mgt"
{
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = '#37393 Pending - OUT RECADV message will be omitted from the system.';
    ObsoleteTag = '25.5';

    trigger OnRun()
    var
        OUTRECADVHeader_LT: Record "BET FN OUT RECADV Header";
    begin
        OUTRECADVHeader_LT.Reset();
        OUTRECADVHeader_LT.SetCurrentKey("File created");
        OUTRECADVHeader_LT.SetRange("File created", false);
        if OUTRECADVHeader_LT.Find('-') then
            repeat
                TempOUTRECADVHeader_GTT.DeleteAll();
                AddRECADVToGlobalTempRec(OUTRECADVHeader_LT);
                ExportGlobalTempRecToFile();
            until OUTRECADVHeader_LT.Next() = 0;
    end;

    var
        TempOUTRECADVHeader_GTT: Record "BET FN OUT RECADV Header" temporary;

    procedure CreateRECADVFromWhseReceipt(var PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"; var OUTRECADVHeader_PT: Record "BET FN OUT RECADV Header")
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIParticipant_LT: Record "BET FN GLN Participants";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        RecRef_LTR: RecordRef;
        Window_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        NextLineNo_L: Integer;
        CreatingOutRecadvLbl: Label 'Creating OUT RECADV';
    begin
        RecRef_LTR.GetTable(PostedWhseReceiptHeader_PT);

        EDISetup_LT.Get();

        EDIParticipant_LT.FindFirst();

        Window_L.Open(CreatingOutRecadvLbl + '@1@@@@@@@@@@@@@@@@@@@@');

        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseReceiptHeader_PT."No.");
        if PostedWhseReceiptLine_LT.FindSet(false) then begin
            CreateRECADVHeader(OUTRECADVHeader_PT, '', EDIParticipant_LT.GLN, '', 1, PostedWhseReceiptHeader_PT."No.");
            Count_L := PostedWhseReceiptLine_LT.Count();
            repeat
                NextLineNo_L := NextLineNo_L + 1;
                CreateRECADVLine(OUTRECADVHeader_PT, NextLineNo_L, PostedWhseReceiptLine_LT);
                Index_L := Index_L + 1;
                Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
            until PostedWhseReceiptLine_LT.Next() = 0;
            PostedWhseReceiptHeader_PT.Modify();
        end;
    end;

    procedure CreateRECADVHeader(var OUTRECADVHeader_PT: Record "BET FN OUT RECADV Header"; Description_P: Text[250]; IDReceiver_P: Text[35]; IDSender_P: Text[35]; SourceType_P: Integer; SourceNo_P: Code[20])
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        ConstKeyHeader_L: Text[6];
        ConstKeyInformation_L: Text[6];
        ConstMessageName_L: Text[6];
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(EDISetup_LT."RECADV Message name");
        ConstMessageName_L := EDISetup_LT."RECADV Message name";
        ConstKeyInformation_L := 'BTEEDI';
        ConstKeyHeader_L := 'KOPREC';

        OUTRECADVHeader_PT.Init();
        OUTRECADVHeader_PT."No." := '';
        OUTRECADVHeader_PT.Insert(true);

        OUTRECADVHeader_PT.Description := CopyStr(Description_P, 1, MaxStrLen(OUTRECADVHeader_PT.Description));
        OUTRECADVHeader_PT."Creation Date" := WorkDate();
        OUTRECADVHeader_PT."Creation Time" := Time();

        OUTRECADVHeader_PT."Record Key" := ConstKeyInformation_L;
        OUTRECADVHeader_PT."Message Name" := ConstMessageName_L;
        OUTRECADVHeader_PT."Message Version" := 'D';
        OUTRECADVHeader_PT."Message Release" := '93A';
        OUTRECADVHeader_PT."ID Receiver" := IDReceiver_P;
        OUTRECADVHeader_PT."ID Sender" := IDSender_P;

        OUTRECADVHeader_PT."Source Type" := SourceType_P;
        OUTRECADVHeader_PT."Source No." := SourceNo_P;

        GetHeaderValues(OUTRECADVHeader_PT, SourceNo_P);

        OUTRECADVHeader_PT."Record Key 2" := ConstKeyHeader_L;
        OUTRECADVHeader_PT.Modify();
    end;

    procedure CreateRECADVLine(OUTRECADVHeader_PT: Record "BET FN OUT RECADV Header"; NextLineNo_P: Integer; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        EAN_LT: Record "BET FN EAN";
        OUTRECADVLine_LT: Record "BET FN OUT RECADV Line";
        RECADVDiffinQtyCause_LT: Record "BET FN RECADV Diff IN Qty Cse";
        Item_LT: Record Item;
        PurchaseLine_LT: Record "Purchase Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ConstKeyLine_L: Text[6];
    begin
        ConstKeyLine_L := 'POSREC';

        OUTRECADVLine_LT.Init();
        OUTRECADVLine_LT."Document No." := OUTRECADVHeader_PT."No.";
        OUTRECADVLine_LT."Line No." := NextLineNo_P * 10000;
        OUTRECADVLine_LT.Insert();

        OUTRECADVLine_LT."Source Line No." := PostedWhseReceiptLine_PT."Line No.";

        Item_LT.Get(PostedWhseReceiptLine_PT."Item No.");
        ColoursAssigned_LT.Get(PostedWhseReceiptLine_PT."Item No.", PostedWhseReceiptLine_PT."BET FN Colour");

        EAN_LT.Reset();
        EAN_LT.SetCurrentKey("Item No.", "Variant Code");
        EAN_LT.SetRange("Item No.", PostedWhseReceiptLine_PT."Item No.");
        EAN_LT.SetRange("Variant Code", PostedWhseReceiptLine_PT."Variant Code");
        EAN_LT.SetFilter(Code, '<>%1', '2*');
        if EAN_LT.Find('-') and (EAN_LT.Next() = 0) then
            PostedWhseReceiptLine_PT."BET FN EAN Code" := EAN_LT.Code;

        PostedWhseReceiptLine_PT.TestField("BET FN EAN Code");

        if not PurchaseLine_LT.Get(PurchaseLine_LT."Document Type"::Order, PostedWhseReceiptLine_PT."Source No.",
                                   PostedWhseReceiptLine_PT."Source Line No.") then
            Clear(PurchaseLine_LT);

        OUTRECADVLine_LT."Record Key" := ConstKeyLine_L;
        OUTRECADVLine_LT."Position No." := Format(NextLineNo_P);
        OUTRECADVLine_LT.EAN := CopyStr(PostedWhseReceiptLine_PT."BET FN EAN Code", 1, MaxStrLen(OUTRECADVLine_LT.EAN));

#pragma warning disable AL0432
        if PostedWhseReceiptLine_PT."BET FN Vendor Item No 50" <> '' then
            OUTRECADVLine_LT."Vendor Item No." := CopyStr(PostedWhseReceiptLine_PT."BET FN Vendor Item No 50", 1, 35)
        else
            OUTRECADVLine_LT."Vendor Item No." := PostedWhseReceiptLine_PT."BET FN Vendor Item No";
#pragma warning restore AL0432
        OUTRECADVLine_LT."Customer Item No." := PostedWhseReceiptLine_PT."Item No.";
        OUTRECADVLine_LT.Size := EDIMgt_LC.CreateSizeString(PostedWhseReceiptLine_PT."BET FN Size Run", PostedWhseReceiptLine_PT."BET FN Size");
        OUTRECADVLine_LT.Colour := PostedWhseReceiptLine_PT."BET FN Colour";
        OUTRECADVLine_LT."Colour Description" := CopyStr(ColoursAssigned_LT."Colour Description", 1, MaxStrLen(OUTRECADVLine_LT."Colour Description"));
        OUTRECADVLine_LT."Item Description" := CopyStr(Item_LT.Description, 1, MaxStrLen(OUTRECADVLine_LT."Item Description"));
        OUTRECADVLine_LT."Order Quantity" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(PurchaseLine_LT.Quantity), 1, MaxStrLen(OUTRECADVLine_LT."Order Quantity"));
        //!!OUTRECADVLine_LT."Shipment Quantity" := EDIMgt_LC.ConvertInternalQuantity(PostedWhseReceiptLine_PT."IN DESADV Quantity");
        OUTRECADVLine_LT."Accepted Quantity" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(PostedWhseReceiptLine_PT.Quantity), 1, MaxStrLen(OUTRECADVLine_LT."Accepted Quantity"));
        OUTRECADVLine_LT."Unit of Measure" := EDIMgt_LC.GetEDIUnitOfMeasure(PostedWhseReceiptLine_PT."Unit of Measure Code");

        //!!OUTRECADVLine_LT."Difference in Quantity" := EDIMgt_LC.ConvertInternalQuantity(PostedWhseReceiptLine_PT.Quantity - PostedWhseReceiptLine_PT."IN DESADV Quantity");

        if (OUTRECADVLine_LT."Difference in Quantity" <> '0') then
            //!!  RECADVDiffinQtyCause_LT.Get(PostedWhseReceiptLine_PT."Difference in Quantity Reason");
            //!!  OUTRECADVLine_LT."Difference in Quantity Reason" := RECADVDiffinQtyCause_LT.Reason;
            OUTRECADVLine_LT."Difference in Quantity Type" := CopyStr(RECADVDiffinQtyCause_LT.Type, 1, MaxStrLen(OUTRECADVLine_LT."Difference in Quantity Type"));

        OUTRECADVLine_LT."Change Reason" := '';
        OUTRECADVLine_LT."Reversal Date" := CopyStr(EDIMgt_LC.ConvertInternalDate(0D), 1, MaxStrLen(OUTRECADVLine_LT."Reversal Date"));
        OUTRECADVLine_LT."Delivered Quantity" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(0), 1, MaxStrLen(OUTRECADVLine_LT."Delivered Quantity"));
        OUTRECADVLine_LT.Modify();
    end;

    procedure ExportGlobalTempRecToFile()
    // var
    //     EDISetup_LT: Record "EDI Setup";
    //     OUTRECADVLine_LT: Record "IN INVOIC Header Extension";
    //     EDIEventJournal_LT: Record "EDI Event Journal";
    //     EDIParticipantTemp_LTT: Record "Job Queue Entry Cockpit" temporary;
    //     OUTRECADVHeader_LT: Record "OUT RECADV Header";
    //     EDIParticipant_LT: Record "Job Queue Entry Cockpit";
    //     EDIMgt_LC: Codeunit "EDI Mgt.";
    //     RecRef_LTR: RecordRef;
    //     FieldRef_LFR: FieldRef;
    //     Window_L: Dialog;
    //     File_L: File;
    //     VendorNo_L: Code[20];
    //     FileName_L: Text[250];
    //     Line_L: Text[1024];
    //     ConstSeparator_L: Text[1];
    //     ColIndex_L: Integer;
    //     Count_L: Integer;
    //     Index_L: Integer;
    //     LastFieldNo_L: Integer;
    //     FileCreated_L: Boolean;
    //     FileDate_L: Date;
    //     FileTime_L: Time;
    //     LoopStartTime_L: Time;
    //     Text001_L: Label 'File already exists.';
    //     Text002_L: Label 'Exporting to file';
    begin
        /*!!
        if TempOUTRECADVHeader_GTT.IsEmpty() then
          exit;
        
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        
        Window_L.Open(Text002_L + '@1@@@@@@@@@@@@@@@@@@@@');
        
        TempOUTRECADVHeader_GTT.Reset();
        TempOUTRECADVHeader_GTT.SetCurrentKey("ID Receiver");
        if TempOUTRECADVHeader_GTT.FindSet(true,false) then begin
          repeat
            if not EDIParticipantTemp_LTT.Get(TempOUTRECADVHeader_GTT."ID Receiver") then begin
              if FileCreated_L then begin
                File_L.Close();
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT,FileName_L,false,'');
                Commit();
              end;
        
              if EDIParticipant_LT.Get(TempOUTRECADVHeader_GTT."ID Receiver") then
                VendorNo_L := EDIParticipant_LT."Participant No. internal"
              else
                VendorNo_L := '';
        
              if VendorNo_L <> '' then
                FileName_L := EDIMgt_LC.GetFileName(TempOUTRECADVHeader_GTT."Message Name" + '_' + VendorNo_L + '_')
              else
                FileName_L := EDIMgt_LC.GetFileName(TempOUTRECADVHeader_GTT."Message Name");
        
              LoopStartTime_L := TIME;
              while Exists(FileName_L) and (TIME - LoopStartTime_L < 10000) do begin
                if VendorNo_L <> '' then
                  FileName_L := EDIMgt_LC.GetFileName(TempOUTRECADVHeader_GTT."Message Name" + '_' + VendorNo_L + '_')
                else
                  FileName_L := EDIMgt_LC.GetFileName(TempOUTRECADVHeader_GTT."Message Name");
              end;
        
              EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT,false);
              if Exists(FileName_L) then begin
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT,FileName_L,true,Text001_L);
                exit;
              end;
        
              File_L.CREATE(FileName_L);
              File_L.WRITEMODE(true);
              File_L.TEXTMODE(true);
              Line_L := TempOUTRECADVHeader_GTT."Record Key" + ConstSeparator_L + TempOUTRECADVHeader_GTT."Message Name" +
                ConstSeparator_L + TempOUTRECADVHeader_GTT."Message Version" + ConstSeparator_L +
                TempOUTRECADVHeader_GTT."Message Release" + ConstSeparator_L + TempOUTRECADVHeader_GTT."ID Receiver" +
                ConstSeparator_L + TempOUTRECADVHeader_GTT."ID Sender";
              File_L.Write(Line_L);
        
              EDIParticipantTemp_LTT.Init();
              EDIParticipantTemp_LTT.ILN := TempOUTRECADVHeader_GTT."ID Receiver";
              EDIParticipantTemp_LTT.Insert();
        
              FileCreated_L := true;
              FileDate_L := TODAY;
              FileTime_L := TIME;
            end;
        
            Line_L := '';
            RecRef_LTR.GetTable(TempOUTRECADVHeader_GTT);
            FieldRef_LFR := RecRef_LTR.FIELDINDEX(RecRef_LTR.FIELDCOUNT);
            LastFieldNo_L := FieldRef_LFR.NUMBER;
            for ColIndex_L := TempOUTRECADVHeader_GTT.FieldNo("Record Key 2") to LastFieldNo_L do begin
              if RecRef_LTR.FIELDEXIST(ColIndex_L) then begin
                FieldRef_LFR := RecRef_LTR.Field(ColIndex_L);
                if ColIndex_L < LastFieldNo_L then
                  Line_L := Line_L + Format(FieldRef_LFR.Value()) + ConstSeparator_L
                else
                  Line_L := Line_L + Format(FieldRef_LFR.Value());
              end;
            end;
            File_L.Write(Line_L);
        
            RecRef_LTR.GetTable(OUTRECADVLine_LT);
            FieldRef_LFR := RecRef_LTR.FIELDINDEX(RecRef_LTR.FIELDCOUNT);
            LastFieldNo_L := FieldRef_LFR.NUMBER;
        
            OUTRECADVLine_LT.Reset();
            OUTRECADVLine_LT.SetRange("Document No.",TempOUTRECADVHeader_GTT."No.");
            if OUTRECADVLine_LT.Find('-') then begin
              Count_L := OUTRECADVLine_LT.Count();
              Index_L := 0;
              repeat
                Line_L := '';
                RecRef_LTR.GetTable(OUTRECADVLine_LT);
                for ColIndex_L := OUTRECADVLine_LT.FieldNo("Record Key") to LastFieldNo_L do begin
                  if RecRef_LTR.FIELDEXIST(ColIndex_L) then begin
                    FieldRef_LFR := RecRef_LTR.Field(ColIndex_L);
                    if ColIndex_L < LastFieldNo_L then
                      Line_L := Line_L + Format(FieldRef_LFR.Value()) + ConstSeparator_L
                    else
                      Line_L := Line_L + Format(FieldRef_LFR.Value());
                  end;
                end;
        
                EDIMgt_LC.ConvertOutCharacters(Line_L);
        
                File_L.Write(Line_L);
        
                Index_L := Index_L + 1;
                Window_L.Update(1,Round(Index_L / Count_L * 10000,1));
              until OUTRECADVLine_LT.Next() = 0;
            end;
        
            OUTRECADVHeader_LT.Get(TempOUTRECADVHeader_GTT."No.");
            OUTRECADVHeader_LT."File created" := true;
            OUTRECADVHeader_LT."File Creation Date" := FileDate_L;
            OUTRECADVHeader_LT."File Creation Time" := FileTime_L;
            OUTRECADVHeader_LT."File Name" := FileName_L;
            OUTRECADVHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
            OUTRECADVHeader_LT.Modify();
          until TempOUTRECADVHeader_GTT.Next() = 0;
        end;
        
        File_L.Close();
        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT,FileName_L,false,'');
        Commit();
        */

    end;

    procedure AddRECADVToGlobalTempRec(OUTRECADVHeader_PT: Record "BET FN OUT RECADV Header")
    var
        OUTRECADVHeader_LT: Record "BET FN OUT RECADV Header";
    begin
        if not OUTRECADVHeader_LT.Get(OUTRECADVHeader_PT."No.") then
            exit;

        OUTRECADVHeader_LT.TestField("File created", false);

        TempOUTRECADVHeader_GTT.Init();
        TempOUTRECADVHeader_GTT.TransferFields(OUTRECADVHeader_LT);
        TempOUTRECADVHeader_GTT.Insert();
    end;

    procedure GetHeaderValues(var OUTRECADVHeader_PT: Record "BET FN OUT RECADV Header"; SourceNo_P: Code[20])
    // var
    //     PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
    //     PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
    //     INDESADVHeaderArchive_LT: Record "IN DESADV Header Archive";
    //     PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
    //     EDIMgt_LC: Codeunit "EDI Mgt.";
    begin
        /*!!
        PostedWhseReceiptHeader_LT.Get(SourceNo_P);
        
        INDESADVHeaderArchive_LT.SetRange("ILN Vendor (internal)",EDIMgt_LC.GetILN(0,PostedWhseReceiptHeader_LT."Vendor No.",'',false));
        INDESADVHeaderArchive_LT.SetRange("Delivery Receipt No. (int.)",PostedWhseReceiptHeader_LT."Vendor Shipment No.");
        if not INDESADVHeaderArchive_LT.FindFirst() then
          Clear(INDESADVHeaderArchive_LT);
        
        PurchRcptHeader_LT.SetRange("Buy-from Vendor No.",PostedWhseReceiptHeader_LT."Vendor No.");
        PurchRcptHeader_LT.SetRange("Vendor Shipment No.",PostedWhseReceiptHeader_LT."Vendor Shipment No.");
        if not PurchRcptHeader_LT.FindFirst() then
          Clear(PurchRcptHeader_LT);
        
        OUTRECADVHeader_PT."Receipt Advice No." := TempOUTRECADVHeader_GTT."No.";
        OUTRECADVHeader_PT."Receipt Advice Date" := EDIMgt_LC.ConvertInternalDate(TempOUTRECADVHeader_GTT."Creation Date");
        OUTRECADVHeader_PT."Receipt Date" := EDIMgt_LC.ConvertInternalDate(PostedWhseReceiptHeader_LT."Posting Date");
        OUTRECADVHeader_PT."Shipment No." := PostedWhseReceiptHeader_LT."Vendor Shipment No.";
        OUTRECADVHeader_PT."Despatch Advice Date" := EDIMgt_LC.ConvertInternalDate(INDESADVHeaderArchive_LT."Document Creation Date");
        OUTRECADVHeader_PT."Order No." := PurchRcptHeader_LT."Order No.";
        OUTRECADVHeader_PT."Order Date" := EDIMgt_LC.ConvertInternalDate(PurchRcptHeader_LT."Order Date");
        OUTRECADVHeader_PT."ILN Vendor" := EDIMgt_LC.GetILN(0,PostedWhseReceiptHeader_LT."Vendor No.",'',false);
        OUTRECADVHeader_PT."ILN Customer" := EDIMgt_LC.GetILN(0,PostedWhseReceiptHeader_LT."Vendor No.",'',true);
        OUTRECADVHeader_PT."ILN Invoice Recipient" := EDIMgt_LC.GetILN(0,PostedWhseReceiptHeader_LT."Vendor No.",'',true);
        OUTRECADVHeader_PT."Purchasing Dept. Code" := '';
        OUTRECADVHeader_PT."Contact Customer" := '';
        OUTRECADVHeader_PT."Receipt Advice No." := OUTRECADVHeader_PT."No.";
        OUTRECADVHeader_PT."Receipt Advice Date" := EDIMgt_LC.ConvertInternalDate(OUTRECADVHeader_PT."Creation Date");
        
        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.",PostedWhseReceiptHeader_LT."No.");
        if PostedWhseReceiptLine_LT.FindFirst() then
          OUTRECADVHeader_PT."ILN Consignee" := EDIMgt_LC.GetILN(2,PostedWhseReceiptLine_LT."Location Code",'',false);
        */

    end;

    procedure ReExportToFile(var BETFNOUTRECADVHeader: Record "BET FN OUT RECADV Header")
    begin
        BETFNOUTRECADVHeader."File created" := false;
        BETFNOUTRECADVHeader."File Creation Date" := 0D;
        BETFNOUTRECADVHeader."File Creation Time" := 0T;
        BETFNOUTRECADVHeader."File Name" := '';
        BETFNOUTRECADVHeader.Modify();
    end;
}