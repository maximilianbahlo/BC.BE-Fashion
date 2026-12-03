/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079468 "BET FN IN INVOIC Mgt"
{
    Permissions = tabledata "BET FN Collective Inv Lt Ln" = rm,
        tabledata "BET FN EDI Error Codes Setup" = r,
        tabledata "BET FN EDI Export Entry" = r,
        tabledata "BET FN EDI Partner" = r,
        tabledata "BET FN EDI Setup" = r,
        tabledata "BET FN IN INVOIC Header" = rmi,
        tabledata "BET FN IN INVOIC Header Ext" = ri,
        tabledata "BET FN IN INVOIC Line" = rim,
        tabledata "BET FN OUT SLSRPT Header" = r,
        tabledata "Currency" = r,
        tabledata "Customer" = r,
        tabledata "General Ledger Setup" = r,
        tabledata "Item" = r,
        tabledata "Item Reference" = r,
        tabledata "Item Variant" = r,
        tabledata "Purch. Cr. Memo Hdr." = r,
        tabledata "Purch. Inv. Header" = r,
        tabledata "Purch. Rcpt. Line" = r,
        tabledata "Purchase Header" = rim,
        tabledata "Purchase Line" = rm,
        tabledata "Purchases & Payables Setup" = r,
        tabledata "Return Shipment Line" = r,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Invoice Header" = r,
        tabledata "Vendor" = r;
    Access = Public;

    trigger OnRun()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNININVOICHeader: Record "BET FN IN INVOIC Header";
        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
        RecordVariant: Variant;
    begin
        //BatchProcessInINVOIC(ININVOICHeader_LT, true);
        BETFNEDISetup.Get();
        BETFNEDISetup.TestField("INVOIC Message name");
        RecordVariant := BETFNININVOICHeader;
        BETFNINEDIMessageMgt.Process(BETFNEDISetup."INVOIC Message name", RecordVariant, true, true, HideDialog_G);
    end;

    var
        HideDialog_G: Boolean;

    [ErrorBehavior(ErrorBehavior::Collect)]
    procedure ImportFromFile2(FileName_P: Text[2048])
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICHeaderBuffer_LT: Record "BET FN IN INVOIC Header";
        TempININVOICHeaderTemp_LTT: Record "BET FN IN INVOIC Header" temporary;
        ININVOICHeaderExtension_LT: Record "BET FN IN INVOIC Header Ext";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        LineIndex_L: Integer;
        NextLineNo_L: Integer;
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        ImportFromFileLbl: Label 'Import from file';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
        ImportFileList: List of [Text];
        ConstSeparator_L: Text[1];
        ConstKeyHeader_L: Text[6];
        ConstKeyHeaderExtension_L: Text[6];
        ConstKeyInformation_L: Text[6];
        ConstKeyLine_L: Text[6];
        ConstKeySum_L: Text[6];
        PreviousRecordKey_L: Text[6];
        RecordKey_L: Text[6];
        Line_L: Text;
        Error: ErrorInfo;
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTEINV';
        ConstKeyHeader_L := 'INVKOP';
        ConstKeyHeaderExtension_L := 'INVKO2';
        ConstKeyLine_L := 'INVPOS';
        ConstKeySum_L := 'INVSUM';

        EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, true);

        BETFNEDIStorage := EDISetup_LT."Storage Provider";
        ImportFileList := BETFNEDIStorage.ReadFile(FileName_P);

        if ImportFileList.Count() > 0 then begin
            if not HideDialog_G then begin
                Clear(DialogMgt_L);
                DialogMgt_L.OpenDialog(ImportFileList.Count(), ImportFromFileLbl);
            end;

            repeat
                LineIndex_L := LineIndex_L + 1;
                Line_L := ImportFileList.Get(LineIndex_L);

                if LineIndex_L = 1 then
                    EDIMgt_LC.RemoveBOM(Line_L);

                RecordKey_L := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(RecordKey_L));

                if (PreviousRecordKey_L <> '') and EDISetup_LT."Check BTE Key Sequence" then
                    if not (
                        ((PreviousRecordKey_L = ConstKeyInformation_L)
                            and (RecordKey_L = ConstKeyHeader_L))
                        or
                        ((PreviousRecordKey_L = ConstKeyHeader_L)
                            and (RecordKey_L in [ConstKeyHeaderExtension_L, ConstKeyLine_L]))
                        or
                        ((PreviousRecordKey_L = ConstKeyHeaderExtension_L)
                            and (RecordKey_L = ConstKeyLine_L))
                        or
                        ((PreviousRecordKey_L = ConstKeyLine_L)
                            and (RecordKey_L in [ConstKeyLine_L, ConstKeySum_L]))
                        or
                        ((PreviousRecordKey_L = ConstKeySum_L)
                            and (RecordKey_L = ConstKeyHeader_L))
                        )
                    then begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), "BET FN EDI Ev. Jnl. Doc. Type"::"IN INVOIC");
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN INVOIC Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;
                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        begin
                            ININVOICHeaderBuffer_LT.Init();
                            ININVOICHeaderBuffer_LT."Import Date" := Today();
                            ININVOICHeaderBuffer_LT."Import Time" := Time();
                            ININVOICHeaderBuffer_LT."File Name" := FileName_P;
                            ININVOICHeaderBuffer_LT."Event No." := EDIEventJournal_LT."Event No.";

                            ININVOICHeaderBuffer_LT."Record Key" := RecordKey_L;
                            ININVOICHeaderBuffer_LT."Message Name" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderBuffer_LT."Message Name"));
                            ININVOICHeaderBuffer_LT."ID Receiver" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderBuffer_LT."ID Receiver"));
                            ININVOICHeaderBuffer_LT."ID Sender" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderBuffer_LT."ID Sender"));
                        end;
                    ConstKeyHeader_L:
                        begin
                            ININVOICHeader_LT.Init();
                            ININVOICHeader_LT.TransferFields(ININVOICHeaderBuffer_LT);
                            ININVOICHeader_LT."No." := '';
                            ININVOICHeader_LT.Insert(true);

                            TempININVOICHeaderTemp_LTT.Init();
                            TempININVOICHeaderTemp_LTT.TransferFields(ININVOICHeader_LT);
                            TempININVOICHeaderTemp_LTT.Insert();

                            NextLineNo_L := 10000;

                            ININVOICHeader_LT."Record Key 2" := RecordKey_L;
                            ININVOICHeader_LT."INVOIC Document Type" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."INVOIC Document Type"));
                            ININVOICHeader_LT."Invoice No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Invoice No."));
                            ININVOICHeader_LT."Invoice Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Invoice Date"));
                            ININVOICHeader_LT."Valuta Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Valuta Date"));
                            ININVOICHeader_LT."Delivery Receipt No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Delivery Receipt No."));
                            ININVOICHeader_LT."Customer Order No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Customer Order No."));
                            ININVOICHeader_LT."Invoice No. Ref. Credit Memo" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Invoice No. Ref. Credit Memo"));
                            ININVOICHeader_LT."GLN Customer" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."GLN Customer"));
                            ININVOICHeader_LT."VAT ID Customer" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT ID Customer"));
                            ININVOICHeader_LT."GLN Vendor" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."GLN Vendor"));
                            ININVOICHeader_LT."VAT ID Vendor" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT ID Vendor"));
                            ININVOICHeader_LT."GLN Consignee" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."GLN Consignee"));
                            ININVOICHeader_LT."GLN Invoice Recipient" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."GLN Invoice Recipient"));
                            ININVOICHeader_LT."VAT ID Invoice Recipient" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT ID Invoice Recipient"));
                            ININVOICHeader_LT."GLN Invoicing Party" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."GLN Invoicing Party"));
                            ININVOICHeader_LT."VAT ID Invoicing Party" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT ID Invoicing Party"));
                            ININVOICHeader_LT."VAT %" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT %"));
                            ININVOICHeader_LT."Currency Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Currency Code"));
                            ININVOICHeader_LT."No. of Days for Discount 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."No. of Days for Discount 1"));
                            ININVOICHeader_LT."Discount % 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Discount % 1"));
                            ININVOICHeader_LT."Transport Type Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Transport Type Code"));
                            ININVOICHeader_LT."Means of Transport Type Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Means of Transport Type Code"));
                            ININVOICHeader_LT."Carrier Name" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Carrier Name"));
                            ININVOICHeader_LT."Shipment Methods INCOTERMS" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Shipment Methods INCOTERMS"));
                            ININVOICHeader_LT."Charge Sign 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge Sign 1"));
                            ININVOICHeader_LT."Calculation Sequence Index 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Calculation Sequence Index 1"));
                            ININVOICHeader_LT."Charge % 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge % 1"));
                            ININVOICHeader_LT."Charge Amount 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge Amount 1"));
                            ININVOICHeader_LT."Charge Sign 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge Sign 2"));
                            ININVOICHeader_LT."Calculation Sequence Index 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Calculation Sequence Index 2"));
                            ININVOICHeader_LT."Charge % 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge % 2"));
                            ININVOICHeader_LT."Charge Amount 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge Amount 2"));
                            ININVOICHeader_LT."Charge Sign 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge Sign 3"));
                            ININVOICHeader_LT."Calculation Sequence Index 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Calculation Sequence Index 3"));
                            ININVOICHeader_LT."Charge % 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge % 3"));
                            ININVOICHeader_LT."Charge Amount 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge Amount 3"));
                            ININVOICHeader_LT."Discount Date 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Discount Date 1"));
                            ININVOICHeader_LT."Discount Amount 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Discount Amount 1"));
                            ININVOICHeader_LT."No. of Days for Discount 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."No. of Days for Discount 2"));
                            ININVOICHeader_LT."Discount % 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Discount % 2"));
                            ININVOICHeader_LT."Discount Date 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Discount Date 2"));
                            ININVOICHeader_LT."Discount Amount 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Discount Amount 2"));
                            ININVOICHeader_LT."Payment Target Days" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Payment Target Days"));
                            ININVOICHeader_LT."Payment Target Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Payment Target Date"));
                            ININVOICHeader_LT."Valuta Days" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Valuta Days"));
                            ININVOICHeader_LT."Statement No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Statement No."));
                            ININVOICHeader_LT.Modify();
                        end;
                    ConstKeyHeaderExtension_L:
                        begin
                            ININVOICHeaderExtension_LT.Init();
                            ININVOICHeaderExtension_LT."No." := ININVOICHeader_LT."No.";
                            ININVOICHeaderExtension_LT."Record Key 2_2" := RecordKey_L;
                            ININVOICHeaderExtension_LT."Invoicing Party Name 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoicing Party Name 1"));
                            ININVOICHeaderExtension_LT."Invoicing Party Name 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoicing Party Name 2"));
                            ININVOICHeaderExtension_LT."Invoicing Party Name 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoicing Party Name 3"));
                            ININVOICHeaderExtension_LT."Invoicing Party Address" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoicing Party Address"));
                            ININVOICHeaderExtension_LT."Invoicing Party Post Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoicing Party Post Code"));
                            ININVOICHeaderExtension_LT."Invoicing Party City" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoicing Party City"));
                            ININVOICHeaderExtension_LT."Invoicing Party Country Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoicing Party Country Code"));
                            ININVOICHeaderExtension_LT."Invoice Recipient Name 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoice Recipient Name 1"));
                            ININVOICHeaderExtension_LT."Invoice Recipient Name 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoice Recipient Name 2"));
                            ININVOICHeaderExtension_LT."Invoice Recipient Name 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoice Recipient Name 3"));
                            ININVOICHeaderExtension_LT."Invoice Recipient Address" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoice Recipient Address"));
                            ININVOICHeaderExtension_LT."Invoice Recipient Post Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoice Recipient Post Code"));
                            ININVOICHeaderExtension_LT."Invoice Recipient City" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoice Recipient City"));
                            ININVOICHeaderExtension_LT."Invoice Recipient Country Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoice Recipient Country Code"));
                            ININVOICHeaderExtension_LT."Accounting Period" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Accounting Period"));
                            ININVOICHeaderExtension_LT."Regulation Method" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Regulation Method"));
                            ININVOICHeaderExtension_LT."Performing Party Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Performing Party Code"));
                            ININVOICHeaderExtension_LT."Charge Reduction Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Charge Reduction Code"));
                            ININVOICHeaderExtension_LT."Charge Reduction Free Text" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Charge Reduction Free Text"));
                            ININVOICHeaderExtension_LT."Sign Intra-Community Shipment" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Sign Intra-Community Shipment"));
                            ININVOICHeaderExtension_LT."Sign Inventory Correction" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Sign Inventory Correction"));
                            ININVOICHeaderExtension_LT."Delivery Receipt Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Delivery Receipt Date"));
                            ININVOICHeaderExtension_LT."Delivery Report No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Delivery Report No."));
                            ININVOICHeaderExtension_LT."Delivery Report Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Delivery Report Date"));
                            ININVOICHeaderExtension_LT."Invoice List No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoice List No."));
                            ININVOICHeaderExtension_LT."Invoice List Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Invoice List Date"));
                            ININVOICHeaderExtension_LT."Contract No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Contract No."));
                            ININVOICHeaderExtension_LT."Contract Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Contract Date"));
                            ININVOICHeaderExtension_LT."Credit Memo Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Credit Memo Date"));
                            ININVOICHeaderExtension_LT."Return Order No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Return Order No."));
                            ININVOICHeaderExtension_LT."Return Order Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Return Order Date"));
                            ININVOICHeaderExtension_LT."Referring Document No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Referring Document No."));
                            ININVOICHeaderExtension_LT."Referring Document Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Referring Document Date"));
                            ININVOICHeaderExtension_LT."Return Shipment No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Return Shipment No."));
                            ININVOICHeaderExtension_LT."Return Shipment Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Return Shipment Date"));
                            ININVOICHeaderExtension_LT."Vendor Customer No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Vendor Customer No."));
                            ININVOICHeaderExtension_LT."Internal Customer No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Internal Customer No."));
                            ININVOICHeaderExtension_LT."Vendor Invoice Recipient No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Vendor Invoice Recipient No."));
                            ININVOICHeaderExtension_LT."Internal Invoice Recipient No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Internal Invoice Recipient No."));
                            ININVOICHeaderExtension_LT."Consignee Name 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Consignee Name 1"));
                            ININVOICHeaderExtension_LT."Consignee Name 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Consignee Name 2"));
                            ININVOICHeaderExtension_LT."Consignee Name 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Consignee Name 3"));
                            ININVOICHeaderExtension_LT."Consignee Address" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Consignee Address"));
                            ININVOICHeaderExtension_LT."Consignee Post Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Consignee Post Code"));
                            ININVOICHeaderExtension_LT."Consignee City" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Consignee City"));
                            ININVOICHeaderExtension_LT."Consignee Country Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Consignee Country Code"));
                            ININVOICHeaderExtension_LT."Ship-to Aux. ID" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Ship-to Aux. ID"));
                            ININVOICHeaderExtension_LT."Vendor System Customer No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Vendor System Customer No."));
                            ININVOICHeaderExtension_LT."Purchase Department" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Purchase Department"));
                            ININVOICHeaderExtension_LT."Ship-to Contact" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Ship-to Contact"));
                            ININVOICHeaderExtension_LT."GLN End Recipient" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."GLN End Recipient"));
                            ININVOICHeaderExtension_LT."End Recipient Name 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."End Recipient Name 1"));
                            ININVOICHeaderExtension_LT."End Recipient Name 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."End Recipient Name 2"));
                            ININVOICHeaderExtension_LT."End Recipient Name 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."End Recipient Name 3"));
                            ININVOICHeaderExtension_LT."End Recipient Address" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."End Recipient Address"));
                            ININVOICHeaderExtension_LT."End Recipient Post Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."End Recipient Post Code"));
                            ININVOICHeaderExtension_LT."End Recipient City" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."End Recipient City"));
                            ININVOICHeaderExtension_LT."End Recipient Country Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."End Recipient Country Code"));
                            ININVOICHeaderExtension_LT."End Recipient Aux. ID" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."End Recipient Aux. ID"));
                            ININVOICHeaderExtension_LT."Business Letter Details" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Business Letter Details"));
                            ININVOICHeaderExtension_LT."Customer Vendor No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Customer Vendor No."));
                            ININVOICHeaderExtension_LT."GLN Payment Recipient" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."GLN Payment Recipient"));
                            ININVOICHeaderExtension_LT."Payment Recipient Name 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Payment Recipient Name 1"));
                            ININVOICHeaderExtension_LT."Payment Recipient Name 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Payment Recipient Name 2"));
                            ININVOICHeaderExtension_LT."Payment Recipient Name 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Payment Recipient Name 3"));
                            ININVOICHeaderExtension_LT."Payment Recipient Address" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Payment Recipient Address"));
                            ININVOICHeaderExtension_LT."Payment Recipient Post Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Payment Recipient Post Code"));
                            ININVOICHeaderExtension_LT."Payment Recipient City" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Payment Recipient City"));
                            ININVOICHeaderExtension_LT."Payment Recipient Country Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Payment Recipient Country Code"));
                            ININVOICHeaderExtension_LT."Payment Recipient Aux. ID" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Payment Recipient Aux. ID"));
                            ININVOICHeaderExtension_LT."VAT ID Payment Recipient" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."VAT ID Payment Recipient"));
                            ININVOICHeaderExtension_LT."GLN Shipment Point" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."GLN Shipment Point"));
                            ININVOICHeaderExtension_LT."Base Amount Document Cond. 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Base Amount Document Cond. 1"));
                            ININVOICHeaderExtension_LT."Base Amount Document Cond. 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Base Amount Document Cond. 2"));
                            ININVOICHeaderExtension_LT."Base Amount Document Cond. 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeaderExtension_LT."Base Amount Document Cond. 3"));
                            ININVOICHeaderExtension_LT."Free Text" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, 250);
                            ININVOICHeaderExtension_LT.Insert();
                        end;
                    ConstKeyLine_L:
                        begin
                            ININVOICLine_LT.Init();
                            ININVOICLine_LT."Document No." := ININVOICHeader_LT."No.";
                            ININVOICLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            ININVOICLine_LT."Record Key" := RecordKey_L;
                            ININVOICLine_LT."Position No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Position No."));
                            ININVOICLine_LT."Flag Main-/Sub Item" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Flag Main-/Sub Item"));
                            ININVOICLine_LT.EAN := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT.EAN));
                            ININVOICLine_LT."Vendor Item No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Vendor Item No."));
                            ININVOICLine_LT."Customer Item No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Customer Item No."));
                            ININVOICLine_LT.Size := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT.Size));
                            ININVOICLine_LT.Colour := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT.Colour));
                            ININVOICLine_LT."Colour Description" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Colour Description"));
                            ININVOICLine_LT."Item Description" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Item Description"));
                            ININVOICLine_LT."Tariff No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Tariff No."));
                            ININVOICLine_LT."Product Group Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Product Group Code"));
                            ININVOICLine_LT."Invoiced Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Invoiced Quantity"));
                            ININVOICLine_LT."Unit of Measure" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Unit of Measure"));
                            ININVOICLine_LT."Not Invoiced Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Not Invoiced Quantity"));
                            ININVOICLine_LT."Net Weight" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Net Weight"));
                            ININVOICLine_LT."Origin Country Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Origin Country Code"));
                            ININVOICLine_LT."Tariff Regulation Type" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Tariff Regulation Type"));
                            ININVOICLine_LT."Discount Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Discount Code"));
                            ININVOICLine_LT."Net Price" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Net Price"));
                            ININVOICLine_LT."Gross Price" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Gross Price"));
                            ININVOICLine_LT."Line Amount excl. Charge" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Line Amount excl. Charge"));
                            ININVOICLine_LT."Line Amount incl. Charge" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Line Amount incl. Charge"));
                            ININVOICLine_LT."Delivery Receipt No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Delivery Receipt No."));
                            ININVOICLine_LT."Customer Order No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Customer Order No."));
                            ININVOICLine_LT."Charge Sign 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Charge Sign 1"));
                            ININVOICLine_LT."Calculation Sequence Index 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Calculation Sequence Index 1"));
                            ININVOICLine_LT."Charge % 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Charge % 1"));
                            ININVOICLine_LT."Charge Amount 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Charge Amount 1"));
                            ININVOICLine_LT."Charge Sign 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Charge Sign 2"));
                            ININVOICLine_LT."Calculation Sequence Index 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Calculation Sequence Index 2"));
                            ININVOICLine_LT."Charge % 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Charge % 2"));
                            ININVOICLine_LT."Charge Amount 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Charge Amount 2"));
                            ININVOICLine_LT."Charge Sign 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Charge Sign 3"));
                            ININVOICLine_LT."Calculation Sequence Index 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Calculation Sequence Index 3"));
                            ININVOICLine_LT."Charge % 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Charge % 3"));
                            ININVOICLine_LT."Charge Amount 3" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Charge Amount 3"));
                            ININVOICLine_LT."Order Response No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Order Response No."));
                            ININVOICLine_LT."Vendor Order No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Vendor Order No."));
                            ININVOICLine_LT."VAT %" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."VAT %"));
                            ININVOICLine_LT."Performance Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Performance Date"));
                            ININVOICLine_LT."Salesreport No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Salesreport No."));
                            ININVOICLine_LT."Order Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Order Date"));
                            ININVOICLine_LT."Purchase Order Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Purchase Order Date"));
                            ININVOICLine_LT."Order Response Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Order Response Date"));
                            ININVOICLine_LT."Delivery Receipt Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Delivery Receipt Date"));
                            ININVOICLine_LT."Warehouse Receipt Report No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Warehouse Receipt Report No."));
                            ININVOICLine_LT."Warehouse Receipt Report Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Warehouse Receipt Report Date"));
                            ININVOICLine_LT."Inventory Report No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Inventory Report No."));
                            ININVOICLine_LT."Inventory Report Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Inventory Report Date"));
                            ININVOICLine_LT."Delivery Report No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Delivery Report No."));
                            ININVOICLine_LT."Delivery Report Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Delivery Report Date"));
                            ININVOICLine_LT."Serial No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Serial No."));
                            ININVOICLine_LT."Assortment Classification" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Assortment Classification"));
                            ININVOICLine_LT."Lot No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Lot No."));
                            ININVOICLine_LT."Promotion Item" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Promotion Item"));
                            ININVOICLine_LT."Sign Invoicing Unit" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Sign Invoicing Unit"));
                            ININVOICLine_LT."Sign Invoiced Consumer Unit" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Sign Invoiced Consumer Unit"));
                            ININVOICLine_LT."Size Description" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Size Description"));
                            ININVOICLine_LT."Delivered Amount" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Delivered Amount"));
                            ININVOICLine_LT."Recommended Retail Price" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Recommended Retail Price"));
                            ININVOICLine_LT."Free Text" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICLine_LT."Free Text"));

                            ININVOICLine_LT."Origin EAN" := ININVOICLine_LT.EAN;

                            ININVOICLine_LT.Insert();
                        end;
                    ConstKeySum_L:
                        begin
                            ININVOICHeader_LT."Record Key 3" := RecordKey_L;
                            ININVOICHeader_LT."Line Amount Sum" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Line Amount Sum"));
                            ININVOICHeader_LT."Charge Amount Sum" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge Amount Sum"));
                            ININVOICHeader_LT."VAT Base Amount" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT Base Amount"));
                            ININVOICHeader_LT."VAT Amount Sum" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT Amount Sum"));
                            ININVOICHeader_LT."Payable Amount" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Payable Amount"));
                            ININVOICHeader_LT."Discount Base Amount" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Discount Base Amount"));
                            ININVOICHeader_LT."VAT % 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT % 1"));
                            ININVOICHeader_LT."Line Amount Sum VAT % 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Line Amount Sum VAT % 1"));
                            ININVOICHeader_LT."VAT Amount Sum VAT % 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT Amount Sum VAT % 1"));
                            ININVOICHeader_LT."Charge Amount Sum VAT % 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge Amount Sum VAT % 1"));
                            ININVOICHeader_LT."VAT % 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT % 2"));
                            ININVOICHeader_LT."Line Amount Sum VAT % 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Line Amount Sum VAT % 2"));
                            ININVOICHeader_LT."VAT Amount Sum VAT % 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT Amount Sum VAT % 2"));
                            ININVOICHeader_LT."Charge Amount Sum VAT % 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Charge Amount Sum VAT % 2"));
                            ININVOICHeader_LT."Electronic Signature" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."Electronic Signature"));
                            ININVOICHeader_LT."VAT Base Amount VAT % 1" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT Base Amount VAT % 1"));
                            ININVOICHeader_LT."VAT Base Amount VAT % 2" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVOICHeader_LT."VAT Base Amount VAT % 2"));
                            ININVOICHeader_LT.Modify();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), "BET FN EDI Ev. Jnl. Doc. Type"::"IN INVOIC");
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN INVOIC Header", EDIEventJournal_LT."Event No.");
                    end;
                end;
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', "BET FN EDI Ev. Jnl. Doc. Type"::"IN INVOIC");
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, "BET FN EDI Ev. Jnl. Doc. Type"::"IN INVOIC");

        //Commit(); - no commit here, when error in archiving -> IN SLSRPT will be imported and processed twice or more.

        EDIMgt_LC.ArchiveEDIFile(FileName_P);
        // Check if unintendet errors occurred during archiving (Archive container not available, login error e.g.)
        if HasCollectedErrors() then begin
            System.GetCollectedErrors(true).Get(1, Error);
#pragma warning disable LC0048
            Error(Error.Message()); // Rollback Everything, Event Journal Entry will be created in ImportSingleEDIFile
#pragma warning restore LC0048
        end else begin
            Commit(); // save importet data after Archiving
            TempININVOICHeaderTemp_LTT.Reset();
            if TempININVOICHeaderTemp_LTT.FindSet() then
                repeat
                    ININVOICHeader_LT.Get(TempININVOICHeaderTemp_LTT."No.");
                    ININVOICHeader_LT."File Name (Archive)" := FileName_P;
                    ININVOICHeader_LT.Modify();
                until TempININVOICHeaderTemp_LTT.Next() = 0;

            TempININVOICHeaderTemp_LTT.Reset(); // hier alle importierten Datensätze verarbeiten, nicht nur den letzten
            BatchProcessInINVOIC(TempININVOICHeaderTemp_LTT, true);
        end;
    end;

    procedure AddInvDiscountToPurchInvCrM(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header")
    var
        EDIChargeSign_LT: Record "BET FN EDI Charge Sign";
        EDISetup_LT: Record "BET FN EDI Setup";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseSetup_LT: Record "Purchases & Payables Setup";
#pragma warning disable AL0432
        TempVATAmountLine_LTT: Record "VAT Amount Line" temporary;
#pragma warning restore AL0432
        DiscountPercent1_L: Decimal;
        DiscountPercent2_L: Decimal;
        DiscountPercent3_L: Decimal;
    begin
#pragma warning disable PC0013
        PurchaseHeader_LT.Get(ININVOICHeader_PT."Document Type", ININVOICHeader_PT."Document No.");
#pragma warning restore PC0013
        EDISetup_LT.Get();
        if ININVOICHeader_PT."Charge Sign 1" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin
            DiscountPercent1_L := ININVOICHeader_PT."Charge % 1 (internal)";
            if ININVOICHeader_PT."Charge Sign 2" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin
                DiscountPercent2_L := ININVOICHeader_PT."Charge % 2 (internal)";
                if ININVOICHeader_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then
                    DiscountPercent3_L := ININVOICHeader_PT."Charge % 3 (internal)";
            end else
                if ININVOICHeader_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then
                    DiscountPercent2_L := ININVOICHeader_PT."Charge % 3 (internal)";
        end else
            if ININVOICHeader_PT."Charge Sign 2" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin
                DiscountPercent1_L := ININVOICHeader_PT."Charge % 2 (internal)";
                if ININVOICHeader_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then
                    DiscountPercent2_L := ININVOICHeader_PT."Charge % 3 (internal)";
            end else
                if ININVOICHeader_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then
                    DiscountPercent1_L := ININVOICHeader_PT."Charge % 3 (internal)";

        PurchaseHeader_LT."Invoice Discount Calculation" := PurchaseHeader_LT."Invoice Discount Calculation"::"%";
        PurchaseHeader_LT."Invoice Discount Value" := (1 - (1 - DiscountPercent1_L / 100) * (1 - DiscountPercent2_L / 100) *
          (1 - DiscountPercent3_L / 100)) * 100;
        PurchaseHeader_LT.Modify();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetFilter(Type, '<>0');
        if PurchaseLine_LT.Find('-') then;
        PurchaseLine_LT.CalcVATAmountLines(0, PurchaseHeader_LT, PurchaseLine_LT, TempVATAmountLine_LTT);

        PurchaseSetup_LT.Get();
        TempVATAmountLine_LTT.SetInvoiceDiscountPercent(PurchaseHeader_LT."Invoice Discount Value", PurchaseHeader_LT."Currency Code",
          PurchaseHeader_LT."Prices Including VAT", PurchaseSetup_LT."Calc. Inv. Disc. per VAT ID",
          PurchaseHeader_LT."VAT Base Discount %");

        PurchaseLine_LT.UpdateVATOnLines(0, PurchaseHeader_LT, PurchaseLine_LT, TempVATAmountLine_LTT);
    end;

    procedure CalculateSumLineDiscount(var ININVOICLine_PT: Record "BET FN IN INVOIC Line"): Decimal
    var
        EDIChargeSign_LT: Record "BET FN EDI Charge Sign";
        EDISetup_LT: Record "BET FN EDI Setup";
        DiscountPercent1_L: Decimal;
        DiscountPercent2_L: Decimal;
        DiscountPercent3_L: Decimal;
    begin
        EDISetup_LT.Get();
        if ININVOICLine_PT."Charge Sign 1" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin
            DiscountPercent1_L := ININVOICLine_PT."Charge % 1 (internal)";
            if ININVOICLine_PT."Charge Sign 2" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin
                DiscountPercent2_L := ININVOICLine_PT."Charge % 2 (internal)";
                if ININVOICLine_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then
                    DiscountPercent3_L := ININVOICLine_PT."Charge % 3 (internal)";
            end else
                if ININVOICLine_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then
                    DiscountPercent2_L := ININVOICLine_PT."Charge % 3 (internal)";
        end else
            if ININVOICLine_PT."Charge Sign 2" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin
                DiscountPercent1_L := ININVOICLine_PT."Charge % 2 (internal)";
                if ININVOICLine_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then
                    DiscountPercent2_L := ININVOICLine_PT."Charge % 3 (internal)";
            end else
                if ININVOICLine_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then
                    DiscountPercent1_L := ININVOICLine_PT."Charge % 3 (internal)";

        ININVOICLine_PT."Sum Line Discount %" := (1 - (1 - DiscountPercent1_L / 100) * (1 - DiscountPercent2_L / 100) *
          (1 - DiscountPercent3_L / 100)) * 100;
        ININVOICLine_PT.Modify();
    end;

    procedure UpdateInInvoicAmount(var PurchaseHeader_PT: Record "Purchase Header"; var ININVOICHeader_PT: Record "BET FN IN INVOIC Header")
    begin
        // MR CZ 21.09.15
        // Aktualisiert die Kopfwerte auf dem IN INVOIC Beleg
        PurchaseHeader_PT.CalcFields("Amount Including VAT");
        ININVOICHeader_PT."Amount all Doc. (int.)" := PurchaseHeader_PT."Amount Including VAT";

        ININVOICHeader_PT."Amount Diff. all Doc. (int.)" := ININVOICHeader_PT."Payable Amount (int.)" - ININVOICHeader_PT."Amount all Doc. (int.)";
        ININVOICHeader_PT."Amount Diff. % all Doc. (int.)" := Abs(ININVOICHeader_PT."Payable Amount (int.)" - ININVOICHeader_PT."Amount all Doc. (int.)") / Abs(ININVOICHeader_PT."Amount all Doc. (int.)") * 100;
    end;

    procedure BatchCheckININVOIC(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header")
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        CheckLbl: Label 'Checking: ';
    begin
        HideDialog_L := HideDialog_G;
        if ININVOICHeader_PT.FindSet(true) then begin
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(ININVOICHeader_PT.Count(), CheckLbl);

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(5);
                SetHideDialog(true);
                CheckININVOIC(ININVOICHeader_PT);
                SetHideDialog(HideDialog_L);
            until ININVOICHeader_PT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure CheckININVOIC(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        ININVOICHeaderExtension_LT: Record "BET FN IN INVOIC Header Ext";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
        GLSetup_LT: Record "General Ledger Setup";
        PurchaseCrMemoHeader_LT: Record "Purch. Cr. Memo Hdr.";
        PurchaseInvoiceHeader_LT: Record "Purch. Inv. Header";
        PurchaseHeader_LT: Record "Purchase Header";
        Vendor_LT: Record Vendor;
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        HasAtLeastOneError_L: Boolean;
        CodeBuffer_L: Code[10];
        InternalParticipantNo_L: Code[20];
        DateBuffer_L: Date;
        DecimalBuffer_L: Decimal;
        ErrorInLineErr: Label 'Error in line %1', Comment = '%1';
        ExistingLbl: Label ' existing';
        FieldNotValidErr: Label 'Field %1 is not valid.', Comment = '%1';
        NoLinesFoundErr: Label 'No lines found';
        NoReferenceToSlsrptErr: Label 'Vendor %1 is a consignment vendor, but there is no reference to a SLSRPT in the INVOIC.', Comment = '%1';
        NoSlsrptExistsErr: Label 'No SLSRPT exists for %1 %2.', Comment = '%1 %2';
        SlsrptMustBeAssignedToVendorErr: Label 'SLSRPT %1 is assigned to vendor %2. It should be assigned to vendor %3.', Comment = '%1 %2 %3';
        ErrorText_L: Text;
    begin
        // Neue Funktion zur Überprüfung des IN INVOIC Beleges
        ININVOICHeader_PT."Has Error" := false;

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0);
        EDIErrorCodesSetup_LT.Get();

        // Prüfen, ob DESADV im akt. Mandant verarbeitet werden darf
        if not EDIMgt_LC.CheckProcess(ErrorText_L, Database::"BET FN IN INVOIC Header") then begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."No Process", ErrorText_L, '');
        end;

        // Prüfung der Pflichtfelder im Kopf
        CheckFieldsHeader(ININVOICHeader_PT);

        // interne Teilnehmernummer Kreditor finden
        EDIMgt_LC.GetInternalParticipantNo4(ININVOICHeader_PT."GLN Vendor", Enum::"BET FN EDI Source Part. Type"::Vendor, InternalParticipantNo_L, ErrorText_L);
        if ErrorText_L <> '' then begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."No Internal Participant", ErrorText_L, ININVOICHeader_PT.FieldCaption("GLN Vendor"));
        end;

        ININVOICHeader_PT."Buy-from Vendor No. (int.)" := InternalParticipantNo_L;

        // Prüfen, ob INVOIC mit EdiPartnerCode verarbeitet werden darf
        ININVOICHeader_PT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(ININVOICHeader_PT."Buy-from Vendor No. (int.)", 1);

        if ININVOICHeader_PT."EDI Partner Code" <> '' then
            if EDIPartnerMgt_LC.CheckEdiPartnerBlocked(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."EDI Partner Code") then begin
                ININVOICHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."No Process EDI Partner", '', ININVOICHeader_PT.FieldCaption("EDI Partner Code"));
            end;

        // Prüfen, ob gütlige Dokumentenart gefüllt wurde..
        ININVOICHeader_PT."Create Purchase Invoice" := false;
        ININVOICHeader_PT."Create Purchase Cr. Memo" := false;

        EDIPartner_LT.Get(ININVOICHeader_PT."EDI Partner Code");

        ININVOICHeader_PT."Create Purchase Invoice" := ININVOICHeader_PT."INVOIC Document Type" = EDIPartner_LT."IN INVOIC Doc. Type Invoice";
        ININVOICHeader_PT."Create Purchase Cr. Memo" := ININVOICHeader_PT."INVOIC Document Type" = EDIPartner_LT."IN INVOIC Doc. Type Cr. Memo";

        if not (ININVOICHeader_PT."Create Purchase Cr. Memo" or ININVOICHeader_PT."Create Purchase Invoice") then begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code",
                                                StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("INVOIC Document Type")),
                                                ININVOICHeader_PT.FieldCaption("INVOIC Document Type"));
        end;

        // Prüfen, ob Rechnungsdatum befüllt werden kann
        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(ININVOICHeader_PT."Invoice Date");
        if StrLen(ININVOICHeader_PT."Invoice Date") = 8 then
            ININVOICHeader_PT."Invoice Date (internal)" := DateBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Invoice Date")), ININVOICHeader_PT.FieldCaption("Invoice Date"));
        end;

        // Prüfen, ob Valutadatum richtig gefüllt werden kann
        if ININVOICHeader_PT."Valuta Date" <> '' then begin
            DateBuffer_L := EDIMgt_LC.ConvertEDIDate(ININVOICHeader_PT."Valuta Date");
            if StrLen(ININVOICHeader_PT."Valuta Date") = 8 then
                ININVOICHeader_PT."Valuta Date (internal)" := DateBuffer_L
            else begin
                ININVOICHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Valuta Date")), ININVOICHeader_PT.FieldCaption("Valuta Date"));
            end;
        end;

        // Prüfen, ob Lagerort gefunden werden kann

        EDIMgt_LC.GetInternalParticipantNo4(ININVOICHeader_PT."GLN Consignee", Enum::"BET FN EDI Source Part. Type"::Location, InternalParticipantNo_L, ErrorText_L);
        if ErrorText_L <> '' then begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."No Internal Participant", ErrorText_L, ININVOICHeader_PT.FieldCaption("GLN Consignee"));
        end;

        ININVOICHeader_PT."Location Code" := CopyStr(InternalParticipantNo_L, 1, MaxStrLen(ININVOICHeader_PT."Location Code"));

        // Prüfen, ob Pay-To Vendor No. gefüllt werden kann
        if ININVOICHeader_PT."GLN Invoicing Party" <> '' then begin
            InternalParticipantNo_L := '';
            EDIMgt_LC.GetInternalParticipantNo4(ININVOICHeader_PT."GLN Invoicing Party", Enum::"BET FN EDI Source Part. Type"::Vendor, InternalParticipantNo_L, ErrorText_L);
            if ErrorText_L <> '' then begin
                ININVOICHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."No Internal Participant", ErrorText_L, ININVOICHeader_PT.FieldCaption("GLN Invoicing Party"));
            end;
            ININVOICHeader_PT."Pay-to Vendor No. (int.)" := InternalParticipantNo_L;
        end;

        // Prüfen, ob Währungscode richtig gefüllt ist
        CodeBuffer_L := EDIMgt_LC.GetCurrency(ININVOICHeader_PT."Currency Code");
        if CodeBuffer_L <> '' then begin
            GLSetup_LT.Get();
            if CodeBuffer_L <> GLSetup_LT."LCY Code" then
                ININVOICHeader_PT."Currency Code (internal)" := CodeBuffer_L
            else
                ININVOICHeader_PT."Currency Code (internal)" := '';
        end else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."IN ORDRSP Currency Not Valid", '', ININVOICHeader_PT.FieldCaption("Currency Code"));
        end;

        // Prüfen, ob es bereits Belege existieren
        PurchaseHeader_LT.Reset();
        PurchaseHeader_LT.SetCurrentKey("Document Type", "Buy-from Vendor No.", "No.");

        case ININVOICHeader_PT."INVOIC Document Type" of
            '380':
                begin
                    PurchaseHeader_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type"::Invoice);
                    PurchaseHeader_LT.SetRange("Vendor Invoice No.", ININVOICHeader_PT."Invoice No.");
                    PurchaseInvoiceHeader_LT.Reset();
                    PurchaseInvoiceHeader_LT.SetCurrentKey("Vendor Invoice No.", "Posting Date");
                    PurchaseInvoiceHeader_LT.SetRange("Vendor Invoice No.", ININVOICHeader_PT."Invoice No.");
                    PurchaseInvoiceHeader_LT.SetRange("Buy-from Vendor No.", ININVOICHeader_PT."Buy-from Vendor No. (int.)");
                end;
            '381':
                begin
                    PurchaseHeader_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type"::"Credit Memo");
                    PurchaseHeader_LT.SetRange("Vendor Cr. Memo No.", ININVOICHeader_PT."Invoice No.");
                    PurchaseCrMemoHeader_LT.Reset();
                    PurchaseCrMemoHeader_LT.SetCurrentKey("Vendor Cr. Memo No.", "Posting Date");
                    PurchaseCrMemoHeader_LT.SetRange("Vendor Cr. Memo No.", ININVOICHeader_PT."Invoice No.");
                    PurchaseCrMemoHeader_LT.SetRange("Buy-from Vendor No.", ININVOICHeader_PT."Buy-from Vendor No. (int.)");
                end;
        end;
        PurchaseHeader_LT.SetRange("Buy-from Vendor No.", ININVOICHeader_PT."Buy-from Vendor No. (int.)");

        if PurchaseHeader_LT.FindFirst() then begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", PurchaseHeader_LT.TableCaption() + ExistingLbl, ININVOICHeader_PT.FieldCaption("Invoice No."));
        end;

        if ININVOICHeader_PT."INVOIC Document Type" = '380' then
            if PurchaseInvoiceHeader_LT.FindFirst() then begin
                ININVOICHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."Default Error Code", PurchaseInvoiceHeader_LT.TableCaption() + ExistingLbl, ININVOICHeader_PT.FieldCaption("Invoice No."));
            end;

        if ININVOICHeader_PT."INVOIC Document Type" = '381' then
            if PurchaseCrMemoHeader_LT.FindFirst() then begin
                ININVOICHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."Default Error Code", PurchaseCrMemoHeader_LT.TableCaption() + ExistingLbl, ININVOICHeader_PT.FieldCaption("Invoice No."));
            end;

        // Prüfen der Zu-/Abschlagskennzeichen ...
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Charge % 1", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge % 1 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge % 1")), ININVOICHeader_PT.FieldCaption("Charge % 1"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen ...
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Charge Amount 1", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge Amount 1 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge Amount 1")), ININVOICHeader_PT.FieldCaption("Charge Amount 1"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen ...
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Charge % 2", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge % 2 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge % 2")), ININVOICHeader_PT.FieldCaption("Charge % 2"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen ...
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(CopyStr(ININVOICHeader_PT."Charge Amount 2", 1, 17), 0)) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge Amount 2 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge Amount 2")), ININVOICHeader_PT.FieldCaption("Charge Amount 2"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen ...
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Charge % 3", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge % 3 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge % 3")), ININVOICHeader_PT.FieldCaption("Charge % 3"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen ...
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Charge Amount 3", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge Amount 3 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge Amount 3")), ININVOICHeader_PT.FieldCaption("Charge Amount 3"));
        end;

        // Prüfen, ob Gesamtrechnungsbetrag gefüllt ist
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Payable Amount", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Payable Amount (int.)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Payable Amount")), ININVOICHeader_PT.FieldCaption("Payable Amount"));
        end;

        // Prüfem, ob SLSRPT Referenz gefüllt ist
        ININVOICHeader_PT."Referring Document No. (int.)" := '';
        ININVOICHeader_PT."Consignment Invoice (int.)" := false;
        if ININVOICHeaderExtension_LT.Get(ININVOICHeader_PT."No.") then
            if (ININVOICHeaderExtension_LT."Referring Document No." <> '') and
               Vendor_LT.Get(ININVOICHeader_PT."Buy-from Vendor No. (int.)") and
               (Vendor_LT."BET FN Retail Consignment Type" <> Vendor_LT."BET FN Retail Consignment Type"::" ")
            then begin
                ININVOICHeader_PT."Referring Document No. (int.)" := ININVOICHeaderExtension_LT."Referring Document No.";

                // Prüfen, ob es einen SLSRPT dafür gibt
#pragma warning disable PC0013
                if not OUTSLSRPTHeader_LT.Get(ININVOICHeader_PT."Referring Document No. (int.)") then begin
#pragma warning restore PC0013
                    ININVOICHeader_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(NoSlsrptExistsErr, ININVOICHeader_PT.FieldCaption("Referring Document No. (int.)"), ININVOICHeader_PT."Referring Document No. (int.)");
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                        EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, ININVOICHeader_PT.FieldCaption("Referring Document No. (int.)"));
                end else
                    // Prüfen, ob SLSRPT zum Lieferanten gehört
                    if ININVOICHeader_PT."Buy-from Vendor No. (int.)" <> OUTSLSRPTHeader_LT."Vendor No." then begin

                        ININVOICHeader_PT."Has Error" := true;
                        ErrorText_L := StrSubstNo(SlsrptMustBeAssignedToVendorErr, ININVOICHeader_PT."Referring Document No. (int.)", OUTSLSRPTHeader_LT."Vendor No.", ININVOICHeader_PT."Buy-from Vendor No. (int.)");
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                            EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, ININVOICHeader_PT.FieldCaption("Referring Document No. (int.)"));

                    end;


                ININVOICHeader_PT."Consignment Invoice (int.)" := true;

            end;

        // Prüfen ob Konsi Lieferant
        if (ININVOICHeader_PT."Referring Document No. (int.)" = '') and
           ConsignmentMgt_LC.CheckVendorConsignmentVendor(ININVOICHeader_PT."Buy-from Vendor No. (int.)", false)
        then begin
            ININVOICHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NoReferenceToSlsrptErr, ININVOICHeader_PT."Buy-from Vendor No. (int.)");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, ININVOICHeader_PT.FieldCaption("Referring Document No. (int.)"));
        end;

        // Prüfung der Zeilen
        ININVOICLine_LT.Reset();
        ININVOICLine_LT.SetRange("Document No.", ININVOICHeader_PT."No.");
        ININVOICLine_LT.SetRange("Ignore Line", false);
        if ININVOICLine_LT.FindSet(true) then
            repeat
                if not CheckININVOICLine(ININVOICHeader_PT, ININVOICLine_LT) and not HasAtLeastOneError_L then begin
                    ININVOICHeader_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                        EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(ErrorInLineErr, ININVOICLine_LT."Line No."), '');
                    HasAtLeastOneError_L := true;
                end;
            until ININVOICLine_LT.Next() = 0
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", NoLinesFoundErr, '');
        end;

        ININVOICHeader_PT.Modify();
        exit(not ININVOICHeader_PT."Has Error");
    end;

    procedure CheckFieldsHeader(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecordRef_LTR: RecordRef;
    begin
        RecordRef_LTR.GetTable(ININVOICHeader_PT);

        EDIErrorCodesSetup_LT.Get();

        // Prüfen, ob Belegart gefüllt ist
        EDIMgt_LC.CheckFields(RecordRef_LTR, ININVOICHeader_PT.FieldNo("INVOIC Document Type"), ININVOICHeader_PT.FieldNo("Has Error"),
                                Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                '', '', ININVOICHeader_PT.FieldCaption("INVOIC Document Type"));

        // Prüfen, ob Rechnungsnummer gefüllt ist
        EDIMgt_LC.CheckFields(RecordRef_LTR, ININVOICHeader_PT.FieldNo("Invoice No."), ININVOICHeader_PT.FieldNo("Has Error"),
                                Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                '', '', ININVOICHeader_PT.FieldCaption("Invoice No."));

        // Prüfen, ob Rechnungsdatum gefüllt ist
        EDIMgt_LC.CheckFields(RecordRef_LTR, ININVOICHeader_PT.FieldNo("Invoice Date"), ININVOICHeader_PT.FieldNo("Has Error"),
                                Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                '', '', ININVOICHeader_PT.FieldCaption("Invoice Date"));

        // Prüfen, ob GLN Vendor gefüllt ist
        EDIMgt_LC.CheckFields(RecordRef_LTR, ININVOICHeader_PT.FieldNo("GLN Vendor"), ININVOICHeader_PT.FieldNo("Has Error"),
                                Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                '', '', ININVOICHeader_PT.FieldCaption("GLN Vendor"));

        // Prüfen, ob Currency Code Korrekt gefüllt ist
        EDIMgt_LC.CheckFields(RecordRef_LTR, ININVOICHeader_PT.FieldNo("Currency Code"), ININVOICHeader_PT.FieldNo("Has Error"),
                                Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                '', '', ININVOICHeader_PT.FieldCaption("Currency Code"));

        //Prüfen, ob Gesamtrechnungsbetrag gefüllt ist
        EDIMgt_LC.CheckFields(RecordRef_LTR, ININVOICHeader_PT.FieldNo("Payable Amount"), ININVOICHeader_PT.FieldNo("Has Error"),
                                Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                '', '', ININVOICHeader_PT.FieldCaption("Payable Amount"));

        RecordRef_LTR.SetTable(ININVOICHeader_PT);
    end;

    procedure CheckININVOICLine(ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var ININVOICLine_PT: Record "BET FN IN INVOIC Line"): Boolean
    var
        ItemReference: Record "Item Reference";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        Vendor_LT: Record Vendor;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        DecimalBuffer_L: Decimal;
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 %2';
        NoPositionInDeliveryReceiptErr: Label 'For EAN %1 there is no Position in Delivery Receipt %2.', Comment = '%1 %2';
        OUTSLSRPTHasNoEANErr: Label 'EAN %2 is not included in OUT SLSRPT %1.', Comment = '%1 %2';
        ValueInFieldNotValidErr: Label 'Value %2 in Field %1 is not valid.', Comment = '%1 %2';
        WrongValuesErr: Label 'Wrong Values for %1 and %2 %3 %4.', Comment = '%1 %2 %3 %4';
        ErrorText_L: Text;
    begin
        if ININVOICLine_PT."Ignore Line" then
            exit(true);

        // Neue Funktion zur Überprüfung des IN INVOIC Beleges
        ININVOICLine_PT."Has Error" := false;

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.");
        EDIErrorCodesSetup_LT.Get();

        // Pflichtfeldprüfung
        CheckFieldsLine(ININVOICHeader_PT, ININVOICLine_PT);

        // Prüfen auf gültige EAN
        if FashionCheckMgt_LC.CheckGTINCode(ININVOICLine_PT.EAN, false) then
            ININVOICLine_PT."EAN (internal)" := ININVOICLine_PT.EAN
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(ValueInFieldNotValidErr, ININVOICLine_PT.FieldCaption(EAN), ININVOICLine_PT.EAN), ININVOICLine_PT.FieldCaption(EAN));
        end;

        // Prüfen ob EAN im System vorhanden ist
        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", ININVOICLine_PT."EAN (internal)");

        if not ItemReference.FindFirst() then begin
            ININVOICLine_PT."Item No. (internal)" := '';
            ININVOICLine_PT."Variant Code (internal)" := '';

            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption(EAN), ININVOICLine_PT.EAN), ININVOICLine_PT.FieldCaption(EAN));
        end else begin
            ININVOICLine_PT."Item No. (internal)" := ItemReference."Item No.";
            ININVOICLine_PT."Variant Code (internal)" := ItemReference."Variant Code";
        end;

        // Prüfen, ob eine gültige Menge enthalten ist
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIQuantity(ININVOICLine_PT."Invoiced Quantity")) // AND
                                                                                                        // (DecimalBuffer_L >= 0)
        then
            ININVOICLine_PT."Invoiced Quantity (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(ValueInFieldNotValidErr, ININVOICLine_PT.FieldCaption("Invoiced Quantity"), ININVOICLine_PT."Invoiced Quantity"), ININVOICLine_PT.FieldCaption("Invoiced Quantity"));
        end;

        // Prüfen, ob ein richtiger Netto EK-Preis enthalten ist
        if Vendor_LT.Get(ININVOICHeader_PT."Buy-from Vendor No. (int.)") then
            if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Net Price", 0)) and
               ((DecimalBuffer_L > 0) or Vendor_LT."Prices Including VAT")
            then
                ININVOICLine_PT."Net Price (internal)" := DecimalBuffer_L
            else begin
                ININVOICLine_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Net Price"), ININVOICLine_PT."Net Price"), ININVOICLine_PT.FieldCaption("Net Price"));
            end;

        // Prüfen, ob ein gütliger Brutto EK-Preis enthalten ist
        /*
        if Evaluate(DecimalBuffer_L,EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Gross Price")) and
           ((DecimalBuffer_L > 0) or (not Vendor_LT."Prices Including VAT"))
        then
          ININVOICLine_PT."Gross Price (internal)" := DecimalBuffer_L
        else begin
          ININVOICLine_PT."Has Error" := true;
          EDIMgt_LC.CreateAssignedErrorCode(Database::"IN INVOIC Line",ININVOICLine_PT."Document No.",ININVOICLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Error in Lines",StrSubstNo(Text002_L,ININVOICLine_PT.FieldCaption("Gross Price"),ININVOICLine_PT."Gross Price"),ININVOICLine_PT.FieldCaption("Gross Price"));
        end;
        */

        // Prüfen, ob Lieferschein vorhanden ist...
        ININVOICLine_PT."Delivery Receipt No. (int.)" := ININVOICLine_PT."Delivery Receipt No.";
        ININVOICLine_PT."Purch. Rcpt. No. (int.)" := '';
        ININVOICLine_PT."Purch. Rcpt. Line No. (int.)" := 0;
        if (not ININVOICHeader_PT."Consignment Invoice (int.)")
        then
            case true of
                ININVOICHeader_PT."Create Purchase Invoice":
                    if not FindPurchaseRcptLine(ININVOICHeader_PT, ININVOICLine_PT, false) then begin
                        ININVOICLine_PT."Has Error" := true;
                        ErrorText_L := StrSubstNo(NoPositionInDeliveryReceiptErr, ININVOICLine_PT.EAN, ININVOICLine_PT."Delivery Receipt No.");
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                            EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, ININVOICLine_PT.FieldCaption("Delivery Receipt No."));
                    end;
                ININVOICHeader_PT."Create Purchase Cr. Memo":
                    if not FindPurchaseRetShptLine(ININVOICHeader_PT, ININVOICLine_PT, false) then begin
                        ININVOICLine_PT."Has Error" := true;
                        ErrorText_L := StrSubstNo(NoPositionInDeliveryReceiptErr, ININVOICLine_PT.EAN, ININVOICLine_PT."Delivery Receipt No.");
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                            EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, ININVOICLine_PT.FieldCaption("Delivery Receipt No."));
                    end;
            end;

        // Falls Konsignationsrechnung, prüfen, ob Artikel im refer. Bericht auch gesendet wurde...
        if ININVOICHeader_PT."Consignment Invoice (int.)" then
            if (ININVOICLine_PT."Item No. (internal)" <> '') and
               (ININVOICLine_PT."Variant Code (internal)" <> '')
            then begin
                EDIExportEntry_LT.Reset();
                EDIExportEntry_LT.SetCurrentKey("OUT Document No.");
                EDIExportEntry_LT.SetRange("Item No.", ININVOICLine_PT."Item No. (internal)");
                EDIExportEntry_LT.SetRange("Variant Code", ININVOICLine_PT."Variant Code (internal)");
                EDIExportEntry_LT.SetRange("EDI Export Entry Type", EDIExportEntry_LT."EDI Export Entry Type"::"OUT SLSRPT");
                EDIExportEntry_LT.SetRange("OUT Document No.", ININVOICHeader_PT."Referring Document No. (int.)");
                EDIExportEntry_LT.SetRange("OUT Document Exported", true);

                case true of
                    ININVOICHeader_PT."Create Purchase Invoice":
                        begin
                            if ININVOICLine_PT."Invoiced Quantity (internal)" < 0 then
                                EDIExportEntry_LT.SetFilter(Quantity, '>%1', 0);
                            if ININVOICLine_PT."Invoiced Quantity (internal)" > 0 then
                                EDIExportEntry_LT.SetFilter(Quantity, '<%1', 0);
                        end;
                    ININVOICHeader_PT."Create Purchase Cr. Memo":
                        begin
                            if ININVOICLine_PT."Invoiced Quantity (internal)" < 0 then
                                EDIExportEntry_LT.SetFilter(Quantity, '<%1', 0);
                            if ININVOICLine_PT."Invoiced Quantity (internal)" > 0 then
                                EDIExportEntry_LT.SetFilter(Quantity, '>%1', 0);
                        end;
                end;

                if EDIExportEntry_LT.IsEmpty() then begin
                    ININVOICLine_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                        EDIErrorCodesSetup_LT."Error in Lines",
                                                        StrSubstNo(OUTSLSRPTHasNoEANErr, ININVOICHeader_PT."Referring Document No. (int.)", ININVOICLine_PT.EAN), ININVOICLine_PT.FieldCaption("Delivery Receipt No."));
                end;
            end;

        // Prüfen der Zu-/Abschlagskennzeichen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge % 1", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge % 1 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge % 1"), ININVOICLine_PT."Charge % 1"), ININVOICLine_PT.FieldCaption("Charge % 1"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge Amount 1", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge Amount 1 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge Amount 1"), ININVOICLine_PT."Charge Amount 1"), ININVOICLine_PT.FieldCaption("Charge Amount 1"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge % 2", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge % 2 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge % 2"), ININVOICLine_PT."Charge % 2"), ININVOICLine_PT.FieldCaption("Charge % 2"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge Amount 2", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge Amount 2 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge Amount 2"), ININVOICLine_PT."Charge Amount 2"), ININVOICLine_PT.FieldCaption("Charge Amount 2"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge % 3", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge % 3 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge % 3"), ININVOICLine_PT."Charge % 3"), ININVOICLine_PT.FieldCaption("Charge % 3"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge Amount 3", 0)) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge Amount 3 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge Amount 3"), ININVOICLine_PT."Charge Amount 3"), ININVOICLine_PT.FieldCaption("Charge Amount 3"));
        end;

        // Holen des Zeilenbetrags
        if ININVOICLine_PT."Line Amount excl. Charge" <> '' then begin

            // Prüfen der Zeilenbetrags
            if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Line Amount excl. Charge", 0)) // !AND
                                                                                                                   // !(DecimalBuffer_L >= 0)
            then
                ININVOICLine_PT."Purchase Amount (int.)" := DecimalBuffer_L
            else begin
                ININVOICLine_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."Error in Lines",
                                                    StrSubstNo(ValueInFieldNotValidErr, ININVOICLine_PT.FieldCaption("Line Amount excl. Charge"), ININVOICLine_PT."Line Amount excl. Charge"),
                                                    ININVOICLine_PT.FieldCaption("Line Amount excl. Charge"));
            end;

            // Prüfen, ob Berechnete Menge und Zeilenbetrag gleiches Vorzeichen haben
            if ((ININVOICLine_PT."Invoiced Quantity (internal)" < 0) and (ININVOICLine_PT."Purchase Amount (int.)" > 0)) or
               ((ININVOICLine_PT."Invoiced Quantity (internal)" > 0) and (ININVOICLine_PT."Purchase Amount (int.)" < 0))
            then begin
                ININVOICLine_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(WrongValuesErr, ININVOICLine_PT.FieldCaption("Invoiced Quantity (internal)"), ININVOICLine_PT.FieldCaption("Purchase Amount (int.)"),
                                                    ININVOICLine_PT."Invoiced Quantity (internal)", ININVOICLine_PT."Purchase Amount (int.)");
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, ININVOICLine_PT.FieldCaption("Line Amount excl. Charge"));
            end;

        end;

        CalculateSumLineDiscount(ININVOICLine_PT);

        ININVOICLine_PT.Modify();
        exit(not ININVOICLine_PT."Has Error");

    end;

    procedure CheckFieldsLine(ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var ININVOICLine_PT: Record "BET FN IN INVOIC Line")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecordRef_LTR: RecordRef;
    begin

        RecordRef_LTR.GetTable(ININVOICLine_PT);

        EDIErrorCodesSetup_LT.Get();

        // Prüfen, ob EAN gefüllt ist
        EDIMgt_LC.CheckFields(RecordRef_LTR, ININVOICLine_PT.FieldNo(EAN), ININVOICLine_PT.FieldNo("Has Error"),
                                Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                '', '', ININVOICLine_PT.FieldCaption(EAN));

        // Prüfen, ob Rechnungsmenge gefüllt ist
        EDIMgt_LC.CheckFields(RecordRef_LTR, ININVOICLine_PT.FieldNo("Invoiced Quantity"), ININVOICLine_PT.FieldNo("Has Error"),
                                Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                '', '', ININVOICLine_PT.FieldCaption("Invoiced Quantity"));

        // Prüfen, ob NettoPreis gefüllt ist
        EDIMgt_LC.CheckFields(RecordRef_LTR, ININVOICLine_PT.FieldNo("Net Price"), ININVOICLine_PT.FieldNo("Has Error"),
                                Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                '', '', ININVOICLine_PT.FieldCaption("Net Price"));

        // Prüfen, ob Lieferschein gefüllt ist
        if not ININVOICHeader_PT."Consignment Invoice (int.)" then
            EDIMgt_LC.CheckFields(RecordRef_LTR, ININVOICLine_PT.FieldNo("Delivery Receipt No."), ININVOICLine_PT.FieldNo("Has Error"),
                                    Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                    '', '', ININVOICLine_PT.FieldCaption("Delivery Receipt No."));

        RecordRef_LTR.SetTable(ININVOICLine_PT);
    end;

    procedure FindPurchaseRcptLine(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var ININVOICLine_PT: Record "BET FN IN INVOIC Line"; HasQtyRcdNotInvoiced_P: Boolean): Boolean
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // Finden der Purchase Rcpt Line zu einer IN INVOIC Line

        //Artikelnr., Variantencode, Vendor No. müssen gefüllt sein!!
        if ININVOICLine_PT."Item No. (internal)" = '' then
            exit(false);

        if ININVOICLine_PT."Variant Code (internal)" = '' then
            exit(false);

        if ININVOICHeader_PT."Buy-from Vendor No. (int.)" = '' then
            exit(false);

        // if ININVOICHeader_PT."Pay-to Vendor No." = '' then
        //   exit(false);

        //Suchen der EK-Lieferzeile für komprimierte IN INVOIC Zeile
        //0. Prüfen, ob EK-Lieferungsnr. + EK-Lieferungszeilennr. in komprimierter IN DESADV Zeile bereits vorhanden
        if (ININVOICLine_PT."Purch. Rcpt. No. (int.)" <> '') and
           (ININVOICLine_PT."Purch. Rcpt. Line No. (int.)" <> 0)
        then
            if PurchRcptLine_LT.Get(ININVOICLine_PT."Purch. Rcpt. No. (int.)", ININVOICLine_PT."Purch. Rcpt. Line No. (int.)") then
                exit(true);

        //1. Suchen der EK-Lieferungszeile mit (geb. Menge) > 0 und (nichtfakt. Menge) > 0
        if EDIMgt_LC.FindPurchaseRcptByQuery(ININVOICLine_PT."Purch. Rcpt. No. (int.)",          // EK-Lieferungsnr.        (als Var übergeben)
                                               ININVOICLine_PT."Purch. Rcpt. Line No. (int.)",     // EK-Lieferungszeilennr.  (als Var übergeben)
                                               '',                                                 // Belegnr.
                                               ININVOICLine_PT."Delivery Receipt No. (int.)",      // Kred.-Lieferungsnr.
                                               ININVOICHeader_PT."Buy-from Vendor No. (int.)",            // Kreditorennummernfilter
                                               ININVOICHeader_PT."Pay-to Vendor No. (int.)",              // Zahlg. an Kreditorennummernfilter
                                               ININVOICLine_PT."Item No. (internal)",              // Artikelnummernfilter
                                               ININVOICLine_PT."Variant Code (internal)",          // Variantenfilter
                                               '',                                                 // Lagerortfilter
                                               true,                                               // nur Zeilen mit geb. Menge suchen
                                               true,                                               // nur Zeilen mit nichfakt. Mengen suchen
                                               ININVOICHeader_PT."Currency Code (internal)")       // Währungscode
        then
            exit(true);

        //2. Suchen der EK-Lieferungszeile mit (geb. Menge) = 0 und (nichtfakt. Menge) = 0
        if EDIMgt_LC.FindPurchaseRcptByQuery(ININVOICLine_PT."Purch. Rcpt. No. (int.)",          // EK-Lieferungsnr.        (als Var übergeben)
                                               ININVOICLine_PT."Purch. Rcpt. Line No. (int.)",     // EK-Lieferungszeilennr.  (als Var übergeben)
                                               '',                                                 // Belegnr.
                                               ININVOICLine_PT."Delivery Receipt No. (int.)",      // Kred.-Lieferungsnr.
                                               ININVOICHeader_PT."Buy-from Vendor No. (int.)",            // Kreditorennummernfilter
                                               ININVOICHeader_PT."Pay-to Vendor No. (int.)",              // Zahlg. an Kreditorennummernfilter
                                               ININVOICLine_PT."Item No. (internal)",              // Artikelnummernfilter
                                               ININVOICLine_PT."Variant Code (internal)",          // Variantenfilter
                                               '',                                                 // Lagerortfilter
                                               false,                                              // nur Zeilen mit geb. Menge suchen
                                               false,                                              // nur Zeilen mit nichfakt. Mengen suchen
                                               ININVOICHeader_PT."Currency Code (internal)")       // Währungscode
        then
            exit(true);

        exit(false);
    end;

    procedure FindPurchaseRetShptLine(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var ININVOICLine_PT: Record "BET FN IN INVOIC Line"; HasQtyRcdNotInvoiced_P: Boolean): Boolean
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // Finden der Purchase Rcpt Line zu einer IN INVOIC Line

        //Artikelnr., Variantencode, Vendor No. müssen gefüllt sein!!
        if ININVOICLine_PT."Item No. (internal)" = '' then
            exit(false);

        if ININVOICLine_PT."Variant Code (internal)" = '' then
            exit(false);

        if ININVOICHeader_PT."Buy-from Vendor No. (int.)" = '' then
            exit(false);

        // if ININVOICHeader_PT."Pay-to Vendor No." = '' then
        //   exit(false);

        //Suchen der EK-Lieferzeile für komprimierte IN INVOIC Zeile
        //0. Prüfen, ob EK-Lieferungsnr. + EK-Lieferungszeilennr. in komprimierter IN DESADV Zeile bereits vorhanden
        if (ININVOICLine_PT."Purch. Rcpt. No. (int.)" <> '') and
           (ININVOICLine_PT."Purch. Rcpt. Line No. (int.)" <> 0)
        then
            if PurchRcptLine_LT.Get(ININVOICLine_PT."Purch. Rcpt. No. (int.)", ININVOICLine_PT."Purch. Rcpt. Line No. (int.)") then
                exit(true);

        //1. Suchen der EK-RückLieferungszeile mit (geb. Menge) > 0 und (nichtfakt. Menge) > 0
        if EDIMgt_LC.FindPurchaseRetShptByQuery(ININVOICLine_PT."Purch. Rcpt. No. (int.)",          // EK-Lieferungsnr.        (als Var übergeben)
                                                  ININVOICLine_PT."Purch. Rcpt. Line No. (int.)",     // EK-Lieferungszeilennr.  (als Var übergeben)
                                                  '',                                                 // Belegnr.
                                                  ININVOICLine_PT."Delivery Receipt No. (int.)",      // Kred.-Lieferungsnr.
                                                  ININVOICHeader_PT."Buy-from Vendor No. (int.)",     // Kreditorennummernfilter
                                                  ININVOICHeader_PT."Pay-to Vendor No. (int.)",              // Zahlg. an Kreditorennummernfilter
                                                  ININVOICLine_PT."Item No. (internal)",              // Artikelnummernfilter
                                                  ININVOICLine_PT."Variant Code (internal)",          // Variantenfilter
                                                  '',                                                 // Lagerortfilter
                                                  true,                                               // nur Zeilen mit geb. Menge suchen
                                                  true,                                               // nur Zeilen mit nichfakt. Mengen suchen
                                                  ININVOICHeader_PT."Currency Code (internal)")       // Währungscode
        then
            exit(true);

        //2. Suchen der EK-EückLieferungszeile mit (geb. Menge) = 0 und (nichtfakt. Menge) = 0
        if EDIMgt_LC.FindPurchaseRetShptByQuery(ININVOICLine_PT."Purch. Rcpt. No. (int.)",          // EK-Lieferungsnr.        (als Var übergeben)
                                                  ININVOICLine_PT."Purch. Rcpt. Line No. (int.)",     // EK-Lieferungszeilennr.  (als Var übergeben)
                                                  '',                                                 // Belegnr.
                                                  ININVOICLine_PT."Delivery Receipt No. (int.)",      // Kred.-Lieferungsnr.
                                                  ININVOICHeader_PT."Buy-from Vendor No. (int.)",     // Kreditorennummernfilter
                                                  ININVOICHeader_PT."Pay-to Vendor No. (int.)",              // Zahlg. an Kreditorennummernfilter
                                                  ININVOICLine_PT."Item No. (internal)",              // Artikelnummernfilter
                                                  ININVOICLine_PT."Variant Code (internal)",          // Variantenfilter
                                                  '',                                                 // Lagerortfilter
                                                  false,                                              // nur Zeilen mit geb. Menge suchen
                                                  false,                                              // nur Zeilen mit nichfakt. Mengen suchen
                                                  ININVOICHeader_PT."Currency Code (internal)")       // Währungscode
        then
            exit(true);

        exit(false);
    end;

    procedure BatchProcessInINVOIC(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; FileImport_P: Boolean): Boolean
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ProcessInDesadvDocumentsLbl: Label 'Process IN DESADV Documents: ';
    begin
        //Neue Funktion zur Stapelverarbeitung IN INVOIC
        if ININVOICHeader_PT.FindSet(true) then begin
            if not HideDialog_G then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(ININVOICHeader_PT.Count(), ProcessInDesadvDocumentsLbl);
            end;

            SetHideDialog(true);

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(5);

                StartProcessInINVOIC(ININVOICHeader_PT, FileImport_P);

            until ININVOICHeader_PT.Next() = 0;

            SetHideDialog(false);

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

        end;
    end;

    procedure StartProcessInINVOIC(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; FileImport_P: Boolean)
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Verarbeitung enthält COMMIT !!!!
        if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0, FileImport_P, HideDialog_G) then begin
            ININVOICHeader_LT.Get(ININVOICHeader_PT."No.");
            ININVOICHeader_LT."Has Error" := true;

            EDIErrorCodesSetup_LT.Get();
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_LT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", GetLastErrorText(), '');
            ININVOICHeader_LT.Modify();
        end;
    end;

    procedure ProcessInINVOIC(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; FileImport_P: Boolean): Boolean
    var
        TempININVOICLine_LTT: Record "BET FN IN INVOIC Line" temporary;
        PurchaseHeader_LT: Record "Purchase Header";
        TempPurchaseHeader_LTT: Record "Purchase Header" temporary;
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        InInvoicDocumentCouldNotBeProcessedMsg: Label 'IN INVOIC Document %1 could not be processed, because errors occured in the checking process.', Comment = '%1';
        NoProcessOnFileImportMsg: Label 'No Process on File Import.';
    begin
        // neue Verarbeitung für IN INVOIC
        // Prüfen, ob Beleg verarbeitet werden darf..
        if ININVOICHeader_PT."Document created" then
            exit(false);

        if not CheckININVOIC(ININVOICHeader_PT) then begin
            if GuiAllowed() and
               not HideDialog_G
            then
                Message(StrSubstNo(InInvoicDocumentCouldNotBeProcessedMsg, ININVOICHeader_PT."No."));

            exit(false);
        end;

        //Prüfen, ob bei File-Import INVOIC automatisch verarbeitet werden darf
        if FileImport_P and
           not EDIPartnerMgt_LC.CheckEdiPartnerAdhocImport(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."EDI Partner Code")
        then begin
            if GuiAllowed() and
               not HideDialog_G
            then
                Message(NoProcessOnFileImportMsg);

            exit(false);
        end;

        TempPurchaseHeader_LTT.Reset();
        TempPurchaseHeader_LTT.DeleteAll();

        // 0. Komprimieren der IN INVOIC Zeilen
        CompressInINVOICLine(ININVOICHeader_PT, TempININVOICLine_LTT);

        // 1. Verarbeiten der Zeilen zur EK-Rechnung
        CreatePurchInvCrMFromININVOIC(ININVOICHeader_PT, TempININVOICLine_LTT, TempPurchaseHeader_LTT);

        // 2. Zu-/Abschläge hinzufügen ...
        PurchaseHeader_LT.Get(TempPurchaseHeader_LTT."Document Type", TempPurchaseHeader_LTT."No.");
        AddHeaderChargesToPurchInvCrM(ININVOICHeader_PT, PurchaseHeader_LT);

        // 1.1. Belegerstellung abgeschlossen
        // Commit();

        // 2. Versuchen, erstellte EK-Belege freizugeben
        ReleasePurchDocuments(ININVOICHeader_PT, TempPurchaseHeader_LTT);

        // 3. Prüfen, ob EK-Belege zu verbuchen sind und evtl. verbuchen...
        StartAutoPosting(ININVOICHeader_PT, TempPurchaseHeader_LTT);
    end;

    procedure CompressInINVOICLine(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var ININVOICLine_PT: Record "BET FN IN INVOIC Line" temporary)
    var
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
    begin
        // Komprimieren der IN INVOIC Zeilen
        ININVOICLine_PT.Reset();
        ININVOICLine_PT.DeleteAll();

        ININVOICLine_LT.Reset();
        ININVOICLine_LT.SetCurrentKey("Delivery Receipt No. (int.)", "Item No. (internal)", "Variant Code (internal)", "Net Price (internal)", "Purch. Rcpt. No. (int.)", "Purch. Rcpt. Line No. (int.)");
        ININVOICLine_LT.SetRange("Document No.", ININVOICHeader_PT."No.");
        ININVOICLine_LT.SetRange("Ignore Line", false);

        if ININVOICLine_LT.FindSet() then
            repeat
                if ININVOICHeader_PT."Consignment Invoice (int.)" then begin
                    // no compression for consignment invoices, there are no receipts in this case and the lines correspond with OUT SLSRPT lines
                    ININVOICLine_PT := ININVOICLine_LT;
                    ININVOICLine_PT.Insert();
                end else begin
                    ININVOICLine_PT.Reset();
                    ININVOICLine_PT.SetRange("Delivery Receipt No. (int.)", ININVOICLine_LT."Delivery Receipt No. (int.)");
                    ININVOICLine_PT.SetRange("Item No. (internal)", ININVOICLine_LT."Item No. (internal)");
                    ININVOICLine_PT.SetRange("Variant Code (internal)", ININVOICLine_LT."Variant Code (internal)");
                    ININVOICLine_PT.SetRange("Net Price (internal)", ININVOICLine_LT."Net Price (internal)");
                    ININVOICLine_PT.SetRange("Purch. Rcpt. No. (int.)", ININVOICLine_LT."Purch. Rcpt. No. (int.)");
                    ININVOICLine_PT.SetRange("Purch. Rcpt. Line No. (int.)", ININVOICLine_LT."Purch. Rcpt. Line No. (int.)");

                    if ININVOICLine_LT."Invoiced Quantity (internal)" > 0 then
                        ININVOICLine_PT.SetFilter("Invoiced Quantity (internal)", '>=%1', 0)
                    else
                        ININVOICLine_PT.SetFilter("Invoiced Quantity (internal)", '<%1', 0);

                    if not ININVOICLine_PT.FindFirst() then begin
                        ININVOICLine_PT.Init();
                        ININVOICLine_PT.TransferFields(ININVOICLine_LT);
                        ININVOICLine_PT.Insert();
                    end else begin
                        ININVOICLine_PT."Invoiced Quantity (internal)" := ININVOICLine_PT."Invoiced Quantity (internal)" + ININVOICLine_LT."Invoiced Quantity (internal)";
                        ININVOICLine_PT.Modify();
                    end;
                end;
            until ININVOICLine_LT.Next() = 0;
    end;

    procedure CreatePurchInvCrMFromININVOIC(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var ININVOICLine_PT: Record "BET FN IN INVOIC Line" temporary; var PurchaseHeader_PT: Record "Purchase Header"): Boolean
    begin
        // Verarbeitung der IN INVOIC zu EK-Rechnung oder EK-Gutschrift
        ININVOICHeader_PT.TestField("Document created", false);

        ININVOICHeader_PT."Amount all Doc. (int.)" := 0;
        ININVOICHeader_PT."Amount Diff. all Doc. (int.)" := 0;
        ININVOICHeader_PT."Amount Diff. % all Doc. (int.)" := 0;

        // 0. Unterscheidung zwischen Consignment und nicht Consignment !!!
        if not ININVOICHeader_PT."Consignment Invoice (int.)" then begin

            // 1.1. Erstellen des EK-Rechnungs-/EK-Gutschriftskopf
            CreatePurchHeaderFromININVOIC(ININVOICHeader_PT, PurchaseHeader_PT);

            // 1.2. Erstellen der EK-Rechnungs/EK-Gutschriftszeilen
            case PurchaseHeader_PT."Document Type" of
                PurchaseHeader_PT."Document Type"::Invoice:
                    CreatePurchInvLinesFromININVOIC(ININVOICHeader_PT, ININVOICLine_PT, PurchaseHeader_PT);
                PurchaseHeader_PT."Document Type"::"Credit Memo":
                    CreatePurchCrMemoLinesFromININVOIC(ININVOICHeader_PT, ININVOICLine_PT, PurchaseHeader_PT);
            end;

        end else begin

            // 2. Erstellen der Konsignationsrechnung ....

            // 2.1. EK-Rechnung erstellen
            CreatePurchHeaderFromININVOIC(ININVOICHeader_PT, PurchaseHeader_PT);

            // Es werden die getätigten Abverkäufe fakturiert ...
            ININVOICLine_PT.Reset();
            ININVOICLine_PT.SetRange("Document No.", ININVOICHeader_PT."No.");
            //  ININVOICLine_PT.SetFilter("Invoiced Quantity (internal)",'>%1',0);
            if ININVOICLine_PT.FindFirst() then
                // 2.2. EK-Rechnungszeilen erstellen
                CreatePurchLinesConsignmentFromININVOIC(ININVOICHeader_PT, ININVOICLine_PT, PurchaseHeader_PT);

        end;

        ININVOICHeader_PT."Document created" := true;
        ININVOICHeader_PT."Document Creation Date" := WorkDate();
        ININVOICHeader_PT."Document Creation Time" := Time();
        ININVOICHeader_PT."Document Type" := PurchaseHeader_PT."Document Type";
        ININVOICHeader_PT."Document No." := PurchaseHeader_PT."No.";
        ININVOICHeader_PT.Modify();

        exit(true);
    end;

    procedure CreatePurchHeaderFromININVOIC(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseHeader_LT: Record "Purchase Header";
    begin
        // Erstellen des EK-Kopfes
        PurchaseHeader_LT.Init();

        case true of
            ININVOICHeader_PT."Create Purchase Invoice":
                PurchaseHeader_LT."Document Type" := PurchaseHeader_LT."Document Type"::Invoice;
            ININVOICHeader_PT."Create Purchase Cr. Memo":
                PurchaseHeader_LT."Document Type" := PurchaseHeader_LT."Document Type"::"Credit Memo";
        end;

        PurchaseHeader_LT."No." := '';
        PurchaseHeader_LT.Insert(true);

        PurchaseHeader_LT.Validate("Buy-from Vendor No.", ININVOICHeader_PT."Buy-from Vendor No. (int.)");
        if not (ININVOICHeader_PT."Pay-to Vendor No. (int.)" in ['', ININVOICHeader_PT."Buy-from Vendor No. (int.)"]) then
            PurchaseHeader_LT.Validate("Pay-to Vendor No.", ININVOICHeader_PT."Pay-to Vendor No. (int.)");

        PurchaseHeader_LT.Validate("Currency Code", ININVOICHeader_PT."Currency Code (internal)");

        PurchaseHeader_LT.Validate("Document Date", ININVOICHeader_PT."Invoice Date (internal)");
        PurchaseHeader_LT.Validate("Posting Date", ININVOICHeader_PT."Invoice Date (internal)");
        PurchaseHeader_LT.Validate("Currency Code", ININVOICHeader_PT."Currency Code (internal)");
        case true of
            ININVOICHeader_PT."Create Purchase Invoice":
                PurchaseHeader_LT."Vendor Invoice No." := ININVOICHeader_PT."Invoice No.";
            ININVOICHeader_PT."Create Purchase Cr. Memo":
                PurchaseHeader_LT."Vendor Cr. Memo No." := ININVOICHeader_PT."Invoice No.";
        end;

        // Verknüpfung merken
        PurchaseHeader_LT."BET FN Source Type" := Database::"BET FN IN INVOIC Header";
        PurchaseHeader_LT."BET FN Source Subtype" := 0;
        PurchaseHeader_LT."BET FN Source No" := ININVOICHeader_PT."No.";

        PurchaseHeader_LT."BET FN OUT SLSRPT No Consgt" := ININVOICHeader_PT."Referring Document No. (int.)";

        PurchaseHeader_LT.Modify();

        if not PurchaseHeader_PT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.") then begin
            PurchaseHeader_PT.Init();
            PurchaseHeader_PT.TransferFields(PurchaseHeader_LT);
            PurchaseHeader_PT.Insert();
        end;
    end;

    procedure CreatePurchInvLinesFromININVOIC(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var ININVOICLine_PT: Record "BET FN IN INVOIC Line" temporary; var PurchaseHeader_PT: Record "Purchase Header")
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        Currency_LT: Record Currency;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        PurchRcptLines_LT: Record "Purch. Rcpt. Line";
        PurchaseLine_LT: Record "Purchase Line";
        PurchGetReceipt_LC: Codeunit "Purch.-Get Receipt";
        ININVOICCountDelRcptNo_LQ: Query "BET FN IN INVOIC Ct Del RcptNo";
        LineAmount_L: Decimal;
        RoundingPrecision_L: Decimal;
    begin
        // Erstellt EK-Rechnungszeilen aus den IN INVOIC Zeilen

        if PurchaseHeader_PT."Currency Code" = '' then begin
            GeneralLedgerSetup_LT.Get();
            RoundingPrecision_L := GeneralLedgerSetup_LT."Amount Rounding Precision";
        end else begin
            Currency_LT.Get(PurchaseHeader_PT."Currency Code");
            RoundingPrecision_L := Currency_LT."Amount Rounding Precision";
        end;

        case true of
            PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice:
                begin
                    // Zuerst werden alle Lieferzeilen zu einer Lieferscheinnummer in die Rechnung gezogen..
                    Clear(ININVOICCountDelRcptNo_LQ);
                    ININVOICCountDelRcptNo_LQ.SetFilter(DocumentNo, ININVOICHeader_PT."No.");
                    ININVOICCountDelRcptNo_LQ.Open();

                    EDIPartner_LT.Get(ININVOICHeader_PT."EDI Partner Code");

                    while ININVOICCountDelRcptNo_LQ.Read() do begin
                        if ININVOICHeader_PT."Location Code" = '' then
                            ININVOICHeader_PT."Location Code" := ININVOICCountDelRcptNo_LQ.LocationCode;

                        // 1. Alle Lieferzeilen in die Rechnung ziehen

                        PurchRcptLines_LT.Reset();
                        PurchRcptLines_LT.SetRange("Document No.", ININVOICCountDelRcptNo_LQ.RcptNo);
                        PurchRcptLines_LT.SetRange("Pay-to Vendor No.", PurchaseHeader_PT."Pay-to Vendor No.");
                        PurchRcptLines_LT.SetRange("Currency Code", PurchaseHeader_PT."Currency Code");
                        PurchRcptLines_LT.SetRange("BET FN Vendor Shipment No", ININVOICCountDelRcptNo_LQ.DeliveryReceiptNo);
                        if PurchRcptLines_LT.FindSet() then begin
                            PurchGetReceipt_LC.SetPurchHeader(PurchaseHeader_PT);
                            PurchGetReceipt_LC.CreateInvLines(PurchRcptLines_LT);
                        end;

                        // 2. Durchlaufen der komprimierten IN INVOIC Lines
                        //    Filtern auf "Purch. Rcpt. No. (int.)" <> ''
                        //    Filtern auf "Purch. Rcpt. Line No. (int.)" <> 0
                        //    Eintragen der Rechnungsmengen aus IN INVOIC + Differenzbeträge..

                        ININVOICLine_PT.Reset();
                        ININVOICLine_PT.SetRange("Document No.", ININVOICHeader_PT."No.");
                        ININVOICLine_PT.SetRange("Purch. Rcpt. No. (int.)", ININVOICCountDelRcptNo_LQ.RcptNo);
                        ININVOICLine_PT.SetFilter("Purch. Rcpt. Line No. (int.)", '<>%1', 0);
                        ININVOICLine_PT.SetRange("Ignore Line", false);
                        if ININVOICLine_PT.FindSet() then
                            repeat
                                PurchaseLine_LT.Reset();
                                PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
                                PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
                                PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
                                PurchaseLine_LT.SetRange("No.", ININVOICLine_PT."Item No. (internal)");
                                PurchaseLine_LT.SetRange("Variant Code", ININVOICLine_PT."Variant Code (internal)");
                                PurchaseLine_LT.SetRange("Receipt No.", ININVOICLine_PT."Purch. Rcpt. No. (int.)");
                                PurchaseLine_LT.SetRange("Receipt Line No.", ININVOICLine_PT."Purch. Rcpt. Line No. (int.)");
                                if PurchaseLine_LT.FindSet(true) then begin
                                    PurchaseLine_LT."BET FN IN INVOICE Quantity" := ININVOICLine_PT."Invoiced Quantity (internal)";
                                    PurchaseLine_LT."BET FN IN INVOICE Dir Ut Cst" := ININVOICLine_PT."Net Price (internal)";
                                    PurchaseLine_LT."BET FN IN INVOIC Line DiscPctg" := ININVOICLine_PT."Sum Line Discount %";

                                    if EDIPartner_LT."IN INVOIC Use Direct Unit Cost" then begin
                                        PurchaseLine_LT.Validate("Direct Unit Cost", ININVOICLine_PT."Net Price (internal)");
                                        PurchaseLine_LT.Validate("Line Discount %", ININVOICLine_PT."Sum Line Discount %");

                                        // Nur den anteilig vorh. Zeilenbetrag übertragen
                                        if ININVOICLine_PT."Purchase Amount (int.)" <> 0 then
                                            if ININVOICLine_PT."Invoiced Quantity (internal)" <> 0 then begin
                                                LineAmount_L := (PurchaseLine_LT.Quantity / ININVOICLine_PT."Invoiced Quantity (internal)") * (ININVOICLine_PT."Purchase Amount (int.)" * (1 - (ININVOICLine_PT."Sum Line Discount %" / 100)));
                                                LineAmount_L := Round(LineAmount_L, RoundingPrecision_L);
                                                PurchaseLine_LT.Validate("Line Amount", LineAmount_L);
                                            end else
                                                PurchaseLine_LT.Validate("Line Amount", 0);

                                    end;

                                    UpdateININVOICEAmount_FN(PurchaseLine_LT);
                                    PurchaseLine_LT.Modify();
                                end;
                            until ININVOICLine_PT.Next() = 0;

                    end;
                end;
        end;

        PurchaseHeader_PT.CalcFields("Amount Including VAT");
        case true of
            PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice:
                ININVOICHeader_PT."Amount all Doc. (int.)" := ININVOICHeader_PT."Amount all Doc. (int.)" + PurchaseHeader_PT."Amount Including VAT";
            PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Credit Memo":
                ININVOICHeader_PT."Amount all Doc. (int.)" := ININVOICHeader_PT."Amount all Doc. (int.)" - PurchaseHeader_PT."Amount Including VAT";
        end;

        ININVOICHeader_PT."Amount Diff. all Doc. (int.)" := ININVOICHeader_PT."Payable Amount (int.)" - ININVOICHeader_PT."Amount all Doc. (int.)";
        ININVOICHeader_PT."Amount Diff. % all Doc. (int.)" := Abs(ININVOICHeader_PT."Payable Amount (int.)" - ININVOICHeader_PT."Amount all Doc. (int.)") / Abs(ININVOICHeader_PT."Amount all Doc. (int.)") * 100;
    end;

    procedure CreatePurchCrMemoLinesFromININVOIC(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var ININVOICLine_PT: Record "BET FN IN INVOIC Line" temporary; var PurchaseHeader_PT: Record "Purchase Header")
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        Currency_LT: Record Currency;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        PurchaseLine_LT: Record "Purchase Line";
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        PurchGetReturnShipments_LC: Codeunit "Purch.-Get Return Shipments";
        ININVOICCountRetShipNo_LQ: Query "BET FN IN INVOIC Ct Ret Shpt";
        LineAmount_L: Decimal;
        RoundingPrecision_L: Decimal;
    begin
        // Erstellt EK-Gutschriftszeilen aus den IN INVOIC Zeilen

        if PurchaseHeader_PT."Currency Code" = '' then begin
            GeneralLedgerSetup_LT.Get();
            RoundingPrecision_L := GeneralLedgerSetup_LT."Amount Rounding Precision";
        end else begin
            Currency_LT.Get(PurchaseHeader_PT."Currency Code");
            RoundingPrecision_L := Currency_LT."Amount Rounding Precision";
        end;

        case true of
            PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Credit Memo":
                begin
                    // Zuerst werden alle Lieferzeilen zu einer Lieferscheinnummer in die Rechnung gezogen..

                    Clear(ININVOICCountRetShipNo_LQ);
                    ININVOICCountRetShipNo_LQ.SetFilter(DocumentNo, ININVOICHeader_PT."No.");
                    ININVOICCountRetShipNo_LQ.Open();

                    EDIPartner_LT.Get(ININVOICHeader_PT."EDI Partner Code");

                    while ININVOICCountRetShipNo_LQ.Read() do begin
                        if ININVOICHeader_PT."Location Code" = '' then
                            ININVOICHeader_PT."Location Code" := ININVOICCountRetShipNo_LQ.LocationCode;

                        // 1. Alle Lieferzeilen in die Rechnung ziehen

                        ReturnShipmentLine_LT.Reset();
                        ReturnShipmentLine_LT.SetRange("Document No.", ININVOICCountRetShipNo_LQ.RcptNo);
                        ReturnShipmentLine_LT.SetRange("Pay-to Vendor No.", PurchaseHeader_PT."Pay-to Vendor No.");
                        ReturnShipmentLine_LT.SetRange("Currency Code", PurchaseHeader_PT."Currency Code");
                        // !! ReturnShipmentLine_LT.SetRange("Vendor Shipment No.",ININVOICCountRetShipNo_LQ.DeliveryReceiptNo);
                        if ReturnShipmentLine_LT.FindSet() then begin
                            PurchGetReturnShipments_LC.SetPurchHeader(PurchaseHeader_PT);
                            PurchGetReturnShipments_LC.CreateInvLines(ReturnShipmentLine_LT);
                        end;

                        // 2. Durchlaufen der komprimierten IN INVOIC Lines
                        //    Filtern auf "Purch. Rcpt. No. (int.)" <> ''
                        //    Filtern auf "Purch. Rcpt. Line No. (int.)" <> 0
                        //    Eintragen der Rechnungsmengen aus IN INVOIC + Differenzbeträge..

                        ININVOICLine_PT.Reset();
                        ININVOICLine_PT.SetRange("Document No.", ININVOICHeader_PT."No.");
                        ININVOICLine_PT.SetRange("Purch. Rcpt. No. (int.)", ININVOICCountRetShipNo_LQ.RcptNo);
                        ININVOICLine_PT.SetFilter("Purch. Rcpt. Line No. (int.)", '<>%1', 0);
                        ININVOICLine_PT.SetRange("Ignore Line", true);
                        if ININVOICLine_PT.FindSet() then
                            repeat
                                PurchaseLine_LT.Reset();
                                PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
                                PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
                                PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
                                PurchaseLine_LT.SetRange("No.", ININVOICLine_PT."Item No. (internal)");
                                PurchaseLine_LT.SetRange("Variant Code", ININVOICLine_PT."Variant Code (internal)");
                                PurchaseLine_LT.SetRange("Receipt No.", ININVOICLine_PT."Purch. Rcpt. No. (int.)");
                                PurchaseLine_LT.SetRange("Receipt Line No.", ININVOICLine_PT."Purch. Rcpt. Line No. (int.)");
                                if PurchaseLine_LT.FindSet(true) then begin
                                    PurchaseLine_LT."BET FN IN INVOICE Quantity" := ININVOICLine_PT."Invoiced Quantity (internal)";
                                    PurchaseLine_LT."BET FN IN INVOICE Dir Ut Cst" := ININVOICLine_PT."Net Price (internal)";
                                    PurchaseLine_LT."BET FN IN INVOIC Line DiscPctg" := ININVOICLine_PT."Sum Line Discount %";

                                    if EDIPartner_LT."IN INVOIC Use Direct Unit Cost" then begin
                                        PurchaseLine_LT.Validate("Direct Unit Cost", ININVOICLine_PT."Net Price (internal)");
                                        PurchaseLine_LT.Validate("Line Discount %", ININVOICLine_PT."Sum Line Discount %");

                                        // Nur den anteilig vorh. Zeilenbetrag übertragen
                                        if ININVOICLine_PT."Purchase Amount (int.)" <> 0 then
                                            if ININVOICLine_PT."Invoiced Quantity (internal)" <> 0 then begin
                                                LineAmount_L := (PurchaseLine_LT.Quantity / ININVOICLine_PT."Invoiced Quantity (internal)") * (ININVOICLine_PT."Purchase Amount (int.)" * (1 - (ININVOICLine_PT."Sum Line Discount %" / 100)));
                                                LineAmount_L := Round(LineAmount_L, RoundingPrecision_L);
                                                PurchaseLine_LT.Validate("Line Amount", LineAmount_L);
                                            end else
                                                PurchaseLine_LT.Validate("Line Amount", 0);

                                    end;

                                    UpdateININVOICEAmount_FN(PurchaseLine_LT);
                                    PurchaseLine_LT.Modify();
                                end;
                            until ININVOICLine_PT.Next() = 0;

                    end;
                end;

        end;

        PurchaseHeader_PT.CalcFields("Amount Including VAT");
        case true of
            PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice:
                ININVOICHeader_PT."Amount all Doc. (int.)" := ININVOICHeader_PT."Amount all Doc. (int.)" + PurchaseHeader_PT."Amount Including VAT";
            PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Credit Memo":
                ININVOICHeader_PT."Amount all Doc. (int.)" := ININVOICHeader_PT."Amount all Doc. (int.)" - PurchaseHeader_PT."Amount Including VAT";
        end;

        ININVOICHeader_PT."Amount Diff. all Doc. (int.)" := ININVOICHeader_PT."Payable Amount (int.)" - ININVOICHeader_PT."Amount all Doc. (int.)";
        ININVOICHeader_PT."Amount Diff. % all Doc. (int.)" := Abs(ININVOICHeader_PT."Payable Amount (int.)" - ININVOICHeader_PT."Amount all Doc. (int.)") / Abs(ININVOICHeader_PT."Amount all Doc. (int.)") * 100;
    end;

    procedure CreatePurchLinesConsignmentFromININVOIC(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var ININVOICLine_PT: Record "BET FN IN INVOIC Line" temporary; var PurchaseHeader_PT: Record "Purchase Header")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Currency_LT: Record Currency;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        TempPurchaseLine: Record "Purchase Line" temporary;
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        BETFNDocTotalCheckMgt: Codeunit "BET FN Doc. Total Check Mgt";
        ININVOICELineAmount_L: Decimal;
        ININVOICELineDiscountAmount_L: Decimal;
        LineAmount_L: Decimal;
        PayableAmount_L: Decimal;
        QtyBuffer_L: Decimal;
        RoundingPrecision_L: Decimal;
        EndLoop: Boolean;
    begin
        // Erstellt eine Konsignationsabrechnung für die IN INVOIC
        EDIPartner_LT.Get(ININVOICHeader_PT."EDI Partner Code");

        if PurchaseHeader_PT."Currency Code" = '' then begin
            GeneralLedgerSetup_LT.Get();
            RoundingPrecision_L := GeneralLedgerSetup_LT."Amount Rounding Precision";
        end else begin
            Currency_LT.Get(PurchaseHeader_PT."Currency Code");
            RoundingPrecision_L := Currency_LT."Amount Rounding Precision";
        end;

        EDIExportEntry_LT.Reset();
        EDIExportEntry_LT.SetRange("Vendor No.", PurchaseHeader_PT."Buy-from Vendor No.");
        EDIExportEntry_LT.SetRange("OUT Document No.", ININVOICHeader_PT."Referring Document No. (int.)");
        EDIExportEntry_LT.SetRange("OUT Document Exported", true);
        EDIExportEntry_LT.SetRange(Invoiced, false);

        // Erstellt aus geb. EK-Lieferzeilen / EK-Rücklieferzeilen Rechnungszeilen
        Clear(ConsignmentMgt_LC);
        ConsignmentMgt_LC.StartCreatePurchInvFromOutSlsrptEntry(PurchaseHeader_PT, EDIExportEntry_LT, false, false);

        TempPurchaseLine.Reset();
        TempPurchaseLine.DeleteAll();

        ININVOICLine_PT.SetRange("Document No.", ININVOICHeader_PT."No.");
        ININVOICLine_PT.SetRange("Ignore Line", false);

        if ININVOICLine_PT.FindSet() then
            repeat
                QtyBuffer_L := ININVOICLine_PT."Invoiced Quantity (internal)";

                if SetFilterForPurchLineConsignment(PurchaseHeader_PT, PurchaseLine_LT, ININVOICLine_PT) then
                    if PurchaseLine_LT.FindSet(true) then begin
                        EndLoop := false;

                        repeat
                            TempPurchaseLine.Reset();
                            TempPurchaseLine.SetRange("Document Type", PurchaseLine_LT."Document Type");
                            TempPurchaseLine.SetRange("Document No.", PurchaseLine_LT."Document No.");
                            TempPurchaseLine.SetRange("Line No.", PurchaseLine_LT."Line No.");

                            if TempPurchaseLine.IsEmpty() then begin
                                if ININVOICLine_PT."Invoiced Quantity (internal)" > 0 then begin
                                    if (QtyBuffer_L - PurchaseLine_LT.Quantity >= 0) and (PurchaseLine_LT.Quantity > PurchaseLine_LT."BET FN IN INVOICE Quantity") then begin
                                        PurchaseLine_LT."BET FN IN INVOICE Quantity" := PurchaseLine_LT."BET FN IN INVOICE Quantity" + PurchaseLine_LT.Quantity;
                                        PurchaseLine_LT."BET FN IN INVOICE Dir Ut Cst" := ININVOICLine_PT."Net Price (internal)";
                                        PurchaseLine_LT."BET FN IN INVOIC Line DiscPctg" := ININVOICLine_PT."Sum Line Discount %";
                                        QtyBuffer_L := QtyBuffer_L - PurchaseLine_LT.Quantity;
                                        EndLoop := (QtyBuffer_L <= 0);
                                    end;
                                end else
                                    if (QtyBuffer_L - PurchaseLine_LT.Quantity <= 0) and (PurchaseLine_LT.Quantity < PurchaseLine_LT."BET FN IN INVOICE Quantity") then begin
                                        PurchaseLine_LT."BET FN IN INVOICE Quantity" := PurchaseLine_LT."BET FN IN INVOICE Quantity" + PurchaseLine_LT.Quantity;
                                        PurchaseLine_LT."BET FN IN INVOICE Dir Ut Cst" := ININVOICLine_PT."Net Price (internal)";
                                        PurchaseLine_LT."BET FN IN INVOIC Line DiscPctg" := ININVOICLine_PT."Sum Line Discount %";
                                        QtyBuffer_L := QtyBuffer_L - PurchaseLine_LT.Quantity;
                                        EndLoop := (QtyBuffer_L >= 0);
                                    end;

                                if EDIPartner_LT."IN INVOIC Use Direct Unit Cost" then begin
                                    PurchaseLine_LT.Validate("Direct Unit Cost", ININVOICLine_PT."Net Price (internal)");
                                    PurchaseLine_LT.Validate("Line Discount %", ININVOICLine_PT."Sum Line Discount %");

                                    // Nur den anteilig vorh. Zeilenbetrag übertragen
                                    if ININVOICLine_PT."Purchase Amount (int.)" <> 0 then
                                        if ININVOICLine_PT."Invoiced Quantity (internal)" <> 0 then begin
                                            LineAmount_L := (PurchaseLine_LT.Quantity / ININVOICLine_PT."Invoiced Quantity (internal)") * (ININVOICLine_PT."Purchase Amount (int.)" * (1 - (ININVOICLine_PT."Sum Line Discount %" / 100)));
                                            LineAmount_L := Round(LineAmount_L, RoundingPrecision_L);
                                            PurchaseLine_LT.Validate("Line Amount", LineAmount_L);
                                        end else
                                            PurchaseLine_LT.Validate("Line Amount", 0);
                                end;

                                UpdateININVOICEAmount_FN(PurchaseLine_LT);
                                PurchaseLine_LT.Modify();

                                TempPurchaseLine := PurchaseLine_LT;
                                TempPurchaseLine.Insert();
                            end;
                        until (PurchaseLine_LT.Next() = 0) or EndLoop;
                    end;

                // IN INVOICE Beträge ausrechnen...
                ININVOICELineAmount_L := Round(ININVOICLine_PT."Invoiced Quantity (internal)" * ININVOICLine_PT."Net Price (internal)", RoundingPrecision_L);
                ININVOICELineDiscountAmount_L := Round(ININVOICELineAmount_L * ININVOICLine_PT."Sum Line Discount %" / 100, RoundingPrecision_L);
                PayableAmount_L := PayableAmount_L + ININVOICELineAmount_L - ININVOICELineDiscountAmount_L;
            until ININVOICLine_PT.Next() = 0;

        PurchaseHeader_PT.CalcFields("Amount Including VAT");
        ININVOICHeader_PT."Amount all Doc. (int.)" := PurchaseHeader_PT."Amount Including VAT";

        ININVOICHeader_PT."Amount Diff. all Doc. (int.)" := ININVOICHeader_PT."Payable Amount (int.)" - ININVOICHeader_PT."Amount all Doc. (int.)";
        ININVOICHeader_PT."Amount Diff. % all Doc. (int.)" := Abs(ININVOICHeader_PT."Payable Amount (int.)" - ININVOICHeader_PT."Amount all Doc. (int.)") / Abs(ININVOICHeader_PT."Amount all Doc. (int.)") * 100;

        PurchaseHeader_LT.Get(PurchaseHeader_PT."Document Type", PurchaseHeader_PT."No.");
#pragma warning disable AL0432
        PurchaseHeader_LT."BET FN Check Total Document" := ININVOICHeader_PT."Payable Amount (int.)";
#pragma warning restore AL0432
        if BETFNDocTotalCheckMgt.IsDocTotalCheckActive(PurchaseHeader_LT) then begin
            PurchaseHeader_LT."Doc. Amount Incl. VAT" := ININVOICHeader_PT."Payable Amount (int.)";
            PurchaseHeader_LT."Doc. Amount VAT" := GetDocAmountVAT(ININVOICHeader_PT);
        end;
        PurchaseHeader_LT.Modify();
    end;

    local procedure GetDocAmountVAT(ININVOICHeader: Record "BET FN IN INVOIC Header"): Decimal
    var
        EDIMgt: Codeunit "BET FN EDI Mgt";
        VATAmount: Decimal;
    begin
        if Evaluate(VATAmount, EDIMgt.ConvertEDIPrice(ININVOICHeader."VAT Amount Sum", 0)) then
            exit(VATAmount);
        exit(0);
    end;

    procedure SetFilterForPurchLine2(var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var ININVOICLine: Record "BET FN IN INVOIC Line"; QtyBuffer_P: Decimal): Boolean
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
    begin
        // 1. Mit Artikelnr., Variante + gar. EK-Preis suchen
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", ININVOICLine."Item No. (internal)");
        PurchaseLine.SetRange("Variant Code", ININVOICLine."Variant Code (internal)");
        PurchaseLine.SetRange("Direct Unit Cost", ININVOICLine."Net Price (internal)");
        if ININVOICLine."Invoiced Quantity (internal)" > 0 then
            PurchaseLine.SetFilter(Quantity, '>%1', 0)
        else
            PurchaseLine.SetFilter(Quantity, '<%1', 0);

        if not PurchaseLine.IsEmpty() then
            exit(true);

        // 2. Mit Artikelnr., Variante suchen
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", ININVOICLine."Item No. (internal)");
        PurchaseLine.SetRange("Variant Code", ININVOICLine."Variant Code (internal)");
        if ININVOICLine."Invoiced Quantity (internal)" > 0 then
            PurchaseLine.SetFilter(Quantity, '>%1', 0)
        else
            PurchaseLine.SetFilter(Quantity, '<%1', 0);

        if not PurchaseLine.IsEmpty() then
            exit(true);

        // 3. Mit Sachkonto, Kred. Artikelnr., GG, Größe, Farbe + gar. EK-Preis suchen
        Item_LT.Get(ININVOICLine."Item No. (internal)");
        ItemVariant_LT.Get(ININVOICLine."Item No. (internal)", ININVOICLine."Variant Code (internal)");

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::"G/L Account");
        PurchaseLine.SetRange("Vendor Item No.", Item_LT."Vendor Item No.");
        PurchaseLine.SetRange("BET FN Size Run", ItemVariant_LT."BET FN Size Run");
        PurchaseLine.SetRange("BET FN Size", ItemVariant_LT."BET FN Size");
        PurchaseLine.SetRange("BET FN Colour", ItemVariant_LT."BET FN Colour");
        PurchaseLine.SetRange("Direct Unit Cost", ININVOICLine."Net Price (internal)");
        if ININVOICLine."Invoiced Quantity (internal)" > 0 then
            PurchaseLine.SetFilter(Quantity, '>%1', 0)
        else
            PurchaseLine.SetFilter(Quantity, '<%1', 0);

        if not PurchaseLine.IsEmpty() then
            exit(true);

        // 4. Mit Sachkonto, Kred. Artikelnr., GG, Größe, Farbe suchen
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::"G/L Account");
        PurchaseLine.SetRange("Vendor Item No.", Item_LT."Vendor Item No.");
        PurchaseLine.SetRange("BET FN Size Run", ItemVariant_LT."BET FN Size Run");
        PurchaseLine.SetRange("BET FN Size", ItemVariant_LT."BET FN Size");
        PurchaseLine.SetRange("BET FN Colour", ItemVariant_LT."BET FN Colour");
        if ININVOICLine."Invoiced Quantity (internal)" > 0 then
            PurchaseLine.SetFilter(Quantity, '>%1', 0)
        else
            PurchaseLine.SetFilter(Quantity, '<%1', 0);

        if not PurchaseLine.IsEmpty() then
            exit(true);

        exit(false);
    end;

    procedure SetFilterForPurchLineConsignment(var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var ININVOICLine: Record "BET FN IN INVOIC Line"): Boolean
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
    begin
        // 1. Mit Artikelnr., Variante suchen
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", ININVOICLine."Item No. (internal)");
        PurchaseLine.SetRange("Variant Code", ININVOICLine."Variant Code (internal)");
        if ININVOICLine."Invoiced Quantity (internal)" > 0 then
            PurchaseLine.SetFilter(Quantity, '>%1', 0)
        else
            PurchaseLine.SetFilter(Quantity, '<%1', 0);

        if not PurchaseLine.IsEmpty() then
            exit(true);

        Item.Get(ININVOICLine."Item No. (internal)");   // must exist
        ItemVariant.Get(ININVOICLine."Item No. (internal)", ININVOICLine."Variant Code (internal)");    // must exist

        // 2. Mit Sachkonto, Kred. Artikelnr., GG, Größe, Farbe suchen
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::"G/L Account");
        PurchaseLine.SetRange("Vendor Item No.", Item."Vendor Item No.");
        PurchaseLine.SetRange("BET FN Size Run", ItemVariant."BET FN Size Run");
        PurchaseLine.SetRange("BET FN Size", ItemVariant."BET FN Size");
        PurchaseLine.SetRange("BET FN Colour", ItemVariant."BET FN Colour");

        if ININVOICLine."Invoiced Quantity (internal)" > 0 then
            PurchaseLine.SetFilter(Quantity, '>%1', 0)
        else
            PurchaseLine.SetFilter(Quantity, '<%1', 0);

        if not PurchaseLine.IsEmpty() then
            exit(true);

        exit(false);
    end;

    procedure ReleasePurchDocuments(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseHeader_LT: Record "Purchase Header";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        BETFNDocTotalCheckMgt: Codeunit "BET FN Doc. Total Check Mgt";
    begin
        PurchaseHeader_PT.Reset();
        if PurchaseHeader_PT.FindSet() then
            repeat

                PurchaseHeader_LT.Reset();
                PurchaseHeader_LT.Get(PurchaseHeader_PT."Document Type", PurchaseHeader_PT."No.");

#pragma warning disable AL0432
                if PurchaseHeader_LT."BET FN Check Total Document" = 0 then
                    PurchaseHeader_LT."BET FN Check Total Document" := ININVOICHeader_PT."Payable Amount (int.)";
#pragma warning restore AL0432
                if BETFNDocTotalCheckMgt.IsDocTotalCheckActive(PurchaseHeader_LT) then begin
                    if PurchaseHeader_LT."Doc. Amount Incl. VAT" = 0 then
                        PurchaseHeader_LT."Doc. Amount Incl. VAT" := ININVOICHeader_PT."Payable Amount (int.)";
                    if PurchaseHeader_LT."Doc. Amount VAT" = 0 then
                        PurchaseHeader_LT."Doc. Amount VAT" := GetDocAmountVAT(ININVOICHeader_PT);
                end;

                PurchaseHeader_LT.Modify();
                PurchaseHeader_LT.SetRecFilter();

                Clear(ReleasePurchaseDocument_LC);
                ReleasePurchaseDocument_LC.PerformManualRelease(PurchaseHeader_LT);

            until PurchaseHeader_PT.Next() = 0;
    end;

    procedure AddHeaderChargesToPurchInvCrM(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var PurchaseHeader_PT: Record "Purchase Header")
    begin

        PurchaseHeader_PT."BET FN Freight Charge" := ININVOICHeader_PT."Charge Amount 1 (internal)" +
                                              ININVOICHeader_PT."Charge Amount 2 (internal)" +
                                              ININVOICHeader_PT."Charge Amount 3 (internal)";
    end;

    procedure StartAutoPosting(ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var PurchaseHeader_PT: Record "Purchase Header")
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        PurchaseHeader_LT: Record "Purchase Header";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        BETFNDocTotalCheckMgt: Codeunit "BET FN Doc. Total Check Mgt";
    begin
        // MR CZ 21.07.15
        EDIPartner_LT.Get(ININVOICHeader_PT."EDI Partner Code");
        if not EDIPartner_LT."IN INVOIC Post Inv./Cr. Memo" then
            exit;

        // ! exit;

        PurchaseHeader_PT.Reset();
        if PurchaseHeader_PT.FindSet() then
            repeat
                PurchaseHeader_LT.Get(PurchaseHeader_PT."Document Type", PurchaseHeader_PT."No.");

                // Nur wenn die Belegprüfung laut BC-Einrichtung für diese Belegart aktiv ist, muss die Differenz 0 sein.
                if (not BETFNDocTotalCheckMgt.IsDocTotalCheckActive(PurchaseHeader_LT)) or
                   ((PurchaseHeader_LT."BET FN Doc. Amount Incl. VAT D" = 0) and (PurchaseHeader_LT."BET FN Doc. Amount VAT D" = 0)) then begin
                    PurchaseHeader_LT.Invoice := true;
                    Clear(BETFNPurchasePostingFuncs);
                    BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader_LT);
                end;

            until PurchaseHeader_PT.Next() = 0;
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    procedure OpenDocuments(ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; DocType_P: Enum "Purchase Document Type")
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseCreditMemo_LP: Page "Purchase Credit Memo";
        FashionPurchaseInvoice_LP: Page "Purchase Invoice";
        PurchaseList_LP: Page "Purchase List";
    begin
        PurchaseHeader_LT.Reset();
        PurchaseHeader_LT.SetRange(PurchaseHeader_LT."Document Type", DocType_P);
        PurchaseHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN INVOIC Header");
        PurchaseHeader_LT.SetRange("BET FN Source No", ININVOICHeader_PT."No.");
        PurchaseHeader_LT.SetRange("Buy-from Vendor No.", ININVOICHeader_PT."Buy-from Vendor No. (int.)");


        if ININVOICHeader_PT."Create Purchase Invoice" then begin
            PurchaseHeader_LT.SetRange("Vendor Invoice No.", ININVOICHeader_PT."Invoice No.");
            if not PurchaseHeader_LT.IsEmpty() then begin
                FashionPurchaseInvoice_LP.SetTableView(PurchaseHeader_LT);
                FashionPurchaseInvoice_LP.Run();
                exit;
            end;
        end;

        if ININVOICHeader_PT."Create Purchase Cr. Memo" then begin
            PurchaseHeader_LT.SetRange("Vendor Cr. Memo No.", ININVOICHeader_PT."Invoice No.");
            if not PurchaseHeader_LT.IsEmpty() then begin
                PurchaseCreditMemo_LP.SetTableView(PurchaseHeader_LT);
                PurchaseCreditMemo_LP.Run();
                exit;
            end;
        end;

        PurchaseList_LP.SetTableView(PurchaseHeader_LT);
        PurchaseList_LP.Run();
    end;

    procedure SetIgnoreLine(var ININVOICLine_PT: Record "BET FN IN INVOIC Line"; SetIgnore_P: Boolean)
    var
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
    begin
        if ININVOICLine_PT.FindSet(true) then begin
            if ININVOICHeader_LT."No." <> ININVOICLine_PT."Document No." then begin
                ININVOICHeader_LT.Get(ININVOICLine_PT."Document No.");
                ININVOICHeader_LT.TestField("Document created", false);
            end;

            repeat
                ININVOICLine_PT."Ignore Line" := SetIgnore_P;
                ININVOICLine_PT.Modify();
            until ININVOICLine_PT.Next() = 0;
        end;
    end;

    procedure UpdateEAN(var ININVOICLine_PT: Record "BET FN IN INVOIC Line")
    var
        ItemReference: Record "Item Reference";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
    begin

        ININVOICHeader_LT.Get(ININVOICLine_PT."Document No.");
        ININVOICHeader_LT.TestField("Document created", false);
        ININVOICLine_PT.TestField("Ignore Line", false);

        ItemReference.Reset();
        ItemReference.FilterGroup(2);
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FilterGroup(0);

        if Page.RunModal(0, ItemReference) = Action::LookupOK then begin
            ININVOICLine_PT.EAN := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(ININVOICLine_PT.EAN));
            ININVOICLine_PT.Modify();
        end;
    end;

    procedure UpdateINVOICOnPurchHeaderDelete(PurchaseHeader_PT: Record "Purchase Header")
    var
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        PurchaseHeader_LT: Record "Purchase Header";
    begin
        // Verknüpfung zu IN INVOIC (Ursprungsbeleg) aufheben.
        if PurchaseHeader_PT."BET FN Source Type" = Database::"BET FN IN INVOIC Header" then begin
            PurchaseHeader_LT.Reset();
            PurchaseHeader_LT.SetFilter("Document Type", '%1|%2', PurchaseHeader_LT."Document Type"::Invoice, PurchaseHeader_LT."Document Type"::"Credit Memo");
            PurchaseHeader_LT.SetFilter("No.", '<>%1', PurchaseHeader_PT."No.");
            PurchaseHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN INVOIC Header");
            PurchaseHeader_LT.SetRange("BET FN Source No", PurchaseHeader_PT."BET FN Source No");
            if PurchaseHeader_LT.IsEmpty() then
                if ININVOICHeader_LT.Get(PurchaseHeader_PT."BET FN Source No") then begin
                    ININVOICHeader_LT."Document created" := false;
                    Clear(ININVOICHeader_LT."Document Type");
                    ININVOICHeader_LT."Document No." := '';
                    ININVOICHeader_LT."Document Creation Date" := 0D;
                    ININVOICHeader_LT."Amount all Doc. (int.)" := 0;
                    ININVOICHeader_LT."Amount Diff. all Doc. (int.)" := 0;
                    ININVOICHeader_LT."Amount Diff. % all Doc. (int.)" := 0;
                    ININVOICHeader_LT.Modify();
                end;
        end;
    end;

    procedure UpdateININVOICEAmount_FN(Purchaseline_PT: Record "Purchase Line")
    var
        Currency_LT: Record Currency;
        PurchaseHeader_LT: Record "Purchase Header";
        ININVOICELineDiscountAmount_L: Decimal;
        InvoiceLineAmount_L: Decimal;
    begin
        // MR CZ 06.07.15 aus OL
        if not (Purchaseline_PT."Document Type" in [Purchaseline_PT."Document Type"::Invoice, Purchaseline_PT."Document Type"::"Credit Memo"]) or (Purchaseline_PT.Type <> Purchaseline_PT.Type::Item) then
            exit;

        PurchaseHeader_LT.Get(Purchaseline_PT."Document Type", Purchaseline_PT."Document No.");
        if PurchaseHeader_LT."BET FN Source Type" <> Database::"BET FN IN INVOIC Header" then
            exit;
        PurchaseHeader_LT.TestStatusOpen();
        Currency_LT.InitRoundingPrecision();
        // In der EK-Rechnung wird NUR das Feld "Menge" verwendet und nicht das Feld "Menge zu fakturieren" (dies nur in der EK-Bestellung)!!!
        Purchaseline_PT."BET FN Diff Qty IN INVOIC" := Purchaseline_PT.Quantity - Purchaseline_PT."BET FN IN INVOICE Quantity";
        // IN INVOICE Beträge ausrechnen...
        ININVOICELineDiscountAmount_L := Round(Round(Purchaseline_PT."BET FN IN INVOICE Quantity" * Purchaseline_PT."BET FN IN INVOICE Dir Ut Cst", Currency_LT."Amount Rounding Precision") * Purchaseline_PT."BET FN IN INVOIC Line DiscPctg" / 100, Currency_LT."Amount Rounding Precision");
        Purchaseline_PT."BET FN IN INVOICE Amount" := Round(Purchaseline_PT."BET FN IN INVOICE Quantity" * Purchaseline_PT."BET FN IN INVOICE Dir Ut Cst", Currency_LT."Amount Rounding Precision") - ININVOICELineDiscountAmount_L;
        // Zu berechnen Beträge ausrechnen...
        InvoiceLineAmount_L := Purchaseline_PT."Line Amount";
        // Differenz ausrechnen...
        Purchaseline_PT."BET FN Diff Amt IN INVOIC" := InvoiceLineAmount_L - Purchaseline_PT."BET FN IN INVOICE Amount";

    end;

    /// <summary>
    /// CreateEDIINVOIC.
    /// </summary>
    /// <param name="InvoiceListHeader_PT">Record "BET FN Collective Inv Lt Hdr".</param>
    /// <param name="AskConfirm_P">Boolean.</param>
    internal procedure CreateEDIINVOIC(InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr"; AskConfirm_P: Boolean)
    var
        InvoiceListLine2_LT: Record "BET FN Collective Inv Lt Ln";
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        SalesCreditMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        DocumentCreated_L: Boolean;
        Database_L: Integer;
        CreateOUTINVOICTxt: Label 'Create OUT INVOIC';
        DoYouWantToSendContainedDataQst: Label 'Do you really want to send the contained data as EDI INVOIC?';
        NoDocumentCreatedMsg: Label 'No Document created.';
    begin
        InvoiceListHeader_PT.TestField(Status, InvoiceListHeader_PT.Status::Released);

        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(DoYouWantToSendContainedDataQst, false) then
                exit;

        CheckCreateEDIINVOIC(InvoiceListHeader_PT);

        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetRange("Document No.", InvoiceListHeader_PT."No.");
        InvoiceListLine_LT.SetRange("OUT INVOIC Created", false);
        if InvoiceListLine_LT.FindSet(true) then begin
            DialogMgt_LC.OpenDialog(InvoiceListLine_LT.Count(), CreateOUTINVOICTxt);
            repeat
                Clear(EDIExportHandler_LT);
                Clear(EDIExportMgt_LC);
                Clear(Database_L);
                case InvoiceListLine_LT."Source Document Type" of
                    InvoiceListLine_LT."Source Document Type"::Invoice:
                        begin
                            SalesInvoiceHeader_LT.Get(InvoiceListLine_LT."Source Document No.");
                            Database_L := Database::"Sales Invoice Header";
                        end;
                    InvoiceListLine_LT."Source Document Type"::"Credit Memo":
                        begin
                            SalesCreditMemoHeader_LT.Get(InvoiceListLine_LT."Source Document No.");
                            Database_L := Database::"Sales Cr.Memo Header";
                        end;
                    else
                        InvoiceListLine_LT.FieldError("Source Document Type");
                end;

                if EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database_L,
                                                               0,
                                                               InvoiceListLine_LT."Source Document No.",
                                                               EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC",
                                                               EDIExportHandler_LT,
                                                               EDIExportHandler_LT.Status::Create,
                                                               true,
                                                               Enum::"BET FN EDI OUT Processing Type"::" ")
                then begin
                    InvoiceListLine2_LT.Get(InvoiceListLine_LT."Document No.", InvoiceListLine_LT."Line No.");
                    InvoiceListLine2_LT."EDI Export Entry No." := EDIExportHandler_LT."Entry No.";
                    InvoiceListLine2_LT."OUT INVOIC Created" := true;
                    InvoiceListLine2_LT.Modify();
                    DocumentCreated_L := true;
                end;

                DialogMgt_LC.UpdateDialog(0);
            until InvoiceListLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
            if not DocumentCreated_L and GuiAllowed() then
                Message(NoDocumentCreatedMsg);
        end;
    end;

    /// <summary>
    /// CheckCreateEDIINVOIC.
    /// </summary>
    /// <param name="InvoiceListHeader_PT">Record "BET FN Collective Inv Lt Hdr".</param>
    internal procedure CheckCreateEDIINVOIC(InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr")
    var
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
        Customer_LT: Record Customer;
        SalesCreditMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
    begin
        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetRange("Document No.", InvoiceListHeader_PT."No.");
        InvoiceListLine_LT.SetRange("OUT INVOIC Created", false);
        if InvoiceListLine_LT.FindSet(true) then
            repeat
                case InvoiceListLine_LT."Source Document Type" of
                    InvoiceListLine_LT."Source Document Type"::Invoice:
                        begin
                            SalesInvoiceHeader_LT.Get(InvoiceListLine_LT."Source Document No.");
                            Customer_LT.Get(SalesInvoiceHeader_LT."Sell-to Customer No.");
                            Customer_LT.TestField("BET FN EDI Partner Code");
                        end;
                    InvoiceListLine_LT."Source Document Type"::"Credit Memo":
                        begin
                            SalesCreditMemoHeader_LT.Get(InvoiceListLine_LT."Source Document No.");
                            Customer_LT.Get(SalesCreditMemoHeader_LT."Sell-to Customer No.");
                            Customer_LT.TestField("BET FN EDI Partner Code");
                        end;
                end;
            until InvoiceListLine_LT.Next() = 0;
    end;
}