#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594485 "BET FD Create IN PRICAT"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateINPRICATs();
    end;

    /// <summary>
    /// Creates EDI document IN PRICAT
    /// </summary>
    local procedure CreateINPRICATs()
    var
        BETFDCreateSize: Codeunit "BET FD Create Size";
    begin
        BETFDCreateSize.CreateItemCategorySizeRuns();
        CreateINPRICAT('70001', '17178', '1234', 'Dark gray', 'ITEMCAT1', 'DG1', '38', 'EON24', 'AUT24', 'Flora leggings', '017', '103', 'DG', '38', 'EON', '24/2', '4180121522660');
        CreateINPRICAT('K00100', '17179', '5678', 'Blue', 'ITEMCAT2', 'DG2', '36', 'LUXE24', 'SUM25', 'Sport leggings', '012', '103', 'DG', '36', 'LUXE', '25/1', '1817822454220');
    end;

    /// <summary>
    /// Creates IN PRICAT
    /// </summary>
    /// <param name="VendorNo"></param>
    /// <param name="VendorItemNo"></param>
    /// <param name="VendorColourCode"></param>
    /// <param name="VendorColourText"></param>
    /// <param name="VendorItemCatCode"></param>
    /// <param name="VendorSizeRunCode"></param>
    /// <param name="VendorSizeCode"></param>
    /// <param name="VendorBrandCode"></param>
    /// <param name="VendorSeasonCode"></param>
    /// <param name="VendorItemDescription"></param>
    /// <param name="InternalColour"></param>
    /// <param name="InternalItemCat"></param>
    /// <param name="InternalSizeRun"></param>
    /// <param name="InternalSize"></param>
    /// <param name="InternalBrand"></param>
    /// <param name="InternalSeason"></param>
    /// <param name="EANCode"></param>
    local procedure CreateINPRICAT(VendorNo: Code[20]; VendorItemNo: Text[20]; VendorColourCode: Text[35]; VendorColourText: Text[35]; VendorItemCatCode: Code[35]; VendorSizeRunCode: Code[35]; VendorSizeCode: Code[35]; VendorBrandCode: Code[35]; VendorSeasonCode: Code[35]; VendorItemDescription: Text[70]; InternalColour: Code[35]; InternalItemCat: Code[20]; InternalSizeRun: Code[10]; InternalSize: Code[10]; InternalBrand: Code[10]; InternalSeason: Code[10]; EANCode: Text[13])
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion";
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Con";
        BETFNEDISizeConversion: Record "BET FN EDI Size Conversion";
        BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion";
        BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion";
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        CurrencyCode: Text[3];
        PurchasePrice: Text[17];
        SalesPrice: Text[17];
    begin
        Vendor.Get(VendorNo);

        BETFNEDIPartner.Get(Vendor."BET FN EDI Partner Code");
        BETFNGLNParticipants.SetRange(SourceType, BETFNGLNParticipants.SourceType::Vendor);
        BETFNGLNParticipants.SetRange("Source No.", VendorNo);
        if BETFNGLNParticipants.FindFirst() then
            BETFNGLNSender.Get(BETFNGLNParticipants.GLN);

        BETFNGLNParticipants.Reset();
        BETFNGLNParticipants.SetRange(SourceType, BETFNGLNParticipants.SourceType::"Own ILN");
        BETFNGLNParticipants.SetRange("Source No.", '');
        BETFNGLNParticipants.SetRange("Attached to Company", CompanyName());
        if BETFNGLNParticipants.FindFirst() then
            BETFNGLNReceiver.Get(BETFNGLNParticipants.GLN);
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify(true);

        CreateINPRICATHeader(BETFNINPRICATHeader, BETFNGLNSender.GLN, BETFNGLNReceiver.GLN);

        CreateEDIColourConversion(BETFNEDIColourConversion, Vendor."No.", VendorColourCode, VendorColourText, BETFNEDIPartner.Code, InternalColour, VendorColourCode, CopyStr(VendorColourText, 1, 30));
        CreateVendorColour(BETFNVendorColour, Vendor."No.", VendorColourCode, VendorColourText, InternalColour);

        CreateEDIItemCatConversion(BETFNEDIItemCategoryConv, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, InternalItemCat);

        CreateEDISizeConversion(BETFNEDISizeConversion, Vendor."No.", VendorSizeRunCode, VendorSizeCode, VendorItemCatCode, '', '', BETFNEDIPartner.Code, InternalItemCat, InternalSizeRun, InternalSize);

        CreateEDIBrandConversion(BETFNEDIBrandConversion, Vendor."No.", VendorBrandCode, BETFNEDIPartner.Code, InternalBrand);

        CreateEDISeasonConversion(BETFNEDISeasonConversion, Vendor."No.", VendorSeasonCode, BETFNEDIPartner.Code, InternalSeason);

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        PurchasePrice := '1000';
        SalesPrice := '2000';

        BETFNINPRICATLine.Init();
        BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
        BETFNINPRICATLine."Line No." := 10000;
        BETFNINPRICATLine."Record Key" := 'PRICAT';
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINPRICATLine."GLN Vendor" := BETFNGLNSender.GLN;
        BETFNINPRICATLine."GLN Customer" := BETFNGLNReceiver.GLN;
        BETFNINPRICATLine.EAN := EANCode;
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo;
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode;
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText;
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription;
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice;
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode;
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice;
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode;
        BETFNINPRICATLine.Colour := VendorColourCode;
        BETFNINPRICATLine."Product Group Code Vendor" := VendorItemCatCode;
        BETFNINPRICATLine.Season := VendorSeasonCode;
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode;
        BETFNINPRICATLine.Insert();
    end;

    /// <summary>
    /// Creates IN PRICAT Header
    /// </summary>
    /// <param name="BETFNINPRICATHeader"></param>
    /// <param name="IDSender"></param>
    /// <param name="IDReceiver"></param>
    local procedure CreateINPRICATHeader(var BETFNINPRICATHeader: Record "BET FN IN PRICAT Header"; IDSender: Text[35]; IDReceiver: Text[35])
    begin
        BETFNINPRICATHeader.Init();
        BETFNINPRICATHeader."No." := '';
        BETFNINPRICATHeader.Insert(true);
        BETFNINPRICATHeader.Description := 'Demo Data INPRICAT';
        BETFNINPRICATHeader."Import Date" := WorkDate();
        BETFNINPRICATHeader."Import Time" := System.Time();
        BETFNINPRICATHeader."ID Sender" := IDSender;
        BETFNINPRICATHeader."ID Receiver" := IDReceiver;
        BETFNINPRICATHeader.Modify();
    end;

    /// <summary>
    /// Creates EDI Colout Conversion
    /// </summary>
    /// <param name="BETFNEDIColourConversion"></param>
    /// <param name="VendorNo"></param>
    /// <param name="VendorColourCode"></param>
    /// <param name="VendorColourText"></param>
    /// <param name="EDIPartnerCode"></param>
    /// <param name="ColourCodeInternal"></param>
    /// <param name="VendorColourCodeInternal"></param>
    /// <param name="VendorColourDescriptionInternal"></param>
    local procedure CreateEDIColourConversion(var BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion"; VendorNo: Code[20]; VendorColourCode: Text[35]; VendorColourText: Text[35]; EDIPartnerCode: Code[10]; ColourCodeInternal: Text[35]; VendorColourCodeInternal: Code[35]; VendorColourDescriptionInternal: Text[30])
    begin
        BETFNEDIColourConversion.Init();
        BETFNEDIColourConversion."Vendor No. internal" := VendorNo;
        BETFNEDIColourConversion."Vendor Colour" := VendorColourCode;
        BETFNEDIColourConversion."Vendor Colour Text" := VendorColourText;
        BETFNEDIColourConversion."EDI Partner Code" := EDIPartnerCode;
        BETFNEDIColourConversion."Colour (internal)" := ColourCodeInternal;
        BETFNEDIColourConversion."Vendor Colour (internal)" := VendorColourCodeInternal;
        BETFNEDIColourConversion."Vendor Colour Descr. (int.) 2" := VendorColourDescriptionInternal;
        BETFNEDIColourConversion.Insert(true);
    end;

    /// <summary>
    /// Creates EDI Item Category Conversion
    /// </summary>
    /// <param name="BETFNEDIItemCategoryConv"></param>
    /// <param name="VendorNo"></param>
    /// <param name="VendorItemCatCode"></param>
    /// <param name="BTEItemCatCode"></param>
    /// <param name="MODAItemCatCode"></param>
    /// <param name="EDIPartnerCode"></param>
    /// <param name="ItemCategoryCodeInternal"></param>
    local procedure CreateEDIItemCatConversion(var BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Con"; VendorNo: Code[20]; VendorItemCatCode: Code[35]; BTEItemCatCode: Code[10]; MODAItemCatCode: Code[10]; EDIPartnerCode: Code[10]; ItemCategoryCodeInternal: Code[20])
    begin
        BETFNEDIItemCategoryConv.Init();
        BETFNEDIItemCategoryConv."Vendor No. internal" := VendorNo;
        BETFNEDIItemCategoryConv."Vendor Item Category Code" := VendorItemCatCode;
        BETFNEDIItemCategoryConv."BTE Item Category Code" := BTEItemCatCode;
        BETFNEDIItemCategoryConv."MODA Item Category Code" := MODAItemCatCode;
        BETFNEDIItemCategoryConv."EDI Partner Code" := EDIPartnerCode;
        BETFNEDIItemCategoryConv.Validate("Item Category Code", ItemCategoryCodeInternal);
        BETFNEDIItemCategoryConv.Insert(true);
    end;

    /// <summary>
    /// Creates EDI Size Conversion
    /// </summary>
    /// <param name="BETFNEDISizeConversion"></param>
    /// <param name="VendorNo"></param>
    /// <param name="VendorSizeRunCode"></param>
    /// <param name="VendorSizeCode"></param>
    /// <param name="VendorItemCatCode"></param>
    /// <param name="BTEItemCatCode"></param>
    /// <param name="MODAItemCatCode"></param>
    /// <param name="EDIPartnerCode"></param>
    /// <param name="ItemCategoryCodeInternal"></param>
    /// <param name="SizeRunCodeInternal"></param>
    /// <param name="SizeCodeInternal"></param>
    local procedure CreateEDISizeConversion(BETFNEDISizeConversion: Record "BET FN EDI Size Conversion"; VendorNo: Code[20]; VendorSizeRunCode: Code[35]; VendorSizeCode: Code[35]; VendorItemCatCode: Code[35]; BTEItemCatCode: Code[10]; MODAItemCatCode: Code[10]; EDIPartnerCode: Code[10]; ItemCategoryCodeInternal: Code[20]; SizeRunCodeInternal: Code[10]; SizeCodeInternal: Code[10])
    begin
        BETFNEDISizeConversion.Init();
        BETFNEDISizeConversion."Vendor No. internal" := VendorNo;
        BETFNEDISizeConversion."Vendor Size Run" := VendorSizeRunCode;
        BETFNEDISizeConversion."Vendor Size" := VendorSizeCode;
        BETFNEDISizeConversion."Vendor Item Category Code" := VendorItemCatCode;
        BETFNEDISizeConversion."BTE Item Category Code" := BTEItemCatCode;
        BETFNEDISizeConversion."MODA Item Category Code" := MODAItemCatCode;
        BETFNEDISizeConversion."EDI Partner Code" := EDIPartnerCode;
        BETFNEDISizeConversion."Item Category Code" := ItemCategoryCodeInternal;
        BETFNEDISizeConversion.Validate("Size Run (internal)", SizeRunCodeInternal);
        BETFNEDISizeConversion."Size (internal)" := SizeCodeInternal;
        BETFNEDISizeConversion.Insert(true);
    end;

    /// <summary>
    /// Creates EDI Season Conversion
    /// </summary>
    /// <param name="BETFNEDISeasonConversion"></param>
    /// <param name="VendorNo"></param>
    /// <param name="VendorSeasonCode"></param>
    /// <param name="EDIPartnerCode"></param>
    /// <param name="SeasonCodeInternal"></param>
    local procedure CreateEDISeasonConversion(var BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion"; VendorNo: Code[20]; VendorSeasonCode: Code[35]; EDIPartnerCode: Code[10]; SeasonCodeInternal: Code[10])
    begin
        BETFNEDISeasonConversion.Init();
        BETFNEDISeasonConversion."Vendor No. internal" := VendorNo;
        BETFNEDISeasonConversion."Vendor Season" := VendorSeasonCode;
        BETFNEDISeasonConversion."EDI Partner Code" := EDIPartnerCode;
        BETFNEDISeasonConversion."Season (internal)" := SeasonCodeInternal;
        BETFNEDISeasonConversion.Insert(true);
    end;

    /// <summary>
    /// Creates EDI Brand Conversion
    /// </summary>
    /// <param name="BETFNEDIBrandConversion"></param>
    /// <param name="VendorNo"></param>
    /// <param name="VendorBrandCode"></param>
    /// <param name="EDIPartnerCode"></param>
    /// <param name="BrandCodeInternal"></param>
    local procedure CreateEDIBrandConversion(var BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion"; VendorNo: Code[20]; VendorBrandCode: Code[35]; EDIPartnerCode: Code[10]; BrandCodeInternal: Code[10])
    begin
        BETFNEDIBrandConversion.Init();
        BETFNEDIBrandConversion."Vendor No. internal" := VendorNo;
        BETFNEDIBrandConversion."Vendor Brand" := VendorBrandCode;
        BETFNEDIBrandConversion."EDI Partner Code" := EDIPartnerCode;
        BETFNEDIBrandConversion."Brand (internal)" := BrandCodeInternal;
        BETFNEDIBrandConversion.Insert(true);
    end;

    /// <summary>
    /// Creates Vendor Colour
    /// </summary>
    /// <param name="BETFNVendorColour"></param>
    /// <param name="VendorNo"></param>
    /// <param name="VendorColourCode"></param>
    /// <param name="VendorColourText"></param>
    /// <param name="ColourCodeInternal"></param>
    local procedure CreateVendorColour(var BETFNVendorColour: Record "BET FN Vendor Colour"; VendorNo: Code[20]; VendorColourCode: Text[35]; VendorColourText: Text[35]; ColourCodeInternal: Code[35])
    begin
        BETFNVendorColour.Init();
        BETFNVendorColour."Vendor No." := VendorNo;
        BETFNVendorColour.Validate("Vendor Colour Code", VendorColourCode);
        BETFNVendorColour."Vendor Colour Description 2" := CopyStr(VendorColourCode + ' ' + VendorColourText, 1, MaxStrLen(BETFNVendorColour."Vendor Colour Description 2"));
        if ColourCodeInternal <> '' then
            BETFNVendorColour.Validate("Colour Code", ColourCodeInternal);
        BETFNVendorColour.Insert();
    end;
}