/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079468 "BET FN IN INVOIC Mgt"
{
    // BEDAV YB 30.11.2016 : Benutzung von Dialog Mgt. statt Dialog ("if GUIALLOWED then" gelöscht)  (Ticket 758)
    // beterna BL 10.05.2017 : Fkt. UpdateEAN,SetIgnoreLine
    // beterna BL 30.07.2018 : Ignore Line beachten
    // beterna CLI 09.08.2019 setzen "Do not open Item Charge Page" in Fkt. AddItemChargeLineToPurchInvCrM


    trigger OnRun()
    var
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        BETFNEDISetup: Record "BET FN EDI Setup";
        RecordVariant: Variant;
        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
    begin
        //BatchProcessInINVOIC(ININVOICHeader_LT, true);
        BETFNEDISetup.Get();
        BETFNEDISetup.TestField("INVOIC Message name");
        RecordVariant := ININVOICHeader_LT;
        BETFNINEDIMessageMgt.Process(BETFNEDISetup."INVOIC Message name", RecordVariant, true, true, HideDialog_G);
    end;

    var
        HideDialog_G: Boolean;

    [Obsolete('#27999 Pending removal - Replaced by procedure ImportFromFile2', '23.0')]
    procedure ImportFromFile(FileName_P: Text[250])
    var
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICHeaderBuffer_LT: Record "BET FN IN INVOIC Header";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        TempININVOICHeaderTemp_LTT: Record "BET FN IN INVOIC Header" temporary;
        ININVOICHeaderExtension_LT: Record "BET FN IN INVOIC Header Ext";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyHeader_L: Text[6];
        ConstKeyLine_L: Text[6];
        ConstKeySum_L: Text[6];
        Line_L: Text[1024];
        LineIndex_L: Integer;
        RecordKey_L: Text[6];
        NextLineNo_L: Integer;
        PreviousRecordKey_L: Text[6];
        ConstKeyHeaderExtension_L: Text[6];
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        ImportFromFileLbl: Label 'Import from file';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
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
            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then begin
                Clear(DialogMgt_L);
                DialogMgt_L.OpenDialog(ImportFileList.Count(), ImportFromFileLbl);
            end;
            // ... Fashion BEDAV YB 30.11.16

            repeat
                LineIndex_L := LineIndex_L + 1;
                Line_L := ImportFileList.Get(LineIndex_L);

                if LineIndex_L = 1 then
                    EDIMgt_LC.RemoveBOM(Line_L);

                RecordKey_L := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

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
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN INVOIC".AsInteger());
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
                            ININVOICHeaderBuffer_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderBuffer_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderBuffer_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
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
                            ININVOICHeader_LT."INVOIC Document Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Invoice No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Invoice Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Valuta Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Delivery Receipt No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Customer Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Invoice No. Ref. Credit Memo" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."GLN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT ID Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."GLN Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT ID Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."GLN Consignee" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."GLN Invoice Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT ID Invoice Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."GLN Invoicing Party" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT ID Invoicing Party" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT %" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Currency Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."No. of Days for Discount 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Transport Type Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Means of Transport Type Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Carrier Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Shipment Methods INCOTERMS" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Sign 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Calculation Sequence Index 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Sign 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Calculation Sequence Index 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Sign 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Calculation Sequence Index 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge % 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount Date 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount Amount 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."No. of Days for Discount 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount Date 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount Amount 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Payment Target Days" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Payment Target Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Valuta Days" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Statement No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT.Modify();
                        end;
                    ConstKeyHeaderExtension_L:
                        begin
                            ININVOICHeaderExtension_LT.Init();
                            ININVOICHeaderExtension_LT."No." := ININVOICHeader_LT."No.";
                            ININVOICHeaderExtension_LT."Record Key 2_2" := RecordKey_L;
                            ININVOICHeaderExtension_LT."Invoicing Party Name 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party Name 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party Name 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Name 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Name 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Name 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Accounting Period" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Regulation Method" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Performing Party Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Charge Reduction Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Charge Reduction Free Text" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Sign Intra-Community Shipment" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Sign Inventory Correction" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Delivery Receipt Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Delivery Report No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Delivery Report Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice List No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice List Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Contract No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Contract Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Credit Memo Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Return Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Return Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Referring Document No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Referring Document Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Return Shipment No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Return Shipment Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Vendor Customer No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Internal Customer No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Vendor Invoice Recipient No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Internal Invoice Recipient No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Name 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Name 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Name 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Ship-to Aux. ID" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Vendor System Customer No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Purchase Department" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Ship-to Contact" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."GLN End Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Name 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Name 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Name 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Aux. ID" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Business Letter Details" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Customer Vendor No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."GLN Payment Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Name 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Name 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Name 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Aux. ID" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."VAT ID Payment Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."GLN Shipment Point" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Base Amount Document Cond. 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Base Amount Document Cond. 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Base Amount Document Cond. 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Free Text" := CopyStr(EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L), 1, 250);
                            ININVOICHeaderExtension_LT.Insert();
                        end;
                    ConstKeyLine_L:
                        begin
                            ININVOICLine_LT.Init();
                            ININVOICLine_LT."Document No." := ININVOICHeader_LT."No.";
                            ININVOICLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            ININVOICLine_LT."Record Key" := RecordKey_L;
                            ININVOICLine_LT."Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Flag Main-/Sub Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT.EAN := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Vendor Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Customer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT.Size := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT.Colour := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Colour Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Item Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Tariff No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Product Group Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Invoiced Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Unit of Measure" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Not Invoiced Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Net Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Origin Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Tariff Regulation Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Discount Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Net Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Gross Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Line Amount excl. Charge" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Line Amount incl. Charge" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Delivery Receipt No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Customer Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Sign 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Calculation Sequence Index 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Amount 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Sign 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Calculation Sequence Index 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Amount 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Sign 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Calculation Sequence Index 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge % 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Amount 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Order Response No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Vendor Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."VAT %" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Performance Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Salesreport No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Purchase Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Order Response Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Delivery Receipt Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Warehouse Receipt Report No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Warehouse Receipt Report Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Inventory Report No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Inventory Report Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Delivery Report No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Delivery Report Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Serial No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Assortment Classification" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Lot No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Promotion Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Sign Invoicing Unit" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Sign Invoiced Consumer Unit" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Size Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Delivered Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Recommended Retail Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Free Text" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                            ININVOICLine_LT."Origin EAN" := ININVOICLine_LT.EAN;

                            ININVOICLine_LT.Insert();
                        end;
                    ConstKeySum_L:
                        begin
                            ININVOICHeader_LT."Record Key 3" := RecordKey_L;
                            ININVOICHeader_LT."Line Amount Sum" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount Sum" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Base Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Amount Sum" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Payable Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount Base Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Line Amount Sum VAT % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Amount Sum VAT % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount Sum VAT % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Line Amount Sum VAT % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Amount Sum VAT % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount Sum VAT % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Electronic Signature" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Base Amount VAT % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Base Amount VAT % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT.Modify();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN INVOIC".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN INVOIC Header", EDIEventJournal_LT."Event No.");
                    end;
                end;

                // Fashion BEDAV YB 30.11.16 ...
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            // ... Fashion BEDAV YB 30.11.16
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', EDIEventJournal_LT."Document Type"::"IN INVOIC".AsInteger());

            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
            // ... Fashion BEDAV YB 30.11.16
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, EDIEventJournal_LT."Document Type"::"IN INVOIC".AsInteger());

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        TempININVOICHeaderTemp_LTT.Reset(); // hier alle importierten Datensätze verarbeiten, nicht nur den letzten
        BatchProcessInINVOIC(TempININVOICHeaderTemp_LTT, true);
    end;

    procedure ImportFromFile2(FileName_P: Text[2048])
    var
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICHeaderBuffer_LT: Record "BET FN IN INVOIC Header";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        TempININVOICHeaderTemp_LTT: Record "BET FN IN INVOIC Header" temporary;
        ININVOICHeaderExtension_LT: Record "BET FN IN INVOIC Header Ext";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyHeader_L: Text[6];
        ConstKeyLine_L: Text[6];
        ConstKeySum_L: Text[6];
        Line_L: Text[1024];
        LineIndex_L: Integer;
        RecordKey_L: Text[6];
        NextLineNo_L: Integer;
        PreviousRecordKey_L: Text[6];
        ConstKeyHeaderExtension_L: Text[6];
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        ImportFromFileLbl: Label 'Import from file';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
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
            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then begin
                Clear(DialogMgt_L);
                DialogMgt_L.OpenDialog(ImportFileList.Count(), ImportFromFileLbl);
            end;
            // ... Fashion BEDAV YB 30.11.16

            repeat
                LineIndex_L := LineIndex_L + 1;
                Line_L := ImportFileList.Get(LineIndex_L);

                if LineIndex_L = 1 then
                    EDIMgt_LC.RemoveBOM(Line_L);

                RecordKey_L := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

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
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN INVOIC".AsInteger());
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
                            ININVOICHeaderBuffer_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderBuffer_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderBuffer_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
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
                            ININVOICHeader_LT."INVOIC Document Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Invoice No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Invoice Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Valuta Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Delivery Receipt No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Customer Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Invoice No. Ref. Credit Memo" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."GLN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT ID Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."GLN Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT ID Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."GLN Consignee" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."GLN Invoice Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT ID Invoice Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."GLN Invoicing Party" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT ID Invoicing Party" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT %" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Currency Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."No. of Days for Discount 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Transport Type Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Means of Transport Type Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Carrier Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Shipment Methods INCOTERMS" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Sign 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Calculation Sequence Index 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Sign 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Calculation Sequence Index 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Sign 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Calculation Sequence Index 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge % 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount Date 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount Amount 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."No. of Days for Discount 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount Date 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount Amount 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Payment Target Days" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Payment Target Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Valuta Days" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Statement No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT.Modify();
                        end;
                    ConstKeyHeaderExtension_L:
                        begin
                            ININVOICHeaderExtension_LT.Init();
                            ININVOICHeaderExtension_LT."No." := ININVOICHeader_LT."No.";
                            ININVOICHeaderExtension_LT."Record Key 2_2" := RecordKey_L;
                            ININVOICHeaderExtension_LT."Invoicing Party Name 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party Name 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party Name 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoicing Party Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Name 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Name 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Name 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice Recipient Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Accounting Period" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Regulation Method" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Performing Party Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Charge Reduction Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Charge Reduction Free Text" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Sign Intra-Community Shipment" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Sign Inventory Correction" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Delivery Receipt Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Delivery Report No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Delivery Report Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice List No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Invoice List Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Contract No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Contract Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Credit Memo Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Return Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Return Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Referring Document No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Referring Document Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Return Shipment No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Return Shipment Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Vendor Customer No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Internal Customer No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Vendor Invoice Recipient No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Internal Invoice Recipient No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Name 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Name 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Name 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Consignee Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Ship-to Aux. ID" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Vendor System Customer No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Purchase Department" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Ship-to Contact" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."GLN End Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Name 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Name 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Name 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."End Recipient Aux. ID" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Business Letter Details" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Customer Vendor No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."GLN Payment Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Name 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Name 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Name 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Payment Recipient Aux. ID" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."VAT ID Payment Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."GLN Shipment Point" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Base Amount Document Cond. 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Base Amount Document Cond. 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Base Amount Document Cond. 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeaderExtension_LT."Free Text" := CopyStr(EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L), 1, 250);
                            ININVOICHeaderExtension_LT.Insert();
                        end;
                    ConstKeyLine_L:
                        begin
                            ININVOICLine_LT.Init();
                            ININVOICLine_LT."Document No." := ININVOICHeader_LT."No.";
                            ININVOICLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            ININVOICLine_LT."Record Key" := RecordKey_L;
                            ININVOICLine_LT."Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Flag Main-/Sub Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT.EAN := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Vendor Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Customer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT.Size := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT.Colour := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Colour Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Item Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Tariff No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Product Group Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Invoiced Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Unit of Measure" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Not Invoiced Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Net Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Origin Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Tariff Regulation Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Discount Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Net Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Gross Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Line Amount excl. Charge" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Line Amount incl. Charge" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Delivery Receipt No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Customer Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Sign 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Calculation Sequence Index 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Amount 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Sign 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Calculation Sequence Index 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Amount 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Sign 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Calculation Sequence Index 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge % 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Charge Amount 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Order Response No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Vendor Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."VAT %" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Performance Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Salesreport No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Purchase Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Order Response Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Delivery Receipt Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Warehouse Receipt Report No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Warehouse Receipt Report Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Inventory Report No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Inventory Report Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Delivery Report No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Delivery Report Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Serial No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Assortment Classification" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Lot No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Promotion Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Sign Invoicing Unit" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Sign Invoiced Consumer Unit" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Size Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Delivered Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Recommended Retail Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICLine_LT."Free Text" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                            ININVOICLine_LT."Origin EAN" := ININVOICLine_LT.EAN;

                            ININVOICLine_LT.Insert();
                        end;
                    ConstKeySum_L:
                        begin
                            ININVOICHeader_LT."Record Key 3" := RecordKey_L;
                            ININVOICHeader_LT."Line Amount Sum" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount Sum" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Base Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Amount Sum" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Payable Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Discount Base Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Line Amount Sum VAT % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Amount Sum VAT % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount Sum VAT % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Line Amount Sum VAT % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Amount Sum VAT % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Charge Amount Sum VAT % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."Electronic Signature" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Base Amount VAT % 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT."VAT Base Amount VAT % 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            ININVOICHeader_LT.Modify();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN INVOIC".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN INVOIC Header", EDIEventJournal_LT."Event No.");
                    end;
                end;

                // Fashion BEDAV YB 30.11.16 ...
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            // ... Fashion BEDAV YB 30.11.16
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', EDIEventJournal_LT."Document Type"::"IN INVOIC".AsInteger());

            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
            // ... Fashion BEDAV YB 30.11.16
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, EDIEventJournal_LT."Document Type"::"IN INVOIC".AsInteger());

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        TempININVOICHeaderTemp_LTT.Reset(); // hier alle importierten Datensätze verarbeiten, nicht nur den letzten
        BatchProcessInINVOIC(TempININVOICHeaderTemp_LTT, true);
    end;

    procedure AddInvDiscountToPurchInvCrM(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header")
    var
        PurchaseHeader_LT: Record "Purchase Header";
        EDISetup_LT: Record "BET FN EDI Setup";
        TempVATAmountLine_LTT: Record "VAT Amount Line" temporary;
        PurchaseSetup_LT: Record "Purchases & Payables Setup";
        PurchaseLine_LT: Record "Purchase Line";
        EDIChargeSign_LT: Record "BET FN EDI Charge Sign";
        DiscountPercent1_L: Decimal;
        DiscountPercent2_L: Decimal;
        DiscountPercent3_L: Decimal;
    begin
        PurchaseHeader_LT.Get(ININVOICHeader_PT."Document Type", ININVOICHeader_PT."Document No.");
        EDISetup_LT.Get();
        if ININVOICHeader_PT."Charge Sign 1" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin //statt: EDISetup_LT."Discount Charge Sign" then begin // BEDAV BL 17.05.2016
            DiscountPercent1_L := ININVOICHeader_PT."Charge % 1 (internal)";
            if ININVOICHeader_PT."Charge Sign 2" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin //statt: EDISetup_LT."Discount Charge Sign" then begin // BEDAV BL 17.05.2016
                DiscountPercent2_L := ININVOICHeader_PT."Charge % 2 (internal)";
                if ININVOICHeader_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then //statt: EDISetup_LT."Discount Charge Sign" then // BEDAV BL 17.05.2016
                    DiscountPercent3_L := ININVOICHeader_PT."Charge % 3 (internal)";
            end else
                if ININVOICHeader_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then //statt: EDISetup_LT."Discount Charge Sign" then // BEDAV BL 17.05.2016
                    DiscountPercent2_L := ININVOICHeader_PT."Charge % 3 (internal)";
        end else
            if ININVOICHeader_PT."Charge Sign 2" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin //statt: EDISetup_LT."Discount Charge Sign" then begin // BEDAV BL 17.05.2016
                DiscountPercent1_L := ININVOICHeader_PT."Charge % 2 (internal)";
                if ININVOICHeader_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then //statt: EDISetup_LT."Discount Charge Sign" then // BEDAV BL 17.05.2016
                    DiscountPercent2_L := ININVOICHeader_PT."Charge % 3 (internal)";
            end else
                if ININVOICHeader_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then //statt: EDISetup_LT."Discount Charge Sign" then // BEDAV BL 17.05.2016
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
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIChargeSign_LT: Record "BET FN EDI Charge Sign";
        DiscountPercent1_L: Decimal;
        DiscountPercent2_L: Decimal;
        DiscountPercent3_L: Decimal;
    begin
        EDISetup_LT.Get();
        if ININVOICLine_PT."Charge Sign 1" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin //statt: EDISetup_LT."Discount Charge Sign" then begin // BEDAV BL 17.05.2016
            DiscountPercent1_L := ININVOICLine_PT."Charge % 1 (internal)";
            if ININVOICLine_PT."Charge Sign 2" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin //statt: EDISetup_LT."Discount Charge Sign" then begin // BEDAV BL 17.05.2016
                DiscountPercent2_L := ININVOICLine_PT."Charge % 2 (internal)";
                if ININVOICLine_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then //statt: EDISetup_LT."Discount Charge Sign" then // BEDAV BL 17.05.2016
                    DiscountPercent3_L := ININVOICLine_PT."Charge % 3 (internal)";
            end else
                if ININVOICLine_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then //statt: EDISetup_LT."Discount Charge Sign" then // BEDAV BL 17.05.2016
                    DiscountPercent2_L := ININVOICLine_PT."Charge % 3 (internal)";
        end else
            if ININVOICLine_PT."Charge Sign 2" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then begin //statt: EDISetup_LT."Discount Charge Sign" then begin // BEDAV BL 17.05.2016
                DiscountPercent1_L := ININVOICLine_PT."Charge % 2 (internal)";
                if ININVOICLine_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then //statt: EDISetup_LT."Discount Charge Sign" then // BEDAV BL 17.05.2016
                    DiscountPercent2_L := ININVOICLine_PT."Charge % 3 (internal)";
            end else
                if ININVOICLine_PT."Charge Sign 3" = EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign") then //statt: EDISetup_LT."Discount Charge Sign" then // BEDAV BL 17.05.2016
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
        CheckLbl: Label 'Checking: ';
        HideDialog_L: Boolean;
    begin
        // BEDAV OL CZ 14.01.15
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
        Vendor_LT: Record Vendor;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseInvoiceHeader_LT: Record "Purch. Inv. Header";
        PurchaseCrMemoHeader_LT: Record "Purch. Cr. Memo Hdr.";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        GLSetup_LT: Record "General Ledger Setup";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        ININVOICHeaderExtension_LT: Record "BET FN IN INVOIC Header Ext";
        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        DateBuffer_L: Date;
        ErrorText_L: Text;
        InternalParticipantNo_L: Code[20];
        CodeBuffer_L: Code[10];
        CompanyDepartment_L: Code[10];
        DecimalBuffer_L: Decimal;
        HasAtLeastOneError_L: Boolean;
        NoLinesFoundErr: Label 'No lines found';
        ErrorInLineErr: Label 'Error in line %1', Comment = '%1';
        ExistingLbl: Label ' existing';
        FieldNotValidErr: Label 'Field %1 is not valid.', Comment = '%1';
        NoSlsrptExistsErr: Label 'No SLSRPT exists for %1 %2.', Comment = '%1 %2';
        SlsrptMustBeAssignedToVendorErr: Label 'SLSRPT %1 is assigned to vendor %2. It should be assigned to vendor %3.', Comment = '%1 %2 %3';
        NoReferenceToSlsrptErr: Label 'Vendor %1 is a consignment vendor, but there is no reference to a SLSRPT in the INVOIC.', Comment = '%1';
    begin
        // BEDAV OL CZ 14.01.15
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
        EDIMgt_LC.GetInternalParticipantNo4(ININVOICHeader_PT."GLN Vendor", 0, CompanyDepartment_L, InternalParticipantNo_L, ErrorText_L);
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

        EDIMgt_LC.GetInternalParticipantNo4(ININVOICHeader_PT."GLN Consignee", 2, CompanyDepartment_L, InternalParticipantNo_L, ErrorText_L);
        if ErrorText_L <> '' then begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."No Internal Participant", ErrorText_L, ININVOICHeader_PT.FieldCaption("GLN Consignee"));
        end;

        ININVOICHeader_PT."Location Code" := InternalParticipantNo_L;

        // Prüfen, ob Pay-To Vendor No. gefüllt werden kann
        if ININVOICHeader_PT."GLN Invoicing Party" <> '' then begin
            CompanyDepartment_L := '';
            InternalParticipantNo_L := '';
            EDIMgt_LC.GetInternalParticipantNo4(ININVOICHeader_PT."GLN Invoicing Party", 0, CompanyDepartment_L, InternalParticipantNo_L, ErrorText_L);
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
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Charge % 1")) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge % 1 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge % 1")), ININVOICHeader_PT.FieldCaption("Charge % 1"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen ...
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Charge Amount 1")) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge Amount 1 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge Amount 1")), ININVOICHeader_PT.FieldCaption("Charge Amount 1"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen ...
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Charge % 2")) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge % 2 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge % 2")), ININVOICHeader_PT.FieldCaption("Charge % 2"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen ...
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Charge Amount 2")) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge Amount 2 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge Amount 2")), ININVOICHeader_PT.FieldCaption("Charge Amount 2"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen ...
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Charge % 3")) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge % 3 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge % 3")), ININVOICHeader_PT.FieldCaption("Charge % 3"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen ...
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Charge Amount 3")) and (DecimalBuffer_L >= 0) then
            ININVOICHeader_PT."Charge Amount 3 (internal)" := DecimalBuffer_L
        else begin
            ININVOICHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Header", ININVOICHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldNotValidErr, ININVOICHeader_PT.FieldCaption("Charge Amount 3")), ININVOICHeader_PT.FieldCaption("Charge Amount 3"));
        end;

        // Prüfen, ob Gesamtrechnungsbetrag gefüllt ist
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICHeader_PT."Payable Amount")) and (DecimalBuffer_L >= 0) then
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
               (Vendor_LT."BET FN Retail Consignment Type" in [Vendor_LT."BET FN Retail Consignment Type"::"Consignment (Inventory)", Vendor_LT."BET FN Retail Consignment Type"::"Consignment (Inventory)"])
            then begin
                ININVOICHeader_PT."Referring Document No. (int.)" := ININVOICHeaderExtension_LT."Referring Document No.";

                // Prüfen, ob es einen SLSRPT dafür gibt
                if not OUTSLSRPTHeader_LT.Get(ININVOICHeader_PT."Referring Document No. (int.)") then begin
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
        ININVOICLine_LT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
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
        Vendor_LT: Record Vendor;
        EAN_LT: Record "BET FN EAN";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        ErrorText_L: Text;
        DecimalBuffer_L: Decimal;
        ValueInFieldNotValidErr: Label 'Value %2 in Field %1 is not valid.', Comment = '%1 %2';
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 %2';
        NoPositionInDeliveryReceiptErr: Label 'For EAN %1 there is no Position in Delivery Receipt %2.', Comment = '%1 %2';
        OUTSLSRPTHasNoEANErr: Label 'EAN %2 is not included in OUT SLSRPT %1.', Comment = '%1 %2';
        WrongValuesErr: Label 'Wrong Values for %1 and %2 %3 %4.', Comment = '%1 %2 %3 %4';
    begin
        // beterna BL 30.07.2018 ...
        if ININVOICLine_PT."Ignore Line" then
            exit(true);
        // ... beterna BL 30.07.2018

        // Neue Funktion zur Überprüfung des IN INVOIC Beleges
        ININVOICLine_PT."Has Error" := false;

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.");
        EDIErrorCodesSetup_LT.Get();

        // Pflichtfeldprüfung
        CheckFieldsLine(ININVOICHeader_PT, ININVOICLine_PT);

        // Prüfen auf gültige EAN
        if FashionCheckMgt_LC.CheckEANCode(ININVOICLine_PT.EAN, false) then
            ININVOICLine_PT."EAN (internal)" := ININVOICLine_PT.EAN
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(ValueInFieldNotValidErr, ININVOICLine_PT.FieldCaption(EAN), ININVOICLine_PT.EAN), ININVOICLine_PT.FieldCaption(EAN));
        end;

        // Prüfen ob EAN im System vorhanden ist
        if not EAN_LT.Get(ININVOICLine_PT."EAN (internal)") then begin
            ININVOICLine_PT."Item No. (internal)" := '';
            ININVOICLine_PT."Variant Code (internal)" := '';

            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption(EAN), ININVOICLine_PT.EAN), ININVOICLine_PT.FieldCaption(EAN));
        end else begin
            ININVOICLine_PT."Item No. (internal)" := EAN_LT."Item No.";
            ININVOICLine_PT."Variant Code (internal)" := EAN_LT."Variant Code";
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
            if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Net Price")) and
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
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge % 1")) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge % 1 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge % 1"), ININVOICLine_PT."Charge % 1"), ININVOICLine_PT.FieldCaption("Charge % 1"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge Amount 1")) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge Amount 1 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge Amount 1"), ININVOICLine_PT."Charge Amount 1"), ININVOICLine_PT.FieldCaption("Charge Amount 1"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge % 2")) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge % 2 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge % 2"), ININVOICLine_PT."Charge % 2"), ININVOICLine_PT.FieldCaption("Charge % 2"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge Amount 2")) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge Amount 2 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge Amount 2"), ININVOICLine_PT."Charge Amount 2"), ININVOICLine_PT.FieldCaption("Charge Amount 2"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge % 3")) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge % 3 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge % 3"), ININVOICLine_PT."Charge % 3"), ININVOICLine_PT.FieldCaption("Charge % 3"));
        end;

        // Prüfen der Zu-/Abschlagskennzeichen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Charge Amount 3")) and (DecimalBuffer_L >= 0) then
            ININVOICLine_PT."Charge Amount 3 (internal)" := DecimalBuffer_L
        else begin
            ININVOICLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVOIC Line", ININVOICLine_PT."Document No.", ININVOICLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(DoesNotExistErr, ININVOICLine_PT.FieldCaption("Charge Amount 3"), ININVOICLine_PT."Charge Amount 3"), ININVOICLine_PT.FieldCaption("Charge Amount 3"));
        end;

        // Holen des Zeilenbetrags
        if ININVOICLine_PT."Line Amount excl. Charge" <> '' then begin

            // Prüfen der Zeilenbetrags
            if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(ININVOICLine_PT."Line Amount excl. Charge")) // !AND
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
        // BEDAV OL CZ 14.01.15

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
        // BEDAV OL CZ 19.01.15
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
        // BEDAV MR CZ 04.02.16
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
        PurchaseHeader_LT: Record "Purchase Header";
        TempPurchaseHeader_LTT: Record "Purchase Header" temporary;
        TempININVOICLine_LTT: Record "BET FN IN INVOIC Line" temporary;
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
        ININVOICLine_LT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
        if ININVOICLine_LT.FindSet() then
            repeat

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

            until ININVOICLine_LT.Next() = 0;
    end;

    procedure CreatePurchInvCrMFromININVOIC(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var ININVOICLine_PT: Record "BET FN IN INVOIC Line" temporary; var PurchaseHeader_PT: Record "Purchase Header"): Boolean
    begin
        // BEDAV OL CZ 16.01.15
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
        // BEDAV OL CZ 19.01.15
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
        PurchRcptLines_LT: Record "Purch. Rcpt. Line";
        PurchaseLine_LT: Record "Purchase Line";
        Currency_LT: Record Currency;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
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
                        ININVOICLine_PT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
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
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        PurchaseLine_LT: Record "Purchase Line";
        Currency_LT: Record Currency;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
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
                        ININVOICLine_PT.SetRange("Ignore Line", true); // beterna BL 30.07.2018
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
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Currency_LT: Record Currency;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        LineAmount_L: Decimal;
        QtyBuffer_L: Decimal;
        PayableAmount_L: Decimal;
        ININVOICELineDiscountAmount_L: Decimal;
        ININVOICELineAmount_L: Decimal;
        RoundingPrecision_L: Decimal;
    begin
        // [consignment] BEDAV MR CZ 21.09.2015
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

        // ININVOICLine_PT.Reset();
        ININVOICLine_PT.SetRange("Document No.", ININVOICHeader_PT."No.");
        ININVOICLine_PT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
        if ININVOICLine_PT.FindSet() then
            repeat
                QtyBuffer_L := ININVOICLine_PT."Invoiced Quantity (internal)";

                if SetFilterForPurchLine(PurchaseHeader_PT, PurchaseLine_LT, ININVOICLine_PT, QtyBuffer_L) then
                    if PurchaseLine_LT.FindSet() then
                        repeat

                            if ININVOICLine_PT."Invoiced Quantity (internal)" > 0 then begin
                                if (QtyBuffer_L - PurchaseLine_LT.Quantity >= 0) and
                                   (PurchaseLine_LT.Quantity > PurchaseLine_LT."BET FN IN INVOICE Quantity")
                                then begin
                                    PurchaseLine_LT."BET FN IN INVOICE Quantity" := PurchaseLine_LT."BET FN IN INVOICE Quantity" + PurchaseLine_LT.Quantity;
                                    PurchaseLine_LT."BET FN IN INVOICE Dir Ut Cst" := ININVOICLine_PT."Net Price (internal)";
                                    PurchaseLine_LT."BET FN IN INVOIC Line DiscPctg" := ININVOICLine_PT."Sum Line Discount %";
                                    QtyBuffer_L := QtyBuffer_L - PurchaseLine_LT.Quantity;
                                end;
                            end else
                                if (QtyBuffer_L - PurchaseLine_LT.Quantity <= 0) and
                                   (PurchaseLine_LT.Quantity < PurchaseLine_LT."BET FN IN INVOICE Quantity")
                                then begin
                                    PurchaseLine_LT."BET FN IN INVOICE Quantity" := PurchaseLine_LT."BET FN IN INVOICE Quantity" + PurchaseLine_LT.Quantity;
                                    PurchaseLine_LT."BET FN IN INVOICE Dir Ut Cst" := ININVOICLine_PT."Net Price (internal)";
                                    PurchaseLine_LT."BET FN IN INVOIC Line DiscPctg" := ININVOICLine_PT."Sum Line Discount %";
                                    QtyBuffer_L := QtyBuffer_L - PurchaseLine_LT.Quantity;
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
                        until PurchaseLine_LT.Next() = 0;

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
        PurchaseHeader_LT."BET FN Check Total Document" := ININVOICHeader_PT."Payable Amount (int.)";
        PurchaseHeader_LT.Modify();
    end;

    procedure SetFilterForPurchLine(var PurchaseHeader_PT: Record "Purchase Header"; var PurchaseLine_PT: Record "Purchase Line"; var ININVOICLine_PT: Record "BET FN IN INVOIC Line"; var QtyBuffer_P: Decimal): Boolean
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
    begin
        // [consignment] BEDAV MR CZ 28.09.15


        // 1. Mit Artikelnr., Variante + gar. EK-Preis suchen
        PurchaseLine_PT.Reset();
        PurchaseLine_PT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_PT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_PT.SetRange(Type, PurchaseLine_PT.Type::Item);
        PurchaseLine_PT.SetRange("No.", ININVOICLine_PT."Item No. (internal)");
        PurchaseLine_PT.SetRange("Variant Code", ININVOICLine_PT."Variant Code (internal)");
        PurchaseLine_PT.SetRange("Direct Unit Cost", ININVOICLine_PT."Net Price (internal)");
        if ININVOICLine_PT."Invoiced Quantity (internal)" > 0 then
            PurchaseLine_PT.SetFilter(Quantity, '>%1', 0)
        else
            PurchaseLine_PT.SetFilter(Quantity, '<%1', 0);

        if not PurchaseLine_PT.IsEmpty() then
            exit(true);

        // 2. Mit Artikelnr., Variante suchen
        PurchaseLine_PT.Reset();
        PurchaseLine_PT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_PT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_PT.SetRange(Type, PurchaseLine_PT.Type::Item);
        PurchaseLine_PT.SetRange("No.", ININVOICLine_PT."Item No. (internal)");
        PurchaseLine_PT.SetRange("Variant Code", ININVOICLine_PT."Variant Code (internal)");
        if ININVOICLine_PT."Invoiced Quantity (internal)" > 0 then
            PurchaseLine_PT.SetFilter(Quantity, '>%1', 0)
        else
            PurchaseLine_PT.SetFilter(Quantity, '<%1', 0);

        if not PurchaseLine_PT.IsEmpty() then
            exit(true);

        // 3. Mit Sachkonto, Kred. Artikelnr., GG, Größe, Farbe + gar. EK-Preis suchen
        Item_LT.Get(ININVOICLine_PT."Item No. (internal)");
        ItemVariant_LT.Get(ININVOICLine_PT."Item No. (internal)", ININVOICLine_PT."Variant Code (internal)");

        PurchaseLine_PT.Reset();
        PurchaseLine_PT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_PT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_PT.SetRange(Type, PurchaseLine_PT.Type::"G/L Account");
        PurchaseLine_PT.SetRange("Vendor Item No.", Item_LT."Vendor Item No.");
        PurchaseLine_PT.SetRange("BET FN Size Run", ItemVariant_LT."BET FN Size Run");
        PurchaseLine_PT.SetRange("BET FN Size", ItemVariant_LT."BET FN Size");
        PurchaseLine_PT.SetRange("BET FN Colour", ItemVariant_LT."BET FN Colour");
        PurchaseLine_PT.SetRange("Direct Unit Cost", ININVOICLine_PT."Net Price (internal)");
        if ININVOICLine_PT."Invoiced Quantity (internal)" > 0 then
            PurchaseLine_PT.SetFilter(Quantity, '>%1', 0)
        else
            PurchaseLine_PT.SetFilter(Quantity, '<%1', 0);

        if not PurchaseLine_PT.IsEmpty() then
            exit(true);

        // 4. Mit Sachkonto, Kred. Artikelnr., GG, Größe, Farbe suchen
        PurchaseLine_PT.Reset();
        PurchaseLine_PT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_PT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_PT.SetRange(Type, PurchaseLine_PT.Type::"G/L Account");
        PurchaseLine_PT.SetRange("Vendor Item No.", Item_LT."Vendor Item No.");
        PurchaseLine_PT.SetRange("BET FN Size Run", ItemVariant_LT."BET FN Size Run");
        PurchaseLine_PT.SetRange("BET FN Size", ItemVariant_LT."BET FN Size");
        PurchaseLine_PT.SetRange("BET FN Colour", ItemVariant_LT."BET FN Colour");
        if ININVOICLine_PT."Invoiced Quantity (internal)" > 0 then
            PurchaseLine_PT.SetFilter(Quantity, '>%1', 0)
        else
            PurchaseLine_PT.SetFilter(Quantity, '<%1', 0);

        if not PurchaseLine_PT.IsEmpty() then
            exit(true);

        exit(false);
    end;

    procedure ReleasePurchDocuments(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseHeader_LT: Record "Purchase Header";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
    begin
        // BEDAV OL CZ 19.01.15
        PurchaseHeader_PT.Reset();
        if PurchaseHeader_PT.FindSet() then
            repeat

                PurchaseHeader_LT.Reset();
                PurchaseHeader_LT.Get(PurchaseHeader_PT."Document Type", PurchaseHeader_PT."No.");

                if PurchaseHeader_LT."BET FN Check Total Document" = 0 then
                    PurchaseHeader_LT."BET FN Check Total Document" := ININVOICHeader_PT."Payable Amount (int.)";

                PurchaseHeader_LT.Modify();
                PurchaseHeader_LT.SetRecFilter();

                Clear(ReleasePurchaseDocument_LC);
                ReleasePurchaseDocument_LC.PerformManualRelease(PurchaseHeader_LT);

            until PurchaseHeader_PT.Next() = 0;
    end;

    procedure AddHeaderChargesToPurchInvCrM(var ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var PurchaseHeader_PT: Record "Purchase Header")
    begin
        // BEDAV MR CZ 23.09.15 ...

        PurchaseHeader_PT."BET FN Freight Charge" := ININVOICHeader_PT."Charge Amount 1 (internal)" +
                                              ININVOICHeader_PT."Charge Amount 2 (internal)" +
                                              ININVOICHeader_PT."Charge Amount 3 (internal)";

        // ... BEDAV MR CZ 23.09.15
    end;

    procedure StartAutoPosting(ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; var PurchaseHeader_PT: Record "Purchase Header")
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchPost_LC: Codeunit "Purch.-Post";
        BETFNFunctions: Codeunit "BET FN Functions";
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

                // Prüfen ob es Rechnungsdifferenzen gibt ...
                if PurchaseHeader_LT."BET FN Invoice Amount Diff" = 0 then begin
                    Clear(PurchPost_LC);
                    PurchaseHeader_LT.Invoice := true;
                    Clear(BETFNFunctions);
                    BETFNFunctions.CallPurchPostWithSupressedCommit(PurchaseHeader_LT);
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
        FashionPurchaseInvoice_LP: Page "Purchase Invoice";
        PurchaseList_LP: Page "Purchase List";
        PurchaseCreditMemo_LP: Page "Purchase Credit Memo";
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
        //beterna BL 10.05.2017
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
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        EAN_LT: Record "BET FN EAN";
    begin
        //beterna BL 10.05.2017

        ININVOICHeader_LT.Get(ININVOICLine_PT."Document No.");
        ININVOICHeader_LT.TestField("Document created", false);
        ININVOICLine_PT.TestField("Ignore Line", false);

        if Page.RunModal(0, EAN_LT) = Action::LookupOK then begin
            ININVOICLine_PT.EAN := EAN_LT.Code;
            ININVOICLine_PT.Modify();
        end;
    end;

    procedure UpdateINVOICOnPurchHeaderDelete(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseHeader_LT: Record "Purchase Header";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
    begin
        // beterna SKe 12.08.2019
        // Verknüpfung zu IN INVOIC (Ursprungsbeleg) aufheben.
        // Ursprünglich BEDAV CZ 09.03.16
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
        PurchaseHeader_LT: Record "Purchase Header";
        Currency_LT: Record "Currency";
        ININVOICELineDiscountAmount_L: Decimal;
        ToInvoiceDiscountAmount_L: Decimal;
        InvoiceLineAmount_L: Decimal;
    begin
        // MR CZ 06.07.15 aus OL
        if not (Purchaseline_PT."Document Type" in [Purchaseline_PT."Document Type"::Invoice, Purchaseline_PT."Document Type"::"Credit Memo"]) or (Purchaseline_PT.Type <> Purchaseline_PT.Type::Item) then
            exit;

        PurchaseHeader_LT.Get(Purchaseline_PT."Document Type", Purchaseline_PT."Document No.");
        // BEDAV MR FL 28.08.15...
        if PurchaseHeader_LT."BET FN Source Type" <> Database::"BET FN IN INVOIC Header" then
            exit;
        // ...BEDAV MR FL 28.08.15
        PurchaseHeader_LT.TestStatusOpen();
        Currency_LT.InitRoundingPrecision();
        // In der EK-Rechnung wird NUR das Feld "Menge" verwendet und nicht das Feld "Menge zu fakturieren" (dies nur in der EK-Bestellung)!!!
        Purchaseline_PT."BET FN Diff Qty IN INVOIC" := Purchaseline_PT.Quantity - Purchaseline_PT."BET FN IN INVOICE Quantity";
        // IN INVOICE Beträge ausrechnen...
        ININVOICELineDiscountAmount_L := Round(Round(Purchaseline_PT."BET FN IN INVOICE Quantity" * Purchaseline_PT."BET FN IN INVOICE Dir Ut Cst", Currency_LT."Amount Rounding Precision") * Purchaseline_PT."BET FN IN INVOIC Line DiscPctg" / 100, Currency_LT."Amount Rounding Precision");
        Purchaseline_PT."BET FN IN INVOICE Amount" := Round(Purchaseline_PT."BET FN IN INVOICE Quantity" * Purchaseline_PT."BET FN IN INVOICE Dir Ut Cst", Currency_LT."Amount Rounding Precision") - ININVOICELineDiscountAmount_L;
        // Zu berechnen Beträge ausrechnen...
        ToInvoiceDiscountAmount_L := Purchaseline_PT."Line Discount Amount";
        InvoiceLineAmount_L := Purchaseline_PT."Line Amount";
        // Differenz ausrechnen...
        Purchaseline_PT."BET FN Diff Amt IN INVOIC" := InvoiceLineAmount_L - Purchaseline_PT."BET FN IN INVOICE Amount";

    end;
}