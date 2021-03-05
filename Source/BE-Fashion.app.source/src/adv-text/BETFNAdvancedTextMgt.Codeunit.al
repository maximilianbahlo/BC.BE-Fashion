/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
codeunit 5232600 "BET FN Advanced Text Mgt"
{
    // BEDAV TJ 20.06.13 Weiterentwicklung Textbausteine NAV-Standard
    // BEDAV DAN 22.11.16 In Funktion IsAdvancedTextInFilter die Filter der Einkaufsdokumente passend gesetzt

    var
        OptionValueCaption_G: array[4] of Text;

    [Scope('OnPrem')]
    procedure EditAdvancedText(RecRef_PRR: RecordRef; DocumentColumnsVisible_P: Boolean)
    var
        AdvancedTextMgt_LP: Page "BET FN Advanced Text Mgt";
    begin
        AdvancedTextMgt_LP.EditFashionExtendedText(RecRef_PRR);
        AdvancedTextMgt_LP.SetParameters(DocumentColumnsVisible_P);
        AdvancedTextMgt_LP.ManageColumns(RecRef_PRR);
        AdvancedTextMgt_LP.Run();
    end;

    [Scope('OnPrem')]
    procedure InsertAdvancedTexts(DstRecRef_PRR: RecordRef; Unconditionally_P: Boolean; FieldNo_P: Integer; DeleteManuallyTexts_P: Boolean)
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        GLAccount_LT: Record "G/L Account";
        Item_LT: Record Item;
        Resource_LT: Record Resource;
        SrcRecRef_LRR: RecordRef;
        AutoText_L: Boolean;
        Date_L: Date;
        LanguageCode_L: Code[10];
    begin
        AutoText_L := false;

        if not Unconditionally_P then
            AutoText_L := true;

        case DstRecRef_PRR.Number() of
            37:
                begin
                    DstRecRef_PRR.SetTable(SalesLine_LT);
                    case FieldNo_P of
                        SalesLine_LT.FieldNo("No."):      //No.
                            begin
                                if SalesLine_LT."No." <> '' then begin
                                    case SalesLine_LT.Type of
                                        SalesLine_LT.Type::"G/L Account":
                                            begin
                                                GLAccount_LT.Get(SalesLine_LT."No.");
                                                SrcRecRef_LRR.GetTable(GLAccount_LT);
                                                if Unconditionally_P then
                                                    AutoText_L := GLAccount_LT."Automatic Ext. Texts";
                                            end;
                                        SalesLine_LT.Type::Item:
                                            begin
                                                Item_LT.Get(SalesLine_LT."No.");
                                                SrcRecRef_LRR.GetTable(Item_LT);
                                                if Unconditionally_P then
                                                    AutoText_L := Item_LT."Automatic Ext. Texts";
                                            end;
                                        SalesLine_LT.Type::Resource:
                                            begin
                                                Resource_LT.Get(SalesLine_LT."No.");
                                                SrcRecRef_LRR.GetTable(Resource_LT);
                                                if Unconditionally_P then
                                                    AutoText_L := Resource_LT."Automatic Ext. Texts";
                                            end;
                                    end;
                                end;
                            end;
                    end;
                    SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");
                    Date_L := SalesHeader_LT."Document Date";
                    LanguageCode_L := SalesHeader_LT."Language Code";
                end;
            39:
                begin
                    DstRecRef_PRR.SetTable(PurchaseLine_LT);
                    case FieldNo_P of
                        PurchaseLine_LT.FieldNo("No."):      //No.
                            begin
                                if PurchaseLine_LT."No." <> '' then begin
                                    case PurchaseLine_LT.Type of
                                        PurchaseLine_LT.Type::"G/L Account":
                                            begin
                                                GLAccount_LT.Get(PurchaseLine_LT."No.");
                                                SrcRecRef_LRR.GetTable(GLAccount_LT);
                                                if Unconditionally_P then
                                                    AutoText_L := GLAccount_LT."Automatic Ext. Texts";
                                            end;
                                        PurchaseLine_LT.Type::Item:
                                            begin
                                                Item_LT.Get(PurchaseLine_LT."No.");
                                                SrcRecRef_LRR.GetTable(Item_LT);
                                                if Unconditionally_P then
                                                    AutoText_L := Item_LT."Automatic Ext. Texts";
                                            end;
                                    end;
                                end;
                            end;
                    end;
                    PurchaseHeader_LT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.");
                    Date_L := PurchaseHeader_LT."Document Date";
                    LanguageCode_L := PurchaseHeader_LT."Language Code";
                end else
                        AutoText_L := false;
        end;

        if AutoText_L then
            AttachAdvancedText(SrcRecRef_LRR, DstRecRef_PRR, Date_L, LanguageCode_L, Unconditionally_P, DeleteManuallyTexts_P);
    end;

    [Scope('OnPrem')]
    procedure AttachAdvancedText(SrcRecRef_PRR: RecordRef; DstRecRef_PRR: RecordRef; Date_P: Date; LanguageCode_P: Code[10]; Unconditionally_P: Boolean; DeleteManuallyTexts_P: Boolean)
    var
        SrcAdvancedTextMgtHeader_LT: Record "BET FN Advanced Text Mgt Hdr";
        SrcAdvancedTextMgtLine_LT: Record "BET FN Advanced Text Mgt Ln";
        DstAdvancedTextMgtHeader_LT: Record "BET FN Advanced Text Mgt Hdr";
        DstAdvancedTextMgtLine_LT: Record "BET FN Advanced Text Mgt Ln";
        SrcArray_L: array[4, 3] of Text;
        DstArray_L: array[4, 3] of Text;
        OverwriteTextsQst: Label 'There are already texts recorded. Do you want to overwrite this texts?';
        EditTextsQst: Label 'Do you want to edit the texts?';
        EditExistingTextsQst: Label 'There are already texts recorded. Do you want to edit this texts?';
    begin
        //Textbausteine von Quelltabelle in Zieltabelle kopieren
        //Quell-RecRef
        FillAdvancedTextArray(SrcRecRef_PRR, SrcArray_L, OptionValueCaption_G);
        //Ziel-RecRef
        FillAdvancedTextArray(DstRecRef_PRR, DstArray_L, OptionValueCaption_G);

        //Quelltexte abfiltern
        if not IsAdvancedTextInFilter(SrcAdvancedTextMgtHeader_LT, SrcRecRef_PRR, DstRecRef_PRR, SrcArray_L, Date_P, LanguageCode_P) then begin
            if not Unconditionally_P then begin
                Message(CreateFailureMessage(SrcArray_L));
                if CheckAdvancedTextExist(DstRecRef_PRR, DstArray_L) then begin
                    if Confirm(EditExistingTextsQst, true) then
                        EditAdvancedText(DstRecRef_PRR, false);
                end;
            end;
            exit;
        end;

        if CheckAdvancedTextExist(DstRecRef_PRR, DstArray_L) then begin
            if not Unconditionally_P then begin
                if Confirm(OverwriteTextsQst, false) then begin
                    DeleteAdvancedText(DstRecRef_PRR, DstArray_L, DeleteManuallyTexts_P, SrcRecRef_PRR.Number())
                end;
            end else
                DeleteAdvancedText(DstRecRef_PRR, DstArray_L, DeleteManuallyTexts_P, SrcRecRef_PRR.Number());
        end;

        repeat
            DstAdvancedTextMgtHeader_LT.Init();
            DstAdvancedTextMgtHeader_LT.TransferFields(SrcAdvancedTextMgtHeader_LT);
            DstAdvancedTextMgtHeader_LT."Entry No." := 0;
            DstAdvancedTextMgtHeader_LT."Manually Text" := false;
            DstAdvancedTextMgtHeader_LT."Originally Table No." := SrcRecRef_PRR.Number();
            DstAdvancedTextMgtHeader_LT.SetSource(DstArray_L, DstRecRef_PRR.Number());
            DstAdvancedTextMgtHeader_LT.Insert(true);

            SrcAdvancedTextMgtLine_LT.Reset();
            SrcAdvancedTextMgtLine_LT.SetRange("Advanced Text Mgt. No.", SrcAdvancedTextMgtHeader_LT."Entry No.");
            if SrcAdvancedTextMgtLine_LT.FindSet(false, false) then begin
                repeat
                    DstAdvancedTextMgtLine_LT.Init();
                    DstAdvancedTextMgtLine_LT.TransferFields(SrcAdvancedTextMgtLine_LT);
                    DstAdvancedTextMgtLine_LT."Advanced Text Mgt. No." := DstAdvancedTextMgtHeader_LT."Entry No.";
                    DstAdvancedTextMgtLine_LT.Insert(true);
                until SrcAdvancedTextMgtLine_LT.Next() = 0;
            end;
        until SrcAdvancedTextMgtHeader_LT.Next() = 0;

        if not Unconditionally_P then begin
            if Confirm(EditTextsQst, true) then begin
                EditAdvancedText(DstRecRef_PRR, false);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckAdvancedTextExist(RecRef_PRR: RecordRef; AdvancedTextArray_P: array[4, 3] of Text): Boolean
    var
        AdvancedTextMgtHeader_LT: Record "BET FN Advanced Text Mgt Hdr";
        i: Integer;
    begin
        //Test, ob Texte schon vorhanden
        AdvancedTextMgtHeader_LT.Reset();
        AdvancedTextMgtHeader_LT.SetCurrentKey("Source Table",
                                               "Source Field 1",
                                               "Source Field 2",
                                               "Source Field 3",
                                               "Source Field 4",
                                               "Language Code",
                                               "All Language Codes",
                                               "Starting Date",
                                               "Ending Date");
        AdvancedTextMgtHeader_LT.SetRange("Source Table", RecRef_PRR.Number());
        for i := 1 to ArrayLen(AdvancedTextArray_P) do begin
            case i of
                1:
                    AdvancedTextMgtHeader_LT.SetRange("Source Field 1", AdvancedTextArray_P[i] [3]);
                2:
                    AdvancedTextMgtHeader_LT.SetRange("Source Field 2", AdvancedTextArray_P[i] [3]);
                3:
                    AdvancedTextMgtHeader_LT.SetRange("Source Field 3", AdvancedTextArray_P[i] [3]);
                4:
                    AdvancedTextMgtHeader_LT.SetRange("Source Field 4", AdvancedTextArray_P[i] [3]);
            end;
        end;

        exit(not AdvancedTextMgtHeader_LT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure IsAdvancedTextInFilter(var AdvancedTextMgtHeader_PT: Record "BET FN Advanced Text Mgt Hdr"; SrcRecRef_PRR: RecordRef; DstRecRef_PRR: RecordRef; Array_P: array[4, 3] of Text; Date_P: Date; LanguageCode_P: Code[10]): Boolean
    var
        SalesLine_LT: Record "Sales Line";
        PurchaseLine_LT: Record "Purchase Line";
        i: Integer;
    begin
        //Quelltexte abfiltern...
        AdvancedTextMgtHeader_PT.Reset();
        AdvancedTextMgtHeader_PT.SetCurrentKey("Source Table",
                                               "Source Field 1",
                                               "Source Field 2",
                                               "Source Field 3",
                                               "Source Field 4",
                                               "Language Code",
                                               "All Language Codes",
                                               "Starting Date",
                                               "Ending Date");
        AdvancedTextMgtHeader_PT.SetRange("Source Table", SrcRecRef_PRR.Number());
        for i := 1 to ArrayLen(Array_P) do begin
            case i of
                1:
                    AdvancedTextMgtHeader_PT.SetRange("Source Field 1", Array_P[i] [3]);
                2:
                    AdvancedTextMgtHeader_PT.SetRange("Source Field 2", Array_P[i] [3]);
                3:
                    AdvancedTextMgtHeader_PT.SetRange("Source Field 3", Array_P[i] [3]);
                4:
                    AdvancedTextMgtHeader_PT.SetRange("Source Field 4", Array_P[i] [3]);
            end;
        end;

        case DstRecRef_PRR.Number() of
            37:
                begin
                    DstRecRef_PRR.SetTable(SalesLine_LT);
                    case SalesLine_LT."Document Type" of
                        SalesLine_LT."Document Type"::Quote:
                            AdvancedTextMgtHeader_PT.SetRange("Sales Quote", true);
                        SalesLine_LT."Document Type"::Order:
                            AdvancedTextMgtHeader_PT.SetRange("Sales Order", true);
                        SalesLine_LT."Document Type"::Invoice:
                            AdvancedTextMgtHeader_PT.SetRange("Sales Invoice", true);
                        SalesLine_LT."Document Type"::"Credit Memo":
                            AdvancedTextMgtHeader_PT.SetRange("Sales Credit Memo", true);
                        SalesLine_LT."Document Type"::"Blanket Order":
                            AdvancedTextMgtHeader_PT.SetRange("Sales Blanket Order", true);
                        SalesLine_LT."Document Type"::"Return Order":
                            AdvancedTextMgtHeader_PT.SetRange("Sales Return Order", true);
                        else
                            exit(false);
                    end
                end;
            39:
                begin
                    DstRecRef_PRR.SetTable(PurchaseLine_LT);
                    case PurchaseLine_LT."Document Type" of
                        PurchaseLine_LT."Document Type"::Quote:
                            AdvancedTextMgtHeader_PT.SetRange("Purchase Quote", true);
                        PurchaseLine_LT."Document Type"::Order:
                            AdvancedTextMgtHeader_PT.SetRange("Purchase Order", true);
                        PurchaseLine_LT."Document Type"::Invoice:
                            AdvancedTextMgtHeader_PT.SetRange("Purchase Invoice", true);
                        PurchaseLine_LT."Document Type"::"Credit Memo":
                            AdvancedTextMgtHeader_PT.SetRange("Purchase Credit Memo", true);
                        PurchaseLine_LT."Document Type"::"Blanket Order":
                            AdvancedTextMgtHeader_PT.SetRange("Purchase Blanket Order", true);
                        PurchaseLine_LT."Document Type"::"Return Order":
                            AdvancedTextMgtHeader_PT.SetRange("Purchase Return Order", true);
                        else
                            exit(false);
                    end;
                end else
                        exit(false);
        end;

        AdvancedTextMgtHeader_PT.SetRange("Starting Date", 0D, Date_P);
        AdvancedTextMgtHeader_PT.SetFilter("Ending Date", '%1..|%2', Date_P, 0D);
        if LanguageCode_P = '' then begin
            AdvancedTextMgtHeader_PT.SetRange("Language Code", '');
            exit(AdvancedTextMgtHeader_PT.FindSet(false, false));
        end else begin
            AdvancedTextMgtHeader_PT.SetRange("Language Code", LanguageCode_P);
            if AdvancedTextMgtHeader_PT.IsEmpty() then begin
                AdvancedTextMgtHeader_PT.SetRange("All Language Codes", true);
                AdvancedTextMgtHeader_PT.SetRange("Language Code", '');
                exit(AdvancedTextMgtHeader_PT.FindSet(false, false));
            end;
        end;

        exit(AdvancedTextMgtHeader_PT.FindSet(false, false));
        //...Quelltexte abfiltern
    end;

    [Scope('OnPrem')]
    procedure DeleteAdvancedText(RecRef_PRR: RecordRef; AdvancedTextArray_P: array[4, 3] of Text; DeleteMauallyTexts_P: Boolean; OriginallyTableNo_P: Integer)
    var
        AdvancedTextMgtHeader_LT: Record "BET FN Advanced Text Mgt Hdr";
        i: Integer;
    begin
        //Löschen vorhandener Texte
        AdvancedTextMgtHeader_LT.Reset();
        AdvancedTextMgtHeader_LT.SetCurrentKey("Source Table",
                                               "Source Field 1",
                                               "Source Field 2",
                                               "Source Field 3",
                                               "Source Field 4",
                                               "Language Code",
                                               "All Language Codes",
                                               "Starting Date",
                                               "Ending Date");
        AdvancedTextMgtHeader_LT.SetRange("Source Table", RecRef_PRR.Number());
        if OriginallyTableNo_P <> 0 then
            AdvancedTextMgtHeader_LT.SetRange("Originally Table No.", OriginallyTableNo_P);
        if not DeleteMauallyTexts_P then
            AdvancedTextMgtHeader_LT.SetRange("Manually Text", false);
        for i := 1 to ArrayLen(AdvancedTextArray_P) do begin
            case i of
                1:
                    AdvancedTextMgtHeader_LT.SetRange("Source Field 1", AdvancedTextArray_P[i] [3]);
                2:
                    AdvancedTextMgtHeader_LT.SetRange("Source Field 2", AdvancedTextArray_P[i] [3]);
                3:
                    AdvancedTextMgtHeader_LT.SetRange("Source Field 3", AdvancedTextArray_P[i] [3]);
                4:
                    AdvancedTextMgtHeader_LT.SetRange("Source Field 4", AdvancedTextArray_P[i] [3]);
            end;
        end;

        if not AdvancedTextMgtHeader_LT.IsEmpty() then
            AdvancedTextMgtHeader_LT.DeleteAll(true);
    end;

    [Scope('OnPrem')]
    procedure FillAdvancedTextArray(RecRef_PRR: RecordRef; var AdvancedTextArray_P: array[4, 3] of Text; var OptionValueCaption_P: array[4] of Text)
    var
        ConfigValidateManagement_LC: Codeunit "Config. Validate Management";
        FieldRef_LFR: FieldRef;
        KeyRef_LKR: KeyRef;
        i: Integer;
        OptionValue_L: Integer;
        OnlyForOneKeyFieldErr: Label 'Fashion Extended Text is currently designed only for %1 key fields.', Comment = '%1';
    begin
        //Text-Array befüllen
        Clear(AdvancedTextArray_P);
        Clear(OptionValueCaption_P);

        KeyRef_LKR := RecRef_PRR.KeyIndex(1);
        if ArrayLen(AdvancedTextArray_P) < KeyRef_LKR.FieldCount() then
            Error(OnlyForOneKeyFieldErr, ArrayLen(AdvancedTextArray_P));

        for i := 1 to KeyRef_LKR.FieldCount() do begin
            FieldRef_LFR := KeyRef_LKR.FieldIndex(i);
            AdvancedTextArray_P[i] [1] := FieldRef_LFR.Name();
            AdvancedTextArray_P[i] [2] := FieldRef_LFR.Caption();
            case Format(FieldRef_LFR.Type()) of
                'Option':
                    begin
                        OptionValue_L := ConfigValidateManagement_LC.GetOptionNo(Format(FieldRef_LFR.Value()), FieldRef_LFR);
                        AdvancedTextArray_P[i] [3] := Format(OptionValue_L);
                    end
                else
                    AdvancedTextArray_P[i] [3] := Format(FieldRef_LFR.Value());
            end;
            OptionValueCaption_P[i] := Format(FieldRef_LFR.Value());
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateFailureMessage(AdvancedTextArray_P: array[4, 3] of Text) FailureMessage: Text
    var
        ForTxt: Label 'For';
        NoTextsRecordedTxt: Label 'are no texts recorded.';
        i: Integer;
    begin
        FailureMessage := ForTxt;

        for i := 1 to ArrayLen(AdvancedTextArray_P) do begin
            case i of
                1:
                    begin
                        if AdvancedTextArray_P[i] [3] <> '' then begin
                            FailureMessage := FailureMessage + ' ' + AdvancedTextArray_P[i] [2] + ' ' + AdvancedTextArray_P[i] [3];
                        end;
                    end;
                2:
                    begin
                        if AdvancedTextArray_P[i] [3] <> '' then begin
                            FailureMessage := FailureMessage + ' ' + AdvancedTextArray_P[i] [2] + ' ' + AdvancedTextArray_P[i] [3];
                        end;
                    end;
                3:
                    begin
                        if AdvancedTextArray_P[i] [3] <> '' then begin
                            FailureMessage := FailureMessage + ' ' + AdvancedTextArray_P[i] [2] + ' ' + AdvancedTextArray_P[i] [3];
                        end;
                    end;
                4:
                    begin
                        if AdvancedTextArray_P[i] [3] <> '' then begin
                            FailureMessage := FailureMessage + ' ' + AdvancedTextArray_P[i] [2] + ' ' + AdvancedTextArray_P[i] [3];
                        end;
                    end;
            end;
        end;

        FailureMessage := FailureMessage + ' ' + NoTextsRecordedTxt;

        exit(FailureMessage);
    end;

    [Scope('OnPrem')]
    procedure TraceRecordInsert(RecRef_PRR: RecordRef; Unconditionally_P: Boolean; FieldNo_P: Integer)
    begin
        InsertAdvancedTexts(RecRef_PRR, Unconditionally_P, FieldNo_P, true)
    end;

    [Scope('OnPrem')]
    procedure TraceRecordChange(xRecRef_PRR: RecordRef; RecRef_PRR: RecordRef; FieldNo_P: Integer; Unconditionally_P: Boolean; OriginallyTableNo_P: Integer)
    var
        FieldRef: FieldRef;
        xFieldRef: FieldRef;
        AdvancedTextArray_L: array[4, 3] of Text;
    begin
        FieldRef := RecRef_PRR.Field(FieldNo_P);
        xFieldRef := xRecRef_PRR.Field(FieldNo_P);

        if FieldRef.Value() <> xFieldRef.Value() then begin
            FillAdvancedTextArray(RecRef_PRR, AdvancedTextArray_L, OptionValueCaption_G);
            DeleteAdvancedText(RecRef_PRR, AdvancedTextArray_L, Format(FieldRef.Value()) = '', OriginallyTableNo_P);
            InsertAdvancedTexts(RecRef_PRR, Unconditionally_P, FieldNo_P, Format(FieldRef.Value()) = '')
        end;
    end;

    [Scope('OnPrem')]
    procedure TraceRecordDelete(RecRef_PRR: RecordRef)
    var
        AdvancedTextArray_L: array[4, 3] of Text;
    begin
        FillAdvancedTextArray(RecRef_PRR, AdvancedTextArray_L, OptionValueCaption_G);
        DeleteAdvancedText(RecRef_PRR, AdvancedTextArray_L, true, 0);
    end;

    [Scope('OnPrem')]
    procedure CheckSelectedFields(TableNo_P: Integer; FieldNo_P: Integer)
    var
        AdvancedTextMgtTable_LT: Record "BET FN Advanced Text Mgt Tab";
        AdvTextMgtTableCatAss_LT: Record "BET FN Adv Txt Mgt Tab Cat";
        Object_LT: Record "Object";
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        TableCaption_L: Text;
        FromFieldNo_L: Integer;
        ToFieldNo_L: Integer;
        i: Integer;
        CannotBeSetForTableErr: Label 'It can not be set %1 für Table %2 in %3.', Comment = '%1, %2, %3';
        BooleanBuffer_L: Boolean;
    begin
        if TableNo_P = 0 then
            exit;

        Object_LT.Reset();
        Object_LT.SetRange(Type, Object_LT.Type::Table);
        Object_LT.SetRange(ID, TableNo_P);
        if Object_LT.FindFirst() then begin
            Object_LT.CalcFields(Caption);
            TableCaption_L := Object_LT.Caption;
        end;

        AdvTextMgtTableCatAss_LT.Reset();
        AdvTextMgtTableCatAss_LT.SetRange("Source Table", TableNo_P);
        if AdvTextMgtTableCatAss_LT.IsEmpty() then
            exit;

        case FieldNo_P of
            AdvancedTextMgtTable_LT.FieldNo(Sale):
                begin
                    FromFieldNo_L := AdvTextMgtTableCatAss_LT.FieldNo("Sales Quote");
                    ToFieldNo_L := AdvTextMgtTableCatAss_LT.FieldNo("Prepmt. Sales Credit Memo");
                end;
            AdvancedTextMgtTable_LT.FieldNo(Purchase):
                begin
                    FromFieldNo_L := AdvTextMgtTableCatAss_LT.FieldNo("Purchase Quote");
                    ToFieldNo_L := AdvTextMgtTableCatAss_LT.FieldNo("Prepmt. Purchase Credit Memo");
                end;
            AdvancedTextMgtTable_LT.FieldNo(Service):
                begin
                    FromFieldNo_L := AdvTextMgtTableCatAss_LT.FieldNo(Reminder);
                    ToFieldNo_L := AdvTextMgtTableCatAss_LT.FieldNo("Service Credit Memo");
                end;
        end;

        if (FromFieldNo_L <> 0) and (ToFieldNo_L <> 0) then begin
            AdvTextMgtTableCatAss_LT.FindSet(false, false);
            repeat
                Clear(RecRef_LRR);
                RecRef_LRR.GetTable(AdvTextMgtTableCatAss_LT);
                for i := FromFieldNo_L to ToFieldNo_L do begin
                    FieldRef_LFR := RecRef_LRR.Field(i);
                    Clear(BooleanBuffer_L);
                    if Evaluate(BooleanBuffer_L, Format(RecRef_LRR.Field(i))) then begin
                        if BooleanBuffer_L then
                            Error(CannotBeSetForTableErr, FieldRef_LFR.Caption(), TableCaption_L, AdvTextMgtTableCatAss_LT.TableCaption());
                    end;
                end;
            until AdvTextMgtTableCatAss_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure TraceSalesLineOnInsert(SalesLine_PT: Record "Sales Line")
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        RecRef_LRR: RecordRef;
    begin
        // beterna SKe 16.09.2019
        // Sales Line Adv Text Mgt insert
        RecRef_LRR.GetTable(SalesLine_PT);
        FashionExtendedTextMgt_LC.TraceRecordInsert(RecRef_LRR, true, SalesLine_PT.FieldNo("No."));
    end;

    [Scope('OnPrem')]
    procedure TraceSalesLineOnDelete(SalesLine_PT: Record "Sales Line")
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        RecRef_LRR: RecordRef;
    begin
        // beterna SKe 16.09.2019
        // Sales Line Adv Text Mgt delete
        RecRef_LRR.GetTable(SalesLine_PT);
        FashionExtendedTextMgt_LC.TraceRecordDelete(RecRef_LRR);
    end;

    [Scope('OnPrem')]
    procedure TraceSalesLineValidates(SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line"; FieldNo_P: Integer)
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        RecRef_LRR: RecordRef;
        xRecRef_LRR: RecordRef;
    begin
        // beterna SKe 17.09.2019
        // Sales Line Adv Text Mgt "Type"/"No." OnValidate()
        //SalesLine_PT.FieldNo(Type)
        if SalesLine_PT."Line No." <> 0 then begin
            RecRef_LRR.GetTable(SalesLine_PT);
            xRecRef_LRR.GetTable(xSalesLine_PT);
            case xSalesLine_PT.Type of
                xSalesLine_PT.Type::"G/L Account":
                    FashionExtendedTextMgt_LC.TraceRecordChange(xRecRef_LRR, RecRef_LRR, FieldNo_P, true, Database::"G/L Account");
                xSalesLine_PT.Type::Item:
                    FashionExtendedTextMgt_LC.TraceRecordChange(xRecRef_LRR, RecRef_LRR, FieldNo_P, true, Database::Item);
                xSalesLine_PT.Type::Resource:
                    FashionExtendedTextMgt_LC.TraceRecordChange(xRecRef_LRR, RecRef_LRR, FieldNo_P, true, Database::Resource);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure TracePurchaseLineOnInsert(PurchaseLine_PT: Record "Purchase Line")
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        RecRef_LRR: RecordRef;
    begin
        // beterna SKe 30.09.2019
        // Purchase Line Adv Text Mgt insert
        RecRef_LRR.GetTable(PurchaseLine_PT);
        FashionExtendedTextMgt_LC.TraceRecordInsert(RecRef_LRR, true, PurchaseLine_PT.FieldNo("No."));
    end;

    [Scope('OnPrem')]
    procedure TracePurchaseLineOnDelete(PurchaseLine_PT: Record "Purchase Line")
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        RecRef_LRR: RecordRef;
    begin
        // beterna SKe 30.09.2019
        // Purchase Line Adv Text Mgt delete
        RecRef_LRR.GetTable(PurchaseLine_PT);
        FashionExtendedTextMgt_LC.TraceRecordDelete(RecRef_LRR);
    end;

    [Scope('OnPrem')]
    procedure TracePurchaseLineValidates(PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line"; FieldNo_P: Integer)
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        RecRef_LRR: RecordRef;
        xRecRef_LRR: RecordRef;
    begin
        // beterna SKe 30.09.2019
        // Purchase Line Adv Text Mgt "Type"/"No." OnValidate()
        if PurchaseLine_PT."Line No." <> 0 then begin
            RecRef_LRR.GetTable(PurchaseLine_PT);
            xRecRef_LRR.GetTable(xPurchaseLine_PT);
            case xPurchaseLine_PT.Type of
                xPurchaseLine_PT.Type::"G/L Account":
                    FashionExtendedTextMgt_LC.TraceRecordChange(xRecRef_LRR, RecRef_LRR, FieldNo_P, true, Database::"G/L Account");
                xPurchaseLine_PT.Type::Item:
                    FashionExtendedTextMgt_LC.TraceRecordChange(xRecRef_LRR, RecRef_LRR, FieldNo_P, true, Database::Item);
            end;
        end;
    end;
}

