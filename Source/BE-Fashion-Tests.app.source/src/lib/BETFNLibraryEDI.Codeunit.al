/// <summary>
/// This codeunit provides a library for EDI related functionality.
/// 
/// [FEATURE] [edi]
/// </summary>
codeunit 92012 "BET FN Library - EDI"
{
    
    Access = Internal;
    EventSubscriberInstance = Manual;

    var
        LibraryUtility: Codeunit "Library - Utility";
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";

    /// <summary>
    /// Create EDI Partner
    /// </summary>
    procedure CreateEDIPartner(var BETFNEDIPartner: Record "BET FN EDI Partner")
    begin
        BETFNEDIPartner.Init();
        BETFNEDIPartner.Code := LibraryUtility.GenerateRandomCode(BETFNEDIPartner.FieldNo(Code), Database::"BET FN EDI Partner");
        BETFNEDIPartner.SendPackageData := Enum::"BET FN EDI Send Package Data"::"No Package";
        BETFNEDIPartner.Insert(true);
    end;

    procedure CreateGLN(var BETFNGLN: Record "BET FN GLN")
    var
        LibraryRandom: Codeunit "Library - Random";
        I: Integer;
        String: Text[13];
    begin
        LibraryRandom.Init();
        for I := 1 to 13 do
            String[I] := LibraryRandom.RandIntInRange(48, 57);

        BETFNGLN.Init();
        BETFNGLN.GLN := String;
        BETFNGLN.Insert(true);
    end;

    procedure CreateGLN(var BETFNGLN: Record "BET FN GLN"; GLN: Text[13])
    begin
        BETFNGLN.Init();
        BETFNGLN.GLN := GLN;
        BETFNGLN.Insert(true);
    end;

    [Obsolete('#37238 Pending removal - usage of obsolete parameter, replaced by internal proc. "CreateGLNParticipant" without "Parameter 1', '25.5')]
    procedure CreateGLNParticipant(var BETFNGLNParticipants: Record "BET FN GLN Participants"; GLN: Text[13]; SourceType: Option Vendor,Customer,Location,"Ship-to Address",,"Own ILN"; SourceNo: Code[20]; SourceNo2: Code[20]; Parameter1: Code[10])
    var
        RecordRef: RecordRef;
    begin
        BETFNGLNParticipants.Init();
        BETFNGLNParticipants.GLN := GLN;
        RecordRef.GetTable(BETFNGLNParticipants);
        BETFNGLNParticipants."Line No." := LibraryUtility.GetNewLineNo(RecordRef, BETFNGLNParticipants.FieldNo("Line No."));
        BETFNGLNParticipants."Source Type" := SourceType;
        BETFNGLNParticipants.Validate("Source No.", SourceNo);
        if SourceNo2 <> '' then
            BETFNGLNParticipants.Validate("Source No. 2", SourceNo2);
        BETFNGLNParticipants."Parameter 1" := Parameter1;
        BETFNGLNParticipants.Insert();
    end;

    internal procedure CreateGLNParticipant(var BETFNGLNParticipants: Record "BET FN GLN Participants"; GLN: Text[13]; SourceType: Enum "BET FN EDI Source Part. Type"; SourceNo: Code[20]; SourceNo2: Code[20])
    var
        RecordRef: RecordRef;
    begin
        BETFNGLNParticipants.Init();
        BETFNGLNParticipants.GLN := GLN;
        RecordRef.GetTable(BETFNGLNParticipants);
        BETFNGLNParticipants."Line No." := LibraryUtility.GetNewLineNo(RecordRef, BETFNGLNParticipants.FieldNo("Line No."));
        BETFNGLNParticipants."SourceType" := SourceType;
        BETFNGLNParticipants.Validate("Source No.", SourceNo);
        if SourceNo2 <> '' then
            BETFNGLNParticipants.Validate("Source No. 2", SourceNo2);
        BETFNGLNParticipants.Insert();
    end;

    procedure CreateINPRICATHEADER(var BETFNINPRICATHeader: Record "BET FN IN PRICAT Header"; IDSender: Text[35]; IDReceiver: Text[35])
    begin
        BETFNINPRICATHeader.Init();
        BETFNINPRICATHeader."No." := '';
        BETFNINPRICATHeader.Insert(true);
        BETFNINPRICATHeader.Description := CopyStr(LibraryUtility.GenerateRandomText(MaxStrLen(BETFNINPRICATHeader.Description)), 1, MaxStrLen(BETFNINPRICATHeader.Description));
        BETFNINPRICATHeader."Import Date" := WorkDate();
        BETFNINPRICATHeader."Import Time" := System.Time();
        BETFNINPRICATHeader."ID Sender" := IDSender;
        BETFNINPRICATHeader."ID Receiver" := IDReceiver;
        BETFNINPRICATHeader.Modify();
    end;

    procedure CreateEDIColourConversion(var BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion"; VendorNo: Code[20]; VendorColourCode: Text[35]; VendorColourText: Text[35]; EDIPartnerCode: Code[10]; ColourCodeInternal: Text[35]; VendorColourCodeInternal: Code[35]; VendorColourDescriptionInternal: Text[30])
    begin
        BETFNEDIColourConversion.Init();
        BETFNEDIColourConversion."Vendor No. internal" := VendorNo;
        BETFNEDIColourConversion."Vendor Colour" := VendorColourCode;
        BETFNEDIColourConversion."Vendor Colour Text" := VendorColourText;
        BETFNEDIColourConversion."Creation Date" := WorkDate();
        BETFNEDIColourConversion."EDI Partner Code" := EDIPartnerCode;
        BETFNEDIColourConversion.Validate("Colour (internal)", ColourCodeInternal);
        BETFNEDIColourConversion."Vendor Colour (internal)" := VendorColourCodeInternal;
        BETFNEDIColourConversion."Vendor Colour Descr. (int.) 2" := VendorColourDescriptionInternal;
        BETFNEDIColourConversion.Insert(true);
    end;

#pragma warning disable AL0432
    procedure CreateEDIItemCatConv(var BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv"; VendorNo: Code[20]; VendorItemCatCode: Code[35]; BTEItemCatCode: Code[10]; MODAItemCatCode: Code[10]; EDIPartnerCode: Code[10]; ItemCategoryCodeInternal: Code[20])
#pragma warning restore AL0432
    begin
        BETFNEDIItemCategoryConv.Init();
        BETFNEDIItemCategoryConv."Vendor No. internal" := VendorNo;
        BETFNEDIItemCategoryConv."Vendor Item Category Code" := VendorItemCatCode;
        BETFNEDIItemCategoryConv."BTE Item Category Code" := BTEItemCatCode;
        BETFNEDIItemCategoryConv."MODA Item Category Code" := MODAItemCatCode;
        BETFNEDIItemCategoryConv."Creation Date" := WorkDate();
        BETFNEDIItemCategoryConv."EDI Partner Code" := EDIPartnerCode;
        BETFNEDIItemCategoryConv.Validate("Item Category Code", ItemCategoryCodeInternal);
        BETFNEDIItemCategoryConv.Insert(true);
    end;

    procedure CreateEDIItemCatConversion(var BETFNEDIItemCategoryCon: Record "BET FN EDI Item Category Con"; VendorNo: Code[20]; VendorItemCatCode: Code[35]; BTEItemCatCode: Code[10]; MODAItemCatCode: Code[10]; EDIPartnerCode: Code[10]; ItemCategoryCodeInternal: Code[20])
    begin
        BETFNEDIItemCategoryCon.Init();
        BETFNEDIItemCategoryCon."Vendor No. internal" := VendorNo;
        BETFNEDIItemCategoryCon."Vendor Item Category Code" := VendorItemCatCode;
        BETFNEDIItemCategoryCon."BTE Item Category Code" := BTEItemCatCode;
        BETFNEDIItemCategoryCon."MODA Item Category Code" := MODAItemCatCode;
        BETFNEDIItemCategoryCon."Creation Date" := WorkDate();
        BETFNEDIItemCategoryCon."EDI Partner Code" := EDIPartnerCode;
        BETFNEDIItemCategoryCon.Validate("Item Category Code", ItemCategoryCodeInternal);
        BETFNEDIItemCategoryCon.Insert(true);
    end;

    procedure CreateEDISizeConversion(BETFNEDISizeConversion: Record "BET FN EDI Size Conversion"; VendorNo: Code[20]; VendorSizeRunCode: Code[35]; VendorSizeCode: Code[35]; VendorItemCatCode: Code[35]; BTEItemCatCode: Code[10]; MODAItemCatCode: Code[10]; EDIPartnerCode: Code[10]; ItemCategoryCodeInternal: Code[20]; SizeRunCodeInternal: Code[10]; SizeCodeInternal: Code[10])
    begin
        BETFNEDISizeConversion.Init();
        BETFNEDISizeConversion."Vendor No. internal" := VendorNo;
        BETFNEDISizeConversion."Vendor Size Run" := VendorSizeRunCode;
        BETFNEDISizeConversion."Vendor Size" := VendorSizeCode;
        BETFNEDISizeConversion."Creation Date" := WorkDate();
        BETFNEDISizeConversion."Vendor Item Category Code" := VendorItemCatCode;
        BETFNEDISizeConversion."BTE Item Category Code" := BTEItemCatCode;
        BETFNEDISizeConversion."MODA Item Category Code" := MODAItemCatCode;
        BETFNEDISizeConversion."EDI Partner Code" := EDIPartnerCode;
        BETFNEDISizeConversion."Item Category Code" := ItemCategoryCodeInternal;
        BETFNEDISizeConversion.Validate("Size Run (internal)", SizeRunCodeInternal);
        BETFNEDISizeConversion.Validate("Size (internal)", SizeCodeInternal);
        BETFNEDISizeConversion.Insert(true);
    end;

    procedure CreateEDISeasonConversion(var BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion"; VendorNo: Code[20]; VendorSeasonCode: Code[35]; EDIPartnerCode: Code[10]; SeasonCodeInternal: Code[10])
    begin
        BETFNEDISeasonConversion.Init();
        BETFNEDISeasonConversion."Vendor No. internal" := VendorNo;
        BETFNEDISeasonConversion."Vendor Season" := VendorSeasonCode;
        BETFNEDISeasonConversion."Creation Date" := WorkDate();
        BETFNEDISeasonConversion."EDI Partner Code" := EDIPartnerCode;
        BETFNEDISeasonConversion.Validate("Season (internal)", SeasonCodeInternal);
        BETFNEDISeasonConversion.Insert(true);
    end;

    procedure CreateEDIBrandConversion(var BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion"; VendorNo: Code[20]; VendorBrandCode: Code[35]; EDIPartnerCode: Code[10]; BrandCodeInternal: Code[10])
    begin
        BETFNEDIBrandConversion.Init();
        BETFNEDIBrandConversion."Vendor No. internal" := VendorNo;
        BETFNEDIBrandConversion."Vendor Brand" := VendorBrandCode;
        BETFNEDIBrandConversion."Creation Date" := WorkDate();
        BETFNEDIBrandConversion."EDI Partner Code" := EDIPartnerCode;
        BETFNEDIBrandConversion.Validate("Brand (internal)", BrandCodeInternal);
        BETFNEDIBrandConversion.Insert(true);
    end;

    procedure ProcessINPRICAT(BETFNINPRICATHeader: Record "BET FN IN PRICAT Header")
    var
        BETFNINPRICATMgt: Codeunit "BET FN IN PRICAT Mgt";
    begin
        BETFNINPRICATMgt.ProcessInPricat(BETFNINPRICATHeader, true, false);
    end;

    procedure CreateVendorColour(var BETFNVendorColour: Record "BET FN Vendor Colour"; VendorNo: Code[20]; VendorColourCode: Text[35]; VendorColourText: Text[35]; ColourCodeInternal: Code[35])
    begin
        BETFNVendorColour.Init();
        BETFNVendorColour."Vendor No." := VendorNo;
        BETFNVendorColour."Vendor Colour Code" := VendorColourCode;
        BETFNVendorColour."PRICAT Colour and Description" := CopyStr(VendorColourCode + ' ' + VendorColourText, 1, MaxStrLen(BETFNVendorColour."PRICAT Colour and Description"));
        BETFNVendorColour."Vendor Colour Description 2" := CopyStr(BETFNVendorColour."PRICAT Colour and Description", 1, MaxStrLen(BETFNVendorColour."Vendor Colour Description 2"));
        if ColourCodeInternal <> '' then
            BETFNVendorColour.Validate("Colour Code", ColourCodeInternal);
        BETFNVendorColour.Insert();
    end;

    procedure CreateEDIErrorCode(var BETFNEDIErrorCodes: Record "BET FN EDI Error Codes"; MessageType: Option; Description: Text[250])
    begin
        BETFNEDIErrorCodes.Init();
        BETFNEDIErrorCodes."Error Code" := LibraryUtility.GenerateRandomCode(BETFNEDIErrorCodes.FieldNo("Error Code"), Database::"BET FN EDI Error Codes");
        BETFNEDIErrorCodes."Message Type" := Enum::"BET FN EDI Error Msg. Type".FromInteger(MessageType);
        BETFNEDIErrorCodes."Error Description" := Description;
        BETFNEDIErrorCodes.Insert();
    end;

    procedure CreateEDIPartnerOrderType(var BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type"; EDIPartnerCode: Code[10]; OrderType: Integer; OrderTypeCode: Code[10]; CreateOUTORDRSP: Integer; CreateOUTPRICAT: Integer; CreateOUTORDER: Integer)
    begin
        BETFNEDIPartnerOrderType.Init();
        BETFNEDIPartnerOrderType."EDI Partner Code" := EDIPartnerCode;
        BETFNEDIPartnerOrderType."Order Type" := OrderType;
        BETFNEDIPartnerOrderType."Order Code" := OrderTypeCode;
        BETFNEDIPartnerOrderType."Create OUT ORDRSP" := Enum::"BET FN EDI OUT Processing Type".FromInteger(CreateOUTORDRSP);
        BETFNEDIPartnerOrderType."CreateOUTPRICAT" := Enum::"BET FN EDI OUT Processing Type".FromInteger(CreateOUTPRICAT);
        BETFNEDIPartnerOrderType."CreateOUTORDERS" := Enum::"BET FN EDI OUT Processing Type".FromInteger(CreateOUTORDER);
        BETFNEDIPartnerOrderType.Insert();
    end;
    #region Initialize Functions

    procedure SetEDICurrency()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Get();
        BETFNEDISetup."LCY Code ISO" := 'EUR';
        BETFNEDISetup.Modify();
    end;

    procedure EnableEDIDocumentProcessing()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Get();
        BETFNEDISetup."Process IN DESADV" := true;
        BETFNEDISetup."Process IN INVOIC" := true;
        BETFNEDISetup."Process IN INVRPT" := true;
        BETFNEDISetup."Process IN ORDERS" := true;
        BETFNEDISetup."Process IN ORDRSP" := true;
        BETFNEDISetup."Process IN PRICAT" := true;
#pragma warning disable AL0432 // Task#37394
        BETFNEDISetup."Process IN REMADV" := true;
#pragma warning restore AL0432 // Task#37394
        BETFNEDISetup."Process IN SLSRPT" := true;
        BETFNEDISetup.Modify();
    end;

    procedure CreateOwnGLN()
    var
        BETFNGLN: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
    begin
        CreateGLN(BETFNGLN);
        CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := CopyStr(CompanyName(), 1, MaxStrLen(BETFNGLNParticipants."Attached to Company"));
        BETFNGLNParticipants.Modify();
    end;

    #endregion Initialize Functions

    #region [field length feature]
    procedure DisableNewFieldLength()
    begin
        // turn off new field length feature
        if UnbindSubscription(BETFNLibraryEDI) then;
    end;

    procedure EnableNewFieldLength()
    begin
        // turn on new field length feature
        if UnbindSubscription(BETFNLibraryEDI) then;
        BindSubscription(BETFNLibraryEDI);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Feature Key Mgt", OnIsCronusEDIFieldLengthEnabled, '', false, false)]
    local procedure OnIsCronusEDIFieldLengthEnabled(var Result: Boolean);
    begin
        Result := true;
    end;
    #endregion [field length feature]
}

