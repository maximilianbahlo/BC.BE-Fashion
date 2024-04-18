codeunit 5079240 "BET FN Upgrade Mgt"
{
    Subtype = Upgrade;
    Permissions = tabledata "Phys. Inventory Ledger Entry" = m,
                  tabledata "Warehouse Entry" = m;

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

        // Create Cronus Whse Posting feature
        if not UpgradeTagMgt.HasUpgradeTag(GetCronusWhseShipmentPostingTag()) then begin
            CreateCronusWhseShipmentPostingFeature();
            UpgradeTagMgt.SetUpgradeTag(GetCronusWhseShipmentPostingTag());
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

        // Remove Creation fields from Advice
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromAdviceTag()) then begin
            RemoveCreationFieldsFromAdvice();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromAdviceTag());
        end;

        // Remove Creation fields from Commission
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromCommissionTag()) then begin
            RemoveCreationFieldsFromCommission();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromCommissionTag());
        end;

        // Remove Creation fields from Freight document
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromFreightTag()) then begin
            RemoveCreationFieldsFromFreight();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromFreightTag());
        end;

        // Remove Creation fields from Logistic Correction
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromLogisticCorrectionTag()) then begin
            RemoveCreationFieldsFromLogisticCorrection();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromLogisticCorrectionTag());
        end;

        // Remove Creation fields from Process Chain
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromProcessChainTag()) then begin
            RemoveCreationFieldsFromProcessChain();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromProcessChainTag());
        end;

        // Remove Creation fields from Package
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromPackageTag()) then begin
            RemoveCreationFieldsFromPackage();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromPackageTag());
        end;

        // Remove Creation fields from Package Scan
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromPackageScanTag()) then begin
            RemoveCreationFieldsFromPackageScan();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromPackageScanTag());
        end;

        // Remove Creation fields from Picking Proposal
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromPickingProposalTag()) then begin
            RemoveCreationFieldsFromPickingProposal();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromPickingProposalTag());
        end;

        // Remove Creation fields from Price Management
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromPriceManagementTag()) then begin
            RemoveCreationFieldsFromPriceManagement();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromPriceManagementTag());
        end;

        // Remove Creation fields from Pullback
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromPullbackTag()) then begin
            RemoveCreationFieldsFromPullback();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromPullbackTag());
        end;

        // Remove Creation fields from Quality Check
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromQualityCheckTag()) then begin
            RemoveCreationFieldsFromQualityCheck();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromQualityCheckTag());
        end;

        // Remove Creation fields from Restacking
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveCreationFieldsFromRestackingTag()) then begin
            RemoveCreationFieldsFromRestacking();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveCreationFieldsFromRestackingTag());
        end;

        // Set "Use FN Production Handling" flag
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateUseFNProductionHandlingTag()) then begin
            UpdateUseFNProductionHandling();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateUseFNProductionHandlingTag());
        end;

        // Update field Vendor Item No
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateFieldVendorItemNoTag()) then begin
            UpdateFieldVendorItemNo();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateFieldVendorItemNoTag());
        end;

        // Copy Item and Colour Description OUT DESADV
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateItemAndColourDescriptionTag()) then begin
            UpdateItemAndColourDescription();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateItemAndColourDescriptionTag());
        end;

        // Copy Colour and Item Description OUT ORDRSP
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateColourAndItemDescriptionTag()) then begin
            UpdateColourAndItemDescription();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateColourAndItemDescriptionTag());
        end;

        // Transfer IN ORDERS Line Archive
        if not UpgradeTagMgt.HasUpgradeTag(GetTransferINORDERSLineArchiveTag()) then begin
            TransferINORDERSLineArchive();
            UpgradeTagMgt.SetUpgradeTag(GetTransferINORDERSLineArchiveTag());
        end;

        // Remove BET FN Vendor Item No. field from Purchase Line
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveBETFNVendorItemNoFromPurchLineTag()) then begin
            RemoveBETFNVendorItemNoFromPurchLine();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveBETFNVendorItemNoFromPurchLineTag());
        end;

        // Replace field Vendor Item No. (length 35) to Vendor Item No. 50 (length 50) on In Seas Controlling Matrix
        if not UpgradeTagMgt.HasUpgradeTag(GetReplaceVendorItemNoOnInSeasControllingMtxTag()) then begin
            ReplaceVendorItemNoOnInSeasControllingMtx();
            UpgradeTagMgt.SetUpgradeTag(GetReplaceVendorItemNoOnInSeasControllingMtxTag());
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

    #region VendorItemNo50
    local procedure UpdateFieldVendorItemNo()
    var
        BETFNBundleLine: Record "BET FN Bundle Line";
        BETFNEAN: Record "BET FN EAN";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        BETFNEDIExportLine: Record "BET FN EDI Export Line";
        BETFNIdentificationCard: Record "BET FN Identification Card";
        BETFNLotLine: Record "BET FN Lot Line";
        BETFNPostedPriceMgtDtlLn: Record "BET FN Posted Price Mgt Dtl Ln";
        BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
        BETFNPurchaseLineMatrix: Record "BET FN Purchase Line Matrix";
        BETFNRelatedItemsBuffer: Record "BET FN Related Items Buffer";
        BETFNRequiredComponents: Record "BET FN Required Components";
        BETFNRetailActionAssigned: Record "BET FN Retail Action Assigned";
        BETFNSalesLineMatrix: Record "BET FN Sales Line Matrix";
        ItemJournalLine: Record "Item Journal Line";
        PhysInventoryLedgerEntry: Record "Phys. Inventory Ledger Entry";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseJournalLine: Record "Warehouse Journal Line";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        ItemJournalLine.Reset();
        ItemJournalLine.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if ItemJournalLine.FindSet(true) then
            repeat
                ItemJournalLine."BET FN Vendor Item No 50" := ItemJournalLine."BET FN Vendor Item No";
                // ItemJournalLine."BET FN Vendor Item No" := '';
                ItemJournalLine.Modify();
            until ItemJournalLine.Next() = 0;

        PhysInventoryLedgerEntry.Reset();
        PhysInventoryLedgerEntry.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if PhysInventoryLedgerEntry.FindSet(true) then
            repeat
                PhysInventoryLedgerEntry."BET FN Vendor Item No 50" := PhysInventoryLedgerEntry."BET FN Vendor Item No";
                // PhysInventoryLedgerEntry."BET FN Vendor Item No" := '';
                PhysInventoryLedgerEntry.Modify();
            until PhysInventoryLedgerEntry.Next() = 0;

        PostedWhseReceiptLine.Reset();
        PostedWhseReceiptLine.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if PostedWhseReceiptLine.FindSet(true) then
            repeat
                PostedWhseReceiptLine."BET FN Vendor Item No 50" := PostedWhseReceiptLine."BET FN Vendor Item No";
                // PostedWhseReceiptLine."BET FN Vendor Item No" := '';
                PostedWhseReceiptLine.Modify();
            until PostedWhseReceiptLine.Next() = 0;

        WarehouseEntry.Reset();
        WarehouseEntry.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if WarehouseEntry.FindSet(true) then
            repeat
                WarehouseEntry."BET FN Vendor Item No 50" := WarehouseEntry."BET FN Vendor Item No";
                // WarehouseEntry."BET FN Vendor Item No" := '';
                WarehouseEntry.Modify();
            until WarehouseEntry.Next() = 0;

        WarehouseJournalLine.Reset();
        WarehouseJournalLine.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if WarehouseJournalLine.FindSet(true) then
            repeat
                WarehouseJournalLine."BET FN Vendor Item No 50" := WarehouseJournalLine."BET FN Vendor Item No";
                // WarehouseJournalLine."BET FN Vendor Item No" := '';
                WarehouseJournalLine.Modify();
            until WarehouseJournalLine.Next() = 0;

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if WarehouseReceiptLine.FindSet(true) then
            repeat
                WarehouseReceiptLine."BET FN Vendor Item No 50" := WarehouseReceiptLine."BET FN Vendor Item No";
                // WarehouseReceiptLine."BET FN Vendor Item No" := '';
                WarehouseReceiptLine.Modify();
            until WarehouseReceiptLine.Next() = 0;

        BETFNRelatedItemsBuffer.Reset();
        BETFNRelatedItemsBuffer.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNRelatedItemsBuffer.FindSet(true) then
            repeat
                BETFNRelatedItemsBuffer."Vendor Item No. 50" := BETFNRelatedItemsBuffer."Vendor Item No.";
                // BETFNRelatedItemsBuffer."Vendor Item No." := '';
                BETFNRelatedItemsBuffer.Modify();
            until BETFNRelatedItemsBuffer.Next() = 0;

        BETFNEDIExportEntry.Reset();
        BETFNEDIExportEntry.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNEDIExportEntry.FindSet(true) then
            repeat
                BETFNEDIExportEntry."Vendor Item No. 50" := BETFNEDIExportEntry."Vendor Item No.";
                // BETFNEDIExportEntry."Vendor Item No." := '';
                BETFNEDIExportEntry.Modify();
            until BETFNEDIExportEntry.Next() = 0;

        BETFNEDIExportLine.Reset();
        BETFNEDIExportLine.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNEDIExportLine.FindSet(true) then
            repeat
                BETFNEDIExportLine."Vendor Item No. 50" := BETFNEDIExportLine."Vendor Item No.";
                // BETFNEDIExportLine."Vendor Item No." := '';
                BETFNEDIExportLine.Modify();
            until BETFNEDIExportLine.Next() = 0;

        BETFNEAN.Reset();
        BETFNEAN.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNEAN.FindSet(true) then
            repeat
                BETFNEAN."Vendor Item No. 50" := BETFNEAN."Vendor Item No.";
                // BETFNEAN."Vendor Item No." := '';
                BETFNEAN.Modify();
            until BETFNEAN.Next() = 0;

        BETFNSalesLineMatrix.Reset();
        BETFNSalesLineMatrix.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNSalesLineMatrix.FindSet(true) then
            repeat
                BETFNSalesLineMatrix."Vendor Item No. 50" := BETFNSalesLineMatrix."Vendor Item No.";
                // BETFNSalesLineMatrix."Vendor Item No." := '';
                BETFNSalesLineMatrix.Modify();
            until BETFNSalesLineMatrix.Next() = 0;

        BETFNIdentificationCard.Reset();
        BETFNIdentificationCard.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNIdentificationCard.FindSet(true) then
            repeat
                BETFNIdentificationCard."Vendor Item No. 50" := BETFNIdentificationCard."Vendor Item No.";
                // BETFNIdentificationCard."Vendor Item No." := '';
                BETFNIdentificationCard.Modify();
            until BETFNIdentificationCard.Next() = 0;

        BETFNLotLine.Reset();
        BETFNLotLine.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNLotLine.FindSet(true) then
            repeat
                BETFNLotLine."Vendor Item No. 50" := BETFNLotLine."Vendor Item No.";
                // BETFNLotLine."Vendor Item No." := '';
                BETFNLotLine.Modify();
            until BETFNLotLine.Next() = 0;

        BETFNBundleLine.Reset();
        BETFNBundleLine.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNBundleLine.FindSet(true) then
            repeat
                BETFNBundleLine."Vendor Item No. 50" := BETFNBundleLine."Vendor Item No.";
                // BETFNBundleLine."Vendor Item No." := '';
                BETFNBundleLine.Modify();
            until BETFNBundleLine.Next() = 0;

        BETFNPostedPriceMgtDtlLn.Reset();
        BETFNPostedPriceMgtDtlLn.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNPostedPriceMgtDtlLn.FindSet(true) then
            repeat
                BETFNPostedPriceMgtDtlLn."Vendor Item No. 50" := BETFNPostedPriceMgtDtlLn."Vendor Item No.";
                // BETFNPostedPriceMgtDtlLn."Vendor Item No." := '';
                BETFNPostedPriceMgtDtlLn.Modify();
            until BETFNPostedPriceMgtDtlLn.Next() = 0;

        BETFNPriceMgtDetailLine.Reset();
        BETFNPriceMgtDetailLine.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNPriceMgtDetailLine.FindSet(true) then
            repeat
                BETFNPriceMgtDetailLine."Vendor Item No. 50" := BETFNPriceMgtDetailLine."Vendor Item No.";
                // BETFNPriceMgtDetailLine."Vendor Item No." := '';
                BETFNPriceMgtDetailLine.Modify();
            until BETFNPriceMgtDetailLine.Next() = 0;

        BETFNPurchaseLineMatrix.Reset();
        BETFNPurchaseLineMatrix.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNPurchaseLineMatrix.FindSet(true) then
            repeat
                BETFNPurchaseLineMatrix."Vendor Item No. 50" := BETFNPurchaseLineMatrix."Vendor Item No.";
                // BETFNPurchaseLineMatrix."Vendor Item No." := '';
                BETFNPurchaseLineMatrix.Modify();
            until BETFNPurchaseLineMatrix.Next() = 0;

        BETFNRequiredComponents.Reset();
        BETFNRequiredComponents.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNRequiredComponents.FindSet(true) then
            repeat
                BETFNRequiredComponents."Vendor Item No. 50" := BETFNRequiredComponents."Vendor Item No.";
                // BETFNRequiredComponents."Vendor Item No." := '';
                BETFNRequiredComponents.Modify();
            until BETFNRequiredComponents.Next() = 0;

        BETFNRetailActionAssigned.Reset();
        BETFNRetailActionAssigned.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNRetailActionAssigned.FindSet(true) then
            repeat
                BETFNRetailActionAssigned."Vendor Item No. 50" := BETFNRetailActionAssigned."Vendor Item No.";
                // BETFNRetailActionAssigned."Vendor Item No." := '';
                BETFNRetailActionAssigned.Modify();
            until BETFNRetailActionAssigned.Next() = 0;
    end;

    local procedure GetUpdateFieldVendorItemNoTag(): Code[250]
    begin
        // #29271
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29271-UpdateFieldVendorItemNo-20240109');
    end;

    local procedure RemoveBETFNVendorItemNoFromPurchLine()
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.LockTable();
        if not PurchaseLine.IsEmpty() then
            PurchaseLine.ModifyAll("BET FN Vendor Item No.", '');
    end;

    local procedure GetRemoveBETFNVendorItemNoFromPurchLineTag(): Code[250]
    begin
        // #31309
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-31309-RemoveBETFNVendorItemNoFromPurchLine-20240412');
    end;

    local procedure ReplaceVendorItemNoOnInSeasControllingMtx()
    var
        BETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx";
    begin
        BETFNInSeasonCtrlgMtx.Reset();
        BETFNInSeasonCtrlgMtx.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNInSeasonCtrlgMtx.FindSet(true) then
            repeat
                BETFNInSeasonCtrlgMtx."Vendor Item No. 50" := BETFNInSeasonCtrlgMtx."Vendor Item No.";
                BETFNInSeasonCtrlgMtx."Vendor Item No." := '';
                BETFNInSeasonCtrlgMtx.Modify();
            until BETFNInSeasonCtrlgMtx.Next() = 0;
    end;

    local procedure GetReplaceVendorItemNoOnInSeasControllingMtxTag(): Code[250]
    begin
        // #31360
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-31360-ReplaceVendorItemNoOnInSeasControllingMtx-20240417');
    end;
    #endregion VendorItemNo50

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

    procedure UpdateItemAndColourDescription()
    var
        BETFNOUTDESADVLine: Record "BET FN OUT DESADV Line";
    begin
        BETFNOUTDESADVLine.Reset();
        if BETFNOUTDESADVLine.FindSet(true) then
            repeat
                BETFNOUTDESADVLine."Item Descr." := BETFNOUTDESADVLine."Item Description";
                BETFNOUTDESADVLine."Colour Descr." := BETFNOUTDESADVLine."Colour Description";
                BETFNOUTDESADVLine.Modify();
            until BETFNOUTDESADVLine.Next() = 0;
    end;

    local procedure GetUpdateItemAndColourDescriptionTag(): Code[250]
    begin
        // #29641
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29641-UpdateItemAndColourDescription-20240130');
    end;

    procedure UpdateColourAndItemDescription()
    var
        BETFNOUTORDRSPLine: Record "BET FN OUT ORDRSP Line";
    begin
        BETFNOUTORDRSPLine.Reset();
        if BETFNOUTORDRSPLine.FindSet(true) then
            repeat
                BETFNOUTORDRSPLine."Item Descr." := BETFNOUTORDRSPLine."Item Description";
                BETFNOUTORDRSPLine."Colour Descr." := BETFNOUTORDRSPLine."Colour Description";
                BETFNOUTORDRSPLine.Modify();
            until BETFNOUTORDRSPLine.Next() = 0;
    end;

    local procedure GetUpdateColourAndItemDescriptionTag(): Code[250]
    begin
        // #29640
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29640-UpdateColourAndItemDescription-20240131');
    end;

    procedure TransferINORDERSLineArchive()
    var
        BETFNINORDERSLineArchive: Record "BET FN IN ORDERS Line Archive";
        BETFNINORDERSLineArchive2: Record "BET FN IN ORDERS Line Archive2";
    begin
        BETFNINORDERSLineArchive.Reset();
        if BETFNINORDERSLineArchive.FindSet(true) then
            repeat
                if not BETFNINORDERSLineArchive2.Get(BETFNINORDERSLineArchive."Document No.", BETFNINORDERSLineArchive."Line No.", BETFNINORDERSLineArchive."Version No.") then begin
                    BETFNINORDERSLineArchive.CalcFields("Error Text");
                    BETFNINORDERSLineArchive2.Init();
                    BETFNINORDERSLineArchive2.TransferFields(BETFNINORDERSLineArchive);
                    BETFNINORDERSLineArchive2.SystemId := BETFNINORDERSLineArchive.SystemId;
                    BETFNINORDERSLineArchive2.Insert(false, true);
                end;
            until BETFNINORDERSLineArchive.Next() = 0;
    end;

    local procedure GetTransferINORDERSLineArchiveTag(): Code[250]
    begin
        // #30818
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-30818-TransferINORDERSLineArchive-20240313');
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

    #region Commission
    local procedure RemoveCreationFieldsFromCommission()
    var
        BETFNCommissionCalcuHdr: Record "BET FN Commission Calcu Hdr";
    begin
        BETFNCommissionCalcuHdr.Reset();
        if BETFNCommissionCalcuHdr.FindSet(true) then
            repeat
                BETFNCommissionCalcuHdr."Created by User" := '';
                BETFNCommissionCalcuHdr."Creation Date" := 0D;
                BETFNCommissionCalcuHdr.Modify();
            until BETFNCommissionCalcuHdr.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromCommissionTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromCommission-20231229');
    end;
    #endregion Commission

    #region Freight Document
    local procedure RemoveCreationFieldsFromFreight()
    var
        BETFNFreightDocHdrArch: Record "BET FN Freight Doc Hdr Arch";
        BETFNFreightDocumentHeader: Record "BET FN Freight Document Header";
    begin
        BETFNFreightDocHdrArch.Reset();
        if BETFNFreightDocHdrArch.FindSet(true) then
            repeat
                BETFNFreightDocHdrArch."Created by User" := '';
                BETFNFreightDocHdrArch."Created Time" := 0T;
                BETFNFreightDocHdrArch.Modify();
            until BETFNFreightDocHdrArch.Next() = 0;

        BETFNFreightDocumentHeader.Reset();
        if BETFNFreightDocumentHeader.FindSet(true) then
            repeat
                BETFNFreightDocumentHeader."Created by User" := '';
                BETFNFreightDocumentHeader."Created Date" := 0D;
                BETFNFreightDocumentHeader."Created Time" := 0T;
                BETFNFreightDocumentHeader.Modify();
            until BETFNFreightDocumentHeader.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromFreightTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromFreight-20231229');
    end;
    #endregion Freight Document

    #region Logistic Correction
    local procedure RemoveCreationFieldsFromLogisticCorrection()
    var
        BETFNLogisticCorrectionHdr: Record "BET FN Logistic Correction Hdr";
        BETFNPostedLogisticCorHdr: Record "BET FN Posted Logistic Cor Hdr";

    begin
        BETFNLogisticCorrectionHdr.Reset();
        if BETFNLogisticCorrectionHdr.FindSet(true) then
            repeat
                BETFNLogisticCorrectionHdr."Created by User" := '';
                BETFNLogisticCorrectionHdr."Creation Date" := 0D;
                BETFNLogisticCorrectionHdr."Creation Time" := 0T;
                BETFNLogisticCorrectionHdr.Modify();
            until BETFNLogisticCorrectionHdr.Next() = 0;

        BETFNPostedLogisticCorHdr.Reset();
        if BETFNPostedLogisticCorHdr.FindSet(true) then
            repeat
                BETFNPostedLogisticCorHdr."Created by User" := '';
                BETFNPostedLogisticCorHdr."Creation Date" := 0D;
                BETFNPostedLogisticCorHdr."Creation Time" := 0T;
                BETFNPostedLogisticCorHdr.Modify();
            until BETFNPostedLogisticCorHdr.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromLogisticCorrectionTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromLogisticCorrection-20231229');
    end;
    #endregion Logistic Correction

    #region Process Chain
    local procedure RemoveCreationFieldsFromProcessChain()
    var
        BETFNProcessChainHeader: Record "BET FN Process Chain Header";

    begin
        BETFNProcessChainHeader.Reset();
        if BETFNProcessChainHeader.FindSet(true) then
            repeat
                BETFNProcessChainHeader."Created by User" := '';
                BETFNProcessChainHeader."Creation Date" := 0D;
                BETFNProcessChainHeader.Modify();
            until BETFNProcessChainHeader.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromProcessChainTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromProcessChain-20231229');
    end;
    #endregion Process Chain

    #region Package 
    local procedure RemoveCreationFieldsFromPackage()
    var
        BETFNPackageHeader: Record "BET FN Package Header";
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";


    begin
        BETFNPackageHeader.Reset();
        if BETFNPackageHeader.FindSet(true) then
            repeat
                BETFNPackageHeader."Created by User" := '';
                BETFNPackageHeader."Created Date" := 0D;
                BETFNPackageHeader."Created Time" := 0T;
                BETFNPackageHeader.Modify();
            until BETFNPackageHeader.Next() = 0;
        BETFNPackageHeader.Reset();

        if BETFNPackageHeaderArchive.FindSet(true) then
            repeat
                BETFNPackageHeaderArchive."Created by User" := '';
                BETFNPackageHeaderArchive."Created Date" := 0D;
                BETFNPackageHeaderArchive."Created Time" := 0T;
                BETFNPackageHeaderArchive.Modify();
            until BETFNPackageHeaderArchive.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromPackageTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromPackage-20231229');
    end;
    #endregion Package 

    #region Package Scan
    local procedure RemoveCreationFieldsFromPackageScan()
    var
        BETFNPackageScanHeader: Record "BET FN Package Scan Header";
        BETFNPackageScanHdrArch: Record "BET FN Package Scan Hdr Arch";
        BETFNPackageScanLine: Record "BET FN Package Scan Line";
        BETFNPackageScanLineArch: Record "BET FN Package Scan Line Arch";


    begin
        BETFNPackageScanHeader.Reset();
        if BETFNPackageScanHeader.FindSet(true) then
            repeat
                BETFNPackageScanHeader."Created by User" := '';
                BETFNPackageScanHeader."Created Date" := 0D;
                BETFNPackageScanHeader."Created Time" := 0T;
                BETFNPackageScanHeader.Modify();
            until BETFNPackageScanHeader.Next() = 0;
        BETFNPackageScanHeader.Reset();

        if BETFNPackageScanHdrArch.FindSet(true) then
            repeat
                BETFNPackageScanHdrArch."Created by User" := '';
                BETFNPackageScanHdrArch."Created Date" := 0D;
                BETFNPackageScanHdrArch."Created Time" := 0T;
                BETFNPackageScanHdrArch.Modify();
            until BETFNPackageScanHdrArch.Next() = 0;

        if BETFNPackageScanLine.FindSet(true) then
            repeat
                BETFNPackageScanLine."Created by User" := '';
                BETFNPackageScanLine."Created Date" := 0D;
                BETFNPackageScanLine."Created Time" := 0T;
                BETFNPackageScanLine.Modify();
            until BETFNPackageScanLine.Next() = 0;

        if BETFNPackageScanLineArch.FindSet(true) then
            repeat
                BETFNPackageScanLineArch."Created by User" := '';
                BETFNPackageScanLineArch."Created Date" := 0D;
                BETFNPackageScanLineArch."Created Time" := 0T;
                BETFNPackageScanLineArch.Modify();
            until BETFNPackageScanLineArch.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromPackageScanTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromPackageScan-20231229');
    end;
    #endregion Package Scan

    #region Picking Proposal
    local procedure RemoveCreationFieldsFromPickingProposal()
    var
        BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header";
    begin
        BETFNPickingProposalHeader.Reset();
        if BETFNPickingProposalHeader.FindSet(true) then
            repeat
                BETFNPickingProposalHeader."Created by User" := '';
                BETFNPickingProposalHeader."Creation Date" := 0D;
                BETFNPickingProposalHeader.Modify();
            until BETFNPickingProposalHeader.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromPickingProposalTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromPickingProposal-20231229');
    end;
    #endregion Picking Proposal 

    #region Price Management
    local procedure RemoveCreationFieldsFromPriceManagement()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
    begin
        BETFNPriceMgtHeader.Reset();
        if BETFNPriceMgtHeader.FindSet(true) then
            repeat
                BETFNPriceMgtHeader."Created by User" := '';
                BETFNPriceMgtHeader."Creation Date" := 0D;
                BETFNPriceMgtHeader.Modify();
            until BETFNPriceMgtHeader.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromPriceManagementTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromPriceManagement-20231229');
    end;
    #endregion Price Management 

    #region Pullback
    local procedure RemoveCreationFieldsFromPullback()
    var
        BETFNPullBackHeader: Record "BET FN Pull Back Header";
    begin
        BETFNPullBackHeader.Reset();
        if BETFNPullBackHeader.FindSet(true) then
            repeat
                BETFNPullBackHeader."Created by User" := '';
                BETFNPullBackHeader."Created Date" := 0D;
                BETFNPullBackHeader."Created Time" := 0T;
                BETFNPullBackHeader.Modify();
            until BETFNPullBackHeader.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromPullbackTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromPullback-20231229');
    end;
    #endregion Pullback

    #region Quality Check
    local procedure RemoveCreationFieldsFromQualityCheck()
    var
        BETFNQualityCheckHeader: Record "BET FN Quality Check Header";

    begin
        BETFNQualityCheckHeader.Reset();
        if BETFNQualityCheckHeader.FindSet(true) then
            repeat
                BETFNQualityCheckHeader."Created by User" := '';
                BETFNQualityCheckHeader."Creation Date" := 0D;
                BETFNQualityCheckHeader."Creation Time" := 0T;
                BETFNQualityCheckHeader.Modify();
            until BETFNQualityCheckHeader.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromQualityCheckTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromQualityCheck-20231229');
    end;
    #endregion Quality Check  

    #region Restacking
    local procedure RemoveCreationFieldsFromRestacking()
    var
        BETFNRestackingHeader: Record "BET FN Restacking Header";

    begin
        BETFNRestackingHeader.Reset();
        if BETFNRestackingHeader.FindSet(true) then
            repeat
                BETFNRestackingHeader."Created by User" := '';
                BETFNRestackingHeader."Created Date" := 0D;
                BETFNRestackingHeader."Created Time" := 0T;
                BETFNRestackingHeader.Modify();
            until BETFNRestackingHeader.Next() = 0;
    end;

    local procedure GetRemoveCreationFieldsFromRestackingTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromRestacking-20231229');
    end;
    #endregion Restacking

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

    #region Update Use FN Production Handling
    procedure UpdateUseFNProductionHandling()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if BETFNFashionSetup.Get() then begin
            BETFNFashionSetup."Use FN Production Handling" := true;
            BETFNFashionSetup.Modify();
        end;
    end;

    local procedure GetUpdateUseFNProductionHandlingTag(): Code[250]
    begin
        // #29520
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29520-UpdateUseFNProductionHandling-20240119');
    end;
    #endregion Update Use FN Production Handling

    #region CronusWhseShipmentPosting
    local procedure GetCronusWhseShipmentPostingTag(): Code[50]
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // #20742
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit(BETFNFeatureKeyMgt.GetCronusWhseShipmentPostingFeatureKey());
    end;

    local procedure CreateCronusWhseShipmentPostingFeature()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNFeatureKeyMgt.CreateCronusWhseShipmentPostingFeatureKey();
    end;
    #endregion CronusWhseShipmentPosting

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
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromCommissionTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromFreightTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromLogisticCorrectionTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromProcessChainTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromPackageTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromPackageScanTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromPickingProposalTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromPriceManagementTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromPullbackTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromQualityCheckTag());
        PerCompanyUpgradeTags.Add(GetRemoveCreationFieldsFromRestackingTag());
        PerCompanyUpgradeTags.Add(GetUpdateUseFNProductionHandlingTag());
        PerCompanyUpgradeTags.Add(GetUpdateItemAndColourDescriptionTag());
        PerCompanyUpgradeTags.Add(GetUpdateColourAndItemDescriptionTag());
        PerCompanyUpgradeTags.Add(GetUpdateFieldVendorItemNoTag());
        PerCompanyUpgradeTags.Add(GetTransferINORDERSLineArchiveTag());
        PerCompanyUpgradeTags.Add(GetRemoveBETFNVendorItemNoFromPurchLineTag());
        PerCompanyUpgradeTags.Add(GetReplaceVendorItemNoOnInSeasControllingMtxTag());
    end;

}
