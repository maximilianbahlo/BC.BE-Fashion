/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
codeunit 5232600 "BET FN Advanced Text Mgt"
{
    Access = Public;
    Permissions = tabledata "AllObjWithCaption" = r,
                      tabledata "BET FN Adv Txt Mgt Tab Cat" = r,
                      tabledata "BET FN Advanced Text Mgt Hdr" = rid,
                      tabledata "BET FN Advanced Text Mgt Ln" = ri,
                      tabledata "BET FN Advanced Text Mgt Tab" = r,
                      tabledata "Customer" = r,
                      tabledata "G/L Account" = r,
                      tabledata "Item" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Resource" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Line" = r;

    var
        OptionValueCaption_G: array[4] of Text;

    /// <summary>
    /// Edit Advanced Text.
    /// </summary>
    /// <param name="RecordRefParam">RecordRef.</param>
    /// <param name="DocumentColumnsVisible">Boolean.</param>
    procedure EditAdvancedText(RecordRefParam: RecordRef; DocumentColumnsVisible: Boolean)
    var
        BETFNAdvancedTextMgt: Page "BET FN Advanced Text Mgt";
    begin
        BETFNAdvancedTextMgt.EditFashionExtendedText(RecordRefParam);
        BETFNAdvancedTextMgt.SetParameters(DocumentColumnsVisible);
        BETFNAdvancedTextMgt.ManageColumns(RecordRefParam);
        BETFNAdvancedTextMgt.Run();
    end;

    /// <summary>
    /// Insert Advanced Texts.
    /// </summary>
    /// <param name="DstRecordRefParam">RecordRef.</param>
    /// <param name="UnconditionallyParam">Boolean.</param>
    /// <param name="FieldNoParam">Integer.</param>
    /// <param name="DeleteManuallyTextsParam">Boolean.</param>
    procedure InsertAdvancedTexts(DstRecordRefParam: RecordRef; UnconditionallyParam: Boolean; FieldNoParam: Integer; DeleteManuallyTextsParam: Boolean)
    var
        GLAccount: Record "G/L Account";
        Item: Record Item;
        Customer: Record Customer;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Resource: Record Resource;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SrcRecordRef: RecordRef;
        AutoText_L: Boolean;
        LanguageCode_L: Code[10];
        Date_L: Date;
    begin
        AutoText_L := false;

        if not UnconditionallyParam then
            AutoText_L := true;

        case DstRecordRefParam.Number() of
            Database::"Sales Header":
                begin
                    DstRecordRefParam.SetTable(SalesHeader2);
                    case FieldNoParam of
                        SalesHeader2.FieldNo("Sell-to Customer No."):
                            if SalesHeader2."Sell-to Customer No." <> '' then begin
                                Customer.Get(SalesHeader2."Sell-to Customer No.");
                                SrcRecordRef.GetTable(Customer);
                                if UnconditionallyParam then
                                    AutoText_L := Customer."BET FN Automatic Ext Texts";
                            end;
                    end;
                    Date_L := SalesHeader2."Document Date";
                    LanguageCode_L := SalesHeader2."Language Code";
                end;
            Database::"Sales Line":
                begin
                    DstRecordRefParam.SetTable(SalesLine);
                    case FieldNoParam of
                        SalesLine.FieldNo("No."):      //No.


                            if SalesLine."No." <> '' then
                                case SalesLine.Type of
                                    SalesLine.Type::"G/L Account":
                                        begin
                                            GLAccount.Get(SalesLine."No.");
                                            SrcRecordRef.GetTable(GLAccount);
                                            if UnconditionallyParam then
                                                AutoText_L := GLAccount."Automatic Ext. Texts";
                                        end;
                                    SalesLine.Type::Item:
                                        begin
                                            Item.Get(SalesLine."No.");
                                            SrcRecordRef.GetTable(Item);
                                            if UnconditionallyParam then
                                                AutoText_L := Item."Automatic Ext. Texts";
                                        end;
                                    SalesLine.Type::Resource:
                                        begin
                                            Resource.Get(SalesLine."No.");
                                            SrcRecordRef.GetTable(Resource);
                                            if UnconditionallyParam then
                                                AutoText_L := Resource."Automatic Ext. Texts";
                                        end;
                                end;
                    end;
                    SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
                    Date_L := SalesHeader."Document Date";
                    LanguageCode_L := SalesHeader."Language Code";
                end;
            Database::"Purchase Line":
                begin
                    DstRecordRefParam.SetTable(PurchaseLine);
                    case FieldNoParam of
                        PurchaseLine.FieldNo("No."):      //No.


                            if PurchaseLine."No." <> '' then
                                case PurchaseLine.Type of
                                    PurchaseLine.Type::"G/L Account":
                                        begin
                                            GLAccount.Get(PurchaseLine."No.");
                                            SrcRecordRef.GetTable(GLAccount);
                                            if UnconditionallyParam then
                                                AutoText_L := GLAccount."Automatic Ext. Texts";
                                        end;
                                    PurchaseLine.Type::Item:
                                        begin
                                            Item.Get(PurchaseLine."No.");
                                            SrcRecordRef.GetTable(Item);
                                            if UnconditionallyParam then
                                                AutoText_L := Item."Automatic Ext. Texts";
                                        end;
                                end;
                    end;
                    PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
                    Date_L := PurchaseHeader."Document Date";
                    LanguageCode_L := PurchaseHeader."Language Code";
                end else
                        AutoText_L := false;
        end;

        OnBeforeAttachAdvancedText(SrcRecordRef, DstRecordRefParam, Date_L, LanguageCode_L, UnconditionallyParam, FieldNoParam, DeleteManuallyTextsParam, AutoText_L);

        if AutoText_L then
            AttachAdvancedText(SrcRecordRef, DstRecordRefParam, Date_L, LanguageCode_L, UnconditionallyParam, DeleteManuallyTextsParam);
    end;

    /// <summary>
    /// Attach Advanced Text.
    /// </summary>
    /// <param name="SrcRecordRefParam">RecordRef.</param>
    /// <param name="DstRecordRefParam">RecordRef.</param>
    /// <param name="DateParam">Date.</param>
    /// <param name="LanguageCodeParam">Code[10].</param>
    /// <param name="UnconditionallyParam">Boolean.</param>
    /// <param name="DeleteManuallyTextsParam">Boolean.</param>
    procedure AttachAdvancedText(SrcRecordRefParam: RecordRef; DstRecordRefParam: RecordRef; DateParam: Date; LanguageCodeParam: Code[10]; UnconditionallyParam: Boolean; DeleteManuallyTextsParam: Boolean)
    var
        BETFNAdvancedTextMgtHdrDst: Record "BET FN Advanced Text Mgt Hdr";
        BETFNAdvancedTextMgtHdrSrc: Record "BET FN Advanced Text Mgt Hdr";
        BETFNAdvancedTextMgtLnDst: Record "BET FN Advanced Text Mgt Ln";
        BETFNAdvancedTextMgtLnSrc: Record "BET FN Advanced Text Mgt Ln";
        ConfirmManagement: Codeunit "Confirm Management";
        EditExistingTextsQst: Label 'There are already texts recorded. Do you want to edit this texts?';
        EditTextsQst: Label 'Do you want to edit the texts?';
        OverwriteTextsQst: Label 'There are already texts recorded. Do you want to overwrite this texts?';
        DstArray: array[4, 3] of Text;
        SrcArray: array[4, 3] of Text;
    begin
        //Textbausteine von Quelltabelle in Zieltabelle kopieren
        //Quell-RecRef
        FillAdvancedTextArray(SrcRecordRefParam, SrcArray, OptionValueCaption_G);
        //Ziel-RecRef
        FillAdvancedTextArray(DstRecordRefParam, DstArray, OptionValueCaption_G);

        //Quelltexte abfiltern
        if not IsAdvancedTextInFilter(BETFNAdvancedTextMgtHdrSrc, SrcRecordRefParam, DstRecordRefParam, SrcArray, DateParam, LanguageCodeParam) then begin
            if not UnconditionallyParam then begin
                Message(CreateFailureMessage(SrcArray));
                if CheckAdvancedTextExist(DstRecordRefParam, DstArray) then
                    if ConfirmManagement.GetResponse(EditExistingTextsQst, true) then
                        EditAdvancedText(DstRecordRefParam, false);
            end;
            exit;
        end;

        if CheckAdvancedTextExist(DstRecordRefParam, DstArray) then
            if not UnconditionallyParam then begin
                if ConfirmManagement.GetResponse(OverwriteTextsQst, false) then
                    DeleteAdvancedText(DstRecordRefParam, DstArray, DeleteManuallyTextsParam, SrcRecordRefParam.Number());
            end else
                DeleteAdvancedText(DstRecordRefParam, DstArray, DeleteManuallyTextsParam, SrcRecordRefParam.Number());

        repeat
            BETFNAdvancedTextMgtHdrDst.Init();
            BETFNAdvancedTextMgtHdrDst.TransferFields(BETFNAdvancedTextMgtHdrSrc);
            BETFNAdvancedTextMgtHdrDst."Entry No." := 0;
            BETFNAdvancedTextMgtHdrDst."Manually Text" := false;
            BETFNAdvancedTextMgtHdrDst."Originally Table No." := SrcRecordRefParam.Number();
            BETFNAdvancedTextMgtHdrDst.SetSource(DstArray, DstRecordRefParam.Number());
            BETFNAdvancedTextMgtHdrDst.Insert(true);

            BETFNAdvancedTextMgtLnSrc.Reset();
            BETFNAdvancedTextMgtLnSrc.SetRange("Advanced Text Mgt. No.", BETFNAdvancedTextMgtHdrSrc."Entry No.");
            if BETFNAdvancedTextMgtLnSrc.FindSet(false) then
                repeat
                    BETFNAdvancedTextMgtLnDst.Init();
                    BETFNAdvancedTextMgtLnDst.TransferFields(BETFNAdvancedTextMgtLnSrc);
                    BETFNAdvancedTextMgtLnDst."Advanced Text Mgt. No." := BETFNAdvancedTextMgtHdrDst."Entry No.";
                    BETFNAdvancedTextMgtLnDst.Insert(true);
                until BETFNAdvancedTextMgtLnSrc.Next() = 0;
        until BETFNAdvancedTextMgtHdrSrc.Next() = 0;

        if not UnconditionallyParam then
            if ConfirmManagement.GetResponse(EditTextsQst, true) then
                EditAdvancedText(DstRecordRefParam, false);
    end;

    /// <summary>
    /// Check Advanced Text Exist.
    /// </summary>
    /// <param name="RecordRefParam">RecordRef.</param>
    /// <param name="AdvancedTextArrayParam">array[4, 3] of Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckAdvancedTextExist(RecordRefParam: RecordRef; AdvancedTextArrayParam: array[4, 3] of Text): Boolean
    var
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
        i: Integer;
    begin
        //Test, ob Texte schon vorhanden
        BETFNAdvancedTextMgtHdr.Reset();
        BETFNAdvancedTextMgtHdr.SetCurrentKey("Source Table",
                                               "Source Field 1",
                                               "Source Field 2",
                                               "Source Field 3",
                                               "Source Field 4",
                                               "Language Code",
                                               "All Language Codes",
                                               "Starting Date",
                                               "Ending Date");
        BETFNAdvancedTextMgtHdr.SetRange("Source Table", RecordRefParam.Number());
        for i := 1 to ArrayLen(AdvancedTextArrayParam) do
            case i of
                1:
                    BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", AdvancedTextArrayParam[i] [3]);
                2:
                    BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", AdvancedTextArrayParam[i] [3]);
                3:
                    BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", AdvancedTextArrayParam[i] [3]);
                4:
                    BETFNAdvancedTextMgtHdr.SetRange("Source Field 4", AdvancedTextArrayParam[i] [3]);
            end;

        exit(not BETFNAdvancedTextMgtHdr.IsEmpty());
    end;

    /// <summary>
    /// Is Advanced Text In Filter.
    /// </summary>
    /// <param name="BETFNAdvancedTextMgtHdrParamT">VAR Record "BET FN Advanced Text Mgt Hdr".</param>
    /// <param name="SrcRecordRefParam">RecordRef.</param>
    /// <param name="DstRecordRefParam">RecordRef.</param>
    /// <param name="ArrayParam">array[4, 3] of Text.</param>
    /// <param name="DateParam">Date.</param>
    /// <param name="LanguageCodeParam">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure IsAdvancedTextInFilter(var BETFNAdvancedTextMgtHdrParamT: Record "BET FN Advanced Text Mgt Hdr"; SrcRecordRefParam: RecordRef; DstRecordRefParam: RecordRef; ArrayParam: array[4, 3] of Text; DateParam: Date; LanguageCodeParam: Code[10]): Boolean
    var
        PurchaseLine: Record "Purchase Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        i: Integer;
        IsHandled: Boolean;
    begin
        //Quelltexte abfiltern...
        BETFNAdvancedTextMgtHdrParamT.Reset();
        BETFNAdvancedTextMgtHdrParamT.SetCurrentKey("Source Table",
                                               "Source Field 1",
                                               "Source Field 2",
                                               "Source Field 3",
                                               "Source Field 4",
                                               "Language Code",
                                               "All Language Codes",
                                               "Starting Date",
                                               "Ending Date");
        BETFNAdvancedTextMgtHdrParamT.SetRange("Source Table", SrcRecordRefParam.Number());
        for i := 1 to ArrayLen(ArrayParam) do
            case i of
                1:
                    BETFNAdvancedTextMgtHdrParamT.SetRange("Source Field 1", ArrayParam[i] [3]);
                2:
                    BETFNAdvancedTextMgtHdrParamT.SetRange("Source Field 2", ArrayParam[i] [3]);
                3:
                    BETFNAdvancedTextMgtHdrParamT.SetRange("Source Field 3", ArrayParam[i] [3]);
                4:
                    BETFNAdvancedTextMgtHdrParamT.SetRange("Source Field 4", ArrayParam[i] [3]);
            end;

        case DstRecordRefParam.Number() of
            36:
                begin
                    DstRecordRefParam.SetTable(SalesHeader);
                    case SalesHeader."Document Type" of
                        SalesHeader."Document Type"::Quote:
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Quote", true);
                        SalesHeader."Document Type"::Order:
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Order", true);
                        SalesHeader."Document Type"::Invoice:
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Invoice", true);
                        SalesHeader."Document Type"::"Credit Memo":
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Credit Memo", true);
                        SalesHeader."Document Type"::"Blanket Order":
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Blanket Order", true);
                        SalesHeader."Document Type"::"Return Order":
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Return Order", true);
                        else
                            exit(false);
                    end
                end;
            37:
                begin
                    DstRecordRefParam.SetTable(SalesLine);
                    case SalesLine."Document Type" of
                        SalesLine."Document Type"::Quote:
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Quote", true);
                        SalesLine."Document Type"::Order:
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Order", true);
                        SalesLine."Document Type"::Invoice:
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Invoice", true);
                        SalesLine."Document Type"::"Credit Memo":
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Credit Memo", true);
                        SalesLine."Document Type"::"Blanket Order":
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Blanket Order", true);
                        SalesLine."Document Type"::"Return Order":
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Sales Return Order", true);
                        else
                            exit(false);
                    end
                end;
            39:
                begin
                    DstRecordRefParam.SetTable(PurchaseLine);
                    case PurchaseLine."Document Type" of
                        PurchaseLine."Document Type"::Quote:
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Purchase Quote", true);
                        PurchaseLine."Document Type"::Order:
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Purchase Order", true);
                        PurchaseLine."Document Type"::Invoice:
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Purchase Invoice", true);
                        PurchaseLine."Document Type"::"Credit Memo":
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Purchase Credit Memo", true);
                        PurchaseLine."Document Type"::"Blanket Order":
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Purchase Blanket Order", true);
                        PurchaseLine."Document Type"::"Return Order":
                            BETFNAdvancedTextMgtHdrParamT.SetRange("Purchase Return Order", true);
                        else
                            exit(false);
                    end;
                end;
            else begin
                IsHandled := false;
                OnBeforeExitTableFilter(BETFNAdvancedTextMgtHdrParamT, SrcRecordRefParam, DstRecordRefParam, IsHandled);
                if not IsHandled then
                    exit(false);
            end;
        end;

        BETFNAdvancedTextMgtHdrParamT.SetRange("Starting Date", 0D, DateParam);
        BETFNAdvancedTextMgtHdrParamT.SetFilter("Ending Date", '%1..|%2', DateParam, 0D);
        if LanguageCodeParam = '' then begin
            BETFNAdvancedTextMgtHdrParamT.SetRange("Language Code", '');
            exit(BETFNAdvancedTextMgtHdrParamT.FindSet(false));
        end else begin
            BETFNAdvancedTextMgtHdrParamT.SetRange("Language Code", LanguageCodeParam);
            if BETFNAdvancedTextMgtHdrParamT.IsEmpty() then begin
                BETFNAdvancedTextMgtHdrParamT.SetRange("All Language Codes", true);
                BETFNAdvancedTextMgtHdrParamT.SetRange("Language Code", '');
                exit(BETFNAdvancedTextMgtHdrParamT.FindSet(false));
            end;
        end;

        exit(BETFNAdvancedTextMgtHdrParamT.FindSet(false));
    end;

    /// <summary>
    /// Delete Advanced Text.
    /// </summary>
    /// <param name="RecordRefParam">RecordRef.</param>
    /// <param name="AdvancedTextArrayParam">array[4, 3] of Text.</param>
    /// <param name="DeleteMauallyTextsParam">Boolean.</param>
    /// <param name="OriginallyTableNoParam">Integer.</param>
    procedure DeleteAdvancedText(RecordRefParam: RecordRef; AdvancedTextArrayParam: array[4, 3] of Text; DeleteMauallyTextsParam: Boolean; OriginallyTableNoParam: Integer)
    var
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
        i: Integer;
    begin
        //Löschen vorhandener Texte
        BETFNAdvancedTextMgtHdr.Reset();
        BETFNAdvancedTextMgtHdr.SetCurrentKey("Source Table",
                                               "Source Field 1",
                                               "Source Field 2",
                                               "Source Field 3",
                                               "Source Field 4",
                                               "Language Code",
                                               "All Language Codes",
                                               "Starting Date",
                                               "Ending Date");
        BETFNAdvancedTextMgtHdr.SetRange("Source Table", RecordRefParam.Number());
        if OriginallyTableNoParam <> 0 then
            BETFNAdvancedTextMgtHdr.SetRange("Originally Table No.", OriginallyTableNoParam);
        if not DeleteMauallyTextsParam then
            BETFNAdvancedTextMgtHdr.SetRange("Manually Text", false);
        for i := 1 to ArrayLen(AdvancedTextArrayParam) do
            case i of
                1:
                    BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", AdvancedTextArrayParam[i] [3]);
                2:
                    BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", AdvancedTextArrayParam[i] [3]);
                3:
                    BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", AdvancedTextArrayParam[i] [3]);
                4:
                    BETFNAdvancedTextMgtHdr.SetRange("Source Field 4", AdvancedTextArrayParam[i] [3]);
            end;

        if not BETFNAdvancedTextMgtHdr.IsEmpty() then
            BETFNAdvancedTextMgtHdr.DeleteAll(true);
    end;

    /// <summary>
    /// Fill Advanced Text Array.
    /// </summary>
    /// <param name="RecordRefParam">RecordRef.</param>
    /// <param name="AdvancedTextArrayParam">VAR array[4, 3] of Text.</param>
    /// <param name="OptionValueCaptionParam">VAR array[4] of Text.</param>
    procedure FillAdvancedTextArray(RecordRefParam: RecordRef; var AdvancedTextArrayParam: array[4, 3] of Text; var OptionValueCaptionParam: array[4] of Text)
    var
        ConfigValidateManagement: Codeunit "Config. Validate Management";
        FieldRef: FieldRef;
        i: Integer;
        OptionValue_L: Integer;
        KeyRef: KeyRef;
        OnlyForOneKeyFieldErr: Label 'Fashion Extended Text is currently designed only for %1 key fields.', Comment = '%1';
    begin
        //Text-Array befüllen
        Clear(AdvancedTextArrayParam);
        Clear(OptionValueCaptionParam);

        KeyRef := RecordRefParam.KeyIndex(1);
        if ArrayLen(AdvancedTextArrayParam) < KeyRef.FieldCount() then
            Error(OnlyForOneKeyFieldErr, ArrayLen(AdvancedTextArrayParam));

        for i := 1 to KeyRef.FieldCount() do begin
            FieldRef := KeyRef.FieldIndex(i);
            AdvancedTextArrayParam[i] [1] := FieldRef.Name();
            AdvancedTextArrayParam[i] [2] := FieldRef.Caption();
            case Format(FieldRef.Type()) of
                'Option':
                    begin
                        OptionValue_L := ConfigValidateManagement.GetOptionNo(Format(FieldRef.Value()), FieldRef);
                        AdvancedTextArrayParam[i] [3] := Format(OptionValue_L);
                    end
                else
                    AdvancedTextArrayParam[i] [3] := Format(FieldRef.Value());
            end;
            OptionValueCaptionParam[i] := Format(FieldRef.Value());
        end;
    end;

    /// <summary>
    /// Create Failure Message.
    /// </summary>
    /// <param name="AdvancedTextArrayParam">array[4, 3] of Text.</param>
    /// <returns>Return variable FailureMessage of type Text.</returns>
    procedure CreateFailureMessage(AdvancedTextArrayParam: array[4, 3] of Text) FailureMessage: Text
    var
        i: Integer;
        ForTxt: Label 'For';
        NoTextsRecordedTxt: Label 'are no texts recorded.';
    begin
        FailureMessage := ForTxt;

        for i := 1 to ArrayLen(AdvancedTextArrayParam) do
            case i of
                1:

                    if AdvancedTextArrayParam[i] [3] <> '' then
                        FailureMessage := FailureMessage + ' ' + AdvancedTextArrayParam[i] [2] + ' ' + AdvancedTextArrayParam[i] [3];
                2:

                    if AdvancedTextArrayParam[i] [3] <> '' then
                        FailureMessage := FailureMessage + ' ' + AdvancedTextArrayParam[i] [2] + ' ' + AdvancedTextArrayParam[i] [3];
                3:

                    if AdvancedTextArrayParam[i] [3] <> '' then
                        FailureMessage := FailureMessage + ' ' + AdvancedTextArrayParam[i] [2] + ' ' + AdvancedTextArrayParam[i] [3];
                4:

                    if AdvancedTextArrayParam[i] [3] <> '' then
                        FailureMessage := FailureMessage + ' ' + AdvancedTextArrayParam[i] [2] + ' ' + AdvancedTextArrayParam[i] [3];
            end;

        FailureMessage := FailureMessage + ' ' + NoTextsRecordedTxt;

        exit(FailureMessage);
    end;

    /// <summary>
    /// Trace Record Insert.
    /// </summary>
    /// <param name="RecordRefParam">RecordRef.</param>
    /// <param name="UnconditionallyParam">Boolean.</param>
    /// <param name="FieldNoParam">Integer.</param>
    procedure TraceRecordInsert(RecordRefParam: RecordRef; UnconditionallyParam: Boolean; FieldNoParam: Integer)
    begin
        InsertAdvancedTexts(RecordRefParam, UnconditionallyParam, FieldNoParam, true)
    end;

    /// <summary>
    /// Trace Record Change.
    /// </summary>
    /// <param name="xRecordRefParam">RecordRef.</param>
    /// <param name="RecordRefParam">RecordRef.</param>
    /// <param name="FieldNoParam">Integer.</param>
    /// <param name="UnconditionallyParam">Boolean.</param>
    /// <param name="OriginallyTableNoParam">Integer.</param>
    procedure TraceRecordChange(xRecordRefParam: RecordRef; RecordRefParam: RecordRef; FieldNoParam: Integer; UnconditionallyParam: Boolean; OriginallyTableNoParam: Integer)
    var
        FieldRef: FieldRef;
        xFieldRef: FieldRef;
        AdvancedTextArray_L: array[4, 3] of Text;
    begin
        FieldRef := RecordRefParam.Field(FieldNoParam);
        xFieldRef := xRecordRefParam.Field(FieldNoParam);

        if FieldRef.Value() <> xFieldRef.Value() then begin
            FillAdvancedTextArray(RecordRefParam, AdvancedTextArray_L, OptionValueCaption_G);
            DeleteAdvancedText(RecordRefParam, AdvancedTextArray_L, Format(FieldRef.Value()) = '', OriginallyTableNoParam);
            InsertAdvancedTexts(RecordRefParam, UnconditionallyParam, FieldNoParam, Format(FieldRef.Value()) = '')
        end;
    end;

    /// <summary>
    /// Trace Record Delete.
    /// </summary>
    /// <param name="RecordRefParam">RecordRef.</param>
    procedure TraceRecordDelete(RecordRefParam: RecordRef)
    var
        AdvancedTextArray_L: array[4, 3] of Text;
    begin
        FillAdvancedTextArray(RecordRefParam, AdvancedTextArray_L, OptionValueCaption_G);
        DeleteAdvancedText(RecordRefParam, AdvancedTextArray_L, true, 0);
    end;

    /// <summary>
    /// Check Selected Fields.
    /// </summary>
    /// <param name="TableNoParam">Integer.</param>
    /// <param name="FieldNoParam">Integer.</param>
    procedure CheckSelectedFields(TableNoParam: Integer; FieldNoParam: Integer)
    var
        AllObjWithCaption: Record AllObjWithCaption;
        BETFNAdvancedTextMgtTab: Record "BET FN Advanced Text Mgt Tab";
        BETFNAdvTxtMgtTabCat: Record "BET FN Adv Txt Mgt Tab Cat";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        BooleanBuffer_L: Boolean;
        FromFieldNo_L: Integer;
        i: Integer;
        ToFieldNo_L: Integer;
        CannotBeSetForTableErr: Label '%1 cannot be set for Table %2 in %3.', Comment = '%1, %2, %3';
        TableCaption_L: Text;
    begin
        if TableNoParam = 0 then
            exit;

        AllObjWithCaption.Reset();
        AllObjWithCaption.SetRange("Object Type", AllObjWithCaption."Object Type"::Table);
        AllObjWithCaption.SetRange("Object ID", TableNoParam);
        if AllObjWithCaption.FindFirst() then
            TableCaption_L := AllObjWithCaption."Object Caption";

        BETFNAdvTxtMgtTabCat.Reset();
        BETFNAdvTxtMgtTabCat.SetRange("Source Table", TableNoParam);
        if BETFNAdvTxtMgtTabCat.IsEmpty() then
            exit;

        case FieldNoParam of
            BETFNAdvancedTextMgtTab.FieldNo(Sale):
                begin
                    FromFieldNo_L := BETFNAdvTxtMgtTabCat.FieldNo("Sales Quote");
                    ToFieldNo_L := BETFNAdvTxtMgtTabCat.FieldNo("Prepmt. Sales Credit Memo");
                end;
            BETFNAdvancedTextMgtTab.FieldNo(Purchase):
                begin
                    FromFieldNo_L := BETFNAdvTxtMgtTabCat.FieldNo("Purchase Quote");
                    ToFieldNo_L := BETFNAdvTxtMgtTabCat.FieldNo("Prepmt. Purchase Credit Memo");
                end;
            BETFNAdvancedTextMgtTab.FieldNo(Service):
                begin
                    FromFieldNo_L := BETFNAdvTxtMgtTabCat.FieldNo(Reminder);
                    ToFieldNo_L := BETFNAdvTxtMgtTabCat.FieldNo("Service Credit Memo");
                end;
        end;

        if (FromFieldNo_L <> 0) and (ToFieldNo_L <> 0) then begin
            BETFNAdvTxtMgtTabCat.FindSet(false);
            repeat
                Clear(RecordRef);
                RecordRef.GetTable(BETFNAdvTxtMgtTabCat);
                for i := FromFieldNo_L to ToFieldNo_L do begin
                    FieldRef := RecordRef.Field(i);
                    Clear(BooleanBuffer_L);
                    if Evaluate(BooleanBuffer_L, Format(RecordRef.Field(i))) then
                        if BooleanBuffer_L then
                            Error(CannotBeSetForTableErr, FieldRef.Caption(), TableCaption_L, BETFNAdvTxtMgtTabCat.TableCaption());
                end;
            until BETFNAdvTxtMgtTabCat.Next() = 0;
        end;
    end;

    /// <summary>
    /// Trace Sales Header On Insert.
    /// </summary>
    /// <param name="SalesHeaderParam">Record "Sales Header".</param>
    procedure TraceSalesHeaderOnInsert(SalesHeaderParam: Record "Sales Header")
    var
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        RecordRef: RecordRef;
    begin
        // Sales Header Adv Text Mgt insert
        RecordRef.GetTable(SalesHeaderParam);
        BETFNAdvancedTextMgt.TraceRecordInsert(RecordRef, true, SalesHeaderParam.FieldNo("Sell-to Customer No."));
    end;

    /// <summary>
    /// Trace Sales Header On Delete.
    /// </summary>
    /// <param name="SalesHeaderParam">Record "Sales Header".</param>
    procedure TraceSalesHeaderOnDelete(SalesHeaderParam: Record "Sales Header")
    var
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        RecordRef: RecordRef;
    begin
        // Sales Header Adv Text Mgt delete
        RecordRef.GetTable(SalesHeaderParam);
        BETFNAdvancedTextMgt.TraceRecordDelete(RecordRef);
    end;

    /// <summary>
    /// Trace Sales Header Validates.
    /// </summary>
    /// <param name="SalesHeaderParam">Record "Sales Header".</param>
    /// <param name="xSalesHeaderParam">Record "Sales Header".</param>
    /// <param name="FieldNoParam">Integer.</param>
    procedure TraceSalesHeaderValidates(SalesHeaderParam: Record "Sales Header"; xSalesHeaderParam: Record "Sales Header"; FieldNoParam: Integer)
    var
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        RecordRef: RecordRef;
        xRecordRef: RecordRef;
    begin
        // Sales Header Adv Text Mgt "Sell-to Customer No." OnValidate()
        RecordRef.GetTable(SalesHeaderParam);
        xRecordRef.GetTable(xSalesHeaderParam);
        BETFNAdvancedTextMgt.TraceRecordChange(xRecordRef, RecordRef, FieldNoParam, true, Database::"Customer");
    end;

    /// <summary>
    /// Trace Sales Line On Insert.
    /// </summary>
    /// <param name="SalesLineParam">Record "Sales Line".</param>
    procedure TraceSalesLineOnInsert(SalesLineParam: Record "Sales Line")
    var
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        RecordRef: RecordRef;
    begin
        // Sales Line Adv Text Mgt insert
        RecordRef.GetTable(SalesLineParam);
        BETFNAdvancedTextMgt.TraceRecordInsert(RecordRef, true, SalesLineParam.FieldNo("No."));
    end;

    /// <summary>
    /// Trace Sales Line On Delete.
    /// </summary>
    /// <param name="SalesLineParam">Record "Sales Line".</param>
    procedure TraceSalesLineOnDelete(SalesLineParam: Record "Sales Line")
    var
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        RecordRef: RecordRef;
    begin
        // Sales Line Adv Text Mgt delete
        RecordRef.GetTable(SalesLineParam);
        BETFNAdvancedTextMgt.TraceRecordDelete(RecordRef);
    end;

    /// <summary>
    /// Trace Sales Line Validates.
    /// </summary>
    /// <param name="SalesLineParam">Record "Sales Line".</param>
    /// <param name="xSalesLineParam">Record "Sales Line".</param>
    /// <param name="FieldNoParam">Integer.</param>
    procedure TraceSalesLineValidates(SalesLineParam: Record "Sales Line"; xSalesLineParam: Record "Sales Line"; FieldNoParam: Integer)
    var
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        RecordRef: RecordRef;
        xRecordRef: RecordRef;
    begin
        // Sales Line Adv Text Mgt "Type"/"No." OnValidate()
        //SalesLineParam.FieldNo(Type)
        if SalesLineParam."Line No." <> 0 then begin
            RecordRef.GetTable(SalesLineParam);
            xRecordRef.GetTable(xSalesLineParam);
            case xSalesLineParam.Type of
                xSalesLineParam.Type::"G/L Account":
                    BETFNAdvancedTextMgt.TraceRecordChange(xRecordRef, RecordRef, FieldNoParam, true, Database::"G/L Account");
                xSalesLineParam.Type::Item:
                    BETFNAdvancedTextMgt.TraceRecordChange(xRecordRef, RecordRef, FieldNoParam, true, Database::Item);
                xSalesLineParam.Type::Resource:
                    BETFNAdvancedTextMgt.TraceRecordChange(xRecordRef, RecordRef, FieldNoParam, true, Database::Resource);
            end;
        end;
    end;

    /// <summary>
    /// Trace Purchase Line On Delete.
    /// </summary>
    /// <param name="PurchaseLineParam">Record "Purchase Line".</param>
    procedure TracePurchaseLineOnInsert(PurchaseLineParam: Record "Purchase Line")
    var
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        RecordRef: RecordRef;
    begin
        // Purchase Line Adv Text Mgt insert
        RecordRef.GetTable(PurchaseLineParam);
        BETFNAdvancedTextMgt.TraceRecordInsert(RecordRef, true, PurchaseLineParam.FieldNo("No."));
    end;

    /// <summary>
    /// Trace Purchase Line On Delete.
    /// </summary>
    /// <param name="PurchaseLineParam">Record "Purchase Line".</param>
    procedure TracePurchaseLineOnDelete(PurchaseLineParam: Record "Purchase Line")
    var
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        RecordRef: RecordRef;
    begin
        // Purchase Line Adv Text Mgt delete
        RecordRef.GetTable(PurchaseLineParam);
        BETFNAdvancedTextMgt.TraceRecordDelete(RecordRef);
    end;

    /// <summary>
    /// Trace Purchase Line Validates.
    /// </summary>
    /// <param name="PurchaseLineParam">Record "Purchase Line".</param>
    /// <param name="xPurchaseLineParam">Record "Purchase Line".</param>
    /// <param name="FieldNoParam">Integer.</param>
    procedure TracePurchaseLineValidates(PurchaseLineParam: Record "Purchase Line"; xPurchaseLineParam: Record "Purchase Line"; FieldNoParam: Integer)
    var
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        RecordRef: RecordRef;
        xRecordRef: RecordRef;
    begin
        // Purchase Line Adv Text Mgt "Type"/"No." OnValidate()
        if PurchaseLineParam."Line No." <> 0 then begin
            RecordRef.GetTable(PurchaseLineParam);
            xRecordRef.GetTable(xPurchaseLineParam);
            case xPurchaseLineParam.Type of
                xPurchaseLineParam.Type::"G/L Account":
                    BETFNAdvancedTextMgt.TraceRecordChange(xRecordRef, RecordRef, FieldNoParam, true, Database::"G/L Account");
                xPurchaseLineParam.Type::Item:
                    BETFNAdvancedTextMgt.TraceRecordChange(xRecordRef, RecordRef, FieldNoParam, true, Database::Item);
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAttachAdvancedText(var SrcRecordRef: RecordRef; var DstRecordRefParam: RecordRef; var Date: Date; var LanguageCode: Code[10]; var UnconditionallyParam: Boolean; var FieldNoParam: Integer; var DeleteManuallyTextsParam: Boolean; var Autotext: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExitTableFilter(var BETFNAdvancedTextMgtHdrParamT: Record "BET FN Advanced Text Mgt Hdr"; SrcRecordRefParam: RecordRef; DstRecordRefParam: RecordRef; var IsHandled: Boolean)
    begin
    end;
}

