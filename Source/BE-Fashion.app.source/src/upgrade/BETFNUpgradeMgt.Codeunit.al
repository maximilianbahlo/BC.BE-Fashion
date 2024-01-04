codeunit 5079240 "BET FN Upgrade Mgt"
{
    Subtype = Upgrade;

    trigger OnUpgradePerCompany()
    var
        UpgradeTagMgt: Codeunit "Upgrade Tag";
    begin
        // Brand Pictures
        // Check whether the tag has been used before, and if so, don't run upgrade code
        if not UpgradeTagMgt.HasUpgradeTag(GetMoveBrandPicturesUpgradeTag()) then begin
            MoveBrandPictures();
            UpgradeTagMgt.SetUpgradeTag(GetMoveBrandPicturesUpgradeTag());
        end;

        // Copy Item Description to Item Variant
        if not UpgradeTagMgt.HasUpgradeTag(GetSyncItemVariantDescriptionTag()) then begin
            CopyItemDescriptionToItemVariant();
            UpgradeTagMgt.SetUpgradeTag(GetSyncItemVariantDescriptionTag());
        end;

        // Sequence Size in Item Variants
        if not UpgradeTagMgt.HasUpgradeTag(GetVariantSequenceSizeTag()) then begin
            UpdateVariantSequenceSize();
            UpgradeTagMgt.SetUpgradeTag(GetVariantSequenceSizeTag());
        end;

        // Use thumbnails in external documents as default
        if not UpgradeTagMgt.HasUpgradeTag(GetDefaulThumbnailsTag()) then begin
            UpdateUseThumbnailInExternalDocuments();
            UpgradeTagMgt.SetUpgradeTag(GetDefaulThumbnailsTag());
        end;

        // Update sales bonus type from option to enum 
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateSalesBonusTypesTag()) then begin
            UpdateSalesBonusTypes();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateSalesBonusTypesTag());
        end;

        // Update price class ranges sign from option to enum
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdatePriceClassRangeSignsTag()) then begin
            UpdatePriceClassRangeSigns();
            UpgradeTagMgt.SetUpgradeTag(GetUpdatePriceClassRangeSignsTag());
        end;

        // Update label type process from option to enum
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateLabelTypeProcessTag()) then begin
            UpdateLabelTypeProcess();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateLabelTypeProcessTag());
        end;

        // Update sanction to deficiency
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateSanctionTag()) then begin
            UpdateSanction();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateSanctionTag());
        end;

        // Default label report
        if not UpgradeTagMgt.HasUpgradeTag(GetDefaultLabelReportIDTag()) then begin
            SetDefaultLabelReportID();
            UpgradeTagMgt.SetUpgradeTag(GetDefaultLabelReportIDTag());
        end;

        // Add Reduction Date to Price Notification Entries
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdatePriceNotifReductionDateTag()) then begin
            UpdatePriceNotifReductionDate();
            UpgradeTagMgt.SetUpgradeTag(GetUpdatePriceNotifReductionDateTag());
        end;

        // Insert EDI IN Interface implementations
        if not UpgradeTagMgt.HasUpgradeTag(GetInsertEDIINInterfaceImplematationsTag()) then begin
            InsertEDIINInterfaceImplementations();
            UpgradeTagMgt.SetUpgradeTag(GetInsertEDIINInterfaceImplematationsTag());
        end;

        // Move Azure Blob storage keys to isolated storage
        if not UpgradeTagMgt.HasUpgradeTag(GetMoveAzBlobStorageKeysToIsolatedStorageTag()) then begin
            MoveAzBlobStorageKeysToIsolatedStorage();
            UpgradeTagMgt.SetUpgradeTag(GetMoveAzBlobStorageKeysToIsolatedStorageTag());
        end;

        // Copy Vendor Colour Description
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateVendorColourDescriptionTag()) then begin
            UpdateVendorColourDescription();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateVendorColourDescriptionTag());
        end;

        // Copy Property Text Description
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdatePropertyTextDescriptionTag()) then begin
            UpdatePropertyTextDescription();
            UpgradeTagMgt.SetUpgradeTag(GetUpdatePropertyTextDescriptionTag());
        end;

        // Disable Checklist Setup
        if not UpgradeTagMgt.HasUpgradeTag(GetDisableChecklistSetupTag()) then begin
            DisableChecklistSetup();
            UpgradeTagMgt.SetUpgradeTag(GetDisableChecklistSetupTag());
        end;

        // Remove Value Entry No. from OutSlsrpt Entries created from Item Ledger Entries
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveValueEntryNoFromOutSlsrptTag()) then begin
            RemoveValueEntryNoFromOutSlsrpt();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveValueEntryNoFromOutSlsrptTag());
        end;

        // Remove archive fields from Package Archive Header and Package Archive Line
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveArchiveFieldsFromPackageArchiveTag()) then begin
            RemoveArchiveFieldsFromPackageArchive();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveArchiveFieldsFromPackageArchiveTag());
        end;

        // Update Fashion Setup Check Identcard Existing
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateFashionSetupCheckIdentcardExistingTag()) then begin
            UpdateFashionSetupCheckIdentcardExisting();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateFashionSetupCheckIdentcardExistingTag());
        end;

        // Remove Creation Date field
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationDateTag()) then begin
            RemoveCreationDate();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationDateTag());
        end;


        //Remove Creation and Modified fields from Admeas
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationAndModifiedFieldsFromAdmeasTag()) then begin
            RemoveCreationAndModifiedFieldsFromAdmeas();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationAndModifiedFieldsFromAdmeasTag());
        end;

        // Remove Restacking Created User/Date/Time fields
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveRestackingCreatedFieldsTag()) then begin
            RemoveRestackingCreatedFields();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveRestackingCreatedFieldsTag());
        end;

        //Remove Creation fields from Advice
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromAdviceTag()) then begin
            RemoveCreationFieldsFromAdvice();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromAdviceTag());
        end;
    end;

    #region MoveBrandPictures

    /// <summary>
    /// Move brand pictures from blob to mediaset. #11158
    /// </summary>
    procedure MoveBrandPictures()
    begin
        // if not BETFNBrand.FindSet() then
        //     exit;

        // BETFNBrand.SetAutoCalcFields(Picture);

        // repeat
        //     if BETFNBrand.Picture.HasValue() then begin
        //         // Clear(InStream);
        //         // BETFNBrand.Picture.CreateInStream(InStream);
        //         // BETFNBrand.Picture2.ImportStream(InStream, '');
        //         // BETFNBrand.Modify();
        //         TempBlob.CreateOutStream(OutStream_L);
        //         BETFNBrand.CalcFields(Picture);
        //         BETFNBrand.Picture.CreateInStream(InStream);
        //         CopyStream(OutStream_L, InStream);
        //         Clear(InStream);
        //         TempBlob.CreateInStream(InStream);
        //         BETFNBrand.Picture2.ImportStream(InStream, '');
        //         BETFNBrand.Modify();
        //     end;
        // until BETFNBrand.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetMoveBrandPicturesUpgradeTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-1-MoveBrandPictures-20210203');
    end;

    #endregion MoveBrandPictures

    #region SyncItemVariantDescription

    procedure CopyItemDescriptionToItemVariant()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "Code");
        if ItemVariant.FindSet(true) then
            repeat
                if Item."No." <> ItemVariant."Item No." then
                    Item.Get(ItemVariant."Item No.");

                ItemVariant.Description := Item.Description;
                ItemVariant."Description 2" := Item."Description 2";
                ItemVariant.Modify();
            until ItemVariant.Next() = 0;
    end;

    local procedure GetSyncItemVariantDescriptionTag(): Code[250]
    begin
        // #16734
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BETFN-16734-SyncItemVariantDescription-20211220');
    end;

    #endregion SyncItemVariantDescription

    #region VariantSequenceSize

    /// <summary>
    /// Update Sequence Size in Item Variants. #15565
    /// </summary>
    procedure UpdateVariantSequenceSize()
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("BET FN Size Run", "BET FN Size");
        if ItemVariant.FindSet(true) then
            repeat
                if (BETFNSizesAssigned."Size Run" <> ItemVariant."BET FN Size Run") or (BETFNSizesAssigned.Size <> ItemVariant."BET FN Size") then
                    BETFNSizesAssigned.Get(ItemVariant."BET FN Size Run", ItemVariant."BET FN Size");

                ItemVariant."BET FN Sequence Size" := BETFNSizesAssigned.Sequence;
                ItemVariant.Modify();
            until ItemVariant.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetVariantSequenceSizeTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-15565-VariantSequenceSize-20220111');
    end;

    #endregion VariantSequenceSize

    # region default thumbnails
    procedure UpdateUseThumbnailInExternalDocuments()
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
    begin
        BETFNFashionDocTypAssgd.LockTable();
        if not BETFNFashionDocTypAssgd.IsEmpty() then
            BETFNFashionDocTypAssgd.ModifyAll("Create thumbnail", true);
    end;

    local procedure GetDefaulThumbnailsTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-19077-DefaulThumbnails-20220627');
    end;
    #endregion

    # region sales bonus types
    procedure UpdateSalesBonusTypes()
    var
        BETFNSalesBonus: Record "BET FN Sales Bonus";
    begin
        BETFNSalesBonus.Reset();
        BETFNSalesBonus.SetRange(Type, BETFNSalesBonus.Type::Amount);
        if not BETFNSalesBonus.IsEmpty() then
            BETFNSalesBonus.ModifyAll("Sales Bonus Type", BETFNSalesBonus."Sales Bonus Type"::Amount);

        BETFNSalesBonus.Reset();
        BETFNSalesBonus.SetRange(Type, BETFNSalesBonus.Type::Percent);
        if not BETFNSalesBonus.IsEmpty() then
            BETFNSalesBonus.ModifyAll("Sales Bonus Type", BETFNSalesBonus."Sales Bonus Type"::Percent);
    end;

    local procedure GetUpdateSalesBonusTypesTag(): Code[250]
    begin
        // #18473
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-18473-UpdateSalesBonusTypes-20220712');
    end;
    # endregion sales bonus types

    # region price class range signs
    procedure UpdatePriceClassRangeSigns()
    var
        BETFNPriceClassRngs: Record "BET FN Price Class Rngs";
    begin
        BETFNPriceClassRngs.Reset();
        BETFNPriceClassRngs.SetRange("Price Class Sign", BETFNPriceClassRngs."Price Class Sign"::low);
        if not BETFNPriceClassRngs.IsEmpty() then
            BETFNPriceClassRngs.ModifyAll("Price Class Range Sign", BETFNPriceClassRngs."Price Class Range Sign"::low);

        BETFNPriceClassRngs.Reset();
        BETFNPriceClassRngs.SetRange("Price Class Sign", BETFNPriceClassRngs."Price Class Sign"::middle);
        if not BETFNPriceClassRngs.IsEmpty() then
            BETFNPriceClassRngs.ModifyAll("Price Class Range Sign", BETFNPriceClassRngs."Price Class Range Sign"::middle);

        BETFNPriceClassRngs.Reset();
        BETFNPriceClassRngs.SetRange("Price Class Sign", BETFNPriceClassRngs."Price Class Sign"::high);
        if not BETFNPriceClassRngs.IsEmpty() then
            BETFNPriceClassRngs.ModifyAll("Price Class Range Sign", BETFNPriceClassRngs."Price Class Range Sign"::high);

        BETFNPriceClassRngs.Reset();
        BETFNPriceClassRngs.SetRange("Price Class Sign", BETFNPriceClassRngs."Price Class Sign"::exclusive);
        if not BETFNPriceClassRngs.IsEmpty() then
            BETFNPriceClassRngs.ModifyAll("Price Class Range Sign", BETFNPriceClassRngs."Price Class Range Sign"::exclusive);
    end;

    local procedure GetUpdatePriceClassRangeSignsTag(): Code[250]
    begin
        // #18474
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-18474-UpdatePriceClassRangeSigns-20220712');
    end;
    #endregion price class range signs

    #region [label-print-job]
    procedure UpdateLabelTypeProcess()
    var
        BETFNLabelType: Record "BET FN Label Type";
    begin
        BETFNLabelType.Reset();
        BETFNLabelType.SetRange(Process, BETFNLabelType.Process::"Self printing");
        if not BETFNLabelType.IsEmpty() then
            BETFNLabelType.ModifyAll("Label Type Process", BETFNLabelType."Label Type Process"::"Self printing");

        BETFNLabelType.Reset();
        BETFNLabelType.SetRange(Process, BETFNLabelType.Process::"Text output");
        if not BETFNLabelType.IsEmpty() then
            BETFNLabelType.ModifyAll("Label Type Process", BETFNLabelType."Label Type Process"::"Text output");
    end;

    local procedure GetUpdateLabelTypeProcessTag(): Code[250]
    begin
        // #18475
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-18475-UpdateLabelTypeProcess-20220713');
    end;

    local procedure SetDefaultLabelReportID()
    var
        BETFNLabelType: Record "BET FN Label Type";
    begin
        BETFNLabelType.Reset();
        BETFNLabelType.SetFilter("Report ID", '');
        if not BETFNLabelType.IsEmpty() then
            BETFNLabelType.ModifyAll("Report ID", Report::"BET FN Item Label");
    end;

    local procedure GetDefaultLabelReportIDTag(): Code[250]
    begin
        // #23100
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BETFN-23100-DefaultLabelReportIDTag-20230228');
    end;

    #endregion [label-print-job]

    #region sanction
    procedure UpdateSanction()
    var
        BETFNDeficiencyHeader: Record "BET FN Deficiency Header";
        BETFNDeficiencyLine: Record "BET FN Deficiency Line";
        BETFNDeficiencyTask: Record "BET FN Deficiency Task";
        BETFNDeficiencyTmpltHeader: Record "BET FN Deficiency Tmplt Header";
        BETFNDeficiencyTmpltLine: Record "BET FN Deficiency Tmplt Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNSanctionHeader: Record "BET FN Sanction Header";
        BETFNSanctionLine: Record "BET FN Sanction Line";
        BETFNSanctionTask: Record "BET FN Sanction Task";
        BETFNSanctionTemplateHdr: Record "BET FN Sanction Template Hdr";
        BETFNSanctionTemplateLine: Record "BET FN Sanction Template Line";
        Vendor: Record Vendor;
    begin
        BETFNSanctionHeader.Reset();
        if BETFNSanctionHeader.FindSet() then
            repeat
                if not BETFNDeficiencyHeader.Get(BETFNSanctionHeader."No.") then begin
                    BETFNDeficiencyHeader.Init();
                    BETFNDeficiencyHeader.TransferFields(BETFNSanctionHeader, true);
                    BETFNDeficiencyHeader.SystemId := BETFNSanctionHeader.SystemId;
                    BETFNDeficiencyHeader.Insert(false, true);
                end;
            until BETFNSanctionHeader.Next() = 0;

        BETFNSanctionLine.Reset();
        if BETFNSanctionLine.FindSet() then
            repeat
                if not BETFNDeficiencyLine.Get(BETFNSanctionLine."Document No.", BETFNSanctionLine."Line No.") then begin
                    BETFNDeficiencyLine.Init();
                    BETFNDeficiencyLine.TransferFields(BETFNSanctionLine, true);
                    BETFNDeficiencyLine.SystemId := BETFNSanctionLine.SystemId;
                    BETFNDeficiencyLine.Insert(false, true);
                end;
            until BETFNSanctionLine.Next() = 0;

        BETFNSanctionTask.Reset();
        if BETFNSanctionTask.FindSet() then
            repeat
                if not BETFNDeficiencyTask.Get(BETFNSanctionTask."Code") then begin
                    BETFNDeficiencyTask.Init();
                    BETFNDeficiencyTask.TransferFields(BETFNSanctionTask, true);
                    BETFNDeficiencyTask.SystemId := BETFNSanctionTask.SystemId;
                    BETFNDeficiencyTask.Insert(false, true);
                end;
            until BETFNSanctionTask.Next() = 0;

        BETFNSanctionTemplateHdr.Reset();
        if BETFNSanctionTemplateHdr.FindSet() then
            repeat
                if not BETFNDeficiencyTmpltHeader.Get(BETFNSanctionTemplateHdr."No.") then begin
                    BETFNDeficiencyTmpltHeader.Init();
                    BETFNDeficiencyTmpltHeader.TransferFields(BETFNSanctionTemplateHdr, true);
                    BETFNDeficiencyTmpltHeader.SystemId := BETFNSanctionTemplateHdr.SystemId;
                    BETFNDeficiencyTmpltHeader.Insert(false, true);
                end;
            until BETFNSanctionTemplateHdr.Next() = 0;

        BETFNSanctionTemplateLine.Reset();
        if BETFNSanctionTemplateLine.FindSet() then
            repeat
                if not BETFNDeficiencyTmpltLine.Get(BETFNSanctionTemplateLine."Document No.", BETFNSanctionTemplateLine."Line No.") then begin
                    BETFNDeficiencyTmpltLine.Init();
                    BETFNDeficiencyTmpltLine.TransferFields(BETFNSanctionTemplateLine, true);
                    BETFNDeficiencyTmpltLine.SystemId := BETFNSanctionTemplateLine.SystemId;
                    BETFNDeficiencyTmpltLine.Insert(false, true);
                end;
            until BETFNSanctionTemplateLine.Next() = 0;

        if BETFNFashionSetup.Get() then begin
            BETFNFashionSetup."Default Deficiency Account" := BETFNFashionSetup."Default Sanction Account";
            BETFNFashionSetup."Deficiency Nos." := BETFNFashionSetup."Sanction Nos.";
            BETFNFashionSetup."Deficiency Tmplt Nos." := BETFNFashionSetup."Sanction Templ. Nos.";
            BETFNFashionSetup.Modify();
        end;

        Vendor.Reset();
        Vendor.SetFilter("BET FN Sanction Template No", '<>%1', '');
        if Vendor.FindSet(true) then
            repeat
                Vendor."BET FN Deficiency Tmplt No" := Vendor."BET FN Sanction Template No";
                Vendor.Modify(true);
            until Vendor.Next() = 0;
    end;

    local procedure GetUpdateSanctionTag(): Code[250]
    begin
        // #18560
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-18560-UpdateSanction-20220720');
    end;
    #endregion sanction

    #region price notification entries
    local procedure UpdatePriceNotifReductionDate()
    var
        BETFNPostedPriceMgtHeader: Record "BET FN Posted Price Mgt Header";
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
    begin
        if BETFNPriceNotifEntry.FindSet(true) then
            repeat
                if BETFNPriceNotifEntry."Reduction Date" = 0D then begin
                    if BETFNPriceMgtHeader.Get(BETFNPriceNotifEntry."Document No.") then
                        BETFNPriceNotifEntry."Reduction Date" := BETFNPriceMgtHeader."Reduction Date"
                    else begin
                        BETFNPostedPriceMgtHeader.SetRange("Source Document No.", BETFNPriceNotifEntry."Document No.");
                        if BETFNPostedPriceMgtHeader.FindLast() then
                            BETFNPriceNotifEntry."Reduction Date" := BETFNPostedPriceMgtHeader."Reduction Date";
                    end;
                    BETFNPriceNotifEntry.Modify();
                end;
            until BETFNPriceNotifEntry.Next() = 0;
    end;

    local procedure GetUpdatePriceNotifReductionDateTag(): Code[250]
    begin
        // #24068
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-24068-AddReductionDate-20230327');
    end;
    #endregion price notification entries

    #region edi interface
    local procedure InsertEDIINInterfaceImplementations()
    var
        BETFNINEDIMessageSetup: Record "BET FN IN EDI Message Setup";
    begin
        BETFNINEDIMessageSetup.InsertEDIINInterfaceImplementations();
    end;

    local procedure GetInsertEDIINInterfaceImplematationsTag(): Code[250]
    begin
        // #25438
        // #25601
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        //exit('Be-Fashion-25438-InsertEDIINInterfaceImplementations-20230517');
        //exit('Be-Fashion-25601-InsertEDIINInterfaceImplementations-20230531');
        //exit('Be-Fashion-27165-InsertEDIINInterfaceImplementations-20230824');
        //exit('Be-Fashion-25602-InsertEDIINInterfaceImplementations-20230825');
        exit('Be-Fashion-25603-InsertEDIINInterfaceImplementations-20230828');
    end;
    #endregion edi interface

    #region azure blob storage keys
    local procedure MoveAzBlobStorageKeysToIsolatedStorage()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
    begin
        BETFNEDISetup.LockTable();
        if BETFNEDISetup.Get() then begin
            BETFNEDISetup.SetABSSharedKeyImport(BETFNEDISetup."ABS Shared Key");
            BETFNEDISetup.SetABSSAStoken(BETFNEDISetup."ABS Shared Access Signature");
            BETFNEDISetup.SetABSSharedKeyImportTest(BETFNEDISetup."ABS Shared Key Test");
            BETFNEDISetup.SetABSSAStokenTest(BETFNEDISetup."ABS Shared Access Sign. Test");
            BETFNEDISetup."ABS Shared Key" := '';
            BETFNEDISetup."ABS Shared Access Signature" := '';
            BETFNEDISetup."ABS Shared Key Test" := '';
            BETFNEDISetup."ABS Shared Access Sign. Test" := '';
            BETFNEDISetup.Modify();
        end;

        BETFNFashionDocTypAssgd.Reset();
        BETFNFashionDocTypAssgd.SetRange("Storage Type Ex", BETFNFashionDocTypAssgd."Storage Type Ex"::"Azure Blob Storage");
        if BETFNFashionDocTypAssgd.FindSet(true) then
            repeat
                BETFNFashionDocTypAssgd.SetAzSharedKey(BETFNFashionDocTypAssgd."Az Shared Key");
                BETFNFashionDocTypAssgd.SetAzSharedAccessSignature(BETFNFashionDocTypAssgd."Az Shared Access Signature");
                BETFNFashionDocTypAssgd."Az Shared Key" := '';
                BETFNFashionDocTypAssgd."Az Shared Access Signature" := '';
                BETFNFashionDocTypAssgd.Modify();
            until BETFNFashionDocTypAssgd.Next() = 0;
    end;

    local procedure GetMoveAzBlobStorageKeysToIsolatedStorageTag(): Code[250]
    begin
        // #25413
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-25413-MoveAzBlobStorageKeysToIsolatedStorage-20230519');
    end;
    #endregion

    #region Vendor Colour Description
    procedure UpdateVendorColourDescription()
    var
        BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion";
        BETFNVendorColour: Record "BET FN Vendor Colour";
    begin
        BETFNVendorColour.Reset();
        if BETFNVendorColour.FindSet(true) then
            repeat
                BETFNVendorColour."Vendor Colour Description 2" := BETFNVendorColour."Vendor Colour Description";
                BETFNVendorColour."Vendor Colour Description" := '';
                BETFNVendorColour.Modify();
            until BETFNVendorColour.Next() = 0;

        BETFNEDIColourConversion.Reset();
        if BETFNEDIColourConversion.FindSet(true) then
            repeat
                BETFNEDIColourConversion."Vendor Colour Descr. (int.) 2" := BETFNEDIColourConversion."Vendor Colour Descr. (int.)";
                BETFNEDIColourConversion."Vendor Colour Descr. (int.)" := '';
                BETFNEDIColourConversion.Modify();
            until BETFNEDIColourConversion.Next() = 0;
    end;

    local procedure GetUpdateVendorColourDescriptionTag(): Code[250]
    begin
        // #26370
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-26370-UpdateVendorColourDescription-20230710');
    end;
    #endregion

    #region Property Text Description
    procedure UpdatePropertyTextDescription()
    var
        BETFNPropertyTextHeader: Record "BET FN Property Text Header";
        BETFNPropertyTextLine: Record "BET FN Property Text Line";
    begin
        BETFNPropertyTextHeader.Reset();
        if BETFNPropertyTextHeader.FindSet(true) then
            repeat
                BETFNPropertyTextHeader.Description2 := BETFNPropertyTextHeader.Description;
                BETFNPropertyTextHeader.Description := '';
                BETFNPropertyTextHeader.Modify();
            until BETFNPropertyTextHeader.Next() = 0;

        BETFNPropertyTextLine.Reset();
        if BETFNPropertyTextLine.FindSet(true) then
            repeat
                BETFNPropertyTextLine.Text2 := BETFNPropertyTextLine.Text;
                BETFNPropertyTextLine.Text := '';
                BETFNPropertyTextLine.Modify();
            until BETFNPropertyTextLine.Next() = 0;
    end;

    local procedure GetUpdatePropertyTextDescriptionTag(): Code[250]
    begin
        // #17645
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-17645-UpdatePropertyTextDescription-20230823');
    end;
    #endregion

    #region Checklist Setup
    procedure DisableChecklistSetup()
    var
        Checklist: Codeunit Checklist;
    begin
        Checklist.MarkChecklistSetupAsDone();
    end;

    local procedure GetDisableChecklistSetupTag(): Code[250]
    begin
        // #27531
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-27531-GuidedExperience-20230924');
    end;
    #endregion

    #region edi
    local procedure RemoveValueEntryNoFromOutSlsrpt()
    var
        EDIExportEntry: Record "BET FN EDI Export Entry";
    begin
        EDIExportEntry.SetRange("EDI Export Entry Type", EDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");
        EDIExportEntry.SetRange("Source Type", Database::"Item Ledger Entry");
        EDIExportEntry.ModifyAll("Value Entry No.", 0);
    end;

    local procedure GetRemoveValueEntryNoFromOutSlsrptTag(): Code[250]
    begin
        // #27992
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-27992-RemoveValueEntryNoFromOutSlsrpt-20231017');
    end;

    local procedure RemoveCreationDate()
    var
        Item: Record Item;
    begin
        Item.LockTable();
        if not Item.IsEmpty() then
            Item.ModifyAll("BET FN Creation Date", 0D);
    end;

    local procedure GetRemoveCreationDateTag(): Code[250]
    begin
        // #28899
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-28899-RemoveCreationDate-20231215');
    end;
    #endregion edi

    #region Package Archive
    local procedure RemoveArchiveFieldsFromPackageArchive()
    var
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
        BETFNPackageLineArchive: Record "BET FN Package Line Archive";
    begin
        BETFNPackageHeaderArchive.Reset();
        if BETFNPackageHeaderArchive.FindSet(true) then
            repeat
                BETFNPackageHeaderArchive."Archived from user" := '';
                BETFNPackageHeaderArchive."Archived at Date" := 0D;
                BETFNPackageHeaderArchive."Archived at Time" := 0T;
                BETFNPackageHeaderArchive.Modify();
            until BETFNPackageHeaderArchive.Next() = 0;

        BETFNPackageLineArchive.Reset();
        if BETFNPackageLineArchive.FindSet(true) then
            repeat
                BETFNPackageLineArchive."Archived from user" := '';
                BETFNPackageLineArchive."Archived at Date" := 0D;
                BETFNPackageLineArchive."Archived at Time" := 0T;
                BETFNPackageLineArchive.Modify();
            until BETFNPackageLineArchive.Next() = 0;
    end;

    local procedure GetRemoveArchiveFieldsFromPackageArchiveTag(): Code[250]
    begin
        // #28618
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-28618-RemoveArchiveFieldsFromPackageArchive-20231121');
    end;
    #endregion Package Archive

    #region Admeas
    local procedure RemoveCreationAndModifiedFieldsFromAdmeas()
    var
        BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt";
        BETFNAdmeasProdRcdgHdr: Record "BET FN Admeas Prod Rcdg Hdr";
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
    begin
        BETFNAdmeasProdDvlpmt.Reset();
        if BETFNAdmeasProdDvlpmt.FindSet(true) then
            repeat
                BETFNAdmeasProdDvlpmt."Created by User" := '';
                BETFNAdmeasProdDvlpmt."Creation Date/Time" := 0DT;
                BETFNAdmeasProdDvlpmt."Last Modified by User" := '';
                BETFNAdmeasProdDvlpmt."Last Date/Time Modified" := 0DT;
                BETFNAdmeasProdDvlpmt.Modify();
            until BETFNAdmeasProdDvlpmt.Next() = 0;

        BETFNAdmeasProdRcdgHdr.Reset();
        if BETFNAdmeasProdRcdgHdr.FindSet(true) then
            repeat
                BETFNAdmeasProdRcdgHdr."Created by User" := '';
                BETFNAdmeasProdRcdgHdr."Creation Date/Time" := 0DT;
                BETFNAdmeasProdRcdgHdr."Last Modified by User" := '';
                BETFNAdmeasProdRcdgHdr."Last Date/Time Modified" := 0DT;
                BETFNAdmeasProdRcdgHdr.Modify();
            until BETFNAdmeasProdRcdgHdr.Next() = 0;

        BETFNAdmeasurementScale.Reset();
        if BETFNAdmeasurementScale.FindSet(true) then
            repeat
                BETFNAdmeasurementScale."Created by User" := '';
                BETFNAdmeasurementScale."Creation Date/Time" := 0DT;
                BETFNAdmeasurementScale."Last Modified by User" := '';
                BETFNAdmeasurementScale."Last Date/Time Modified" := 0DT;
                BETFNAdmeasurementScale.Modify();
            until BETFNAdmeasurementScale.Next() = 0;
    end;

    local procedure GetRemoveCreationAndModifiedFieldsFromAdmeasTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationAndModifiedFieldsFromAdmeas-20231225');
    end;
    #endregion Admeas

    #region Advice
    local procedure RemoveCreationFieldsFromAdvice()
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        BETFNPostedAdviceHeader: Record "BET FN Posted Advice Header";
    begin
        BETFNAdviceHeader.Reset();
        if BETFNAdviceHeader.FindSet(true) then
            repeat
                BETFNAdviceHeader."Created by User" := '';
                BETFNAdviceHeader."Creation Date" := 0D;
                BETFNAdviceHeader.Modify();
            until BETFNAdviceHeader.Next() = 0;

        BETFNPostedAdviceHeader.Reset();
        if BETFNPostedAdviceHeader.FindSet(true) then
            repeat
                BETFNPostedAdviceHeader."Created by User" := '';
                BETFNPostedAdviceHeader."Creation Date" := 0D;
                BETFNPostedAdviceHeader.Modify();
            until BETFNPostedAdviceHeader.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromAdviceTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromAdvice-20231225');
    end;
    #endregion Advice

    #region Update Fashion Setup Check Identcard Existing
    local procedure UpdateFashionSetupCheckIdentcardExisting()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if BETFNFashionSetup.Get() then begin
            BETFNFashionSetup."Check Identcard existing" := true;
            BETFNFashionSetup.Modify();
        end
    end;

    local procedure GetUpdateFashionSetupCheckIdentcardExistingTag(): Code[250]
    begin
        // #28631
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-28631-UpdateFashionSetupCheckIdentcardExisting-20231128');
    end;
    #endregion Update Fashion Setup Check Identcard Existing

    #region Restacking
    local procedure RemoveRestackingCreatedFields()
    var
        BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request";
    begin
        BETFNRestackingScanRequest.LockTable();
        if not BETFNRestackingScanRequest.IsEmpty() then begin
            BETFNRestackingScanRequest.ModifyAll("Request Created User", '');
            BETFNRestackingScanRequest.ModifyAll("Request Created Date", 0D);
            BETFNRestackingScanRequest.ModifyAll("Request Created Time", 0T);
        end;
    end;

    local procedure GetRemoveRestackingCreatedFieldsTag(): Code[250]
    begin
        // #28857
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-28857-RemoveRestackingCreatedFields-20231222');
    end;
    #endregion Restacking

    // Register the new upgrade tag for new companies when they are created.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure OnGetPerCompanyTags(var PerCompanyUpgradeTags: List of [Code[250]]);
    begin
        PerCompanyUpgradeTags.Add(GetMoveBrandPicturesUpgradeTag());
        PerCompanyUpgradeTags.Add(GetSyncItemVariantDescriptionTag());
        PerCompanyUpgradeTags.Add(GetVariantSequenceSizeTag());
        PerCompanyUpgradeTags.Add(GetDefaulThumbnailsTag());
        // PerCompanyUpgradeTags.Add(GetUpdateSalesBonusTypesTag());
        PerCompanyUpgradeTags.Add(GetUpdatePriceClassRangeSignsTag());
        PerCompanyUpgradeTags.Add(GetUpdateLabelTypeProcessTag());
        PerCompanyUpgradeTags.Add(GetUpdateSanctionTag());
        PerCompanyUpgradeTags.Add(GetDefaultLabelReportIDTag());
        PerCompanyUpgradeTags.Add(GetUpdatePriceNotifReductionDateTag());
        PerCompanyUpgradeTags.Add(GetInsertEDIINInterfaceImplematationsTag());
        PerCompanyUpgradeTags.Add(GetMoveAzBlobStorageKeysToIsolatedStorageTag());
        PerCompanyUpgradeTags.Add(GetUpdateVendorColourDescriptionTag());
        PerCompanyUpgradeTags.Add(GetUpdatePropertyTextDescriptionTag());
        PerCompanyUpgradeTags.Add(GetDisableChecklistSetupTag());
        PerCompanyUpgradeTags.Add(GetRemoveValueEntryNoFromOutSlsrptTag());
        PerCompanyUpgradeTags.Add(GetRemoveArchiveFieldsFromPackageArchiveTag());
        PerCompanyUpgradeTags.Add(GetUpdateFashionSetupCheckIdentcardExistingTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationDateTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationAndModifiedFieldsFromAdmeasTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromAdviceTag());
        PerCompanyUpgradeTags.Add(GetRemoveRestackingCreatedFieldsTag());
    end;

}
