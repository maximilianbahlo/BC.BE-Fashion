/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079464 "BET FN IN PRICAT Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Colour" = ri,
                      tabledata "BET FN Colours Assigned" = ri,
                      tabledata "BET FN EDI Brand Conversion" = ri,
                      tabledata "BET FN EDI Colour Conversion" = rmi,
                      tabledata "BET FN EDI Error Codes Setup" = r,
                      tabledata "BET FN EDI Event Journal" = r,
                      tabledata "BET FN EDI Item Category Con" = ri,
#pragma warning disable AL0432
                      tabledata "BET FN EDI Item Category Conv" = ri,
#pragma warning restore AL0432
                      tabledata "BET FN EDI Partner" = r,
                      tabledata "BET FN EDI Season Conversion" = ri,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN EDI Size Conversion" = ri,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN GLN" = ri,
                      tabledata "BET FN GLN Participants" = ri,
                      tabledata "BET FN IN PRICAT Header" = rmid,
                      tabledata "BET FN IN PRICAT Line" = rmid,
                      tabledata "BET FN Season Colour" = ri,
                      tabledata "BET FN Size Runs Assigned" = ri,
                      tabledata "BET FN Size Runs Total" = r,
                      tabledata "BET FN Vendor Colour" = ri,
                      tabledata "BET FN Vendor Colours Assigned" = ri,
                      tabledata "Country/Region" = r,
                      tabledata "Currency Exchange Rate" = r,
                      tabledata "Customer Price Group" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata "Item" = rm,
                      tabledata "Item Category" = r,
                      tabledata "Item Reference" = ri,
                      tabledata "Item Variant" = r,
                      tabledata "Price List Header" = rm,
                      tabledata "Price List Line" = rm,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Tariff Number" = r,
                      tabledata "Vendor" = r;

    trigger OnRun()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
        RecordVariant: Variant;
    begin
        //ProcessBatchInPricat(INPRICATHeader_LT, false, true);
        BETFNEDISetup.Get();
        BETFNEDISetup.TestField("PRICAT Message Name");

        RecordVariant := BETFNINPRICATHeader;
        BETFNINEDIMessageMgt.Process(BETFNEDISetup."PRICAT Message Name", RecordVariant, false, true, this.HideDialog);
        BETFNINPRICATHeader := RecordVariant;
    end;

    var
        TextInFieldIsNotValidErr: Label 'Text in Field %1 is not valid', Comment = '%1';
        HideDialog: Boolean;

    procedure ImportFromFile2(FileName_P: Text[2048])
    var
        BETFNEDIEventJournal: Record "BET FN EDI Event Journal";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        HeaderCreated_L: Boolean;
        LineIndex_L: Integer;
        NextLineNo: Integer;
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        ImportFromFileTxt: Label 'Import from file';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
        ImportFileList: List of [Text];
        ConstSeparator: Text[1];
        ConstKeyInformation: Text[6];
        ConstKeyLine: Text[6];
        PreviousRecordKey: Text[6];
        RecordKey: Text[6];
        Line: Text;
    begin
        BETFNEDISetup.Get();
        if BETFNEDISetup.Separator = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo(Separator));
        ConstSeparator := BETFNEDISetup.Separator;
        ConstKeyInformation := 'BTEPRI';
        ConstKeyLine := 'PRICAT';

        BETFNEDIMgt.CreateEventJournalEntry(BETFNEDIEventJournal, true);

        BETFNEDIStorage := BETFNEDISetup."Storage Provider";
        ImportFileList := BETFNEDIStorage.ReadFile(FileName_P);

        if ImportFileList.Count() > 0 then begin
            if not this.HideDialog then begin
                Clear(BETFNDialogMgt);
                BETFNDialogMgt.OpenDialog(ImportFileList.Count(), ImportFromFileTxt);
            end;

            repeat
                LineIndex_L := LineIndex_L + 1;
                Line := ImportFileList.Get(LineIndex_L);

                if LineIndex_L = 1 then
                    BETFNEDIMgt.RemoveBOM(Line);

                RecordKey := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(RecordKey));

                if (PreviousRecordKey <> '') and BETFNEDISetup."Check BTE Key Sequence" then
                    if not (((PreviousRecordKey = ConstKeyInformation) and (RecordKey = ConstKeyLine)) or
                       ((PreviousRecordKey = ConstKeyLine) and (RecordKey = ConstKeyLine)))
                    then begin
                        BETFNEDIMgt.FinishEventJournalEntry(BETFNEDIEventJournal, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), "BET FN EDI Ev. Jnl. Doc. Type"::"IN PRICAT");
                        BETFNEDIMgt.RollbackImport(Database::"BET FN IN PRICAT Header", BETFNEDIEventJournal."Event No.");
                        exit;
                    end;
                PreviousRecordKey := RecordKey;

                case RecordKey of
                    ConstKeyInformation:
                        if BETFNEDISetup."Check BTE Key Sequence" or not HeaderCreated_L then begin
                            BETFNINPRICATHeader.Init();
                            BETFNINPRICATHeader."Import Date" := Today();
                            BETFNINPRICATHeader."Import Time" := Time();
                            BETFNINPRICATHeader."File Name" := FileName_P;
                            BETFNINPRICATHeader."Event No." := BETFNEDIEventJournal."Event No.";

                            BETFNINPRICATHeader."Record Key" := RecordKey;
                            BETFNINPRICATHeader."Message Name" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATHeader."Message Name"));
                            BETFNINPRICATHeader."ID Receiver" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATHeader."ID Receiver"));
                            BETFNINPRICATHeader."ID Sender" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATHeader."ID Sender"));
                            BETFNINPRICATHeader.Insert(true);

                            BETFNINPRICATLine.Reset();
                            BETFNINPRICATLine.SetRange("Document No.", BETFNINPRICATHeader."No.");
                            BETFNINPRICATLine.ReadIsolation := BETFNINPRICATLine.ReadIsolation::UpdLock;

                            if BETFNINPRICATLine.FindLast() then
                                NextLineNo := BETFNINPRICATLine."Line No." + 10000
                            else
                                NextLineNo := 10000;

                            HeaderCreated_L := true;
                        end;
                    ConstKeyLine:
                        begin
                            BETFNINPRICATLine.Init();
                            BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
                            BETFNINPRICATLine."Line No." := NextLineNo;
                            NextLineNo := NextLineNo + 10000;

                            BETFNINPRICATLine."Record Key" := RecordKey;
                            BETFNINPRICATLine."Catalog Document No." := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Catalog Document No."));
                            BETFNINPRICATLine."Message Function Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Message Function Code"));
                            BETFNINPRICATLine."Document Date" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Document Date"));
                            BETFNINPRICATLine."GLN Vendor" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."GLN Vendor"));
                            BETFNINPRICATLine."Additional Partner ID Vendor" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Additional Partner ID Vendor"));
                            BETFNINPRICATLine."GLN Customer" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."GLN Customer"));
                            BETFNINPRICATLine."Additional Partner ID Customer" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Additional Partner ID Customer"));
                            BETFNINPRICATLine."Product Group Type Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Product Group Type Code"));
                            BETFNINPRICATLine."Product Group Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Product Group Code"));
                            BETFNINPRICATLine."Product Group Text" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Product Group Text"));
                            BETFNINPRICATLine."Position No." := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Position No."));
                            BETFNINPRICATLine."Action Request Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Action Request Code"));
                            BETFNINPRICATLine."Availability Advice Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Availability Advice Code"));
                            BETFNINPRICATLine.EAN := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.EAN));
                            BETFNINPRICATLine."Vendor Item No." := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Vendor Item No."));
                            BETFNINPRICATLine."Customer Item No." := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Customer Item No."));
                            BETFNINPRICATLine."Size 1" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Size 1"));
                            BETFNINPRICATLine."Size 2" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Size 2"));
                            BETFNINPRICATLine."Colour Description" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Colour Description"));
                            BETFNINPRICATLine."Form-/Model Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Form-/Model Code"));
                            BETFNINPRICATLine."Tariff No." := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Tariff No."));
                            BETFNINPRICATLine."Serial No." := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Serial No."));
                            BETFNINPRICATLine."Vendor Item Description" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Vendor Item Description"));
                            BETFNINPRICATLine."Origin Country Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Origin Country Code"));
                            BETFNINPRICATLine."Starting Date Availability" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Starting Date Availability"));
                            BETFNINPRICATLine."Finish Date Availability" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Finish Date Availability"));
                            BETFNINPRICATLine."Catalog Price Purchase" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Catalog Price Purchase"));
                            BETFNINPRICATLine."Currency Code (Purch.)" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Currency Code (Purch.)"));
                            BETFNINPRICATLine."Suggested Retail Price" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Suggested Retail Price"));
                            BETFNINPRICATLine."Currency Code (Sales)" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Currency Code (Sales)"));
                            BETFNINPRICATLine."Label Price (LCY)" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Label Price (LCY)"));
                            BETFNINPRICATLine."Currency Code (Label)" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Currency Code (Label)"));
                            BETFNINPRICATLine."Minimum Order Quantity" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Minimum Order Quantity"));
                            BETFNINPRICATLine."Maximum Order Quantity" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Maximum Order Quantity"));
                            BETFNINPRICATLine."Measuring Unit of Order Qty." := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Measuring Unit of Order Qty."));
                            BETFNINPRICATLine."No. of Consumer Units" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."No. of Consumer Units"));
                            BETFNINPRICATLine."Packing Type" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Packing Type"));
                            BETFNINPRICATLine."EAN of Substitutes" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."EAN of Substitutes"));
                            BETFNINPRICATLine.Colour := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Colour));
                            BETFNINPRICATLine."Form-/Model Description" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Form-/Model Description"));
                            BETFNINPRICATLine."Product Group Code Vendor" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Product Group Code Vendor"));
                            BETFNINPRICATLine."Product Group Code Customer" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Product Group Code Customer"));
                            BETFNINPRICATLine."Product Group Code DTB" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Product Group Code DTB"));
                            BETFNINPRICATLine."Purchasing Dept. Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Purchasing Dept. Code"));
                            BETFNINPRICATLine."PLU Text" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."PLU Text"));
                            BETFNINPRICATLine."First Possible Order Date" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."First Possible Order Date"));
                            BETFNINPRICATLine."Last Possible Order Date" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Last Possible Order Date"));
                            BETFNINPRICATLine."Earliest Delivery Date" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Earliest Delivery Date"));
                            BETFNINPRICATLine."Latest Delivery Date" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Latest Delivery Date"));
                            BETFNINPRICATLine."Sales Campaign Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Sales Campaign Code"));
                            BETFNINPRICATLine."Sales Campaign Price" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Sales Campaign Price"));
                            BETFNINPRICATLine."First Validity Date (Cmp. Pr.)" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."First Validity Date (Cmp. Pr.)"));
                            BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)"));
                            BETFNINPRICATLine.Season := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Season));
                            BETFNINPRICATLine."Collection Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Collection Code"));
                            BETFNINPRICATLine."Brand/Division" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Brand/Division"));
                            BETFNINPRICATLine.Gender := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Gender));
                            BETFNINPRICATLine."Special Item" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Special Item"));
                            BETFNINPRICATLine."Area Item" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Area Item"));
                            BETFNINPRICATLine.NOS := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.NOS));
                            BETFNINPRICATLine.Consignment := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Consignment));
                            BETFNINPRICATLine."Private Brand" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Private Brand"));
                            BETFNINPRICATLine.Present := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Present));
                            BETFNINPRICATLine.Length := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Length));
                            BETFNINPRICATLine.Width := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Width));
                            BETFNINPRICATLine.Height := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Height));
                            BETFNINPRICATLine."Measuring Unit of Dimensions" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Measuring Unit of Dimensions"));
                            BETFNINPRICATLine."Gross Weight" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Gross Weight"));
                            BETFNINPRICATLine."Net Weight" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Net Weight"));
                            BETFNINPRICATLine."Measuring Unit of Weights" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Measuring Unit of Weights"));
                            BETFNINPRICATLine."Handling Instruction Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Handling Instruction Code"));
                            BETFNINPRICATLine."Handling Instruction Descr." := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Handling Instruction Descr."));
                            BETFNINPRICATLine."Image No." := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Image No."));
                            BETFNINPRICATLine.Material := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Material));
                            BETFNINPRICATLine."Function" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Function"));
                            BETFNINPRICATLine."Care Instruction Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Care Instruction Code"));
                            BETFNINPRICATLine.Design := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Design));
                            BETFNINPRICATLine."Product Group Code BTE" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Product Group Code BTE"));
                            BETFNINPRICATLine."GLN Manufacturer" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."GLN Manufacturer"));
                            BETFNINPRICATLine."Manufacturer Item No." := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Manufacturer Item No."));
                            BETFNINPRICATLine."Manufacturer Colour" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Manufacturer Colour"));
                            BETFNINPRICATLine."Manufacturer Size" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Manufacturer Size"));
                            BETFNINPRICATLine."Manufacturer Purch. Price" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Manufacturer Purch. Price"));
                            BETFNINPRICATLine."Base Price Group" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Base Price Group"));
                            BETFNINPRICATLine."Base Price Group, Descr." := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Base Price Group, Descr."));
                            BETFNINPRICATLine."Rounding rule" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Rounding rule"));
                            BETFNINPRICATLine.Area := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Area));
                            BETFNINPRICATLine.Responsibility := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Responsibility));
                            BETFNINPRICATLine.VAT := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.VAT));
                            BETFNINPRICATLine.Fedas := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine.Fedas));
                            BETFNINPRICATLine."Picture No. 2" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Picture No. 2"));
                            BETFNINPRICATLine."Picture No. 3" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Picture No. 3"));
                            BETFNINPRICATLine."Picture No. 4" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."Picture No. 4"));
                            BETFNINPRICATLine."BTE Season Code" := CopyStr(BETFNEDIMgt.GetNextEDIToken(Line, ConstSeparator), 1, MaxStrLen(BETFNINPRICATLine."BTE Season Code"));

                            BETFNINPRICATLine."Event No." := BETFNINPRICATHeader."Event No.";
#pragma warning disable AL0432
#pragma warning disable AA0139
                            this.
#pragma warning disable AL0432
#pragma warning disable AA0139
                            OnImportFromFileOnBeforeINPRICATLineInsert(BETFNINPRICATLine, Line, ConstSeparator);
#pragma warning restore AL0432
#pragma warning restore AA0139
                            this.
#pragma warning restore AL0432
#pragma warning restore AA0139
                            OnImportFromFileOnBeforeINPRICATLineInsert2(BETFNINPRICATLine, Line, ConstSeparator);
                            BETFNINPRICATLine.Insert();
                        end;
                    else begin
                        BETFNEDIMgt.FinishEventJournalEntry(BETFNEDIEventJournal, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), "BET FN EDI Ev. Jnl. Doc. Type"::"IN PRICAT");
                        BETFNEDIMgt.RollbackImport(Database::"BET FN IN PRICAT Header", BETFNEDIEventJournal."Event No.");
                    end;
                end;
                if not this.HideDialog then
                    BETFNDialogMgt.UpdateDialogToIndexValue(ImportFileList.Count());
            until ImportFileList.Count() = LineIndex_L;

            BETFNEDIMgt.FinishEventJournalEntry(BETFNEDIEventJournal, FileName_P, false, '', "BET FN EDI Ev. Jnl. Doc. Type"::"IN PRICAT");
            if not this.HideDialog then
                BETFNDialogMgt.CloseDialog();
        end else begin
            BETFNEDIMgt.FinishEventJournalEntry(BETFNEDIEventJournal, FileName_P, true, CouldNotBeOpenedErr, "BET FN EDI Ev. Jnl. Doc. Type"::"IN PRICAT");
            Commit();
            exit;
        end;

        Commit();

        BETFNEDIMgt.ArchiveEDIFile(FileName_P);
        BETFNINPRICATHeader."File Name (Archive)" := FileName_P;
        BETFNINPRICATHeader.Modify();

        this.ProcessInPricat(BETFNINPRICATHeader, true, true);
    end;

    procedure BatchCheckInPricat(var INPRICATHeader_PT: Record "BET FN IN PRICAT Header")
    var
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        CheckTxt: Label 'Check: ';
    begin
        //Stapelverarbeitung für mehrere PRICAT-Köpfe

        if INPRICATHeader_PT.FindSet(true) then begin
            if not HideDialog_L then
                BETFNDialogMgt.OpenDialog(INPRICATHeader_PT.Count(), CheckTxt);

            HideDialog_L := HideDialog_L;
            repeat
                if not HideDialog_L then
                    BETFNDialogMgt.UpdateDialog(0);
                this.SetHideDialog(true);

                BETFNINPRICATHeader.Get(INPRICATHeader_PT."No.");
                this.CheckINPRICAT(BETFNINPRICATHeader);

                this.SetHideDialog(HideDialog_L);
            until INPRICATHeader_PT.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    procedure CheckINPRICAT(var BETFNINPRICATHeader: Record "BET FN IN PRICAT Header"): Boolean
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        HasAtLeastOneError: Boolean;
        CheckingDataTxt: Label 'Checking Data';
        ErrorInLineErr: Label 'Error in line %1', Comment = '%1';
        NoLinesFoundErr: Label 'No lines found';
        ErrorText: Text;
    begin
        //Neue Prüffunktion
        BETFNINPRICATHeader."Has Error" := false;
        BETFNINPRICATHeader."Error Text" := '';

        BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN IN PRICAT Header", BETFNINPRICATHeader."No.", 0);
        BETFNEDIErrorCodesSetup.Get();

        BETFNINPRICATLine.Reset();
        BETFNINPRICATLine.SetRange("Document No.", BETFNINPRICATHeader."No.");
        BETFNINPRICATLine.SetRange("No Process", false);
        if BETFNINPRICATLine.FindSet(true) then begin

            if not this.HideDialog then begin
                Clear(BETFNDialogMgt);
                BETFNDialogMgt.OpenDialog(BETFNINPRICATLine.Count(), CheckingDataTxt);
            end;


            // Prüfen, ob Kreditor auf <> Gesperrt ist + auf "Fibu geprüft"
            this.


            // Prüfen, ob Kreditor auf <> Gesperrt ist + auf "Fibu geprüft"
            GetVendorFromGlnVendor(BETFNINPRICATLine);

            if BETFNINPRICATLine."Vendor No." <> '' then begin
                BETFNEDIMgt.CheckVendorBlockedChecked(BETFNINPRICATLine."Vendor No.", ErrorText);
                if ErrorText <> '' then begin
                    BETFNINPRICATHeader."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Header", BETFNINPRICATHeader."No.", 0,
                                                        BETFNEDIErrorCodesSetup."Default Error Code", ErrorText, '');
                    BETFNINPRICATHeader.Modify();
                    exit(not BETFNINPRICATHeader."Has Error");
                end;
            end;

            repeat
                if not this.HideDialog then
                    BETFNDialogMgt.UpdateDialog(0);

                if not this.CheckINPRICATLine(BETFNINPRICATHeader, BETFNINPRICATLine) and not HasAtLeastOneError then begin
                    BETFNINPRICATHeader."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Header", BETFNINPRICATHeader."No.", 0,
                                                        BETFNEDIErrorCodesSetup."Error in Lines", StrSubstNo(ErrorInLineErr, BETFNINPRICATLine."Line No."), '');
                    HasAtLeastOneError := true;
                end;

            until BETFNINPRICATLine.Next() = 0;

            if not this.HideDialog then
                BETFNDialogMgt.CloseDialog();

        end else begin
            BETFNINPRICATHeader."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Header", BETFNINPRICATHeader."No.", 0,
                                                BETFNEDIErrorCodesSetup."Default Error Code", NoLinesFoundErr, '');
        end;


        BETFNINPRICATHeader.Modify();
        exit(not BETFNINPRICATHeader."Has Error");
    end;

    procedure CheckINPRICATLine(var BETFNINPRICATHeader: Record "BET FN IN PRICAT Header"; var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"): Boolean
    var
        ItemReference: Record "Item Reference";
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Item: Record Item;
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        DateBuffer: Date;
        DecimalBuffer: Decimal;
        MasterDataCreationNotAllowedErr: Label 'Master data creation is not allowed.';
        ErrorText: Text;
        IsHandled: Boolean;
        ReturnValue: Boolean;
        SkipVendorFromGlnVendorError: Boolean;
        SkipSetEdiPartnerCode: Boolean;
        SkipCheckEAN: Boolean;
        SkipCheckEanFromOtherVendItemNo: Boolean;
        SkipCheckSalesPrice: Boolean;
        SkipCalcGrossWeightInternal: Boolean;
    begin
        this.OnBeforeCheckINPRICATLine(BETFNINPRICATHeader, BETFNINPRICATLine, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);

        // Prüffunktion Zeile
        BETFNINPRICATLine."Has Error" := false;

        BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.");
        BETFNEDIErrorCodesSetup.Get();
        BETFNEDISetup.Get();

        // 1.) Prüfen, ob PRICAT in aktuellen Mandant zu verarbeiten ist...
        //wenn Verarbeitung verboten, dann dürfen auch keine Konvertierungsdatensätze angelegt werden...
        if not BETFNEDIMgt.CheckProcess(ErrorText, Database::"BET FN IN PRICAT Line") then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", ErrorText, '');

            BETFNINPRICATLine.Modify();
            exit(not BETFNINPRICATLine."Has Error");
        end;

        // 2.) Prüfen, ob Lieferant bestimmt werden kann....
        //Holen der Lieferantennr. aus "GLN Lieferant"...
        //Falls kein Lieferant bestimmmt werden konnte, dann darf die Verarbeitung nicht fortgesetzt werden (wenn keine int. Teilnehmernr.)...
        //Es könnte evtl. Konvertierungsdatensätze geschrieben werden, in denen der Kreditor leer ist...
        Clear(ErrorText);
        ErrorText := this.GetVendorFromGlnVendor(BETFNINPRICATLine);

        if ErrorText <> '' then begin
            SkipVendorFromGlnVendorError := false;
            this.OnBeforeThrowVendorFromGlnVendorError(BETFNINPRICATLine, ErrorText, SkipVendorFromGlnVendorError);
            if not SkipVendorFromGlnVendorError then begin
                BETFNINPRICATLine."Has Error" := true;
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                    BETFNEDIErrorCodesSetup."No Internal Participant", ErrorText, BETFNINPRICATLine.FieldCaption("GLN Vendor"));

                BETFNINPRICATLine.Modify();
                exit(not BETFNINPRICATLine."Has Error");
            end;
        end;

        // 3.) Sollte bei der Pflichtfeldprüfung Fehler auftreten, keine weitere Verarbeitung...
        //Holen des EDI Partner Codes + Pflichtfeldprüfung...
        SkipSetEdiPartnerCode := false;
        this.OnBeforeGetEdiPartnerCode(BETFNINPRICATLine, SkipSetEdiPartnerCode);
        if not SkipSetEdiPartnerCode then
            BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartnerMgt.GetEdiPartnerCode(BETFNINPRICATLine."Vendor No.", 1);

        if this.CheckFields(BETFNINPRICATLine) then begin
            BETFNINPRICATLine.Modify();
            exit(not BETFNINPRICATLine."Has Error");
        end;

        // evtl. erstellen der Konvertierungen
        this.

        // evtl. erstellen der Konvertierungen
        CreateConversions(BETFNINPRICATLine);

        //EAN überprüfen
        SkipCheckEAN := false;
        this.OnBeforeCheckEAN(BETFNINPRICATLine, SkipCheckEAN);
        if not SkipCheckEAN then
            if not BETFNFashionCheckMgt.CheckGTINCode(BETFNINPRICATLine.EAN, false) then begin
                BETFNINPRICATLine."Has Error" := true;
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                    BETFNEDIErrorCodesSetup."EAN not Valid", '', BETFNINPRICATLine.FieldCaption(EAN));
            end;

        BETFNINPRICATLine."EAN (internal)" := BETFNINPRICATLine.EAN;

        //Prüfen, ob PRICAT mit EdiPartnerCode verarbeitet werden darf
        if BETFNINPRICATLine."EDI Partner Code" <> '' then
            if BETFNEDIPartnerMgt.CheckEdiPartnerBlocked(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."EDI Partner Code") then begin
                BETFNINPRICATLine."Has Error" := true;
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                    BETFNEDIErrorCodesSetup."No Process EDI Partner", '', '');
            end;

        BETFNINPRICATLine."Vendor Item No. (internal)" := BETFNINPRICATLine."Vendor Item No.";
        BETFNINPRICATLine."New Vendor Item No." := false;
        BETFNINPRICATLine."EAN existing" := false;

        //Prüfen, ob EAN einer anderen Kred.-Artikelnr. zugeordnet ist
        SkipCheckEanFromOtherVendItemNo := false;
        this.OnBeforeCheckEanFromOtherVendItemNo(BETFNINPRICATLine, SkipCheckEanFromOtherVendItemNo);

        if not SkipCheckEanFromOtherVendItemNo then begin
            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", BETFNINPRICATLine."EAN (internal)");

            if ItemReference.FindFirst() then begin
                BETFNINPRICATLine."EAN existing" := true;

                Item.Get(ItemReference."Item No.");
                if Item."Vendor Item No." <> BETFNINPRICATLine."Vendor Item No. (internal)" then begin
                    BETFNINPRICATLine."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                        BETFNEDIErrorCodesSetup."IN PRICAT EAN Diff. V. Item No", '', BETFNINPRICATLine.FieldCaption("Vendor Item No."));

                    BETFNINPRICATLine."New Vendor Item No." := BETFNINPRICATLine."Vendor Item No. (internal)" <> Item."Vendor Item No.";
                end;

                //int. Artikelnr./Variante merken...
                BETFNINPRICATLine."Item No. (internal)" := ItemReference."Item No.";
                BETFNINPRICATLine."Variant Code (internal)" := ItemReference."Variant Code";

            end else begin
                BETFNINPRICATLine."EAN existing" := false;
                BETFNINPRICATLine."New Vendor Item No." := false;

                //Prüfen ob Stammdatenanlage erlaubt ist...
                if not BETFNEDISetup."Create Master Data" then begin
                    BETFNINPRICATLine."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                        BETFNEDIErrorCodesSetup."Default Error Code", MasterDataCreationNotAllowedErr, '');
                end;

                //int. Artikelnr./Variante zurücksetzen...
                BETFNINPRICATLine."Item No. (internal)" := '';
                BETFNINPRICATLine."Variant Code (internal)" := '';

            end;
        end;

        //Prüfen, ob für gemappte Informationen eine Artikelvariante existiert und ob diese bereits eine EAN hat
        this.CheckEanItemVariantExists(BETFNINPRICATLine);

        //Startdatum für Preise definieren
        DateBuffer := BETFNEDIMgt.ConvertEDIDate(BETFNINPRICATLine."Starting Date Availability");
        if DateBuffer <> 0D then
            BETFNINPRICATLine."Starting Date Price (int.)" := DateBuffer;

        //Überprüfen des EK-Preises
        if Evaluate(DecimalBuffer, BETFNEDIMgt.ConvertEDIPrice(BETFNINPRICATLine."Catalog Price Purchase", 0)) and (DecimalBuffer >= 0) then
            BETFNINPRICATLine."Catalog Price Purchase (int.)" := DecimalBuffer
        else begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."IN PRICAT No Purchase Price", '', BETFNINPRICATLine.FieldCaption("Catalog Price Purchase"));
        end;

        //Überprüfen des VK-Preises
        SkipCheckSalesPrice := false;
        this.OnBeforeCheckSalesPrice(BETFNINPRICATLine, SkipCheckSalesPrice);
        if not SkipCheckSalesPrice then
            if Evaluate(DecimalBuffer, BETFNEDIMgt.ConvertEDIPrice(BETFNINPRICATLine."Suggested Retail Price", 0))
                and ((DecimalBuffer > 0) or (BETFNINPRICATLine."EAN existing" and (DecimalBuffer > 0)))
            then
                BETFNINPRICATLine."Suggested Retail Price (int.)" := DecimalBuffer
            else begin
                BETFNINPRICATLine."Has Error" := true;
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                    BETFNEDIErrorCodesSetup."IN PRICAT No Gr. Sales Price", '', BETFNINPRICATLine.FieldCaption("Suggested Retail Price"));
            end;

        //Überprüfen des Etikettenpreises
        if BETFNINPRICATLine."Label Price (LCY)" <> '' then
            if Evaluate(DecimalBuffer, BETFNEDIMgt.ConvertEDIPrice(BETFNINPRICATLine."Label Price (LCY)", 0)) and (DecimalBuffer >= 0) then
                BETFNINPRICATLine."Label Price (LCY) (internal)" := DecimalBuffer
            else begin
                BETFNINPRICATLine."Has Error" := true;
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                    BETFNEDIErrorCodesSetup."IN PRICAT No Gr. Sales Price", '', BETFNINPRICATLine.FieldCaption("Label Price (LCY)"));
            end;

        //Befüllen der internen Währungscode-Felder EK
        GeneralLedgerSetup.Get();
        if BETFNEDIMgt.GetCurrency(BETFNINPRICATLine."Currency Code (Purch.)") = GeneralLedgerSetup."LCY Code" then
            BETFNINPRICATLine."Currency Code (Purchase)" := ''
        else
            BETFNINPRICATLine."Currency Code (Purchase)" := BETFNEDIMgt.GetCurrency(BETFNINPRICATLine."Currency Code (Purch.)");

        //Befüllen der internen Währungscode-Felder VK
        if BETFNEDIMgt.GetCurrency(BETFNINPRICATLine."Currency Code (Sales)") = GeneralLedgerSetup."LCY Code" then
            BETFNINPRICATLine."Currency Code (Sale)" := ''
        else
            BETFNINPRICATLine."Currency Code (Sale)" := BETFNEDIMgt.GetCurrency(BETFNINPRICATLine."Currency Code (Sales)");


        /*
        //Prüfen ob im EDI Setup gepflegt ist, wie Preise angelegt werden sollen...
        if EDISetup_LT."Create Prices" = EDISetup_LT."Create Prices"::" " then begin
          INPRICATLine_PT."Has Error" := true;
          EDIMgt_LC.CreateAssignedErrorCode(Database::"IN PRICAT Line",INPRICATLine_PT."Document No.",INPRICATLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Default Error Code",StrSubstNo(Text005_L,EDISetup_LT.FieldCaption("Create Prices"),EDISetup_LT.TableCaption()),EDISetup_LT.FieldCaption("Create Prices"));
        end else begin
        
          // ! ToDo
          // muss im Workshop geklärt werden!!
        
        end;
        */

        // Falls Bruttogewicht gefüllt ist dann entsprechend auf interne Informationen übertragen ...
        SkipCalcGrossWeightInternal := false;
        this.OnBeforeCalcGrossWeightInternal(BETFNINPRICATLine, SkipCalcGrossWeightInternal);
        if not SkipCalcGrossWeightInternal then
            if BETFNINPRICATLine."Gross Weight" <> '' then
                this.CalcGrossWeightInternal(BETFNINPRICATLine);

        // Ursprungsland befüllen ... (wird eins zu eins aus der PRICAT übernommen)
        BETFNINPRICATLine."Country of Origin Code (int.)" := this.GetOrginCountryCode(BETFNINPRICATLine, BETFNEDIErrorCodesSetup);

        this.CheckTarrifNo(BETFNINPRICATLine, BETFNEDIErrorCodesSetup);

        DateBuffer := BETFNEDIMgt.ConvertEDIDate(BETFNINPRICATLine."First Possible Order Date");
        if DateBuffer <> 0D then
            BETFNINPRICATLine."First Poss. Order Date (int.)" := DateBuffer;

        DateBuffer := BETFNEDIMgt.ConvertEDIDate(BETFNINPRICATLine."Last Possible Order Date");
        if DateBuffer <> 0D then
            BETFNINPRICATLine."Last Poss. Order Date (int.)" := DateBuffer;

        DateBuffer := BETFNEDIMgt.ConvertEDIDate(BETFNINPRICATLine."Earliest Delivery Date");
        if DateBuffer <> 0D then
            BETFNINPRICATLine."Earliest Delivery Date (int.)" := DateBuffer;

        DateBuffer := BETFNEDIMgt.ConvertEDIDate(BETFNINPRICATLine."Latest Delivery Date");
        if DateBuffer <> 0D then
            BETFNINPRICATLine."Latest Delivery Date (int.)" := DateBuffer;

        this.OnCheckINPRICATLineBeforePRICATLineModify(BETFNINPRICATHeader, BETFNINPRICATLine);
        BETFNINPRICATLine.Modify();
        exit(not BETFNINPRICATLine."Has Error");

    end;

    procedure CheckFields(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"): Boolean
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        HasAtLeastOneError: Boolean;
        FieldIsEmptyErr: Label 'Field %1 is empty.', Comment = '%1: Field name';
        NoEdiPartnerForVendorErr: Label 'No EDI Partner for Vendor %1.', Comment = '%1: Vendor';
        ErrorText: Text;
        ReturnValue: Boolean;
        IsHandled: Boolean;
    begin
        this.OnBeforeCheckFields(BETFNINPRICATLine, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);

        //Pflichtfeldprüfung....

        if BETFNINPRICATLine."EDI Partner Code" = '' then begin
            ErrorText := StrSubstNo(NoEdiPartnerForVendorErr, BETFNINPRICATLine."Vendor No.");
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", ErrorText, BETFNINPRICATLine.FieldCaption("GLN Vendor"));
            exit;
        end;

        BETFNEDIPartner.Get(BETFNINPRICATLine."EDI Partner Code");

        this.OnAfterCheckFieldsEdiPartnerGet(BETFNINPRICATLine, BETFNEDIPartner);

        if BETFNEDIPartner."No Check Fields IN PRICAT" then
            exit;

        BETFNEDIErrorCodesSetup.Get();

        HasAtLeastOneError := false;

        //Prüfen, ob GLN Kreditor gefüllt ist....
        if BETFNINPRICATLine."GLN Vendor" = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption("GLN Vendor")), BETFNINPRICATLine.FieldCaption("GLN Vendor"));
        end;

        // Prüfen, ob GLN Debitor gefüllt ist....
        if BETFNINPRICATLine."GLN Customer" = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption("GLN Customer")), BETFNINPRICATLine.FieldCaption("GLN Customer"));
            HasAtLeastOneError := true;
        end;

        // Prüfen, das EAN gefüllt ist...
        if BETFNINPRICATLine.EAN = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption(EAN)), BETFNINPRICATLine.FieldCaption(EAN));
            HasAtLeastOneError := true;
        end;

        // Prüfen, ob Größe gefüllt ist...
        if BETFNINPRICATLine."Size 1" = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption("Size 1")), BETFNINPRICATLine.FieldCaption("Size 1"));
            HasAtLeastOneError := true;
        end;

        // Prüfen, ob Farbcode gefüllt ist...
        if BETFNINPRICATLine.Colour = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption(Colour)), BETFNINPRICATLine.FieldCaption(Colour));
            HasAtLeastOneError := true;
        end;

        // Prüfen, ob Farbbeschreibung gefüllt ist...
        if BETFNINPRICATLine."Colour Description" = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption("Colour Description")), BETFNINPRICATLine.FieldCaption("Colour Description"));
            HasAtLeastOneError := true;
        end;

        // Prüfen, ob EK-Preis gefüllt ist ...
        if BETFNINPRICATLine."Catalog Price Purchase" = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption("Catalog Price Purchase")), BETFNINPRICATLine.FieldCaption("Catalog Price Purchase"));
            HasAtLeastOneError := true;
        end;

        // Prüfen, ob Währungscode EK gefüllt ist ...
        if BETFNINPRICATLine."Currency Code (Purch.)" = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption("Currency Code (Purch.)")), BETFNINPRICATLine.FieldCaption("Currency Code (Purch.)"));
            HasAtLeastOneError := true;
        end;

        // Prüfen, ob VK-Preis gefüllt ist...
        if BETFNINPRICATLine."Suggested Retail Price" = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption("Suggested Retail Price")), BETFNINPRICATLine.FieldCaption("Suggested Retail Price"));
            HasAtLeastOneError := true;
        end;

        // Prüfen, ob Währungscode VK gefüllt ist ...
        if BETFNINPRICATLine."Currency Code (Sales)" = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption("Currency Code (Sales)")), BETFNINPRICATLine.FieldCaption("Currency Code (Sales)"));
            HasAtLeastOneError := true;
        end;

        // Prüfen, ob Kred.-Artikelnr. gefüllt ist...
        if BETFNINPRICATLine."Vendor Item No." = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption("Vendor Item No.")), BETFNINPRICATLine.FieldCaption("Vendor Item No."));
            HasAtLeastOneError := true;
        end;

        // Prüfen, ob Kred.-Artikelbeschreibung gefüllt ist...
        if BETFNINPRICATLine."Vendor Item Description" = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."IN PRICAT No Vendor Item Descr", '', BETFNINPRICATLine.FieldCaption("Vendor Item Description"));
            HasAtLeastOneError := true;
        end;

        // Prüfen, ob Marke/Dimension gefüllt ist...
        if BETFNINPRICATLine."Brand/Division" = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption("Brand/Division")), BETFNINPRICATLine.FieldCaption("Brand/Division"));
            HasAtLeastOneError := true;
        end;

        // Prüfen, ob Saisonkennzeichen gefüllt ist...
        if BETFNINPRICATLine.Season = '' then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption(Season)), BETFNINPRICATLine.FieldCaption(Season));
            HasAtLeastOneError := true;
        end;

        exit(HasAtLeastOneError);
    end;

    local procedure GetOrginCountryCode(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup"): Code[10]
    var
        CountryRegion: Record "Country/Region";
    begin
        if BETFNINPRICATLine."Origin Country Code" = '' then
            exit('');

        if not Evaluate(BETFNINPRICATLine."Country of Origin Code (int.)", BETFNINPRICATLine."Origin Country Code") then begin
            this.SetCountryError2Pricat(BETFNINPRICATLine, BETFNEDIErrorCodesSetup);
            exit('');
        end;


        CountryRegion.Reset();
        CountryRegion.SetRange("ISO Code", BETFNINPRICATLine."Origin Country Code");
        if CountryRegion.Count <> 1 then begin
            this.SetCountryError2Pricat(BETFNINPRICATLine, BETFNEDIErrorCodesSetup);
            exit('');
        end;

        CountryRegion.FindFirst();
        exit(CountryRegion.Code);
    end;

    local procedure CheckTarrifNo(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup")
    var
        TariffNumber: Record "Tariff Number";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
    begin
        if BETFNINPRICATLine."Tariff No." = '' then
            exit;
        if not TariffNumber.Get(BETFNINPRICATLine."Tariff No.") then begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.", BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(this.TextInFieldIsNotValidErr, BETFNINPRICATLine.FieldCaption("Tariff No.")), BETFNINPRICATLine.FieldCaption("Tariff No."));
        end;

    end;

    procedure GetVendorFromGlnVendor(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"): Text
    var
        BETFNGLN: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        Parameter: Code[10];
        VendorNo: Code[20];
        FieldIsEmptyErr: Label 'Field %1 is empty.', Comment = '%1';
        ErrorText: Text;
    begin
        // Holen der Lieferantennr. aus der "GLN Lieferant"....

        ErrorText := '';

        //Prüfen, ob GLN Kreditor gefüllt ist....
        if BETFNINPRICATLine."GLN Vendor" = '' then begin
            ErrorText := StrSubstNo(FieldIsEmptyErr, BETFNINPRICATLine.FieldCaption("GLN Vendor"));
            exit(ErrorText);
        end;

        Clear(Parameter);
        //Neue Funktion zum holen des Kreditoren
        if (not BETFNEDIMgt.GetInternalParticipantNo4(BETFNINPRICATLine."GLN Vendor", Enum::"BET FN EDI Source Part. Type"::Vendor, VendorNo, ErrorText)) and
           ((BETFNINPRICATLine."Vendor No." <> VendorNo) or (VendorNo = ''))
        then begin
            //Prüfen, ob die GLN bereits in der GLN-Tabelle angelegt ist
            //Wenn nicht, dann anlegen
            if not BETFNGLN.Get(BETFNINPRICATLine."GLN Vendor") then begin
                BETFNGLN.Init();
                BETFNGLN.GLN := BETFNINPRICATLine."GLN Vendor";
                BETFNGLN.Insert();
            end;

            //Prüfen, ob einer leerer Datensatz für diese GLN vom Typ Kreditor existiert
            //Wenn nicht, dann anlegen
            BETFNGLNParticipants.Reset();
            BETFNGLNParticipants.SetRange(GLN, BETFNINPRICATLine."GLN Vendor");
            BETFNGLNParticipants.SetRange("SourceType", BETFNGLNParticipants."SourceType"::Vendor);       //Vendor
            BETFNGLNParticipants.SetRange("Source No.", '');
            if not BETFNGLNParticipants.FindFirst() then begin
                BETFNGLNParticipants.Init();
                BETFNGLNParticipants.GLN := BETFNINPRICATLine."GLN Vendor";
                BETFNGLNParticipants."SourceType" := BETFNGLNParticipants."SourceType"::Vendor;
                BETFNGLNParticipants.Insert(true);
            end;

            BETFNINPRICATLine."Vendor No." := '';

            // ErrorText wird in GLN Findungsfunktion befüllt !! Siehe if Bedingung
            exit(ErrorText);
        end else begin

            // Es sind mehrere Kreditoren dieser GLN zugeordnet
            // ErrorText wird in GLN Findungsfunktion befüllt !! Siehe if Bedingung
            if ErrorText <> '' then
                exit(ErrorText);

            BETFNINPRICATLine."Vendor No." := VendorNo;
            BETFNINPRICATLine.Modify();

        end;

        // Prüfen, ob Kreditor auf <> Gesperrt ist + auf "Fibu geprüft"
        BETFNEDIMgt.CheckVendorBlockedChecked(BETFNINPRICATLine."Vendor No.", ErrorText);
        exit(ErrorText);
    end;

    procedure CreateConversions(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"): Text[250]
    var
        BETFNColour: Record "BET FN Colour";
        BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion";
        BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion";
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
#pragma warning disable AL0432
        BETFNEDIItemCategoryConversion: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        BETFNEDIItemCatConversion: Record "BET FN EDI Item Category Con";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDISizeConversion: Record "BET FN EDI Size Conversion";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        Vendor: Record Vendor;
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        BETFNFeatureKeyManagement: Codeunit "BET FN Feature Key Mgt";
        FieldLengthTooShortErr: Label 'Field length in Vendor Colour table too short.';
        NoEDIPartnerFoundErr: Label 'No EDI Partner found for Vendor %1.', Comment = '%1: Vendor';
        ErrorText: Text[250];
        ReturnValue: Text[250];
        IsHandled: Boolean;
        ApplyColourConversion: Boolean;
        SkipSizeConversionError: Boolean;
    begin
        this.OnBeforeCreateConversions(BETFNINPRICATLine, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);

        //Neue Funktion zur Erstellung von Konvertierungsdatensätzen
        Clear(ErrorText);

        BETFNEDIErrorCodesSetup.Get();
        BETFNEDISetup.Get();

        //Wenn im Mandant keine Stammdaten angelegt werden dürfen, dann auch keine Konvertierungen anlegen!
        if not BETFNEDISetup."Create Master Data" then
            exit(ErrorText);

        Vendor.Get(BETFNINPRICATLine."Vendor No.");
        if not BETFNEDIPartner.Get(BETFNEDIPartnerMgt.GetEdiPartnerCode(Vendor."No.", 1)) then
            Error(NoEDIPartnerFoundErr);

        if BETFNEDIPartner."IN PRICAT no Colour Conversion" then
            if StrLen(BETFNINPRICATLine.Colour) > MaxStrLen(BETFNVendorColour."Vendor Colour Code") then
                Error(FieldLengthTooShortErr);

        if BETFNEDIPartner."IN PRICAT V.-Col. is int. Col." then
            if StrLen(BETFNINPRICATLine.Colour) > MaxStrLen(BETFNVendorColour."Colour Code") then
                Error(FieldLengthTooShortErr);

        ApplyColourConversion := true;
        this.OnBeforeCreateConversionsColourConversation(BETFNINPRICATLine, Vendor, BETFNEDIPartner, ApplyColourConversion, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);

        if ApplyColourConversion then begin
            //Farbkonvertierung
            if not BETFNEDIColourConversion.Get(Vendor."No.", BETFNINPRICATLine.Colour, BETFNINPRICATLine."Colour Description") then begin
                BETFNEDIColourConversion.Init();
                BETFNEDIColourConversion."Vendor No. internal" := Vendor."No.";
                BETFNEDIColourConversion."Vendor Colour" := BETFNINPRICATLine.Colour;
                BETFNEDIColourConversion."Vendor Colour Text" := BETFNINPRICATLine."Colour Description";
                BETFNEDIColourConversion."Creation Date" := WorkDate();
                BETFNEDIColourConversion."EDI Partner Code" := Vendor."BET FN EDI Partner Code";
                this.OnBeforeInsertEDIConversion(BETFNEDIColourConversion, BETFNINPRICATLine);
                BETFNEDIColourConversion.Insert();

                // Ansatzpunkt, dass Kreditorenfarbe = int. Farbcode ist
                this.

                // Ansatzpunkt, dass Kreditorenfarbe = int. Farbcode ist
                OnBeforeCreateColourFromINPRICATLine(BETFNINPRICATLine);
                if BETFNEDIPartner."IN PRICAT V.-Col. is int. Col." then
                    if not BETFNColour.Get(BETFNINPRICATLine.Colour) then begin
                        BETFNColour.Init();
                        BETFNColour.Code := BETFNINPRICATLine.Colour;
                        BETFNColour.Description := BETFNINPRICATLine."Colour Description";
                        BETFNColour.Insert(true);
                    end;

                //Anlage der Kreditorenfarbe bzw. Prüfung, ob bereits vorhanden
                Vendor.TestField("BET FN Unified Vend Colour Lt", true);

                BETFNVendorColour.Reset();
                BETFNVendorColour.SetRange("Vendor No.", BETFNEDIColourConversion."Vendor No. internal");
                BETFNVendorColour.SetRange("Vendor Colour Code", BETFNEDIColourConversion."Vendor Colour");
                if not BETFNVendorColour.FindFirst() then begin
                    Clear(BETFNVendorColour);
                    BETFNVendorColour.Init();
                    BETFNVendorColour."Vendor No." := BETFNEDIColourConversion."Vendor No. internal";
                    BETFNVendorColour."Vendor Colour Code" := BETFNEDIColourConversion."Vendor Colour";
                    BETFNVendorColour."Vendor Colour Description 2" := CopyStr(BETFNEDIColourConversion."Vendor Colour Text", 1, MaxStrLen(BETFNVendorColour."Vendor Colour Description 2"));
                    if BETFNEDIPartner."IN PRICAT V.-Col. is int. Col." then
                        BETFNVendorColour.Validate("Colour Code", BETFNEDIColourConversion."Vendor Colour");
                    BETFNVendorColour.Insert();
                end;

                BETFNEDIColourConversion."Vendor Colour (internal)" := BETFNVendorColour."Vendor Colour Code";
                BETFNEDIColourConversion."Vendor Colour Descr. (int.) 2" := BETFNVendorColour."Vendor Colour Description 2";

                if BETFNEDIPartner."IN PRICAT V.-Col. is int. Col." then
                    BETFNEDIColourConversion."Colour (internal)" := BETFNINPRICATLine.Colour;

                BETFNEDIColourConversion.Modify();

                //Neue Farbkonvertierung angelegt und Fehlertext, da Konvertierung nicht vorhanden
                if (BETFNEDIColourConversion."Colour (internal)" = '') then begin
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                        BETFNEDIErrorCodesSetup."IN PRICAT No Colour Conversion", '', BETFNINPRICATLine.FieldCaption(Colour));
                    BETFNINPRICATLine."Has Error" := true;
                end;

            end else begin

                // Ansatzpunkt, dass Kreditorenfarbe = int. Farbcode ist
                this.

                // Ansatzpunkt, dass Kreditorenfarbe = int. Farbcode ist
                OnBeforeCreateColourFromINPRICATLine(BETFNINPRICATLine);
                if BETFNEDIPartner."IN PRICAT V.-Col. is int. Col." then begin
                    if not BETFNColour.Get(BETFNINPRICATLine.Colour) then begin
                        BETFNColour.Init();
                        BETFNColour.Code := BETFNINPRICATLine.Colour;
                        BETFNColour.Description := BETFNINPRICATLine."Colour Description";
                        BETFNColour.Insert(true);
                    end;
                    BETFNEDIColourConversion."Colour (internal)" := BETFNINPRICATLine.Colour;
                end;

                //Fehlertext, da Konvertierung nicht vorhanden
                if (BETFNEDIColourConversion."Colour (internal)" = '') and
                   not BETFNEDIPartner."IN PRICAT no Colour Conversion"
                then begin
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                        BETFNEDIErrorCodesSetup."IN PRICAT No Colour Conversion", '', BETFNINPRICATLine.FieldCaption(Colour));
                    BETFNINPRICATLine."Has Error" := true;
                end;

            end;

            BETFNINPRICATLine."Vendor Colour (int.)" := BETFNEDIColourConversion."Vendor Colour (internal)";
            BETFNINPRICATLine."Colour (internal)" := BETFNEDIColourConversion."Colour (internal)";
            BETFNINPRICATLine."Colour Description (int.)" := BETFNINPRICATLine."Colour Description";
        end;

        if BETFNFeatureKeyManagement.IsCronusEDIFieldLengthEnabled() then begin
            //Artikelkategoriekonvertierung NEW
            if not BETFNEDIItemCatConversion.Get(Vendor."No.", BETFNINPRICATLine."Product Group Code Vendor",
               BETFNINPRICATLine."Product Group Code BTE", BETFNINPRICATLine."Product Group Code DTB")
            then begin
                BETFNEDIItemCatConversion.Init();
                BETFNEDIItemCatConversion."Vendor No. internal" := Vendor."No.";
                BETFNEDIItemCatConversion."Vendor Item Category Code" := BETFNINPRICATLine."Product Group Code Vendor";
                BETFNEDIItemCatConversion."BTE Item Category Code" := CopyStr(BETFNINPRICATLine."Product Group Code BTE", 1, MaxStrLen(BETFNEDIItemCatConversion."BTE Item Category Code"));
                BETFNEDIItemCatConversion."MODA Item Category Code" := CopyStr(BETFNINPRICATLine."Product Group Code DTB", 1, MaxStrLen(BETFNEDIItemCatConversion."MODA Item Category Code"));
                BETFNEDIItemCatConversion."Creation Date" := WorkDate();
                BETFNEDIItemCatConversion."EDI Partner Code" := Vendor."BET FN EDI Partner Code";
                BETFNEDIItemCatConversion.Insert();

                //Neue Artikelkategoriekonvertierung angelegt und Fehlertext, da keine Konvertierung vorhanden
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                    BETFNEDIErrorCodesSetup."IN PRICAT No Item C Conversion", '', BETFNINPRICATLine.FieldCaption("Item Category (internal)"));
                BETFNINPRICATLine."Has Error" := true;
            end else
                //Fehlertext, da Konvertierung nicht vorhanden
                if BETFNEDIItemCatConversion."Item Category Code" = '' then begin
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                        BETFNEDIErrorCodesSetup."IN PRICAT No Item C Conversion", '', BETFNINPRICATLine.FieldCaption("Item Category (internal)"));
                    BETFNINPRICATLine."Has Error" := true;
                end;

            BETFNINPRICATLine."Item Category (internal)" := BETFNEDIItemCatConversion."Item Category Code"; //New Variant
        end else begin
            //Artikelkategoriekonvertierung OLD
            if not BETFNEDIItemCategoryConversion.Get(Vendor."No.", BETFNINPRICATLine."Product Group Code Vendor",
               BETFNINPRICATLine."Product Group Code BTE", BETFNINPRICATLine."Product Group Code DTB")
            then begin

                BETFNEDIItemCategoryConversion.Init();
                BETFNEDIItemCategoryConversion."Vendor No. internal" := Vendor."No.";
                BETFNEDIItemCategoryConversion."Vendor Item Category Code" := BETFNINPRICATLine."Product Group Code Vendor";
                BETFNEDIItemCategoryConversion."BTE Item Category Code" := CopyStr(BETFNINPRICATLine."Product Group Code BTE", 1, MaxStrLen(BETFNEDIItemCategoryConversion."BTE Item Category Code"));
                BETFNEDIItemCategoryConversion."MODA Item Category Code" := CopyStr(BETFNINPRICATLine."Product Group Code DTB", 1, MaxStrLen(BETFNEDIItemCategoryConversion."MODA Item Category Code"));
                BETFNEDIItemCategoryConversion."Creation Date" := WorkDate();
                BETFNEDIItemCategoryConversion."EDI Partner Code" := Vendor."BET FN EDI Partner Code";
                BETFNEDIItemCategoryConversion.Insert();

                //Neue Artikelkategoriekonvertierung angelegt und Fehlertext, da keine Konvertierung vorhanden
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                    BETFNEDIErrorCodesSetup."IN PRICAT No Item C Conversion", '', BETFNINPRICATLine.FieldCaption("Item Category (internal)"));
                BETFNINPRICATLine."Has Error" := true;

            end else
                //Fehlertext, da Konvertierung nicht vorhanden
                if BETFNEDIItemCategoryConversion."Item Category Code" = '' then begin
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                        BETFNEDIErrorCodesSetup."IN PRICAT No Item C Conversion", '', BETFNINPRICATLine.FieldCaption("Item Category (internal)"));
                    BETFNINPRICATLine."Has Error" := true;
                end;

            BETFNINPRICATLine."Item Category (internal)" := BETFNEDIItemCategoryConversion."Item Category Code"; //New Variant
        end;

        //Größenkonvertierung
        if not BETFNEDISizeConversion.Get(Vendor."No.", BETFNINPRICATLine."Size 1", BETFNINPRICATLine."Size 2",
                                        BETFNINPRICATLine."Product Group Code Vendor", BETFNINPRICATLine."Product Group Code BTE", BETFNINPRICATLine."Product Group Code DTB")
        then begin
            BETFNEDISizeConversion.Init();
            BETFNEDISizeConversion."Vendor No. internal" := Vendor."No.";
            BETFNEDISizeConversion."Vendor Size Run" := BETFNINPRICATLine."Size 1";
            BETFNEDISizeConversion."Vendor Size" := BETFNINPRICATLine."Size 2";
            BETFNEDISizeConversion."Creation Date" := WorkDate();
            BETFNEDISizeConversion."Vendor Item Category Code" := BETFNINPRICATLine."Product Group Code Vendor";
            BETFNEDISizeConversion."BTE Item Category Code" := BETFNINPRICATLine."Product Group Code BTE";
            BETFNEDISizeConversion."MODA Item Category Code" := BETFNINPRICATLine."Product Group Code DTB";
            BETFNEDISizeConversion."EDI Partner Code" := Vendor."BET FN EDI Partner Code";

            if BETFNFeatureKeyManagement.IsCronusEDIFieldLengthEnabled() then
                BETFNEDISizeConversion."Item Category Code" := BETFNEDIItemCatConversion."Item Category Code"
            else
                BETFNEDISizeConversion."Item Category Code" := BETFNEDIItemCategoryConversion."Item Category Code";

            BETFNEDISizeConversion.Insert();

            //Neue Größenkonvertierung angelegt und Fehlertext, da keine Konvertierung vorhanden
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."IN PRICAT No Size Conversion", '', BETFNINPRICATLine.FieldCaption("Size 1"));
            BETFNINPRICATLine."Has Error" := true;

        end else begin
            SkipSizeConversionError := false;

            if BETFNFeatureKeyManagement.IsCronusEDIFieldLengthEnabled() then
                OnBeforeThrowSizeConversionErrorEx(BETFNINPRICATLine, BETFNEDISizeConversion, BETFNEDIItemCatConversion, SkipSizeConversionError);

            if not SkipSizeConversionError then
                //Fehlertext, da Konvertierung nicht vorhanden
                if (BETFNEDISizeConversion."Size Run (internal)" = '') or
                (BETFNEDISizeConversion."Size (internal)" = '')
                then begin
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                        BETFNEDIErrorCodesSetup."IN PRICAT No Size Conversion", '', BETFNINPRICATLine.FieldCaption("Size 1"));
                    BETFNINPRICATLine."Has Error" := true;
                end;
        end;

        if BETFNFeatureKeyManagement.IsCronusEDIFieldLengthEnabled() then
            OnAfterCreateConversionsSizeConversationUpdated(BETFNINPRICATLine, BETFNEDISizeConversion, BETFNEDIItemCatConversion);

        BETFNINPRICATLine."Size Run (internal)" := BETFNEDISizeConversion."Size Run (internal)";
        BETFNINPRICATLine."Size (internal)" := BETFNEDISizeConversion."Size (internal)";

        //Saisonkonvertierung
        if not BETFNEDISeasonConversion.Get(Vendor."No.", BETFNINPRICATLine.Season) then begin
            BETFNEDISeasonConversion.Init();
            BETFNEDISeasonConversion."Vendor No. internal" := Vendor."No.";
            BETFNEDISeasonConversion."Vendor Season" := BETFNINPRICATLine.Season;
            BETFNEDISeasonConversion."Creation Date" := WorkDate();
            BETFNEDISeasonConversion."EDI Partner Code" := Vendor."BET FN EDI Partner Code";
            BETFNEDISeasonConversion.Insert();

            //Neue Saisonkonvertierung angelegt und Fehlertext, da keine Konvertierung vorhanden
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."IN PRICAT No Season Conversion", '', BETFNINPRICATLine.FieldCaption(Season));
            BETFNINPRICATLine."Has Error" := true;

        end else
            //Fehlertext, da keine Konvertierung vorhanden
            if BETFNEDISeasonConversion."Season (internal)" = '' then begin
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                    BETFNEDIErrorCodesSetup."IN PRICAT No Season Conversion", '', BETFNINPRICATLine.FieldCaption(Season));
                BETFNINPRICATLine."Has Error" := true;
            end;


        BETFNINPRICATLine."Season (internal)" := BETFNEDISeasonConversion."Season (internal)";

        //Markenkonvertierung
        if not BETFNEDIBrandConversion.Get(Vendor."No.", BETFNINPRICATLine."Brand/Division") then begin
            BETFNEDIBrandConversion.Init();
            BETFNEDIBrandConversion."Vendor No. internal" := Vendor."No.";
            BETFNEDIBrandConversion."Vendor Brand" := BETFNINPRICATLine."Brand/Division";
            BETFNEDIBrandConversion."Creation Date" := WorkDate();
            BETFNEDIBrandConversion."EDI Partner Code" := Vendor."BET FN EDI Partner Code";
            BETFNEDIBrandConversion.Insert();

            //Neue Markenkonvertierung angelegt und Fehlertext, da keine Konvertierung vorhanden
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."IN PRICAT No Brand Conversion", '', BETFNINPRICATLine.FieldCaption("Brand/Division"));
            BETFNINPRICATLine."Has Error" := true;

        end else
            //Fehlertext, da keine Konvertierung vorhanden
            if BETFNEDIBrandConversion."Brand (internal)" = '' then begin
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                    BETFNEDIErrorCodesSetup."IN PRICAT No Brand Conversion", '', BETFNINPRICATLine.FieldCaption("Brand/Division"));
                BETFNINPRICATLine."Has Error" := true;
            end;


        BETFNINPRICATLine."Brand (internal)" := BETFNEDIBrandConversion."Brand (internal)";

        exit(ErrorText);
    end;

    procedure CalcGrossWeightInternal(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line")
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        DecimalBuffer: Decimal;
    begin
        // Berechnet das interne Gewicht für den Artikel
        BETFNEDIErrorCodesSetup.Get();

        //Überprüfen des Gewichts
        if Evaluate(DecimalBuffer, BETFNEDIMgt.ConvertEDIWeight(BETFNINPRICATLine."Gross Weight")) and (DecimalBuffer >= 0) then
            // Prüfen der Masseinheit des Gewichts ...
            // Wert muss KGM oder leer sein
            case true of
                BETFNINPRICATLine."Measuring Unit of Weights" in ['', 'KGM']:
                    BETFNINPRICATLine."Gross Weight (int.)" := DecimalBuffer;
                BETFNINPRICATLine."Measuring Unit of Weights" in ['GRM']:
                    BETFNINPRICATLine."Gross Weight (int.)" := DecimalBuffer / 1000;
                else begin
                    BETFNINPRICATLine."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                        BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(this.TextInFieldIsNotValidErr, BETFNINPRICATLine.FieldCaption("Measuring Unit of Weights")), BETFNINPRICATLine.FieldCaption("Measuring Unit of Weights"));
                end;
            end
        else begin
            BETFNINPRICATLine."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(this.TextInFieldIsNotValidErr, BETFNINPRICATLine.FieldCaption("Gross Weight")), BETFNINPRICATLine.FieldCaption("Gross Weight"));
        end;
    end;

    procedure CheckEanItemVariantExists(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line") Result: Boolean
    var
        ItemReference: Record "Item Reference";
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeCheckEanItemVariantExists(BETFNINPRICATLine, Result, IsHandled);
        if IsHandled then
            exit(Result);

        BETFNEDIErrorCodesSetup.Get();

        //Prüfen, ob für gemappte Informationen eine Artikelvariante existiert und ob diese bereits eine EAN hat
        if (BETFNINPRICATLine."Size Run (internal)" <> '') and
           (BETFNINPRICATLine."Size (internal)" <> '') and
           (BETFNINPRICATLine."Colour (internal)" <> '') and
           (BETFNINPRICATLine."Vendor No." <> '')
        then begin
            Item.Reset();
            Item.SetCurrentKey("Vendor Item No.", "Vendor No.");
            Item.SetRange("Vendor No.", BETFNINPRICATLine."Vendor No.");
            Item.SetRange("Vendor Item No.", BETFNINPRICATLine."Vendor Item No. (internal)");
            if Item.FindFirst() then begin

                BETFNINPRICATLine."New Item Variant" := false;

                ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                ItemVariant.SetRange("Item No.", Item."No.");
                ItemVariant.SetRange("BET FN Size Run", BETFNINPRICATLine."Size Run (internal)");
                ItemVariant.SetRange("BET FN Size", BETFNINPRICATLine."Size (internal)");
                ItemVariant.SetRange("BET FN Colour", BETFNINPRICATLine."Colour (internal)");

                if ItemVariant.FindFirst() then begin
                    ItemReference.Reset();
                    ItemReference.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure");
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetFilter("Reference No.", '<>%1', BETFNINPRICATLine."EAN (internal)");
                    ItemReference.SetRange("Item No.", Item."No.");
                    ItemReference.SetRange("Variant Code", ItemVariant.Code);

                    if (not ItemReference.IsEmpty()) then begin
                        BETFNINPRICATLine."Item No. (internal)" := ItemVariant."Item No.";
                        BETFNINPRICATLine."Variant Code (internal)" := ItemVariant.Code;
                        BETFNINPRICATLine."Has Error" := true;
                        BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.",
                                                            BETFNEDIErrorCodesSetup."IN PRICAT Item Variant Exist.", '', BETFNINPRICATLine.FieldCaption(EAN));
                        exit(false);
                    end;
                end else
                    BETFNINPRICATLine."New Item Variant" := true;

            end else
                BETFNINPRICATLine."New Item Variant" := true;
        end;

        exit(true);
    end;

    procedure ProcessBatchInPricat(var INPRICATHeader_PT: Record "BET FN IN PRICAT Header"; IgnoreErrorLines_P: Boolean; FileImport_P: Boolean)
    var
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        ProcessInPricatDocumentsLbl: Label 'Process IN PRICAT Documents: ';
    begin
        //Stapelverarbeitung für mehrere PRICAT-Köpfe

        if INPRICATHeader_PT.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(INPRICATHeader_PT.Count(), ProcessInPricatDocumentsLbl);

            HideDialog_L := this.HideDialog;

            repeat
                if not this.HideDialog then
                    BETFNDialogMgt.UpdateDialog(0);

                this.SetHideDialog(true);

                BETFNINPRICATHeader.Get(INPRICATHeader_PT."No.");
                this.ProcessInPricat(BETFNINPRICATHeader, IgnoreErrorLines_P, FileImport_P);

                this.SetHideDialog(HideDialog_L);
            until INPRICATHeader_PT.Next() = 0;

            if not this.HideDialog then
                BETFNDialogMgt.CloseDialog();
        end;
    end;

    procedure ProcessInPricat(var BETFNINPRICATHeader: Record "BET FN IN PRICAT Header"; IgnoreErrorLines: Boolean; FileImport: Boolean)
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        BETFNINPRICATLine2: Record "BET FN IN PRICAT Line";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        ProcessPricatLinesLbl: Label 'Process PRICAT-Lines';
        ErrorText: Text;
    begin
        //Neue Funktion zur Verarbeitung einer IN Pricat
        if not this.CheckINPRICAT(BETFNINPRICATHeader) and
           not IgnoreErrorLines
        then
            exit;

        BETFNEDIErrorCodesSetup.Get();

        BETFNINPRICATLine.Reset();
        BETFNINPRICATLine.SetRange("Document No.", BETFNINPRICATHeader."No.");
        BETFNINPRICATLine.SetRange("Has Error", false);
        BETFNINPRICATLine.SetRange("No Process", false);
        if BETFNINPRICATLine.FindSet(true) then begin

            //Prüfen, ob bei File-Import Pricat automatisch verarbeitet werden darf
            if FileImport then
                if not BETFNEDIPartnerMgt.CheckEdiPartnerAdhocImport(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."EDI Partner Code") then
                    exit;

            if not this.HideDialog then
                BETFNDialogMgt.OpenDialog(BETFNINPRICATLine.Count(), ProcessPricatLinesLbl);
            repeat
                if not this.HideDialog then
                    BETFNDialogMgt.UpdateDialog(5);

                if not this.ProcessInPricatLine(BETFNINPRICATLine, ErrorText, FileImport) then begin
                    BETFNINPRICATLine2.Get(BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.");
                    BETFNINPRICATLine2."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine2."Document No.", BETFNINPRICATLine2."Line No.",
                                                        BETFNEDIErrorCodesSetup."Default Error Code", ErrorText, '');
                    BETFNINPRICATLine2.Modify();
                end;

            until BETFNINPRICATLine.Next() = 0;

            if not this.HideDialog then
                BETFNDialogMgt.CloseDialog();

            this.OnAfterInPricatProcessed(BETFNINPRICATHeader);
        end;

        //Prüfen, ob Beleg keine Zeilen mehr enthält --> Archivieren...
        BETFNINPRICATLine.Reset();
        BETFNINPRICATLine.SetRange("Document No.", BETFNINPRICATHeader."No.");
        if BETFNINPRICATLine.IsEmpty() then
            BETFNINPRICATHeader.Delete(true);
    end;

    procedure ProcessInPricatLine(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var ErrorText: Text; FileImport: Boolean): Boolean
    var
        BETFNINPRICATLine2: Record "BET FN IN PRICAT Line";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        IsHandled: Boolean;
    begin
        Clear(ErrorText);

        // Check for errors on the line...
        if not this.CheckEanItemVariantExists(INPRICATLine_PT) then begin
            INPRICATLine_PT.Modify();
            exit(false);
        end;

        // Processing includes commit!
        if not BETFNEDIMgt.StartEdiProcessMgt(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.", FileImport, this.HideDialog) then begin
            ErrorText := GetLastErrorText();
            exit(false);
        end;

        INPRICATLine_PT.Get(INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.");

        IsHandled := false;
        this.OnProcessInPricatLineOnBeforeDeleteINPRICATLLines3(INPRICATLine_PT, ErrorText, FileImport, IsHandled);
#pragma warning disable AL0432
        this.OnProcessInPricatLineOnBeforeDeleteINPRICATLLines2(BETFNINPRICATLine, ErrorText, FileImport, IsHandled);
#pragma warning restore AL0432
        if not IsHandled then
#pragma warning disable AL0432
            this.
#pragma warning disable AL0432
            OnProcessInPricatLineOnBeforeDeleteINPRICATLLines(BETFNINPRICATLine, IsHandled);
#pragma warning restore AL0432
        if not IsHandled then begin
            BETFNINPRICATLine.Reset();
            BETFNINPRICATLine.SetCurrentKey("EAN (internal)", "GLN Vendor", "GLN Customer");
            BETFNINPRICATLine.SetRange("GLN Customer", INPRICATLine_PT."GLN Customer");
            BETFNINPRICATLine.SetRange("GLN Vendor", INPRICATLine_PT."GLN Vendor");
            BETFNINPRICATLine.SetRange("EAN (internal)", INPRICATLine_PT."EAN (internal)");

            if not BETFNINPRICATLine.FindSet(true) then
                exit(true);

            repeat
                BETFNINPRICATLine2 := BETFNINPRICATLine;

                // the current line has already been adjusted in processing
                if (BETFNINPRICATLine2."Document No." <> INPRICATLine_PT."Document No.") or (BETFNINPRICATLine2."Line No." <> INPRICATLine_PT."Line No.") then begin
                    BETFNINPRICATLine2."Item No. (internal)" := INPRICATLine_PT."Item No. (internal)";
                    BETFNINPRICATLine2."Variant Code (internal)" := INPRICATLine_PT."Variant Code (internal)";
                    BETFNINPRICATLine2."EAN created" := INPRICATLine_PT."EAN created";
                    BETFNINPRICATLine2."EAN Creation Date" := INPRICATLine_PT."EAN Creation Date";
                    BETFNINPRICATLine2."EAN Creation Time" := INPRICATLine_PT."EAN Creation Time";
                    BETFNINPRICATLine2.Modify();
                end;

                BETFNINPRICATLine2.Delete(true);
            until BETFNINPRICATLine.Next() = 0;
        end;

        exit(true);
    end;

    procedure ProcessINPricatLineForItem(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        CodeBuffer: Code[10];
        IsNotValidErr: Label 'is not valid';
        MultipleItemsErr: Label 'There are multiple items for %1 %2 %3 %4.', Comment = '%1 %2 %3 %4';
        IsHandled: Boolean;
    begin

        //Neue Funktion zur Verarbeitung der EDI Journal Line

        if BETFNINPRICATLine."EAN existing" then begin
            //Updatefkt. für Artikel- und zugerordnete Artikelinformationen..
            this.
            //Updatefkt. für Artikel- und zugerordnete Artikelinformationen..
            UpdateItemInformation(BETFNINPRICATLine);
            OnAfterUpdateItemInformation(BETFNINPRICATLine)
        end else begin
            this.OnBeforeProcessInPricatLineForItemCheckCreateMasterData(BETFNINPRICATLine, IsHandled);
            if IsHandled then
                exit;

            //Prüfen, ob Stammdaten angelegt werden dürfen
            BETFNEDISetup.Get();
            if not BETFNEDISetup."Create Master Data" then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("Create Master Data"));

            Item.Reset();
            Item.SetCurrentKey("Vendor Item No.", "Vendor No.");
            Item.SetFilter("Vendor Item No.", '%1', '@' + BETFNINPRICATLine."Vendor Item No. (internal)"); // #30470
            Item.SetRange("Vendor No.", BETFNINPRICATLine."Vendor No.");

            if Item.FindSet() then begin
                if Item.Next() <> 0 then
                    Error(MultipleItemsErr, BETFNINPRICATLine.FieldCaption("Vendor No."), BETFNINPRICATLine."Vendor No.",
                      BETFNINPRICATLine.FieldCaption("Vendor Item No. (internal)"), BETFNINPRICATLine."Vendor Item No. (internal)")
            end else begin
                TempPurchaseLine.Init();
                TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
                if BETFNINPRICATLine."Item No. (internal)" <> '' then
                    TempPurchaseLine."No." := BETFNINPRICATLine."Item No. (internal)";
                TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;

                TempPurchaseLine."Vendor Item No." := BETFNINPRICATLine."Vendor Item No. (internal)";
                TempPurchaseLine.Description := CopyStr(BETFNINPRICATLine."Vendor Item Description", 1, 100);
                TempPurchaseLine."Buy-from Vendor No." := BETFNINPRICATLine."Vendor No.";

                TempPurchaseLine."BET FN Season" := BETFNINPRICATLine."Season (internal)";
                TempPurchaseLine."Direct Unit Cost" := BETFNINPRICATLine."Catalog Price Purchase (int.)";

                CodeBuffer := BETFNEDIMgt.GetCurrency(BETFNINPRICATLine."Currency Code (Purch.)");
                if CodeBuffer = '' then
                    BETFNINPRICATLine.FieldError("Currency Code (Purch.)", IsNotValidErr);

                GeneralLedgerSetup.Get();
                if CodeBuffer <> GeneralLedgerSetup."LCY Code" then
                    TempPurchaseLine."Unit Cost (LCY)" := CurrencyExchangeRate.ExchangeAmtFCYToLCY(WorkDate(), CodeBuffer,
                      BETFNINPRICATLine."Catalog Price Purchase (int.)", CurrencyExchangeRate.ExchangeRate(WorkDate(), CodeBuffer))
                else
                    TempPurchaseLine."Unit Cost (LCY)" := BETFNINPRICATLine."Catalog Price Purchase (int.)";

                TempPurchaseLine."BET FN Gross Sales Price LCY" := BETFNINPRICATLine."Suggested Retail Price (int.)";
                TempPurchaseLine."BET FN Label Price LCY" := BETFNINPRICATLine."Suggested Retail Price (int.)";

                ItemCategory.Get(BETFNINPRICATLine."Item Category (internal)");
                TempPurchaseLine."BET FN Identification Nos Type" := ItemCategory."BET FN Def Ident No Type";
                TempPurchaseLine."Item Category Code" := BETFNINPRICATLine."Item Category (internal)";
                TempPurchaseLine."BET FN Brand" := BETFNINPRICATLine."Brand (internal)";
                TempPurchaseLine."BET FN Division" := ItemCategory."BET FN Division";
                TempPurchaseLine."BET FN Main Waregroup" := ItemCategory."BET FN Main Waregroup";
                TempPurchaseLine."BET FN Label Type" := ItemCategory."BET FN Def Label Type";

                TempPurchaseLine."BET FN Vendor Colour Code" := BETFNINPRICATLine."Vendor Colour (int.)";
                TempPurchaseLine."BET FN Vendor Colour Desc" := BETFNINPRICATLine."Colour Description (int.)";

                TempPurchaseLine."BET FN Colour" := BETFNINPRICATLine."Colour (internal)";
                TempPurchaseLine."BET FN Colour Description" := BETFNINPRICATLine."Colour Description (int.)";
                TempPurchaseLine."BET FN Size Run" := BETFNINPRICATLine."Size Run (internal)";

                Vendor.Get(BETFNINPRICATLine."Vendor No.");
                TempPurchaseLine."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type";

                this.OnBeforeProcessINPricatLineForItemCreateItemFromOrderLine(BETFNINPRICATLine, TempPurchaseLine, Vendor);

                BETFNCreateItemsFromOrder.SetCalledFromEDI(true);
                BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

                Item.Get(TempPurchaseLine."No.");
                Item."BET FN Created From IN PRICAT" := true;

                Item."Gross Weight" := BETFNINPRICATLine."Gross Weight (int.)";
                Item."Net Weight" := BETFNINPRICATLine."Gross Weight (int.)";

                Item."Country/Region of Origin Code" := BETFNINPRICATLine."Country of Origin Code (int.)";
                Item."Tariff No." := BETFNINPRICATLine."Tariff No.";

                Item.Modify();
                this.OnAfterProcessInPricatLineForItemItemModify(BETFNINPRICATLine, Item, Vendor);
            end;

            BETFNINPRICATLine."Item No. (internal)" := Item."No.";

            this.FillAssocTables(BETFNINPRICATLine, Item);
            BETFNINPRICATLine.Modify();

            Item.Get(Item."No.");
            Item.Validate("BET FN Model Status", Item."BET FN Model Status"::Preparation);
            Item.Modify();
            this.OnAfterProcessINPricatLineForItem(BETFNINPRICATLine, Item);
        end;
        this.OnAfterProcessINPricatLineForItem2(BETFNINPRICATLine);
    end;

    procedure FillAssocTables(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; Item: Record Item)
    var
#pragma warning disable AL0432
        BETFNEAN: Record "BET FN EAN";
#pragma warning restore AL0432
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        ItemReference: Record "Item Reference";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned";
        Vendor: Record Vendor;
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
        CodeBuffer: Code[10];
        SkipEanInsert: Boolean;
    begin
        //Neue Funktion für EAN-Anlage
        ItemReference.Init();
        ItemReference."Reference Type" := ItemReference."Reference Type"::"BET FN GTIN";
        ItemReference."Reference Type No." := '';
        ItemReference."Reference No." := BETFNINPRICATLine."EAN (internal)";
        ItemReference."Item No." := Item."No.";

        ItemReference."BET FN Size Run" := BETFNINPRICATLine."Size Run (internal)";
        ItemReference."BET FN Size" := BETFNINPRICATLine."Size (internal)";
        ItemReference."BET FN Colour" := BETFNINPRICATLine."Colour (internal)";
        ItemReference.Description := CopyStr(BETFNINPRICATLine."Vendor Item Description", 1, 30);
        ItemReference."Unit of Measure" := Item."Base Unit of Measure";


        if not BETFNColoursAssigned.Get(Item."No.", BETFNINPRICATLine."Colour (internal)") then begin
            this.OnAfterFillAssocTablesGetColoursAssigned(BETFNINPRICATLine, Item, BETFNColoursAssigned);
            BETFNColoursAssigned.Init();
            BETFNColoursAssigned.Validate("Item No.", Item."No.");
            BETFNColoursAssigned."Colour Code" := BETFNINPRICATLine."Colour (internal)";
            BETFNColoursAssigned."Colour Description" := BETFNINPRICATLine."Colour Description (int.)";
            this.OnBeforeInsertColourAssigned(BETFNINPRICATLine, Item, BETFNColoursAssigned);
            BETFNColoursAssigned.Insert();
        end;
        this.OnAfterInsertColoursAssigned(BETFNINPRICATLine, Item, BETFNColoursAssigned);

        Vendor.Get(BETFNINPRICATLine."Vendor No.");
        Vendor.TestField("BET FN Use Vendor Colours");
        if not BETFNVendorColoursAssigned.Get(BETFNINPRICATLine."Item No. (internal)", BETFNINPRICATLine."Colour (internal)", BETFNINPRICATLine."Vendor No.", BETFNINPRICATLine."Vendor Colour (int.)") then begin
            BETFNVendorColoursAssigned.Init();
            BETFNVendorColoursAssigned."Item No." := BETFNINPRICATLine."Item No. (internal)";
            BETFNVendorColoursAssigned."Colour Code" := BETFNINPRICATLine."Colour (internal)";
            BETFNVendorColoursAssigned."Vendor No." := BETFNINPRICATLine."Vendor No.";
            BETFNVendorColoursAssigned."Vendor Colour Code" := BETFNINPRICATLine."Vendor Colour (int.)";
            BETFNVendorColoursAssigned."Vendor Colour Description" := BETFNINPRICATLine."Colour Description (int.)";
            BETFNVendorColoursAssigned."Colour Description" := BETFNColoursAssigned."Colour Description";
            BETFNVendorColoursAssigned."Statistic Colour Code" := '';
            BETFNVendorColoursAssigned.Insert();
        end;

        this.UpdateItemColourAssignedSeason(BETFNINPRICATLine);

        if not BETFNSizeRunsAssigned.Get(BETFNINPRICATLine."Size Run (internal)", Item."No.") then begin
            BETFNSizeRunsTotal.Get(BETFNINPRICATLine."Size Run (internal)");
            BETFNSizeRunsAssigned.Init();
            BETFNSizeRunsAssigned."Size Run" := BETFNINPRICATLine."Size Run (internal)";
            BETFNSizeRunsAssigned."Item No." := Item."No.";
            BETFNSizeRunsAssigned.Description := BETFNSizeRunsTotal.Description;
            BETFNSizeRunsAssigned.Insert();
        end;

        //es muss unter Umständen erst die Farbe in der Colours Assigned angelegt werden,
        //bevor geprüft werden kann ob die Variante bereits existiert....
        CodeBuffer := BETFNCreateVrntsAndMore.CreateNewVariant(BETFNINPRICATLine."Item No. (internal)", BETFNINPRICATLine."Colour (internal)", BETFNINPRICATLine."Size Run (internal)", BETFNINPRICATLine."Size (internal)");

        ItemReference."Variant Code" := CodeBuffer;

        SkipEanInsert := false;
#pragma warning disable AL0432
        Clear(BETFNEAN);    // only dummy
        this.OnBeforeFillAssocTablesInsertEAN(BETFNINPRICATLine, BETFNEAN, SkipEanInsert);
#pragma warning restore AL0432

        this.OnBeforeFillAssocTablesInsertGTIN(BETFNINPRICATLine, ItemReference, SkipEanInsert);

        if not SkipEanInsert then begin
            ItemReference.Insert(true);
            BETFNINPRICATLine."EAN created" := true;
            BETFNINPRICATLine."EAN Creation Date" := WorkDate();
            BETFNINPRICATLine."EAN Creation Time" := Time();
        end;

        BETFNINPRICATLine."Variant Code (internal)" := ItemReference."Variant Code";

        this.OnAfterCreateVariant(BETFNINPRICATLine);
        //Funktion zur Anlage von VK-Preisen zu implementieren
        this.UpdatePriceTables(BETFNINPRICATLine);
    end;

    procedure UpdateItemColourAssignedSeason(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNSeasonColour: Record "BET FN Season Colour";
        IsHandled: Boolean;
    begin
        //Funktion zur Aktualisierung der Saison auf der Artikelfarbe...
        //Aktualisierung findet nur dann statt, wenn Haken im EDI Setup "Create Master Data" gesetzt ist...
        this.
        //Funktion zur Aktualisierung der Saison auf der Artikelfarbe...
        //Aktualisierung findet nur dann statt, wenn Haken im EDI Setup "Create Master Data" gesetzt ist...
        OnBeforeUpdateItemColourAssignedSeason(BETFNINPRICATLine, IsHandled);
        if IsHandled then
            exit;

        BETFNEDISetup.Get();
        if not BETFNEDISetup."Create Master Data" then
            exit;

        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use Colour Seasons" then
            exit;

        if not BETFNSeasonColour.Get(BETFNINPRICATLine."Item No. (internal)", BETFNINPRICATLine."Colour (internal)", BETFNINPRICATLine."Season (internal)") then begin
            BETFNSeasonColour.Init();
            BETFNSeasonColour."Item No." := BETFNINPRICATLine."Item No. (internal)";
            BETFNSeasonColour."Colour Code" := BETFNINPRICATLine."Colour (internal)";
            BETFNSeasonColour."Season Code" := BETFNINPRICATLine."Season (internal)";
            BETFNSeasonColour.Insert();
        end;
    end;

    procedure UpdatePriceTables(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ItemVariant: Record "Item Variant";
        TempSalesLine: Record "Sales Line" temporary;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNPriceMgt: Codeunit "BET FN Price Mgt";
        SalesPriceCalcFunctions: Codeunit "BET FN Sales Price Calc Funcs";
        Date: Date;
        IsHandled: Boolean;
    begin
        this.OnBeforeUpdatePriceTables(BETFNINPRICATLine, IsHandled);
        if IsHandled then
            exit;
        // Create or update prices

        BETFNEDISetup.Get();
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Retail Price Group" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Retail Price Group"));

        if not BETFNINPRICATLine."New Item Variant" then begin
            // Artikelvariante existiert bereits
            // Preisänderung Verkaufspreis (wird über Price Management abgebildet).
            // Preisänderung Einkaufspreis
            if (BETFNINPRICATLine."Suggested Retail Price (int.)" <> 0) then begin

                if WorkDate() < BETFNINPRICATLine."Starting Date Price (int.)" then
                    Date := BETFNINPRICATLine."Starting Date Price (int.)"
                else
                    Date := WorkDate() + 1;

                // Get Current sales price
                ItemVariant.Get(BETFNINPRICATLine."Item No. (internal)", BETFNINPRICATLine."Variant Code (internal)");
                Clear(SalesPriceCalcFunctions);
                SalesPriceCalcFunctions.GetSalesPrice_FN(TempSalesLine,
                                                      '',
                                                      BETFNINPRICATLine."Item No. (internal)",
                                                      ItemVariant,
                                                    '',
                                                      '',
                                                      '',
                                                      BETFNFashionSetup."Retail Price Group",
                                                      Date);

                // Create price management document if sales price is different
                if TempSalesLine."Unit Price" <> BETFNINPRICATLine."Suggested Retail Price (int.)" then begin

                    Clear(BETFNPriceMgt);
                    BETFNPriceMgt.SetCreatedFromParameter(Database::"BET FN IN PRICAT Header");
                    BETFNPriceMgt.SetReductionDate(BETFNINPRICATLine."Starting Date Price (int.)");
                    BETFNPriceMgt.CreatePriceMgtDoc(BETFNINPRICATLine."Item No. (internal)",
                                                            BETFNINPRICATLine."Variant Code (internal)",
                                                            BETFNINPRICATLine."Suggested Retail Price (int.)",
                                                            Database::"BET FN IN PRICAT Header",
                                                            0,
                                                            BETFNINPRICATLine."Document No.",
                                                            true,
                                                            false);
                end;
            end;
            // // Preisänderung Einkaufspreis
            if BETFNEDISetup."Create Master Data" then
                this.UpdatePurchasePriceV16(BETFNINPRICATLine);
        end else begin
            // Artikelvariante ist neu
            // Anlage von Verkaufspreis
            // Anlage von Einkaufspreis
            if not BETFNEDISetup."Create Master Data" then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("Create Master Data"));

            this.CreateDirectUnitCostForNewVariantV16(BETFNEDISetup,
                     BETFNINPRICATLine."Item No. (internal)",
                     BETFNINPRICATLine."Variant Code (internal)",
                     '',
                     BETFNINPRICATLine."Currency Code (Purchase)",
                     CopyStr(BETFNINPRICATLine."Vendor No.", 1, 10),
                     BETFNINPRICATLine."Starting Date Price (int.)",
                     BETFNINPRICATLine."Catalog Price Purchase (int.)",
                     Enum::"BET FN Price List Source Type"::"IN PRICAT", // BET FN Source Type
                     BETFNINPRICATLine."Document No.", // BET FN Source No
                     BETFNINPRICATLine."Line No.", // BET FN Source Line No
                     BETFNINPRICATLine.SystemId // BET FN Source ID
                     );

            if BETFNFashionSetup."Retail Price Group" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Retail Price Group"));

            IsHandled := false;
            this.OnBeforeCreateSalesPriceForNewVariantV16(BETFNINPRICATLine, IsHandled);
            if not IsHandled then
                this.CreateSalesPriceForNewVariantV16(BETFNEDISetup,
                                                BETFNINPRICATLine."Item No. (internal)",
                                                BETFNINPRICATLine."Variant Code (internal)",
                                                '',
                                                BETFNINPRICATLine."Currency Code (Sale)",
                                                Enum::"Price Source Type"::"Customer Price Group",
                                                BETFNFashionSetup."Retail Price Group",
                                                BETFNINPRICATLine."Starting Date Price (int.)",
                                                BETFNINPRICATLine."Suggested Retail Price (int.)",
                                                BETFNINPRICATLine."Label Price (LCY) (internal)",
                                                Enum::"BET FN Price List Source Type"::"IN PRICAT", // BET FN Source Type
                                                BETFNINPRICATLine."Document No.", // BET FN Source No
                                                BETFNINPRICATLine."Line No.", // BET FN Source Line No
                                                BETFNINPRICATLine.SystemId // BET FN Source ID
                                                );
        end;
    end;

    local procedure UpdatePurchasePriceV16(BETFNINPRICATLine: Record "BET FN IN PRICAT Line")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeUpdatePurchasePrice(BETFNINPRICATLine, IsHandled);
        BETFNEDISetup.Get();

        if not IsHandled then begin
            PriceListLine.Reset();
            PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
            PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
            PriceListLine.SetRange("Source No.", BETFNINPRICATLine."Vendor No.");
            PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
            PriceListLine.SetRange("Asset No.", BETFNINPRICATLine."Item No. (internal)");
            PriceListLine.SetRange("Variant Code", BETFNINPRICATLine."Variant Code (internal)");
            PriceListLine.SetFilter("Starting Date", '%1|<=%2', 0D, BETFNINPRICATLine."Starting Date Price (int.)");
            PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Purchase)");
            PriceListLine.ReadIsolation := PriceListLine.ReadIsolation::UpdLock;

            if PriceListLine.FindLast() then
                // Falls EK-Preis unterschiedlich wird dieser aktualisiert...
                if (PriceListLine."Direct Unit Cost" <> BETFNINPRICATLine."Catalog Price Purchase (int.)") and (BETFNINPRICATLine."Catalog Price Purchase (int.)" > 0) then
                    if BETFNEDISetup."Overwrite Purchase Prices" then begin
                        PriceListLine."Direct Unit Cost" := BETFNINPRICATLine."Catalog Price Purchase (int.)";
                        PriceListLine.Modify();
                    end else
                        if BETFNINPRICATLine."Starting Date Price (int.)" = 0D then begin
                            PriceListLine."Ending Date" := CalcDate('<-1D>', Today());
                            PriceListLine.Modify();
                            PriceListHeader.SetRange(Code, PriceListLine."Price List Code");
                            if PriceListHeader.FindFirst() then
                                this.CreatePurchasePriceListLine(PriceListHeader, BETFNEDISetup, PriceListLine."Asset No.", PriceListLine."Variant Code", PriceListLine."Unit of Measure Code", PriceListLine."Currency Code", PriceListLine."Variant Code", Today(), BETFNINPRICATLine."Catalog Price Purchase (int.)", PriceListLine."BET FN Source Type", PriceListLine."BET FN Source No", PriceListLine."BET FN Source Line No", PriceListLine."BET FN Source ID");
                        end else begin
                            PriceListLine."Ending Date" := CalcDate('<-1D>', BETFNINPRICATLine."Starting Date Price (int.)");
                            PriceListLine.Modify();
                            PriceListHeader.SetRange(Code, PriceListLine."Price List Code");
                            if PriceListHeader.FindFirst() then
                                this.CreatePurchasePriceListLine(PriceListHeader, BETFNEDISetup, PriceListLine."Asset No.", PriceListLine."Variant Code", PriceListLine."Unit of Measure Code", PriceListLine."Currency Code", PriceListLine."Variant Code", BETFNINPRICATLine."Starting Date Price (int.)", BETFNINPRICATLine."Catalog Price Purchase (int.)", PriceListLine."BET FN Source Type", PriceListLine."BET FN Source No", PriceListLine."BET FN Source Line No", PriceListLine."BET FN Source ID");
                        end;
        end;
    end;

    procedure CreateDirectUnitCostForNewVariantV16(BETFNEDISetup: Record "BET FN EDI Setup"; ItemNo: Code[20]; VariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date; PurchPrice: Decimal; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20];
                                                                                                                                                                                                                                                               BETFNSourceLineNo: Integer;
                                                                                                                                                                                                                                                               BETFNSourceId: Guid)
    var
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        IsHandled: Boolean;
    begin
        this.OnBeforeCreateDirectUnitCostForNewVariantV16(BETFNEDISetup, ItemNo, VariantCode, UOM, CurrencyCode, VendorNo, StartingDate, PurchPrice, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId, IsHandled);
        if IsHandled then
            exit;

        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", VendorNo);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", ItemNo);
        PriceListLine.SetRange("Variant Code", VariantCode);
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Currency Code", CurrencyCode);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        if PriceListLine.IsEmpty() then begin
            this.CreatePurchasePriceListHeader(PriceListHeader, BETFNEDISetup, CurrencyCode, VendorNo, StartingDate, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId);
            this.CreatePurchasePriceListLine(PriceListHeader, BETFNEDISetup, ItemNo, VariantCode, UOM, CurrencyCode, VendorNo, StartingDate, PurchPrice, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId);
        end;
    end;

    local procedure CreatePurchasePriceListLine(PriceListHeader: Record "Price List Header"; BETFNEDISetup: Record "BET FN EDI Setup"; ItemNo: Code[20]; VariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date; PurchPrice: Decimal; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20];
                                                                                                                                                                                                                                                                                                         BETFNSourceLineNo: Integer;
                                                                                                                                                                                                                                                                                                         BETFNSourceId: Guid)
    var
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        IsHandled: Boolean;
        NextLineNo: Integer;
    begin
        IsHandled := false;
        this.OnBeforeCreatePurchasePriceListLine(PriceListHeader, BETFNEDISetup, ItemNo, VariantCode, UOM, CurrencyCode, VendorNo, StartingDate, PurchPrice, IsHandled);
        if IsHandled then
            exit;

        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                            NextLineNo, // LineNo = 0
                            PriceListHeader.Code, // PriceListCode
                            PriceListLine."Price Type"::Purchase, // PriceType
                            PriceListLine."Source Type"::Vendor, // SourceType
                            '', // ParentSourceNo
                            VendorNo, // SourceNo
                            PriceListLine."Amount Type"::Price, // AmountType
                            PriceListLine."Asset Type"::Item, // AssetType
                            ItemNo, // AssetNo
                            VariantCode, // VariantCode
                            StartingDate, // StartingDate
                            0D, // EndingDate
                            PurchPrice, // PriceValue
                            0, // DiscountValue
                            PriceListHeader.Status,
                            CurrencyCode, // CurrencyCode
                            UOM, // Unit of Measure Code
                            0, // Suggested Retail Price
                            false, // Price Including VAT
                            BETFNSourceType, // BET FN Source Type
                            BETFNSourceNo, // BET FN Source No
                            BETFNSourceLineNo, // BET FN Source Line No
                            BETFNSourceId // BET FN Source ID
                            );
    end;

    local procedure CreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; BETFNEDISetup: Record "BET FN EDI Setup"; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20];
                                                                                                                                                                                                                                  BETFNSourceLineNo: Integer;
                                                                                                                                                                                                                                  BETFNSourceId: Guid)
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PriceListManagement: Codeunit "Price List Management";
        DefaultPriceListCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
        Description: Text[250];
    begin
        this.OnBeforeCreatePurchasePriceListHeader(PriceListHeader, Description, CurrencyCode, VendorNo, StartingDate);

        case BETFNEDISetup."Purchase Price List Type" of
            BETFNEDISetup."Purchase Price List Type"::"Default Price List":
                begin
                    DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor, true);
                    if not PriceListHeader.Get(DefaultPriceListCode) then
                        Error(PriceListMissingErr)
                end;
            BETFNEDISetup."Purchase Price List Type"::"New Price List":
                BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                            Description,
                                                            Enum::"Price Source Group"::Vendor,
                                                            Enum::"Price Source Type"::Vendor,
                                                            VendorNo,
                                                            Enum::"Price Type"::Purchase,
                                                            CurrencyCode,
                                                            StartingDate,
                                                            0D,
                                                            Enum::"Price Status"::Draft,
                                                            Enum::"Price Amount Type"::Price,
                                                            false,
                                                            BETFNSourceType, // BET FN Source Type
                                                            BETFNSourceNo, // BET FN Source No
                                                            BETFNSourceLineNo, // BET FN Source Line No
                                                            BETFNSourceId, // BET FN Source ID
                                                            false);
            BETFNEDISetup."Purchase Price List Type"::"Existing Price List":
                if not BETFNHelpersPriceCalc.FindPriceListHeader(PriceListHeader,
                                         Enum::"Price Source Group"::Vendor,
                                        Enum::"Price Source Type"::Vendor,
                                        VendorNo,
                                        Enum::"Price Type"::Purchase,
                                        CurrencyCode,
                                        StartingDate,
                                        0D,
                                        Enum::"Price Status"::Draft,
                                        Enum::"Price Amount Type"::Price
                                        )
                then
                    BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                Description,
                                                                Enum::"Price Source Group"::Vendor,
                                                                Enum::"Price Source Type"::Vendor,
                                                                VendorNo,
                                                                Enum::"Price Type"::Purchase,
                                                                CurrencyCode,
                                                                StartingDate,
                                                                0D,
                                                                Enum::"Price Status"::Draft,
                                                                Enum::"Price Amount Type"::Price,
                                                                false,
                                                                BETFNSourceType, // BET FN Source Type
                                                                BETFNSourceNo, // BET FN Source No
                                                                BETFNSourceLineNo, // BET FN Source Line No
                                                                BETFNSourceId, // BET FN Source ID
                                                                false);
            else
                this.OnCreatePurchasePriceListHeaderPriceListType(PriceListHeader, Description, CurrencyCode, VendorNo, StartingDate);
        end;

        this.OnAfterCreatePurchasePriceListHeader(PriceListHeader, CurrencyCode, VendorNo, StartingDate);
        PriceListHeader.Modify();
    end;

    procedure CreateSalesPriceForNewVariantV16(BETFNEDISetup: Record "BET FN EDI Setup"; ItemNo: Code[20]; VariantCode: Code[10]; UOMCode: Code[10]; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                  StartingDate: Date;
                                                                                                                                                                                                  GrSalesPrice: Decimal;
                                                                                                                                                                                                  SuggestedRetailPrice: Decimal;
                                                                                                                                                                                                  BETFNSourceType: Enum "BET FN Price List Source Type";
                                                                                                                                                                                                  BETFNSourceNo: Code[20];
                                                                                                                                                                                                  BETFNSourceLineNo: Integer;
                                                                                                                                                                                                  BETFNSourceId: Guid)
    var
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceSourceType);
        PriceListLine.SetRange("Source No.", SourceNo);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", ItemNo);
        PriceListLine.SetRange("Variant Code", VariantCode);
        PriceListLine.SetRange("Starting Date", StartingDate);
        PriceListLine.SetRange("Currency Code", CurrencyCode);
        PriceListLine.SetFilter("Unit of Measure Code", '%1|%2', '', UOMCode);
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        if PriceListLine.IsEmpty() then begin
            this.CreateSalesPriceListHeader(PriceListHeader, BETFNEDISetup, CurrencyCode, PriceSourceType, SourceNo, StartingDate, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId);
            this.CreateSalesPriceListLine(PriceListHeader, ItemNo, VariantCode, UOMCode, CurrencyCode, PriceSourceType, SourceNo, StartingDate, GrSalesPrice, SuggestedRetailPrice, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId);
        end;
    end;

    local procedure CreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; BETFNEDISetup: Record "BET FN EDI Setup"; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                       StartingDate: Date;
                                                                                                                                                                                       BETFNSourceType: Enum "BET FN Price List Source Type";
                                                                                                                                                                                       BETFNSourceNo: Code[20];
                                                                                                                                                                                       BETFNSourceLineNo: Integer;
                                                                                                                                                                                       BETFNSourceId: Guid)
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PriceListManagement: Codeunit "Price List Management";
        DefaultPriceListCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
        Description: Text[250];
    begin
        this.OnBeforeCreateSalesPriceListHeader(PriceListHeader, Description, BETFNEDISetup, CurrencyCode, PriceSourceType, SourceNo, StartingDate);

        case BETFNEDISetup."Sales Price List Type" of
            BETFNEDISetup."Sales Price List Type"::"Default Price List":
                begin
                    DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(PriceListHeader."Price Type"::Sale, PriceListHeader."Source Group"::Customer, true);
                    if not PriceListHeader.Get(DefaultPriceListCode) then
                        Error(PriceListMissingErr)
                end;
            BETFNEDISetup."Sales Price List Type"::"New Price List":
                BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                            Description,
                                                            Enum::"Price Source Group"::Customer,
                                                            PriceSourceType,
                                                            SourceNo,
                                                            Enum::"Price Type"::Sale,
                                                            CurrencyCode,
                                                            StartingDate,
                                                            0D,
                                                            Enum::"Price Status"::Draft,
                                                            Enum::"Price Amount Type"::Price,
                                                            false,
                                                            BETFNSourceType, // BET FN Source Type
                                                            BETFNSourceNo, // BET FN Source No
                                                            BETFNSourceLineNo, // BET FN Source Line No
                                                            BETFNSourceId, // BET FN Source ID
                                                            false);
            BETFNEDISetup."Sales Price List Type"::"Existing Price List":
                if not BETFNHelpersPriceCalc.FindPriceListHeader(PriceListHeader,
                                        Enum::"Price Source Group"::Customer,
                                        PriceSourceType,
                                        SourceNo,
                                        Enum::"Price Type"::Sale,
                                        CurrencyCode, // always LCY
                                        StartingDate,
                                        0D,
                                        Enum::"Price Status"::Draft,
                                        Enum::"Price Amount Type"::Price
                                        )
                then
                    BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                Description,
                                                                Enum::"Price Source Group"::Customer,
                                                                PriceSourceType,
                                                                SourceNo,
                                                                Enum::"Price Type"::Sale,
                                                                CurrencyCode, // always LCY
                                                                StartingDate,
                                                                0D,
                                                                Enum::"Price Status"::Draft,
                                                                Enum::"Price Amount Type"::Price,
                                                                false,
                                                                BETFNSourceType, // BET FN Source Type
                                                                BETFNSourceNo, // BET FN Source No
                                                                BETFNSourceLineNo, // BET FN Source Line No
                                                                BETFNSourceId, // BET FN Source ID
                                                                false);
            else
                this.OnCreateSalesPriceListHeaderPriceListType(PriceListHeader, Description, BETFNEDISetup, CurrencyCode, PriceSourceType, SourceNo, StartingDate);
        end;

        this.OnAfterCreateSalesPriceListHeader(PriceListHeader, BETFNEDISetup, CurrencyCode, PriceSourceType, SourceNo, StartingDate);
    end;

    local procedure CreateSalesPriceListLine(PriceListHeader: Record "Price List Header"; ItemNo: Code[20]; VariantCode: Code[10]; UOMCode: Code[10]; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                   StartingDate: Date;
                                                                                                                                                                                                   GrSalesPrice: Decimal;
                                                                                                                                                                                                   SuggestedRetailPrice: Decimal;
                                                                                                                                                                                                   BETFNSourceType: Enum "BET FN Price List Source Type";
                                                                                                                                                                                                   BETFNSourceNo: Code[20];
                                                                                                                                                                                                   BETFNSourceLineNo: Integer;
                                                                                                                                                                                                   BETFNSourceId: Guid)
    var
        CustomerPriceGroup: Record "Customer Price Group";
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        IsHandled: Boolean;
        NextLineNo: Integer;
    begin
        IsHandled := false;
        this.OnBeforeCreateSalesPriceListLine(PriceListHeader, ItemNo, VariantCode, UOMCode, CurrencyCode, PriceSourceType, SourceNo, StartingDate, GrSalesPrice, SuggestedRetailPrice, IsHandled);
        if IsHandled then
            exit;

        // use gross sales price if suggested retail price is zero
        if SuggestedRetailPrice <= 0 then
            SuggestedRetailPrice := GrSalesPrice;

        if CustomerPriceGroup.Get(SourceNo) then;       // Init!

        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                                    NextLineNo, // LineNo = 0
                                    PriceListHeader.Code, // PriceListCode
                                    PriceListLine."Price Type"::Sale, // PriceType
                                    PriceSourceType, // SourceType
                                    '', // ParentSourceNo
                                    SourceNo, // SourceNo
                                    PriceListLine."Amount Type"::Price, // AmountType
                                    PriceListLine."Asset Type"::Item, // AssetType
                                    ItemNo, // AssetNo
                                    VariantCode, // VariantCode
                                    StartingDate, // StartingDate
                                    0D, // EndingDate
                                    GrSalesPrice, // PriceValue
                                    0, // DiscountValue
                                    PriceListHeader.Status,
                                    CurrencyCode, // CurrencyCode
                                    UOMCode, // Unit of Measure Code
                                    SuggestedRetailPrice, // Suggested Retail Price
                                    CustomerPriceGroup."Price Includes VAT", // Price Including VAT
                                    BETFNSourceType, // BET FN Source Type
                                    BETFNSourceNo, // BET FN Source No
                                    BETFNSourceLineNo, // BET FN Source Line No
                                    BETFNSourceId // BET FN Source ID
                                    ); // Suggested Retail Price
    end;

    local procedure SetCountryError2Pricat(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup")
    var
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
    begin
        BETFNINPRICATLine."Has Error" := true;
        BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine."Document No.", BETFNINPRICATLine."Line No.", BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(this.TextInFieldIsNotValidErr, BETFNINPRICATLine.FieldCaption("Origin Country Code")), BETFNINPRICATLine.FieldCaption("Origin Country Code"));
    end;

    procedure UpdateItemInformation(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        Item: Record Item;
    begin
        //Aktualisiert Artikelinformation und zugeordnete Artikelinformationen...
        BETFNEDISetup.Get();

        //Funktion zur Anlage/Aktualisierung von Preisen
        this.

        //Funktion zur Anlage/Aktualisierung von Preisen
        UpdatePriceTables(BETFNINPRICATLine);

        if BETFNEDISetup."Create Master Data" then begin

            // Funktion zur aktualisierung der Saison + NOS auf Artikelfarbe
            this.

            // Funktion zur aktualisierung der Saison + NOS auf Artikelfarbe
            UpdateItemColourAssignedSeason(BETFNINPRICATLine);

            //Aktualisierung der Artikeldimensionen...
            Item.Get(BETFNINPRICATLine."Item No. (internal)");

            Item.Validate("BET FN Model Status", Item."BET FN Model Status"::Preparation);

            Item.Modify();

        end;
    end;

    [Obsolete('#32318 Pending removal - procedur is useless ', '24.2')]
    procedure ArchiveInPRICAT(INPRICATHeader_PT: Record "BET FN IN PRICAT Header")
    var
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        ConfirmManagement: Codeunit "Confirm Management";
        ArchivePricatDocumentQst: Label 'Do you want to archive PRICAT Document %1?', Comment = '%1';
    begin
#pragma warning disable AA0181 
#pragma warning disable AA0175
        //Funktion zum archivieren eines IN PRICAT Belegs...
        INPRICATHeader_LT.Reset();
        INPRICATHeader_LT.SetRange("No.", INPRICATHeader_PT."No.");
        if INPRICATHeader_LT.FindSet(true) then
            if ConfirmManagement.GetResponse(StrSubstNo(ArchivePricatDocumentQst, INPRICATHeader_LT."No."), false) then begin
                //1. Setzen des Manuellen archivieren Kennzeichens auf den Zeilen..
                INPRICATLine_LT.Reset();
                INPRICATLine_LT.SetRange("Document No.", INPRICATHeader_LT."No.");
                if not INPRICATLine_LT.IsEmpty() then
                    //2. Archivieren des kompletten Beleges...
                    INPRICATHeader_LT.FindSet(true);//TODO GVO - das kann nicht richtig sein!!! - da fehlt doch der Teil zum Archivieren?
            end;
#pragma warning restore AA0181
#pragma warning restore AA0175
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        this.HideDialog := HideDialog_P;
    end;

    procedure SetIgnoreLine(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; SetIgnore_P: Boolean)
    begin
        if INPRICATLine_PT.FindSet(true) then
            repeat
                INPRICATLine_PT.TestField("EAN created", false);
                INPRICATLine_PT."No Process" := SetIgnore_P;
                INPRICATLine_PT.Modify();
            until INPRICATLine_PT.Next() = 0;
    end;

    procedure UpdateEAN(var INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    var
        ItemReference: Record "Item Reference";
    begin
        INPRICATLine_PT.TestField("EAN created", false);
        INPRICATLine_PT.TestField("No Process", false);

        ItemReference.Reset();
        ItemReference.FilterGroup(2);
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FilterGroup(0);

        if Page.RunModal(0, ItemReference) = Action::LookupOK then begin
            INPRICATLine_PT.EAN := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(INPRICATLine_PT.EAN));
            INPRICATLine_PT.Modify();
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; var Description: Text[250]; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchasePriceListHeaderPriceListType(var PriceListHeader: Record "Price List Header"; Description: Text[250]; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePurchasePriceListLine(PriceListHeader: Record "Price List Header"; BETFNEDISetup: Record "BET FN EDI Setup"; ItemNo: Code[20]; VariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date; PurchPrice: Decimal; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; var Description: Text[250]; BETFNEDISetup: Record "BET FN EDI Setup"; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                                           StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesPriceListHeaderPriceListType(var PriceListHeader: Record "Price List Header"; Description: Text[250]; BETFNEDISetup: Record "BET FN EDI Setup"; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                                              StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; BETFNEDISetup: Record "BET FN EDI Setup"; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                              StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListLine(PriceListHeader: Record "Price List Header"; ItemNo: Code[20]; VariantCode: Code[10]; UOMCode: Code[10]; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                           StartingDate: Date;
                                                                                                                                                                                                           GrSalesPrice: Decimal;
                                                                                                                                                                                                           SuggestedRetailPrice: Decimal; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessINPricatLineForItem(var INPRICATLine: Record "BET FN IN PRICAT Line"; var Item: Record Item);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertColoursAssigned(var INPRICATLine: Record "BET FN IN PRICAT Line"; Item: Record Item; var BETFNColoursAssigned: Record "BET FN Colours Assigned");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateVariant(var INPRICATLine: Record "BET FN IN PRICAT Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdatePurchasePrice(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInPricatProcessed(var BETFNINPRICATHeader: Record "BET FN IN PRICAT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertColourAssigned(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; Item_PT: Record Item; var ColoursAssigned_LT: Record "BET FN Colours Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateItemInformation(var INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateColourFromINPRICATLine(var INPRICATLine: Record "BET FN IN PRICAT Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceForNewVariantV16(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertEDIConversion(var EDIColourConversion_LT: Record "BET FN EDI Colour Conversion"; var INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateDirectUnitCostForNewVariantV16(BETFNEDISetup: Record "BET FN EDI Setup"; ItemNo: Code[20]; VariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date; PurchPrice: Decimal; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20];
                                                                                                                                                                                                                                                                             BETFNSourceLineNo: Integer;
                                                                                                                                                                                                                                                                             BETFNSourceId: Guid; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32318 Pending removal - Length of Parameter Line 1024->inf. ==> replaced by event OnImportFromFileOnBeforeINPRICATLineInsert2', '24.2')]
    local procedure OnImportFromFileOnBeforeINPRICATLineInsert(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; Line: Text[1024]; ConstSeparator: Text[1])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnImportFromFileOnBeforeINPRICATLineInsert2(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; Line: Text; ConstSeparator: Text[1])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckINPRICATLineBeforePRICATLineModify(var BETFNINPRICATHeader: Record "BET FN IN PRICAT Header"; var BETFNINPRICATLine: Record "BET FN IN PRICAT Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEanItemVariantExists(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#33803 Pending removal - Replaced by procedure OnProcessInPricatLineOnBeforeDeleteINPRICATLLines2', '24.4')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInPricatLineOnBeforeDeleteINPRICATLLines(BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckINPRICATLine(var INPRICATHeader_PT: Record "BET FN IN PRICAT Header"; var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckFields(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckFieldsEdiPartnerGet(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var EDIPartner_LT: Record "BET FN EDI Partner")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateConversions(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var ReturnValue: Text[250]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateConversionsColourConversation(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; Vendor_LT: Record Vendor; EDIPartner_LT: Record "BET FN EDI Partner"; var ApplyColourConversion: Boolean; var ReturnValue: Text[250]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateConversionsSizeConversationUpdated(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var EDISizeConversion_LT: Record "BET FN EDI Size Conversion"; EDIItemCatConversion_LT: Record "BET FN EDI Item Category Con")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessInPricatLineForItemCheckCreateMasterData(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessInPricatLineForItemItemModify(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var Item_LT: Record Item; Vendor_LT: Record Vendor)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessINPricatLineForItem2(var INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillAssocTablesGetColoursAssigned(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; Item_PT: Record Item; var ColoursAssigned_LT: Record "BET FN Colours Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Event obsoleted, not used', '25.1')]
    local procedure OnAfterFillAssocTablesCreateNewVariant(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; ItemNo: Code[20]; VariantCode: Code[10])
    begin
    end;

#pragma warning disable AL0432
    [Obsolete('#38558: replaced by OnBeforeFillAssocTablesInsertGTIN, move to the new event immediately', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillAssocTablesInsertEAN(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; EAN_PT: Record "BET FN EAN"; var SkipEanInsert: Boolean)
    begin
    end;
#pragma warning restore AL0432

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillAssocTablesInsertGTIN(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; var ItemReference: Record "Item Reference"; var SkipGTINInsert: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateItemColourAssignedSeason(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdatePriceTables(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInPricatLineOnBeforeDeleteINPRICATLLines3(INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var ErrorText_P: Text; FileImport_P: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#33803 Pending removal - Replaced by procedure OnProcessInPricatLineOnBeforeDeleteINPRICATLLines3', '25.3')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInPricatLineOnBeforeDeleteINPRICATLLines2(INPRICATLine_LT: Record "BET FN IN PRICAT Line"; var ErrorText_P: Text; FileImport_P: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessINPricatLineForItemCreateItemFromOrderLine(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var TempPurchaseLine_LTT: Record "Purchase Line" temporary; Vendor_LT: Record Vendor)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeThrowVendorFromGlnVendorError(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var ErrorText_L: Text; var SkipVendorFromGlnVendorError: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetEdiPartnerCode(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var SkipSetEdiPartnerCode: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEAN(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var SkipCheckEAN: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEanFromOtherVendItemNo(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var SkipCheckEanFromOtherVendItemNo: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckSalesPrice(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var SkipCheckSalesPrice: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcGrossWeightInternal(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var SkipCalcGrossWeightInternal: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeThrowSizeConversionErrorEx(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; BETFNEDISizeConversion: Record "BET FN EDI Size Conversion"; BETFNEDIItemCategoryCon: Record "BET FN EDI Item Category Con"; var SkipSizeConversionError: Boolean);
    begin
    end;
}