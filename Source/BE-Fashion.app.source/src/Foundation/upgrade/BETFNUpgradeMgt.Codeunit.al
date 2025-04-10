codeunit 5079240 "BET FN Upgrade Mgt"
{
    Access = Public;
    Subtype = Upgrade;
    Permissions = tabledata "Phys. Inventory Ledger Entry" = m,
                  tabledata "Warehouse Entry" = m,
                  tabledata "BET FN Model Proc Tmplt Ln" = m;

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
        // Replace Scan Check Line Type Option -> Enum
        if not UpgradeTagMgt.HasUpgradeTag(GetReplaceScanCheckLineTypeOptionToEnumTag()) then begin
            ReplaceScanCheckLineTypeOptionToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetReplaceScanCheckLineTypeOptionToEnumTag());
        end;

        // Replace field Tracking ID Code[20] with Tracking ID No. Text[50] in several tables
        if not UpgradeTagMgt.HasUpgradeTag(GetReplaceTrackingIdTag()) then begin
            ReplaceTrackingId();
            UpgradeTagMgt.SetUpgradeTag(GetReplaceTrackingIdTag());
        end;

        // Create Cronus Over-Receipt feature
        if not UpgradeTagMgt.HasUpgradeTag(GetCronusOverReceiptHandlingTag()) then begin
            CreateCronusOverReceiptHandlingFeature();
            UpgradeTagMgt.SetUpgradeTag(GetCronusOverReceiptHandlingTag());
        end;

        // Pictures (1 to 32)
        // Replace Picture Blob Field with Media Type Field
        if not UpgradeTagMgt.HasUpgradeTag(GetMovePicturesUpgradeTag()) then begin
            MovePictures();
            UpgradeTagMgt.SetUpgradeTag(GetMovePicturesUpgradeTag());
        end;

        // Replace Picture Blob Field with Media Type Field
        if not UpgradeTagMgt.HasUpgradeTag(GetMoveWashingLabelPicturesTag()) then begin
            MoveWashingLabelPictures();
            UpgradeTagMgt.SetUpgradeTag(GetMoveWashingLabelPicturesTag());
        end;

        // Replace Picture Blob Field with Media Type Field
        if not UpgradeTagMgt.HasUpgradeTag(GetMovePicturesMultiPickingColourUpgradeTag()) then begin
            MovePicturesMultiPickingColour();
            UpgradeTagMgt.SetUpgradeTag(GetMovePicturesMultiPickingColourUpgradeTag());
        end;

        // Create EDI field length feature
        if not UpgradeTagMgt.HasUpgradeTag(GetCronusEDIFieldLengthTag()) then begin
            CreateCronusEDIFieldLengthFeatureKey();
            UpgradeTagMgt.SetUpgradeTag(GetCronusEDIFieldLengthTag());
        end;

        // Create Ingredient Content Fibre feature
        if not UpgradeTagMgt.HasUpgradeTag(GetIngredientContentTag()) then begin
            CreateIngredientContentFibreFeatureKey();
            UpgradeTagMgt.SetUpgradeTag(GetIngredientContentTag());
        end;

        // Create Cancel Entry feature
        if not UpgradeTagMgt.HasUpgradeTag(GetCancelEntryTag()) then begin
            CreateCancelEntryFeatureKey();
            UpgradeTagMgt.SetUpgradeTag(GetCancelEntryTag());
        end;

        //Change Code length of fields "Colour Code" and "Variant Code" in Standard Unit Cost
        //Copy existing Table in new, adjusted one
        if not UpgradeTagMgt.HasUpgradeTag(GetAdjustCodeLengthStandardUnitCostTag()) then begin
            CopyStandardUnitCostIntoNewTable();
            UpgradeTagMgt.SetUpgradeTag(GetAdjustCodeLengthStandardUnitCostTag());
        end;

        // Use field "Purchasing Blocked" on Item Variant instead of "BET FN Blocked for Purchase"
        if not UpgradeTagMgt.HasUpgradeTag(GetBlockedForPurchaseTag()) then begin
            CreatePurchasingBlockedFeatureKey();
            UpgradeTagMgt.SetUpgradeTag(GetBlockedForPurchaseTag());
        end;

        // Use Shipping Stations in Main Scanpage
        if not UpgradeTagMgt.HasUpgradeTag(GetShippingStationTag()) then begin
            CreateShippingStationFeatureKey();
            UpgradeTagMgt.SetUpgradeTag(GetShippingStationTag());
        end;

        // Change Process Type Option to Enum in "BET FN EDI Partner"
        if not UpgradeTagMgt.HasUpgradeTag(GetEDIPartnerProcTypeToEnumTag()) then begin
            ChangeEDIPartnerProcTypeToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetEDIPartnerProcTypeToEnumTag());
        end;

        // Change Fields in "BET FN EDI Event Journal"
        if not UpgradeTagMgt.HasUpgradeTag(GetEDIEventJournalFieldTag()) then begin
            ChangeEDIEventJournalFields();
            UpgradeTagMgt.SetUpgradeTag(GetEDIEventJournalFieldTag());
        end;

        // Change Event Type Option to Enum in "BET FN EDI Event Journal"
        if not UpgradeTagMgt.HasUpgradeTag(GetEDIEventTypeToEnumTag()) then begin
            ChangeEDIEventTypeToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetEDIEventTypeToEnumTag());
        end;

        // Change SourceType Option to Enum  in "BET FN GLN Participants"
        if not UpgradeTagMgt.HasUpgradeTag(GetSourceTypeOptionToEnumTag()) then begin
            UpgradeSourceTypeToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetSourceTypeOptionToEnumTag());
        end;

        // Change Send Package Data Option to Enum in "BET FN EDI Partner" and "BET FN OUT DESADV Header"
        if not UpgradeTagMgt.HasUpgradeTag(GetSendPackageDataOptionToEnumTag()) then begin
            UpgradeSendPackageDataToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetSendPackageDataOptionToEnumTag());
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
        DataTransferCopyFields: DataTransfer;
    begin
        /*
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
        */

        DataTransferCopyFields.SetTables(Database::Item, Database::"Item Variant");
        DataTransferCopyFields.AddJoin(Item.FieldNo("No."), ItemVariant.FieldNo("Item No."));
        DataTransferCopyFields.AddFieldValue(Item.FieldNo(Description), ItemVariant.FieldNo(Description));
        DataTransferCopyFields.AddFieldValue(Item.FieldNo("Description 2"), ItemVariant.FieldNo("Description 2"));
        DataTransferCopyFields.CopyFields();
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
        DataTransferCopyFields: DataTransfer;
    begin
        /*
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("BET FN Size Run", "BET FN Size");
        if ItemVariant.FindSet(true) then
            repeat
                if (BETFNSizesAssigned."Size Run" <> ItemVariant."BET FN Size Run") or (BETFNSizesAssigned.Size <> ItemVariant."BET FN Size") then
                    BETFNSizesAssigned.Get(ItemVariant."BET FN Size Run", ItemVariant."BET FN Size");

                ItemVariant."BET FN Sequence Size" := BETFNSizesAssigned.Sequence;
                ItemVariant.Modify();
            until ItemVariant.Next() = 0;
        */

        DataTransferCopyFields.SetTables(Database::"BET FN Sizes Assigned", Database::"Item Variant");
        DataTransferCopyFields.AddJoin(BETFNSizesAssigned.FieldNo("Size Run"), ItemVariant.FieldNo("BET FN Size Run"));
        DataTransferCopyFields.AddJoin(BETFNSizesAssigned.FieldNo(Size), ItemVariant.FieldNo("BET FN Size"));
        DataTransferCopyFields.AddFieldValue(BETFNSizesAssigned.FieldNo(Sequence), ItemVariant.FieldNo("BET FN Sequence Size"));
        DataTransferCopyFields.CopyFields();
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
        BETFNFashionDocTypAssgd.ReadIsolation(IsolationLevel::UpdLock);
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
        DataTransferModifyAll: DataTransfer;
        DataTransferModifyAll2: DataTransfer;
    begin
        /*
        BETFNSalesBonus.Reset();
        BETFNSalesBonus.SetRange(Type, BETFNSalesBonus.Type::Amount);
        if not BETFNSalesBonus.IsEmpty() then
            BETFNSalesBonus.ModifyAll("Sales Bonus Type", BETFNSalesBonus."Sales Bonus Type"::Amount);
        */

        DataTransferModifyAll.SetTables(Database::"BET FN Sales Bonus", Database::"BET FN Sales Bonus");
        DataTransferModifyAll.AddSourceFilter(BETFNSalesBonus.FieldNo(Type), '=%1', BETFNSalesBonus.Type::Amount);
        DataTransferModifyAll.AddConstantValue(BETFNSalesBonus."Sales Bonus Type"::Amount, BETFNSalesBonus.FieldNo("Sales Bonus Type"));
        DataTransferModifyAll.CopyFields();

        /*
        BETFNSalesBonus.Reset();
        BETFNSalesBonus.SetRange(Type, BETFNSalesBonus.Type::Percent);
        if not BETFNSalesBonus.IsEmpty() then
            BETFNSalesBonus.ModifyAll("Sales Bonus Type", BETFNSalesBonus."Sales Bonus Type"::Percent);
        */

        DataTransferModifyAll2.SetTables(Database::"BET FN Sales Bonus", Database::"BET FN Sales Bonus");
        DataTransferModifyAll2.AddSourceFilter(BETFNSalesBonus.FieldNo(Type), '=%1', BETFNSalesBonus.Type::Percent);
        DataTransferModifyAll2.AddConstantValue(BETFNSalesBonus."Sales Bonus Type"::Percent, BETFNSalesBonus.FieldNo("Sales Bonus Type"));
        DataTransferModifyAll2.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        DataTransferModifyAll2: DataTransfer;
        DataTransferModifyAll3: DataTransfer;
        DataTransferModifyAll4: DataTransfer;
    begin
        /*
        BETFNPriceClassRngs.Reset();
        BETFNPriceClassRngs.SetRange("Price Class Sign", BETFNPriceClassRngs."Price Class Sign"::low);
        if not BETFNPriceClassRngs.IsEmpty() then
            BETFNPriceClassRngs.ModifyAll("Price Class Range Sign", BETFNPriceClassRngs."Price Class Range Sign"::low);
        */

        DataTransferModifyAll.SetTables(Database::"BET FN Price Class Rngs", Database::"BET FN Price Class Rngs");
        DataTransferModifyAll.AddSourceFilter(BETFNPriceClassRngs.FieldNo("Price Class Sign"), '=%1', BETFNPriceClassRngs."Price Class Sign"::low);
        DataTransferModifyAll.AddConstantValue(BETFNPriceClassRngs."Price Class Range Sign"::low, BETFNPriceClassRngs.FieldNo("Price Class Range Sign"));
        DataTransferModifyAll.CopyFields();

        /*
        BETFNPriceClassRngs.Reset();
        BETFNPriceClassRngs.SetRange("Price Class Sign", BETFNPriceClassRngs."Price Class Sign"::middle);
        if not BETFNPriceClassRngs.IsEmpty() then
            BETFNPriceClassRngs.ModifyAll("Price Class Range Sign", BETFNPriceClassRngs."Price Class Range Sign"::middle);
        */

        DataTransferModifyAll2.SetTables(Database::"BET FN Price Class Rngs", Database::"BET FN Price Class Rngs");
        DataTransferModifyAll2.AddSourceFilter(BETFNPriceClassRngs.FieldNo("Price Class Sign"), '=%1', BETFNPriceClassRngs."Price Class Sign"::middle);
        DataTransferModifyAll2.AddConstantValue(BETFNPriceClassRngs."Price Class Range Sign"::middle, BETFNPriceClassRngs.FieldNo("Price Class Range Sign"));
        DataTransferModifyAll2.CopyFields();

        /*
        BETFNPriceClassRngs.Reset();
        BETFNPriceClassRngs.SetRange("Price Class Sign", BETFNPriceClassRngs."Price Class Sign"::high);
        if not BETFNPriceClassRngs.IsEmpty() then
            BETFNPriceClassRngs.ModifyAll("Price Class Range Sign", BETFNPriceClassRngs."Price Class Range Sign"::high);
        */

        DataTransferModifyAll3.SetTables(Database::"BET FN Price Class Rngs", Database::"BET FN Price Class Rngs");
        DataTransferModifyAll3.AddSourceFilter(BETFNPriceClassRngs.FieldNo("Price Class Sign"), '=%1', BETFNPriceClassRngs."Price Class Sign"::high);
        DataTransferModifyAll3.AddConstantValue(BETFNPriceClassRngs."Price Class Range Sign"::high, BETFNPriceClassRngs.FieldNo("Price Class Range Sign"));
        DataTransferModifyAll3.CopyFields();

        /*
        BETFNPriceClassRngs.Reset();
        BETFNPriceClassRngs.SetRange("Price Class Sign", BETFNPriceClassRngs."Price Class Sign"::exclusive);
        if not BETFNPriceClassRngs.IsEmpty() then
            BETFNPriceClassRngs.ModifyAll("Price Class Range Sign", BETFNPriceClassRngs."Price Class Range Sign"::exclusive);
        */

        DataTransferModifyAll4.SetTables(Database::"BET FN Price Class Rngs", Database::"BET FN Price Class Rngs");
        DataTransferModifyAll4.AddSourceFilter(BETFNPriceClassRngs.FieldNo("Price Class Sign"), '=%1', BETFNPriceClassRngs."Price Class Sign"::exclusive);
        DataTransferModifyAll4.AddConstantValue(BETFNPriceClassRngs."Price Class Range Sign"::exclusive, BETFNPriceClassRngs.FieldNo("Price Class Range Sign"));
        DataTransferModifyAll4.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        DataTransferModifyAll2: DataTransfer;
    begin
        /*
        BETFNLabelType.Reset();
        BETFNLabelType.SetRange(Process, BETFNLabelType.Process::"Self printing");
        if not BETFNLabelType.IsEmpty() then
            BETFNLabelType.ModifyAll("Label Type Process", BETFNLabelType."Label Type Process"::"Self printing");
        */

        DataTransferModifyAll.SetTables(Database::"BET FN Label Type", Database::"BET FN Label Type");
        DataTransferModifyAll.AddSourceFilter(BETFNLabelType.FieldNo(Process), '=%1', BETFNLabelType.Process::"Self printing");
        DataTransferModifyAll.AddConstantValue(BETFNLabelType."Label Type Process"::"Self printing", BETFNLabelType.FieldNo("Label Type Process"));
        DataTransferModifyAll.CopyFields();

        /*
        BETFNLabelType.Reset();
        BETFNLabelType.SetRange(Process, BETFNLabelType.Process::"Text output");
        if not BETFNLabelType.IsEmpty() then
            BETFNLabelType.ModifyAll("Label Type Process", BETFNLabelType."Label Type Process"::"Text output");
        */

        DataTransferModifyAll2.SetTables(Database::"BET FN Label Type", Database::"BET FN Label Type");
        DataTransferModifyAll2.AddSourceFilter(BETFNLabelType.FieldNo(Process), '=%1', BETFNLabelType.Process::"Text output");
        DataTransferModifyAll2.AddConstantValue(BETFNLabelType."Label Type Process"::"Text output", BETFNLabelType.FieldNo("Label Type Process"));
        DataTransferModifyAll2.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
    begin
        /*
        BETFNLabelType.Reset();
        BETFNLabelType.SetFilter("Report ID", '');
        if not BETFNLabelType.IsEmpty() then
            BETFNLabelType.ModifyAll("Report ID", Report::"BET FN Item Label");
        */

        DataTransferModifyAll.SetTables(Database::"BET FN Label Type", Database::"BET FN Label Type");
        DataTransferModifyAll.AddSourceFilter(BETFNLabelType."Report ID", '=%1', 0);
        DataTransferModifyAll.AddConstantValue(Report::"BET FN Item Label", BETFNLabelType.FieldNo("Report ID"));
        DataTransferModifyAll.CopyFields();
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
#pragma warning disable LC0044
                    BETFNDeficiencyHeader.TransferFields(BETFNSanctionHeader, true);
#pragma warning restore LC0044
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
        //exit('Be-Fashion-25603-InsertEDIINInterfaceImplementations-20230828');
        //exit('Be-Fashion-36314-InsertEDIINInterfaceImplementations-20250129');
        // exit('Be-Fashion-36315-InsertEDIINInterfaceImplementations-20250327');
        exit('Be-Fashion-37720-InsertEDIINInterfaceImplementations-20250407');
    end;
    #endregion edi interface    

    #region azure blob storage keys
    local procedure MoveAzBlobStorageKeysToIsolatedStorage()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
    begin
        BETFNEDISetup.ReadIsolation(IsolationLevel::UpdLock);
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
        /*
        BETFNVendorColour.Reset();
        if BETFNVendorColour.FindSet(true) then
            repeat
                BETFNVendorColour."Vendor Colour Description 2" := BETFNVendorColour."Vendor Colour Description";
                BETFNVendorColour."Vendor Colour Description" := '';
                BETFNVendorColour.Modify();
            until BETFNVendorColour.Next() = 0;
        */

        CopyFields(Database::"BET FN Vendor Colour", BETFNVendorColour.FieldNo("Vendor Colour Description"), BETFNVendorColour.FieldNo("Vendor Colour Description 2"));

        /*
        BETFNEDIColourConversion.Reset();
        if BETFNEDIColourConversion.FindSet(true) then
            repeat
                BETFNEDIColourConversion."Vendor Colour Descr. (int.) 2" := BETFNEDIColourConversion."Vendor Colour Descr. (int.)";
                BETFNEDIColourConversion."Vendor Colour Descr. (int.)" := '';
                BETFNEDIColourConversion.Modify();
            until BETFNEDIColourConversion.Next() = 0;
        */

        CopyFields(Database::"BET FN EDI Colour Conversion", BETFNEDIColourConversion.FieldNo("Vendor Colour Descr. (int.)"), BETFNEDIColourConversion.FieldNo("Vendor Colour Descr. (int.) 2"));
    end;

    local procedure GetUpdateVendorColourDescriptionTag(): Code[250]
    begin
        // #26370
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-26370-UpdateVendorColourDescription-20230710');
    end;
    #endregion

    #region TrackingId
    local procedure FieldCopy(TableNo: Integer; SourceFieldNo: Integer; DestinationFieldNo: Integer)
    var
        DataTransferCopyFields: DataTransfer;
    begin
        DataTransferCopyFields.SetTables(TableNo, TableNo);
        DataTransferCopyFields.AddFieldValue(SourceFieldNo, DestinationFieldNo);
        DataTransferCopyFields.CopyFields();
    end;

    local procedure ReplaceTrackingId()
    var
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETFNPackageHeader: Record "BET FN Package Header";
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
        BETFNPackageScanLine: Record "BET FN Package Scan Line";
    begin
        FieldCopy(Database::"Posted Whse. Shipment Header", PostedWhseShipmentHeader.FieldNo("BET FN Last Tracking ID"), PostedWhseShipmentHeader.FieldNo("BET FN Last Tracking ID No."));
        FieldCopy(Database::"Warehouse Shipment Header", WarehouseShipmentHeader.FieldNo("BET FN Last Tracking ID"), WarehouseShipmentHeader.FieldNo("BET FN Last Tracking ID No."));
        FieldCopy(Database::"BET FN Package Header", BETFNPackageHeader.FieldNo("Tracking ID"), BETFNPackageHeader.FieldNo("Tracking ID No."));
        FieldCopy(Database::"BET FN Package Header Archive", BETFNPackageHeaderArchive.FieldNo("Tracking ID"), BETFNPackageHeaderArchive.FieldNo("Tracking ID No."));
        FieldCopy(Database::"BET FN Package Scan Line", BETFNPackageScanLine.FieldNo("Tracking ID"), BETFNPackageScanLine.FieldNo("Tracking ID No."));
    end;

    local procedure GetReplaceTrackingIdTag(): Code[250]
    begin
        // #32217
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-32217-ReplaceTrackingId-20240617');
    end;
    #endregion

    #region VendorItemNo50
    local procedure CopyFields(TableNo: Integer; SourceFieldNo: Integer; DestinationFieldNo: Integer)
    var
        DataTransferCopyFields: DataTransfer;
    begin
        DataTransferCopyFields.SetTables(TableNo, TableNo);
        DataTransferCopyFields.AddFieldValue(SourceFieldNo, DestinationFieldNo);
        DataTransferCopyFields.CopyFields();
    end;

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
        /*
        ItemJournalLine.Reset();
        ItemJournalLine.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if ItemJournalLine.FindSet(true) then
            repeat
                ItemJournalLine."BET FN Vendor Item No 50" := ItemJournalLine."BET FN Vendor Item No";
                // ItemJournalLine."BET FN Vendor Item No" := '';
                ItemJournalLine.Modify();
            until ItemJournalLine.Next() = 0;
        */
        CopyFields(Database::"Item Journal Line", ItemJournalLine.FieldNo("BET FN Vendor Item No"), ItemJournalLine.FieldNo("BET FN Vendor Item No 50"));

        /*
        PhysInventoryLedgerEntry.Reset();
        PhysInventoryLedgerEntry.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if PhysInventoryLedgerEntry.FindSet(true) then
            repeat
                PhysInventoryLedgerEntry."BET FN Vendor Item No 50" := PhysInventoryLedgerEntry."BET FN Vendor Item No";
                // PhysInventoryLedgerEntry."BET FN Vendor Item No" := '';
                PhysInventoryLedgerEntry.Modify();
            until PhysInventoryLedgerEntry.Next() = 0;
        */
        CopyFields(Database::"Phys. Inventory Ledger Entry", PhysInventoryLedgerEntry.FieldNo("BET FN Vendor Item No"), PhysInventoryLedgerEntry.FieldNo("BET FN Vendor Item No 50"));

        /*
        PostedWhseReceiptLine.Reset();
        PostedWhseReceiptLine.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if PostedWhseReceiptLine.FindSet(true) then
            repeat
                PostedWhseReceiptLine."BET FN Vendor Item No 50" := PostedWhseReceiptLine."BET FN Vendor Item No";
                // PostedWhseReceiptLine."BET FN Vendor Item No" := '';
                PostedWhseReceiptLine.Modify();
            until PostedWhseReceiptLine.Next() = 0;
        */

        CopyFields(Database::"Posted Whse. Receipt Line", PostedWhseReceiptLine.FieldNo("BET FN Vendor Item No"), PostedWhseReceiptLine.FieldNo("BET FN Vendor Item No 50"));

        /*
        WarehouseEntry.Reset();
        WarehouseEntry.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if WarehouseEntry.FindSet(true) then
            repeat
                WarehouseEntry."BET FN Vendor Item No 50" := WarehouseEntry."BET FN Vendor Item No";
                // WarehouseEntry."BET FN Vendor Item No" := '';
                WarehouseEntry.Modify();
            until WarehouseEntry.Next() = 0;
        */

        CopyFields(Database::"Warehouse Entry", WarehouseEntry.FieldNo("BET FN Vendor Item No"), WarehouseEntry.FieldNo("BET FN Vendor Item No 50"));

        /*
        WarehouseJournalLine.Reset();
        WarehouseJournalLine.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if WarehouseJournalLine.FindSet(true) then
            repeat
                WarehouseJournalLine."BET FN Vendor Item No 50" := WarehouseJournalLine."BET FN Vendor Item No";
                // WarehouseJournalLine."BET FN Vendor Item No" := '';
                WarehouseJournalLine.Modify();
            until WarehouseJournalLine.Next() = 0;
        */

        CopyFields(Database::"Warehouse Journal Line", WarehouseJournalLine.FieldNo("BET FN Vendor Item No"), WarehouseJournalLine.FieldNo("BET FN Vendor Item No 50"));

        /*
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetFilter("BET FN Vendor Item No", '<>%1', '');
        if WarehouseReceiptLine.FindSet(true) then
            repeat
                WarehouseReceiptLine."BET FN Vendor Item No 50" := WarehouseReceiptLine."BET FN Vendor Item No";
                // WarehouseReceiptLine."BET FN Vendor Item No" := '';
                WarehouseReceiptLine.Modify();
            until WarehouseReceiptLine.Next() = 0;
        */

        CopyFields(Database::"Warehouse Receipt Line", WarehouseReceiptLine.FieldNo("BET FN Vendor Item No"), WarehouseReceiptLine.FieldNo("BET FN Vendor Item No 50"));

        /*
        BETFNRelatedItemsBuffer.Reset();
        BETFNRelatedItemsBuffer.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNRelatedItemsBuffer.FindSet(true) then
            repeat
                BETFNRelatedItemsBuffer."Vendor Item No. 50" := BETFNRelatedItemsBuffer."Vendor Item No.";
                // BETFNRelatedItemsBuffer."Vendor Item No." := '';
                BETFNRelatedItemsBuffer.Modify();
            until BETFNRelatedItemsBuffer.Next() = 0;
        */

        CopyFields(Database::"BET FN Related Items Buffer", BETFNRelatedItemsBuffer.FieldNo("Vendor Item No."), BETFNRelatedItemsBuffer.FieldNo("Vendor Item No. 50"));

        /*
        BETFNEDIExportEntry.Reset();
        BETFNEDIExportEntry.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNEDIExportEntry.FindSet(true) then
            repeat
                BETFNEDIExportEntry."Vendor Item No. 50" := BETFNEDIExportEntry."Vendor Item No.";
                // BETFNEDIExportEntry."Vendor Item No." := '';
                BETFNEDIExportEntry.Modify();
            until BETFNEDIExportEntry.Next() = 0;
        */

        CopyFields(Database::"BET FN EDI Export Entry", BETFNEDIExportEntry.FieldNo("Vendor Item No."), BETFNEDIExportEntry.FieldNo("Vendor Item No. 50"));

        /*
        BETFNEDIExportLine.Reset();
        BETFNEDIExportLine.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNEDIExportLine.FindSet(true) then
            repeat
                BETFNEDIExportLine."Vendor Item No. 50" := BETFNEDIExportLine."Vendor Item No.";
                // BETFNEDIExportLine."Vendor Item No." := '';
                BETFNEDIExportLine.Modify();
            until BETFNEDIExportLine.Next() = 0;
        */

        CopyFields(Database::"BET FN EDI Export Line", BETFNEDIExportLine.FieldNo("Vendor Item No."), BETFNEDIExportLine.FieldNo("Vendor Item No. 50"));

        /*
        BETFNEAN.Reset();
        BETFNEAN.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNEAN.FindSet(true) then
            repeat
                BETFNEAN."Vendor Item No. 50" := BETFNEAN."Vendor Item No.";
                // BETFNEAN."Vendor Item No." := '';
                BETFNEAN.Modify();
            until BETFNEAN.Next() = 0;
        */

        CopyFields(Database::"BET FN EAN", BETFNEAN.FieldNo("Vendor Item No."), BETFNEAN.FieldNo("Vendor Item No. 50"));

        /*
        BETFNSalesLineMatrix.Reset();
        BETFNSalesLineMatrix.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNSalesLineMatrix.FindSet(true) then
            repeat
                BETFNSalesLineMatrix."Vendor Item No. 50" := BETFNSalesLineMatrix."Vendor Item No.";
                // BETFNSalesLineMatrix."Vendor Item No." := '';
                BETFNSalesLineMatrix.Modify();
            until BETFNSalesLineMatrix.Next() = 0;
        */

        CopyFields(Database::"BET FN Sales Line Matrix", BETFNSalesLineMatrix.FieldNo("Vendor Item No."), BETFNSalesLineMatrix.FieldNo("Vendor Item No. 50"));

        /*
        BETFNIdentificationCard.Reset();
        BETFNIdentificationCard.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNIdentificationCard.FindSet(true) then
            repeat
                BETFNIdentificationCard."Vendor Item No. 50" := BETFNIdentificationCard."Vendor Item No.";
                // BETFNIdentificationCard."Vendor Item No." := '';
                BETFNIdentificationCard.Modify();
            until BETFNIdentificationCard.Next() = 0;
        */

        CopyFields(Database::"BET FN Identification Card", BETFNIdentificationCard.FieldNo("Vendor Item No."), BETFNIdentificationCard.FieldNo("Vendor Item No. 50"));

        /*
        BETFNLotLine.Reset();
        BETFNLotLine.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNLotLine.FindSet(true) then
            repeat
                BETFNLotLine."Vendor Item No. 50" := BETFNLotLine."Vendor Item No.";
                // BETFNLotLine."Vendor Item No." := '';
                BETFNLotLine.Modify();
            until BETFNLotLine.Next() = 0;
        */

        CopyFields(Database::"BET FN Lot Line", BETFNLotLine.FieldNo("Vendor Item No."), BETFNLotLine.FieldNo("Vendor Item No. 50"));

        /*
        BETFNBundleLine.Reset();
        BETFNBundleLine.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNBundleLine.FindSet(true) then
            repeat
                BETFNBundleLine."Vendor Item No. 50" := BETFNBundleLine."Vendor Item No.";
                // BETFNBundleLine."Vendor Item No." := '';
                BETFNBundleLine.Modify();
            until BETFNBundleLine.Next() = 0;
        */

        CopyFields(Database::"BET FN Bundle Line", BETFNBundleLine.FieldNo("Vendor Item No."), BETFNBundleLine.FieldNo("Vendor Item No. 50"));

        /*
        BETFNPostedPriceMgtDtlLn.Reset();
        BETFNPostedPriceMgtDtlLn.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNPostedPriceMgtDtlLn.FindSet(true) then
            repeat
                BETFNPostedPriceMgtDtlLn."Vendor Item No. 50" := BETFNPostedPriceMgtDtlLn."Vendor Item No.";
                // BETFNPostedPriceMgtDtlLn."Vendor Item No." := '';
                BETFNPostedPriceMgtDtlLn.Modify();
            until BETFNPostedPriceMgtDtlLn.Next() = 0;
        */

        CopyFields(Database::"BET FN Posted Price Mgt Dtl Ln", BETFNPostedPriceMgtDtlLn.FieldNo("Vendor Item No."), BETFNPostedPriceMgtDtlLn.FieldNo("Vendor Item No. 50"));

        /*
        BETFNPriceMgtDetailLine.Reset();
        BETFNPriceMgtDetailLine.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNPriceMgtDetailLine.FindSet(true) then
            repeat
                BETFNPriceMgtDetailLine."Vendor Item No. 50" := BETFNPriceMgtDetailLine."Vendor Item No.";
                // BETFNPriceMgtDetailLine."Vendor Item No." := '';
                BETFNPriceMgtDetailLine.Modify();
            until BETFNPriceMgtDetailLine.Next() = 0;
        */

        CopyFields(Database::"BET FN Price Mgt Detail Line", BETFNPriceMgtDetailLine.FieldNo("Vendor Item No."), BETFNPriceMgtDetailLine.FieldNo("Vendor Item No. 50"));

        /*
        BETFNPurchaseLineMatrix.Reset();
        BETFNPurchaseLineMatrix.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNPurchaseLineMatrix.FindSet(true) then
            repeat
                BETFNPurchaseLineMatrix."Vendor Item No. 50" := BETFNPurchaseLineMatrix."Vendor Item No.";
                // BETFNPurchaseLineMatrix."Vendor Item No." := '';
                BETFNPurchaseLineMatrix.Modify();
            until BETFNPurchaseLineMatrix.Next() = 0;
        */

        CopyFields(Database::"BET FN Purchase Line Matrix", BETFNPurchaseLineMatrix.FieldNo("Vendor Item No."), BETFNPurchaseLineMatrix.FieldNo("Vendor Item No. 50"));

        /*
        BETFNRequiredComponents.Reset();
        BETFNRequiredComponents.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNRequiredComponents.FindSet(true) then
            repeat
                BETFNRequiredComponents."Vendor Item No. 50" := BETFNRequiredComponents."Vendor Item No.";
                // BETFNRequiredComponents."Vendor Item No." := '';
                BETFNRequiredComponents.Modify();
            until BETFNRequiredComponents.Next() = 0;
        */

        CopyFields(Database::"BET FN Required Components", BETFNRequiredComponents.FieldNo("Vendor Item No."), BETFNRequiredComponents.FieldNo("Vendor Item No. 50"));

        /*
        BETFNRetailActionAssigned.Reset();
        BETFNRetailActionAssigned.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNRetailActionAssigned.FindSet(true) then
            repeat
                BETFNRetailActionAssigned."Vendor Item No. 50" := BETFNRetailActionAssigned."Vendor Item No.";
                // BETFNRetailActionAssigned."Vendor Item No." := '';
                BETFNRetailActionAssigned.Modify();
            until BETFNRetailActionAssigned.Next() = 0;
        */

        CopyFields(Database::"BET FN Retail Action Assigned", BETFNRetailActionAssigned.FieldNo("Vendor Item No."), BETFNRetailActionAssigned.FieldNo("Vendor Item No. 50"));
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
        DataTransferModifyAll: DataTransfer;
    begin
        /*
        if not PurchaseLine.IsEmpty() then
            PurchaseLine.ModifyAll("BET FN Vendor Item No.", '');
        */

        DataTransferModifyAll.SetTables(Database::"Purchase Line", Database::"Purchase Line");
        DataTransferModifyAll.AddConstantValue('', PurchaseLine.FieldNo("BET FN Vendor Item No."));
        DataTransferModifyAll.CopyFields();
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
        /*
        BETFNInSeasonCtrlgMtx.Reset();
        BETFNInSeasonCtrlgMtx.SetFilter("Vendor Item No.", '<>%1', '');
        if BETFNInSeasonCtrlgMtx.FindSet(true) then
            repeat
                BETFNInSeasonCtrlgMtx."Vendor Item No. 50" := BETFNInSeasonCtrlgMtx."Vendor Item No.";
                BETFNInSeasonCtrlgMtx."Vendor Item No." := '';
                BETFNInSeasonCtrlgMtx.Modify();
            until BETFNInSeasonCtrlgMtx.Next() = 0;
        */

        CopyFields(Database::"BET FN In Season Ctrlg Mtx", BETFNInSeasonCtrlgMtx.FieldNo("Vendor Item No."), BETFNInSeasonCtrlgMtx.FieldNo("Vendor Item No. 50"));
    end;

    local procedure GetReplaceVendorItemNoOnInSeasControllingMtxTag(): Code[250]
    begin
        // #31360
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-31360-ReplaceVendorItemNoOnInSeasControllingMtx-20240417');
    end;

    local procedure GetReplaceScanCheckLineTypeOptionToEnumTag(): Code[250]
    begin
        // #31360
        // [CompanyPrefix]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-ReplaceScanCheckLineTypeOptionToEnum-20240723');
    end;
    #endregion VendorItemNo50

    #region Property Text Description
    procedure UpdatePropertyTextDescription()
    var
        BETFNPropertyTextHeader: Record "BET FN Property Text Header";
        BETFNPropertyTextLine: Record "BET FN Property Text Line";
    begin
        /*
        BETFNPropertyTextHeader.Reset();
        if BETFNPropertyTextHeader.FindSet(true) then
            repeat
                BETFNPropertyTextHeader.Description2 := BETFNPropertyTextHeader.Description;
                BETFNPropertyTextHeader.Description := '';
                BETFNPropertyTextHeader.Modify();
            until BETFNPropertyTextHeader.Next() = 0;
        */

        CopyFields(Database::"BET FN Property Text Header", BETFNPropertyTextHeader.FieldNo(Description), BETFNPropertyTextHeader.FieldNo(Description2));

        /*
        BETFNPropertyTextLine.Reset();
        if BETFNPropertyTextLine.FindSet(true) then
            repeat
                BETFNPropertyTextLine.Text2 := BETFNPropertyTextLine.Text;
                BETFNPropertyTextLine.Text := '';
                BETFNPropertyTextLine.Modify();
            until BETFNPropertyTextLine.Next() = 0;
        */

        CopyFields(Database::"BET FN Property Text Line", BETFNPropertyTextLine.FieldNo(Text), BETFNPropertyTextLine.FieldNo(Text2));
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
        DataTransferModifyAll: DataTransfer;
    begin
        /*
        EDIExportEntry.SetRange("EDI Export Entry Type", EDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");
        EDIExportEntry.SetRange("Source Type", Database::"Item Ledger Entry");
        EDIExportEntry.ModifyAll("Value Entry No.", 0);
        */

        DataTransferModifyAll.SetTables(Database::"BET FN EDI Export Entry", Database::"BET FN EDI Export Entry");
        DataTransferModifyAll.AddSourceFilter(EDIExportEntry.FieldNo("EDI Export Entry Type"), '=%1', EDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");
        DataTransferModifyAll.AddSourceFilter(EDIExportEntry.FieldNo("Source Type"), '=%1', Database::"Item Ledger Entry");
        DataTransferModifyAll.AddConstantValue(0, EDIExportEntry.FieldNo("Value Entry No."));
        DataTransferModifyAll.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
    begin
        /*
        if not Item.IsEmpty() then
            Item.ModifyAll("BET FN Creation Date", 0D);
        */

        DataTransferModifyAll.SetTables(Database::Item, Database::Item);
        DataTransferModifyAll.AddConstantValue(0D, Item.FieldNo("BET FN Creation Date"));
        DataTransferModifyAll.CopyFields();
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
        DataTransferCopyfields: DataTransfer;
    begin
        /*
        BETFNOUTDESADVLine.Reset();
        if BETFNOUTDESADVLine.FindSet(true) then
            repeat
                BETFNOUTDESADVLine."Item Descr." := BETFNOUTDESADVLine."Item Description";
                BETFNOUTDESADVLine."Colour Descr." := BETFNOUTDESADVLine."Colour Description";
                BETFNOUTDESADVLine.Modify();
            until BETFNOUTDESADVLine.Next() = 0;
        */

        DataTransferCopyfields.SetTables(Database::"BET FN OUT DESADV Line", Database::"BET FN OUT DESADV Line");
        DataTransferCopyfields.AddFieldValue(BETFNOUTDESADVLine.FieldNo("Item Description"), BETFNOUTDESADVLine.FieldNo("Item Descr."));
        DataTransferCopyfields.AddFieldValue(BETFNOUTDESADVLine.FieldNo("Colour Description"), BETFNOUTDESADVLine.FieldNo("Colour Descr."));
        DataTransferCopyfields.CopyFields();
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
        DataTransferCopyfields: DataTransfer;
    begin
        /*
        BETFNOUTORDRSPLine.Reset();
        if BETFNOUTORDRSPLine.FindSet(true) then
            repeat
                BETFNOUTORDRSPLine."Item Descr." := BETFNOUTORDRSPLine."Item Description";
                BETFNOUTORDRSPLine."Colour Descr." := BETFNOUTORDRSPLine."Colour Description";
                BETFNOUTORDRSPLine.Modify();
            until BETFNOUTORDRSPLine.Next() = 0;
        */

        DataTransferCopyfields.SetTables(Database::"BET FN OUT ORDRSP Line", Database::"BET FN OUT ORDRSP Line");
        DataTransferCopyfields.AddFieldValue(BETFNOUTORDRSPLine.FieldNo("Item Description"), BETFNOUTORDRSPLine.FieldNo("Item Descr."));
        DataTransferCopyfields.AddFieldValue(BETFNOUTORDRSPLine.FieldNo("Colour Description"), BETFNOUTORDRSPLine.FieldNo("Colour Descr."));
        DataTransferCopyfields.CopyFields();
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

    /// <summary>
    /// Moves table data.
    /// </summary>
    [Obsolete('#32422: procedure is not needed anymore because of the new feature.', '25.0')]
    procedure BETFNEDIItemCategoryConvUpgrade()
    var
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
        BETFNEDIItemCtgryConvUpd: Record "BET FN EDI Item Category Con";
    begin
        Error('');
#pragma warning disable AA0136
        if BETFNEDIItemCategoryConv.FindSet(true) then
            repeat
                if not BETFNEDIItemCtgryConvUpd.Get(BETFNEDIItemCategoryConv."Vendor No. internal", BETFNEDIItemCategoryConv."Vendor Item Category Code", BETFNEDIItemCategoryConv."BTE Item Category Code", BETFNEDIItemCategoryConv."MODA Item Category Code") then begin
                    BETFNEDIItemCtgryConvUpd.Init();
                    BETFNEDIItemCtgryConvUpd."Vendor No. internal" := BETFNEDIItemCategoryConv."Vendor No. internal";
                    BETFNEDIItemCtgryConvUpd."Vendor Item Category Code" := BETFNEDIItemCategoryConv."Vendor Item Category Code";
                    BETFNEDIItemCtgryConvUpd."BTE Item Category Code" := BETFNEDIItemCategoryConv."BTE Item Category Code";
                    BETFNEDIItemCtgryConvUpd."MODA Item Category Code" := BETFNEDIItemCategoryConv."MODA Item Category Code";
                    BETFNEDIItemCtgryConvUpd."Item Category Code" := BETFNEDIItemCategoryConv."Item Category Code";
                    BETFNEDIItemCtgryConvUpd."BTE Item Category Text" := BETFNEDIItemCategoryConv."BTE Item Category Text";
                    BETFNEDIItemCtgryConvUpd."BTE Standard Item Category" := BETFNEDIItemCategoryConv."BTE Standard Item Category";
                    BETFNEDIItemCtgryConvUpd."Vendor Name" := BETFNEDIItemCategoryConv."Vendor Name";
                    BETFNEDIItemCtgryConvUpd."Creation Date" := BETFNEDIItemCategoryConv."Creation Date";
                    BETFNEDIItemCtgryConvUpd."EDI Partner Code" := BETFNEDIItemCategoryConv."EDI Partner Code";
                    BETFNEDIItemCtgryConvUpd.Insert(true)
                end else begin
                    BETFNEDIItemCtgryConvUpd."Vendor No. internal" := BETFNEDIItemCategoryConv."Vendor No. internal";
                    BETFNEDIItemCtgryConvUpd."Vendor Item Category Code" := BETFNEDIItemCategoryConv."Vendor Item Category Code";
                    BETFNEDIItemCtgryConvUpd."BTE Item Category Code" := BETFNEDIItemCategoryConv."BTE Item Category Code";
                    BETFNEDIItemCtgryConvUpd."MODA Item Category Code" := BETFNEDIItemCategoryConv."MODA Item Category Code";
                    BETFNEDIItemCtgryConvUpd."Item Category Code" := BETFNEDIItemCategoryConv."Item Category Code";
                    BETFNEDIItemCtgryConvUpd."BTE Item Category Text" := BETFNEDIItemCategoryConv."BTE Item Category Text";
                    BETFNEDIItemCtgryConvUpd."BTE Standard Item Category" := BETFNEDIItemCategoryConv."BTE Standard Item Category";
                    BETFNEDIItemCtgryConvUpd."Vendor Name" := BETFNEDIItemCategoryConv."Vendor Name";
                    BETFNEDIItemCtgryConvUpd."Creation Date" := BETFNEDIItemCategoryConv."Creation Date";
                    BETFNEDIItemCtgryConvUpd."EDI Partner Code" := BETFNEDIItemCategoryConv."EDI Partner Code";
                    BETFNEDIItemCtgryConvUpd.Modify();
                end;
            until BETFNEDIItemCategoryConv.Next() = 0;
#pragma warning restore AA0136            
    end;

    local procedure GetCronusEDIFieldLengthTag(): Code[50]
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // #32422
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit(BETFNFeatureKeyMgt.GetCronusEDIFieldLengthFeatureKey());
    end;

    local procedure CreateCronusEDIFieldLengthFeatureKey()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNFeatureKeyMgt.CreateCronusEDIFieldLengthFeatureKey();
    end;
    #endregion edi

    #region IngredientContentFibre
    local procedure GetIngredientContentTag(): Code[50]
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // #34007
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit(BETFNFeatureKeyMgt.GetIngredientContentFibreFeatureKey());
    end;

    local procedure CreateIngredientContentFibreFeatureKey()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNFeatureKeyMgt.CreateIngredientContentFibreFeatureKey();
    end;
    #endregion IngredientContentFibre

    #region CancelEntry
    local procedure GetCancelEntryTag(): Code[50]
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // #21730
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit(BETFNFeatureKeyMgt.GetCancelEntryFeatureKey());
    end;

    local procedure CreateCancelEntryFeatureKey()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNFeatureKeyMgt.CreateCancelEntryFeatureKey();
    end;
    #endregion CancelEntry

    local procedure CreatePurchasingBlockedFeatureKey()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNFeatureKeyMgt.CreatePurchasingBlockedFeatureKey();
    end;

    local procedure GetBlockedForPurchaseTag(): Code[250]
    begin
        // #32748
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-32748-UsePurchasingBlockedInsteadOfBETFNBlockedForPurchase-20250204');
    end;

    #region Package Archive
    local procedure RemoveArchiveFieldsFromPackageArchive()
    var
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
        BETFNPackageLineArchive: Record "BET FN Package Line Archive";
        DataTransferModifyAll: DataTransfer;
        DataTransferModifyAll2: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNPackageHeaderArchive.Reset();
        if BETFNPackageHeaderArchive.FindSet(true) then
            repeat
                BETFNPackageHeaderArchive."Archived from user" := '';
                BETFNPackageHeaderArchive."Archived at Date" := 0D;
                BETFNPackageHeaderArchive."Archived at Time" := 0T;
                BETFNPackageHeaderArchive.Modify();
            until BETFNPackageHeaderArchive.Next() = 0; 
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Package Header Archive", Database::"BET FN Package Header Archive");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNPackageHeaderArchive.FieldNo("Archived from user"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNPackageHeaderArchive.FieldNo("Archived at Date"));
        DataTransferModifyAll.AddConstantValue(0T, BETFNPackageHeaderArchive.FieldNo("Archived at Time"));
        DataTransferModifyAll.CopyFields();

        /*
        BETFNPackageLineArchive.Reset();
        if BETFNPackageLineArchive.FindSet(true) then
            repeat
                BETFNPackageLineArchive."Archived from user" := '';
                BETFNPackageLineArchive."Archived at Date" := 0D;
                BETFNPackageLineArchive."Archived at Time" := 0T;
                BETFNPackageLineArchive.Modify();
            until BETFNPackageLineArchive.Next() = 0;
        */

        DataTransferModifyAll2.SetTables(Database::"BET FN Package Line Archive", Database::"BET FN Package Line Archive");
        DataTransferModifyAll2.AddConstantValue(CodeValue, BETFNPackageLineArchive.FieldNo("Archived from user"));
        DataTransferModifyAll2.AddConstantValue(0D, BETFNPackageLineArchive.FieldNo("Archived at Date"));
        DataTransferModifyAll2.AddConstantValue(0T, BETFNPackageLineArchive.FieldNo("Archived at Time"));
        DataTransferModifyAll2.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        DataTransferModifyAll2: DataTransfer;
        DataTransferModifyAll3: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNAdmeasProdDvlpmt.Reset();
        if BETFNAdmeasProdDvlpmt.FindSet(true) then
            repeat
                BETFNAdmeasProdDvlpmt."Created by user" := '';
                BETFNAdmeasProdDvlpmt."Creation Date/Time" := 0DT;
                BETFNAdmeasProdDvlpmt."Last Modified by User" := '';
                BETFNAdmeasProdDvlpmt."Last Date/Time Modified" := 0DT;
                BETFNAdmeasProdDvlpmt.Modify();
            until BETFNAdmeasProdDvlpmt.Next() = 0;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Admeas Prod Dvlpmt", Database::"BET FN Admeas Prod Dvlpmt");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNAdmeasProdDvlpmt.FieldNo("Created by User"));
        DataTransferModifyAll.AddConstantValue(0DT, BETFNAdmeasProdDvlpmt.FieldNo("Creation Date/Time"));
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNAdmeasProdDvlpmt.FieldNo("Last Modified by User"));
        DataTransferModifyAll.AddConstantValue(0DT, BETFNAdmeasProdDvlpmt.FieldNo("Last Date/Time Modified"));
        DataTransferModifyAll.CopyFields();

        /*
        BETFNAdmeasProdRcdgHdr.Reset();
        if BETFNAdmeasProdRcdgHdr.FindSet(true) then
            repeat
                BETFNAdmeasProdRcdgHdr."Created by user" := '';
                BETFNAdmeasProdRcdgHdr."Creation Date/Time" := 0DT;
                BETFNAdmeasProdRcdgHdr."Last Modified by User" := '';
                BETFNAdmeasProdRcdgHdr."Last Date/Time Modified" := 0DT;
                BETFNAdmeasProdRcdgHdr.Modify();
            until BETFNAdmeasProdRcdgHdr.Next() = 0;
        */

        DataTransferModifyAll2.SetTables(Database::"BET FN Admeas Prod Rcdg Hdr", Database::"BET FN Admeas Prod Rcdg Hdr");
        DataTransferModifyAll2.AddConstantValue(CodeValue, BETFNAdmeasProdRcdgHdr.FieldNo("Created by User"));
        DataTransferModifyAll2.AddConstantValue(0DT, BETFNAdmeasProdRcdgHdr.FieldNo("Creation Date/Time"));
        DataTransferModifyAll2.AddConstantValue(CodeValue, BETFNAdmeasProdRcdgHdr.FieldNo("Last Modified by User"));
        DataTransferModifyAll2.AddConstantValue(0DT, BETFNAdmeasProdRcdgHdr.FieldNo("Last Date/Time Modified"));
        DataTransferModifyAll2.CopyFields();

        /*
        BETFNAdmeasurementScale.Reset();
        if BETFNAdmeasurementScale.FindSet(true) then
            repeat
                BETFNAdmeasurementScale."Created by user" := '';
                BETFNAdmeasurementScale."Creation Date/Time" := 0DT;
                BETFNAdmeasurementScale."Last Modified by User" := '';
                BETFNAdmeasurementScale."Last Date/Time Modified" := 0DT;
                BETFNAdmeasurementScale.Modify();
            until BETFNAdmeasurementScale.Next() = 0;
        */

        DataTransferModifyAll3.SetTables(Database::"BET FN Admeasurement Scale", Database::"BET FN Admeasurement Scale");
        DataTransferModifyAll3.AddConstantValue(CodeValue, BETFNAdmeasurementScale.FieldNo("Created by User"));
        DataTransferModifyAll3.AddConstantValue(0DT, BETFNAdmeasurementScale.FieldNo("Creation Date/Time"));
        DataTransferModifyAll3.AddConstantValue(CodeValue, BETFNAdmeasurementScale.FieldNo("Last Modified by User"));
        DataTransferModifyAll3.AddConstantValue(0DT, BETFNAdmeasurementScale.FieldNo("Last Date/Time Modified"));
        DataTransferModifyAll3.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        DataTransferModifyAll2: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNAdviceHeader.Reset();
        if BETFNAdviceHeader.FindSet(true) then
            repeat
                BETFNAdviceHeader."Created by user" := '';
                BETFNAdviceHeader."Creation Date" := 0D;
                BETFNAdviceHeader.Modify();
            until BETFNAdviceHeader.Next() = 0;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Advice Header", Database::"BET FN Advice Header");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNAdviceHeader.FieldNo("Created by User"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNAdviceHeader.FieldNo("Creation Date"));
        DataTransferModifyAll.CopyFields();

        /*
        BETFNPostedAdviceHeader.Reset();
        if BETFNPostedAdviceHeader.FindSet(true) then
            repeat
                BETFNPostedAdviceHeader."Created by user" := '';
                BETFNPostedAdviceHeader."Creation Date" := 0D;
                BETFNPostedAdviceHeader.Modify();
            until BETFNPostedAdviceHeader.Next() = 0;
        */

        DataTransferModifyAll2.SetTables(Database::"BET FN Posted Advice Header", Database::"BET FN Posted Advice Header");
        DataTransferModifyAll2.AddConstantValue(CodeValue, BETFNPostedAdviceHeader.FieldNo("Created by User"));
        DataTransferModifyAll2.AddConstantValue(0D, BETFNPostedAdviceHeader.FieldNo("Creation Date"));
        DataTransferModifyAll2.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNCommissionCalcuHdr.Reset();
        if BETFNCommissionCalcuHdr.FindSet(true) then
            repeat
                BETFNCommissionCalcuHdr."Created by user" := '';
                BETFNCommissionCalcuHdr."Creation Date" := 0D;
                BETFNCommissionCalcuHdr.Modify();
            until BETFNCommissionCalcuHdr.Next() = 0;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Commission Calcu Hdr", Database::"BET FN Commission Calcu Hdr");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNCommissionCalcuHdr.FieldNo("Created by User"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNCommissionCalcuHdr.FieldNo("Creation Date"));
        DataTransferModifyAll.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        DataTransferModifyAll2: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNFreightDocHdrArch.Reset();
        if BETFNFreightDocHdrArch.FindSet(true) then
            repeat
                BETFNFreightDocHdrArch."Created by user" := '';
                BETFNFreightDocHdrArch."Created Time" := 0T;
                BETFNFreightDocHdrArch.Modify();
            until BETFNFreightDocHdrArch.Next() = 0;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Freight Doc Hdr Arch", Database::"BET FN Freight Doc Hdr Arch");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNFreightDocHdrArch.FieldNo("Created by user"));
        DataTransferModifyAll.AddConstantValue(0T, BETFNFreightDocHdrArch.FieldNo("Created Time"));
        DataTransferModifyAll.CopyFields();

        /*
        BETFNFreightDocumentHeader.Reset();
        if BETFNFreightDocumentHeader.FindSet(true) then
            repeat
                BETFNFreightDocumentHeader."Created by user" := '';
                BETFNFreightDocumentHeader."Created Date" := 0D;
                BETFNFreightDocumentHeader."Created Time" := 0T;
                BETFNFreightDocumentHeader.Modify();
            until BETFNFreightDocumentHeader.Next() = 0;
        */

        DataTransferModifyAll2.SetTables(Database::"BET FN Freight Document Header", Database::"BET FN Freight Document Header");
        DataTransferModifyAll2.AddConstantValue(CodeValue, BETFNFreightDocumentHeader.FieldNo("Created by user"));
        DataTransferModifyAll2.AddConstantValue(0D, BETFNFreightDocumentHeader.FieldNo("Created Date"));
        DataTransferModifyAll2.AddConstantValue(0T, BETFNFreightDocumentHeader.FieldNo("Created Time"));
        DataTransferModifyAll2.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        DataTransferModifyAll2: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNLogisticCorrectionHdr.Reset();
        if BETFNLogisticCorrectionHdr.FindSet(true) then
            repeat
                BETFNLogisticCorrectionHdr."Created by user" := '';
                BETFNLogisticCorrectionHdr."Creation Date" := 0D;
                BETFNLogisticCorrectionHdr."Creation Time" := 0T;
                BETFNLogisticCorrectionHdr.Modify();
            until BETFNLogisticCorrectionHdr.Next() = 0;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Logistic Correction Hdr", Database::"BET FN Logistic Correction Hdr");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNLogisticCorrectionHdr.FieldNo("Created by User"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNLogisticCorrectionHdr.FieldNo("Creation Date"));
        DataTransferModifyAll.AddConstantValue(0T, BETFNLogisticCorrectionHdr.FieldNo("Creation Time"));
        DataTransferModifyAll.CopyFields();

        /*
        BETFNPostedLogisticCorHdr.Reset();
        if BETFNPostedLogisticCorHdr.FindSet(true) then
            repeat
                BETFNPostedLogisticCorHdr."Created by user" := '';
                BETFNPostedLogisticCorHdr."Creation Date" := 0D;
                BETFNPostedLogisticCorHdr."Creation Time" := 0T;
                BETFNPostedLogisticCorHdr.Modify();
            until BETFNPostedLogisticCorHdr.Next() = 0;
        */

        DataTransferModifyAll2.SetTables(Database::"BET FN Posted Logistic Cor Hdr", Database::"BET FN Posted Logistic Cor Hdr");
        DataTransferModifyAll2.AddConstantValue(CodeValue, BETFNPostedLogisticCorHdr.FieldNo("Created by User"));
        DataTransferModifyAll2.AddConstantValue(0D, BETFNPostedLogisticCorHdr.FieldNo("Creation Date"));
        DataTransferModifyAll2.AddConstantValue(0T, BETFNPostedLogisticCorHdr.FieldNo("Creation Time"));
        DataTransferModifyAll2.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNProcessChainHeader.Reset();
        if BETFNProcessChainHeader.FindSet(true) then
            repeat
                BETFNProcessChainHeader."Created by user" := '';
                BETFNProcessChainHeader."Creation Date" := 0D;
                BETFNProcessChainHeader.Modify();
            until BETFNProcessChainHeader.Next() = 0;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Process Chain Header", Database::"BET FN Process Chain Header");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNProcessChainHeader.FieldNo("Created by User"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNProcessChainHeader.FieldNo("Creation Date"));
        DataTransferModifyAll.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        DataTransferModifyAll2: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNPackageHeader.Reset();
        if BETFNPackageHeader.FindSet(true) then
            repeat
                BETFNPackageHeader."Created by user" := '';
                BETFNPackageHeader."Created Date" := 0D;
                BETFNPackageHeader."Created Time" := 0T;
                BETFNPackageHeader.Modify();
            until BETFNPackageHeader.Next() = 0;
        BETFNPackageHeader.Reset();
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Package Header", Database::"BET FN Package Header");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNPackageHeader.FieldNo("Created by user"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNPackageHeader.FieldNo("Created Date"));
        DataTransferModifyAll.AddConstantValue(0T, BETFNPackageHeader.FieldNo("Created Time"));
        DataTransferModifyAll.CopyFields();

        /*
        if BETFNPackageHeaderArchive.FindSet(true) then
            repeat
                BETFNPackageHeaderArchive."Created by user" := '';
                BETFNPackageHeaderArchive."Created Date" := 0D;
                BETFNPackageHeaderArchive."Created Time" := 0T;
                BETFNPackageHeaderArchive.Modify();
            until BETFNPackageHeaderArchive.Next() = 0;
        */

        DataTransferModifyAll2.SetTables(Database::"BET FN Package Header Archive", Database::"BET FN Package Header Archive");
        DataTransferModifyAll2.AddConstantValue(CodeValue, BETFNPackageHeaderArchive.FieldNo("Created by user"));
        DataTransferModifyAll2.AddConstantValue(0D, BETFNPackageHeaderArchive.FieldNo("Created Date"));
        DataTransferModifyAll2.AddConstantValue(0T, BETFNPackageHeaderArchive.FieldNo("Created Time"));
        DataTransferModifyAll2.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        DataTransferModifyAll2: DataTransfer;
        DataTransferModifyAll3: DataTransfer;
        DataTransferModifyAll4: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNPackageScanHeader.Reset();
        if BETFNPackageScanHeader.FindSet(true) then
            repeat
                BETFNPackageScanHeader."Created by user" := '';
                BETFNPackageScanHeader."Created Date" := 0D;
                BETFNPackageScanHeader."Created Time" := 0T;
                BETFNPackageScanHeader.Modify();
            until BETFNPackageScanHeader.Next() = 0;
        BETFNPackageScanHeader.Reset();
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Package Scan Header", Database::"BET FN Package Scan Header");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNPackageScanHeader.FieldNo("Created by user"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNPackageScanHeader.FieldNo("Created Date"));
        DataTransferModifyAll.AddConstantValue(0T, BETFNPackageScanHeader.FieldNo("Created Time"));
        DataTransferModifyAll.CopyFields();

        /*
        if BETFNPackageScanHdrArch.FindSet(true) then
            repeat
                BETFNPackageScanHdrArch."Created by user" := '';
                BETFNPackageScanHdrArch."Created Date" := 0D;
                BETFNPackageScanHdrArch."Created Time" := 0T;
                BETFNPackageScanHdrArch.Modify();
            until BETFNPackageScanHdrArch.Next() = 0;
        */

        DataTransferModifyAll2.SetTables(Database::"BET FN Package Scan Hdr Arch", Database::"BET FN Package Scan Hdr Arch");
        DataTransferModifyAll2.AddConstantValue(CodeValue, BETFNPackageScanHdrArch.FieldNo("Created by user"));
        DataTransferModifyAll2.AddConstantValue(0D, BETFNPackageScanHdrArch.FieldNo("Created Date"));
        DataTransferModifyAll2.AddConstantValue(0T, BETFNPackageScanHdrArch.FieldNo("Created Time"));
        DataTransferModifyAll2.CopyFields();

        /*
        if BETFNPackageScanLine.FindSet(true) then
            repeat
                BETFNPackageScanLine."Created by user" := '';
                BETFNPackageScanLine."Created Date" := 0D;
                BETFNPackageScanLine."Created Time" := 0T;
                BETFNPackageScanLine.Modify();
            until BETFNPackageScanLine.Next() = 0;
        */

        DataTransferModifyAll3.SetTables(Database::"BET FN Package Scan Line", Database::"BET FN Package Scan Line");
        DataTransferModifyAll3.AddConstantValue(CodeValue, BETFNPackageScanLine.FieldNo("Created by user"));
        DataTransferModifyAll3.AddConstantValue(0D, BETFNPackageScanLine.FieldNo("Created Date"));
        DataTransferModifyAll3.AddConstantValue(0T, BETFNPackageScanLine.FieldNo("Created Time"));
        DataTransferModifyAll3.CopyFields();

        /*
        if BETFNPackageScanLineArch.FindSet(true) then
            repeat
                BETFNPackageScanLineArch."Created by user" := '';
                BETFNPackageScanLineArch."Created Date" := 0D;
                BETFNPackageScanLineArch."Created Time" := 0T;
                BETFNPackageScanLineArch.Modify();
            until BETFNPackageScanLineArch.Next() = 0;
        */

        DataTransferModifyAll4.SetTables(Database::"BET FN Package Scan Line Arch", Database::"BET FN Package Scan Line Arch");
        DataTransferModifyAll4.AddConstantValue(CodeValue, BETFNPackageScanLineArch.FieldNo("Created by user"));
        DataTransferModifyAll4.AddConstantValue(0D, BETFNPackageScanLineArch.FieldNo("Created Date"));
        DataTransferModifyAll4.AddConstantValue(0T, BETFNPackageScanLineArch.FieldNo("Created Time"));
        DataTransferModifyAll4.CopyFields();
    end;

    local procedure GetRemoveCreationFieldsFromPackageScanTag(): Code[250]
    begin
        // #29179
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29179-RemoveCreationFieldsFromPackageScan-20231229');
    end;
    #endregion Package Scan
    #region Scan Mgt.
    local procedure ReplaceScanCheckLineTypeOptionToEnum()
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        BETFNScanCheckLineType: Enum "BET FN Scan Check Line Type";
        DataTransferCopyfields: DataTransfer;
        DataTransferCopyfields1: DataTransfer;
        DataTransferCopyfields2: DataTransfer;
        DataTransferCopyfields3: DataTransfer;
        DataTransferCopyfields4: DataTransfer;
    begin

        DataTransferCopyfields.SetTables(Database::"BET FN Scan Check Line", Database::"BET FN Scan Check Line");
        DataTransferCopyfields.AddSourceFilter(BETFNScanCheckLine.FieldNo("Line Type"), '=%1', BETFNScanCheckLine."Line Type"::" ");
        DataTransferCopyfields.AddConstantValue(BETFNScanCheckLineType::" ", BETFNScanCheckLine.FieldNo("Scan Line Type"));
        DataTransferCopyfields.CopyFields();

        DataTransferCopyfields1.SetTables(Database::"BET FN Scan Check Line", Database::"BET FN Scan Check Line");
        DataTransferCopyfields1.AddSourceFilter(BETFNScanCheckLine.FieldNo("Line Type"), '=%1', BETFNScanCheckLine."Line Type"::Colour);
        DataTransferCopyfields1.AddConstantValue(BETFNScanCheckLineType::Colour, BETFNScanCheckLine.FieldNo("Scan Line Type"));
        DataTransferCopyfields1.CopyFields();

        DataTransferCopyfields2.SetTables(Database::"BET FN Scan Check Line", Database::"BET FN Scan Check Line");
        DataTransferCopyfields2.AddSourceFilter(BETFNScanCheckLine.FieldNo("Line Type"), '=%1', BETFNScanCheckLine."Line Type"::Item);
        DataTransferCopyfields2.AddConstantValue(BETFNScanCheckLineType::Item, BETFNScanCheckLine.FieldNo("Scan Line Type"));
        DataTransferCopyfields2.CopyFields();

        DataTransferCopyfields3.SetTables(Database::"BET FN Scan Check Line", Database::"BET FN Scan Check Line");
        DataTransferCopyfields3.AddSourceFilter(BETFNScanCheckLine.FieldNo("Line Type"), '=%1', BETFNScanCheckLine."Line Type"::"Variant");
        DataTransferCopyfields3.AddConstantValue(BETFNScanCheckLineType::"Variant", BETFNScanCheckLine.FieldNo("Scan Line Type"));
        DataTransferCopyfields3.CopyFields();

        DataTransferCopyfields4.SetTables(Database::"BET FN Scan Check Line", Database::"BET FN Scan Check Line");
        DataTransferCopyfields4.AddSourceFilter(BETFNScanCheckLine.FieldNo("Line Type"), '=%1', BETFNScanCheckLine."Line Type"::"SKU");
        DataTransferCopyfields4.AddConstantValue(BETFNScanCheckLineType::"SKU", BETFNScanCheckLine.FieldNo("Scan Line Type"));
        DataTransferCopyfields4.CopyFields();

    end;
    #endregion

    #region Picking Proposal
    local procedure RemoveCreationFieldsFromPickingProposal()
    var
        BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header";
        DataTransferModifyAll: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNPickingProposalHeader.Reset();
        if BETFNPickingProposalHeader.FindSet(true) then
            repeat
                BETFNPickingProposalHeader."Created by user" := '';
                BETFNPickingProposalHeader."Creation Date" := 0D;
                BETFNPickingProposalHeader.Modify();
            until BETFNPickingProposalHeader.Next() = 0;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Picking Proposal Header", Database::"BET FN Picking Proposal Header");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNPickingProposalHeader.FieldNo("Created by User"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNPickingProposalHeader.FieldNo("Creation Date"));
        DataTransferModifyAll.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNPriceMgtHeader.Reset();
        if BETFNPriceMgtHeader.FindSet(true) then
            repeat
                BETFNPriceMgtHeader."Created by user" := '';
                BETFNPriceMgtHeader."Creation Date" := 0D;
                BETFNPriceMgtHeader.Modify();
            until BETFNPriceMgtHeader.Next() = 0;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Price Mgt Header", Database::"BET FN Price Mgt Header");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNPriceMgtHeader.FieldNo("Created by User"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNPriceMgtHeader.FieldNo("Creation Date"));
        DataTransferModifyAll.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNPullBackHeader.Reset();
        if BETFNPullBackHeader.FindSet(true) then
            repeat
                BETFNPullBackHeader."Created by user" := '';
                BETFNPullBackHeader."Created Date" := 0D;
                BETFNPullBackHeader."Created Time" := 0T;
                BETFNPullBackHeader.Modify();
            until BETFNPullBackHeader.Next() = 0;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Pull Back Header", Database::"BET FN Pull Back Header");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNPullBackHeader.FieldNo("Created by user"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNPullBackHeader.FieldNo("Created Date"));
        DataTransferModifyAll.AddConstantValue(0T, BETFNPullBackHeader.FieldNo("Created Time"));
        DataTransferModifyAll.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNQualityCheckHeader.Reset();
        if BETFNQualityCheckHeader.FindSet(true) then
            repeat
                BETFNQualityCheckHeader."Created by user" := '';
                BETFNQualityCheckHeader."Creation Date" := 0D;
                BETFNQualityCheckHeader."Creation Time" := 0T;
                BETFNQualityCheckHeader.Modify();
            until BETFNQualityCheckHeader.Next() = 0;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Quality Check Header", Database::"BET FN Quality Check Header");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNQualityCheckHeader.FieldNo("Created By User"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNQualityCheckHeader.FieldNo("Creation Date"));
        DataTransferModifyAll.AddConstantValue(0T, BETFNQualityCheckHeader.FieldNo("Creation Time"));
        DataTransferModifyAll.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        BETFNRestackingHeader.Reset();
        if BETFNRestackingHeader.FindSet(true) then
            repeat
                BETFNRestackingHeader."Created by user" := '';
                BETFNRestackingHeader."Created Date" := 0D;
                BETFNRestackingHeader."Created Time" := 0T;
                BETFNRestackingHeader.Modify();
            until BETFNRestackingHeader.Next() = 0;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Restacking Header", Database::"BET FN Restacking Header");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNRestackingHeader.FieldNo("Created by user"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNRestackingHeader.FieldNo("Created Date"));
        DataTransferModifyAll.AddConstantValue(0T, BETFNRestackingHeader.FieldNo("Created Time"));
        DataTransferModifyAll.CopyFields();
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
        DataTransferModifyAll: DataTransfer;
        CodeValue: Code[50];
    begin
        /*
        if not BETFNRestackingScanRequest.IsEmpty() then begin
            BETFNRestackingScanRequest.ModifyAll("Request Created User", '');
            BETFNRestackingScanRequest.ModifyAll("Request Created Date", 0D);
            BETFNRestackingScanRequest.ModifyAll("Request Created Time", 0T);
        end;
        */

        CodeValue := '';

        DataTransferModifyAll.SetTables(Database::"BET FN Restacking Scan Request", Database::"BET FN Restacking Scan Request");
        DataTransferModifyAll.AddConstantValue(CodeValue, BETFNRestackingScanRequest.FieldNo("Request Created User"));
        DataTransferModifyAll.AddConstantValue(0D, BETFNRestackingScanRequest.FieldNo("Request Created Date"));
        DataTransferModifyAll.AddConstantValue(0T, BETFNRestackingScanRequest.FieldNo("Request Created Time"));
        DataTransferModifyAll.CopyFields();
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

    #region CronusOverReceiptHandling
    local procedure GetCronusOverReceiptHandlingTag(): Code[50]
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // #32384
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit(BETFNFeatureKeyMgt.GetCronusOverReceiptHandlingFeatureKey());
    end;

    local procedure CreateCronusOverReceiptHandlingFeature()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNFeatureKeyMgt.CreateCronusOverReceiptHandlingFeatureKey();
    end;
    #endregion CronusOverReceiptHandling

    #region MovePictures

    /// <summary>
    /// Move pictures from blob to media.
    /// </summary>
    procedure MovePictures()
    var
        BETFNModProcTmpltLn: Record "BET FN Model Proc Tmplt Ln";
        InStr: InStream;
    begin
        if not BETFNModProcTmpltLn.FindSet() then
            exit;

        repeat
            if BETFNModProcTmpltLn."Picture 1".HasValue() then begin
                BETFNModProcTmpltLn."Picture 1".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 1");
                    BETFNModProcTmpltLn."Picture 1 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 2".HasValue() then begin
                BETFNModProcTmpltLn."Picture 2".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 2");
                    BETFNModProcTmpltLn."Picture 2 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 3".HasValue() then begin
                BETFNModProcTmpltLn."Picture 3".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 3");
                    BETFNModProcTmpltLn."Picture 3 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 4".HasValue() then begin
                BETFNModProcTmpltLn."Picture 4".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 4");
                    BETFNModProcTmpltLn."Picture 4 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 5".HasValue() then begin
                BETFNModProcTmpltLn."Picture 5".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 5");
                    BETFNModProcTmpltLn."Picture 5 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 6".HasValue() then begin
                BETFNModProcTmpltLn."Picture 6".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 6");
                    BETFNModProcTmpltLn."Picture 6 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 7".HasValue() then begin
                BETFNModProcTmpltLn."Picture 7".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 7");
                    BETFNModProcTmpltLn."Picture 7 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 8".HasValue() then begin
                BETFNModProcTmpltLn."Picture 8".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 8");
                    BETFNModProcTmpltLn."Picture 8 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 9".HasValue() then begin
                BETFNModProcTmpltLn."Picture 9".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 9");
                    BETFNModProcTmpltLn."Picture 9 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 10".HasValue() then begin
                BETFNModProcTmpltLn."Picture 10".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 10");
                    BETFNModProcTmpltLn."Picture 10 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 11".HasValue() then begin
                BETFNModProcTmpltLn."Picture 11".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 11");
                    BETFNModProcTmpltLn."Picture 11 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 12".HasValue() then begin
                BETFNModProcTmpltLn."Picture 12".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 12");
                    BETFNModProcTmpltLn."Picture 12 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 13".HasValue() then begin
                BETFNModProcTmpltLn."Picture 13".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 13");
                    BETFNModProcTmpltLn."Picture 13 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 14".HasValue() then begin
                BETFNModProcTmpltLn."Picture 14".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 14");
                    BETFNModProcTmpltLn."Picture 14 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 15".HasValue() then begin
                BETFNModProcTmpltLn."Picture 15".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 15");
                    BETFNModProcTmpltLn."Picture 15 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 16".HasValue() then begin
                BETFNModProcTmpltLn."Picture 16".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 16");
                    BETFNModProcTmpltLn."Picture 16 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 17".HasValue() then begin
                BETFNModProcTmpltLn."Picture 17".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 17");
                    BETFNModProcTmpltLn."Picture 17 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 18".HasValue() then begin
                BETFNModProcTmpltLn."Picture 18".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 18");
                    BETFNModProcTmpltLn."Picture 18 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 19".HasValue() then begin
                BETFNModProcTmpltLn."Picture 19".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 19");
                    BETFNModProcTmpltLn."Picture 19 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 20".HasValue() then begin
                BETFNModProcTmpltLn."Picture 20".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 20");
                    BETFNModProcTmpltLn."Picture 20 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 21".HasValue() then begin
                BETFNModProcTmpltLn."Picture 21".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 21");
                    BETFNModProcTmpltLn."Picture 21 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 22".HasValue() then begin
                BETFNModProcTmpltLn."Picture 22".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 22");
                    BETFNModProcTmpltLn."Picture 22 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 23".HasValue() then begin
                BETFNModProcTmpltLn."Picture 23".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 23");
                    BETFNModProcTmpltLn."Picture 23 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 24".HasValue() then begin
                BETFNModProcTmpltLn."Picture 24".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 24");
                    BETFNModProcTmpltLn."Picture 24 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 25".HasValue() then begin
                BETFNModProcTmpltLn."Picture 25".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 25");
                    BETFNModProcTmpltLn."Picture 25 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 26".HasValue() then begin
                BETFNModProcTmpltLn."Picture 26".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 26");
                    BETFNModProcTmpltLn."Picture 26 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 27".HasValue() then begin
                BETFNModProcTmpltLn."Picture 27".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 27");
                    BETFNModProcTmpltLn."Picture 27 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 28".HasValue() then begin
                BETFNModProcTmpltLn."Picture 28".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 28");
                    BETFNModProcTmpltLn."Picture 28 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 29".HasValue() then begin
                BETFNModProcTmpltLn."Picture 29".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 29");
                    BETFNModProcTmpltLn."Picture 29 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 30".HasValue() then begin
                BETFNModProcTmpltLn."Picture 30".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 30");
                    BETFNModProcTmpltLn."Picture 30 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 31".HasValue() then begin
                BETFNModProcTmpltLn."Picture 31".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 31");
                    BETFNModProcTmpltLn."Picture 31 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            if BETFNModProcTmpltLn."Picture 32".HasValue() then begin
                BETFNModProcTmpltLn."Picture 32".CreateInStream(InStr);
                if InStr.Length() = 0 then
                    exit
                else begin
                    Clear(BETFNModProcTmpltLn."Picture 32");
                    BETFNModProcTmpltLn."Picture 32 Media".ImportStream(InStr, '');
                    Clear(InStr);
                end;
            end;

            BETFNModProcTmpltLn.Modify(true);

        until BETFNModProcTmpltLn.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetMovePicturesUpgradeTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-1-MovePictures-20240905');
    end;

    #endregion MovePictures

    #region MovePicturesMultiPickingColour

    /// <summary>
    /// Move pictures from blob to media.
    /// </summary>
    procedure MovePicturesMultiPickingColour()
    var
        BETFNMultiPickingColour: Record "BET FN Multipicking Colour";
        InStr: InStream;
    begin
        if BETFNMultiPickingColour.FindSet() then
            repeat
                if BETFNMultiPickingColour."Picture".HasValue() then begin
                    BETFNMultiPickingColour."Picture".CreateInStream(InStr);
                    if InStr.Length() = 0 then
                        exit
                    else begin
                        Clear(BETFNMultiPickingColour."Picture");
                        BETFNMultiPickingColour."Picture Media".ImportStream(InStr, '');
                        Clear(InStr);
                        BETFNMultiPickingColour.Modify(true);
                    end;
                end;
            until BETFNMultiPickingColour.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetMovePicturesMultiPickingColourUpgradeTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-1-MovePicturesMultiPickingColour-20240912');
    end;

    #endregion MovePicturesMultiPickingColour

    #region Washing-Labels

    procedure MoveWashingLabelPictures()
    var
        BETFNWashingLbl: Record "BET FN Washing Labels";
        BETFNWashingLblAssgnd: Record "BET FN Washing Labels Assigned";
        InStr: InStream;
    begin
        BETFNWashingLbl.Reset();
        BETFNWashingLblAssgnd.Reset();

        if BETFNWashingLbl.FindSet() then
            repeat
                if BETFNWashingLbl."Picture".HasValue() then begin
                    BETFNWashingLbl."Picture".CreateInStream(InStr);
                    if InStr.Length() = 0 then
                        exit
                    else begin
                        Clear(BETFNWashingLbl."Picture");
                        BETFNWashingLbl."Picture Media".ImportStream(InStr, '');
                        Clear(InStr);
                        BETFNWashingLbl.Modify(true);
                    end;
                end;
            until BETFNWashingLbl.Next() = 0;

        if BETFNWashingLblAssgnd.FindSet() then
            repeat
                if BETFNWashingLblAssgnd."Picture".HasValue() then begin
                    BETFNWashingLblAssgnd."Picture".CreateInStream(InStr);
                    if InStr.Length() = 0 then
                        exit
                    else begin
                        Clear(BETFNWashingLblAssgnd."Picture");
                        BETFNWashingLblAssgnd."Picture Media".ImportStream(InStr, '');
                        Clear(InStr);
                        BETFNWashingLblAssgnd.Modify(true);
                    end;
                end;
            until BETFNWashingLblAssgnd.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetMoveWashingLabelPicturesTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-1-MoveWashingLabelPictures-20240911');
    end;
    #endregion Washing-Labels


    #region AdjustCodeLengthStandardUnitCost
    local procedure GetAdjustCodeLengthStandardUnitCostTag(): Code[250]
    begin
        // #5079356
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-5079356-AdjustCodeLengthStandardUnitCost-20250213');
    end;

    internal procedure CopyStandardUnitCostIntoNewTable()
    var
        BETFNStandardUnitCost: Record "BET FN Standard Unit Cost";
        BETFNStdUnitCost: Record "BET FN Std Unit Cost";
    begin
        if BETFNStandardUnitCost.FindSet() then
            repeat
                BETFNStdUnitCost.Init();
                BETFNStdUnitCost.Type := BETFNStandardUnitCost.Type;
                BETFNStdUnitCost."Season Code" := BETFNStandardUnitCost."Season Code";
                BETFNStdUnitCost."Start Date" := BETFNStandardUnitCost."Start Date";
                BETFNStdUnitCost."Item No." := BETFNStandardUnitCost."Item No.";
                BETFNStdUnitCost."Colour Code" := BETFNStandardUnitCost."Colour Code";
                BETFNStdUnitCost."Variant Code" := CopyStr(BETFNStandardUnitCost."Variant Code", 1, 10);
                BETFNStdUnitCost."Size Run Code" := BETFNStandardUnitCost."Size Run Code";
                BETFNStdUnitCost."Size Code" := BETFNStandardUnitCost."Size Code";
                BETFNStdUnitCost."Unit Cost (LCY)" := BETFNStandardUnitCost."Unit Cost (LCY)";
                BETFNStdUnitCost.Insert(false);
            until BETFNStandardUnitCost.Next() = 0;
    end;
    #endregion AdjustCodeLengthStandardUnitCost

    #region ShippingStation
    local procedure CreateShippingStationFeatureKey()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNFeatureKeyMgt.CreateShippingStationFeatureKey();
    end;

    local procedure GetShippingStationTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BETFN-5407509-ShippingStationTag-20250214');
    end;
    #endregion ShippingStation


    #region ProcessTypeEnum

    /// <summary>
    /// Change EDI Partner Process Type to Enum. #36313
    /// </summary>
    procedure ChangeEDIPartnerProcTypeToEnum()
    var
        BETFNEDIPartner: Record "BET FN EDI Partner";
    begin
        BETFNEDIPartner.Reset();

        if not BETFNEDIPartner.FindSet(true) then
            exit;

        repeat
            BETFNEDIPartner."Process Type Enum IN PRICAT" := Enum::"BET FN EDI Partner Proc. Type".FromInteger(BETFNEDIPartner."Process Type IN PRICAT" + 1);
            BETFNEDIPartner."Process Type Enum IN ORDRSP" := Enum::"BET FN EDI Partner Proc. Type".FromInteger(BETFNEDIPartner."Process Type IN ORDRSP" + 1);
            BETFNEDIPartner."Process Type Enum IN DESADV" := Enum::"BET FN EDI Partner Proc. Type".FromInteger(BETFNEDIPartner."Process Type IN DESADV" + 1);
            BETFNEDIPartner."Process Type Enum IN SLSRPT" := Enum::"BET FN EDI Partner Proc. Type".FromInteger(BETFNEDIPartner."Process Type IN SLSRPT" + 1);
            BETFNEDIPartner."Process Type Enum IN INVRPT" := Enum::"BET FN EDI Partner Proc. Type".FromInteger(BETFNEDIPartner."Process Type IN INVRPT" + 1);
            BETFNEDIPartner."Process Type Enum IN INVOIC" := Enum::"BET FN EDI Partner Proc. Type".FromInteger(BETFNEDIPartner."Process Type IN INVOIC" + 1);
            BETFNEDIPartner."Process Type Enum IN ORDERS" := Enum::"BET FN EDI Partner Proc. Type".FromInteger(BETFNEDIPartner."Process Type IN ORDERS" + 1);
            BETFNEDIPartner.Modify();
        until BETFNEDIPartner.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetEDIPartnerProcTypeToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-36313-ProcessTypeEnum-20250305');
    end;

    #endregion ProcessTypeEnum

    #region BETFNEDIEventJournalFieldUpgrade

    /// <summary>
    /// Change EDI Event Journal Fields. #37396
    /// </summary>
    procedure ChangeEDIEventJournalFields()
    var
        BETFNEDIEventJournal: Record "BET FN EDI Event Journal";
    begin
        BETFNEDIEventJournal.Reset();

        if not BETFNEDIEventJournal.FindSet(true) then
            exit;

        repeat
            BETFNEDIEventJournal."Event Timestamp" := CreateDateTime(BETFNEDIEventJournal."Event Date", BETFNEDIEventJournal."Event Time");
            BETFNEDIEventJournal."Start Timestamp" := CreateDateTime(BETFNEDIEventJournal."Event Date", BETFNEDIEventJournal."Start Time");
            BETFNEDIEventJournal."End Timestamp" := CreateDateTime(BETFNEDIEventJournal."Event Date", BETFNEDIEventJournal."End Time");
            BETFNEDIEventJournal.ErrorText := BETFNEDIEventJournal."Error Text";
            BETFNEDIEventJournal.Modify();
        until BETFNEDIEventJournal.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetEDIEventJournalFieldTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-37396-EDIEventJournalFieldChanges-20250325');
    end;

    #endregion BETFNEDIEventJournalFieldUpgrade

    #region  UpgradeParticipantSourceTypeToEnum
    procedure UpgradeSourceTypeToEnum()
    var
        GLNParticipants: Record "BET FN GLN Participants";
        OldOptionValue: Integer;
    begin
        GLNParticipants.Reset();
        if not GLNParticipants.FindSet(true) then
            exit;

        repeat
            OldOptionValue := GLNParticipants."Source Type";

            case OldOptionValue of
                0:
                    GLNParticipants."SourceType" := Enum::"BET FN EDI Source Part. Type"::Vendor;
                1:
                    GLNParticipants."SourceType" := Enum::"BET FN EDI Source Part. Type"::Customer;
                2:
                    GLNParticipants."SourceType" := Enum::"BET FN EDI Source Part. Type"::Location;
                3:
                    GLNParticipants."SourceType" := Enum::"BET FN EDI Source Part. Type"::"Ship-to Address";
                5:
                    GLNParticipants."SourceType" := Enum::"BET FN EDI Source Part. Type"::"Own ILN";
                8:
                    GLNParticipants."SourceType" := Enum::"BET FN EDI Source Part. Type"::"Bill-to Address";
                4, 6, 7:
                    GLNParticipants."SourceType" := Enum::"BET FN EDI Source Part. Type"::" ";
                else
                    Error('Unexpected Option Value: %1', OldOptionValue);
            end;

            GLNParticipants.Modify();
        until GLNParticipants.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetSourceTypeOptionToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-37690-SourceTypeOptionToEnumChange-20250401');
    end;

    #endregion  UpgradeParticipantSourceTypeToEnum

    #region EDIEventTypeEnum

    /// <summary>
    /// Change EDI Event Journal Event Type to Enum. #37711
    /// </summary>
    procedure ChangeEDIEventTypeToEnum()
    var
        BETFNEDIEventJournal: Record "BET FN EDI Event Journal";
    begin
        BETFNEDIEventJournal.Reset();

        if not BETFNEDIEventJournal.FindSet(true) then
            exit;

        repeat
            BETFNEDIEventJournal.EventType := Enum::"BET FN EDI Event Type".FromInteger(BETFNEDIEventJournal."Event Type" + 1);
            BETFNEDIEventJournal.Modify();
        until BETFNEDIEventJournal.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetEDIEventTypeToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-37711-EventTypeEnum-20250402');
    end;

    #endregion ProcessTypeEnum

    #region  UpgradeSendPackageDataToEnum
    procedure UpgradeSendPackageDataToEnum()
    var
        EDIPartner: Record "BET FN EDI Partner";
        OUTDESADVHeader: Record "BET FN OUT DESADV Header";
        OldOptionValue: Integer;
    begin
        EDIPartner.Reset();
        if not EDIPartner.FindSet(true) then
            exit;

        repeat
            OldOptionValue := EDIPartner."Send Package Data";

            case OldOptionValue of
                0:
                    EDIPartner."SendPackageData" := Enum::"BET FN EDI Send Package Data"::"No Package";
                1:
                    EDIPartner."SendPackageData" := Enum::"BET FN EDI Send Package Data"::Basic;
                2:
                    EDIPartner."SendPackageData" := Enum::"BET FN EDI Send Package Data"::Detail;
                else
                    Error('Unexpected Option Value: %1', OldOptionValue);
            end;

            EDIPartner.Modify();
        until EDIPartner.Next() = 0;

        OUTDESADVHeader.Reset();
        if not OUTDESADVHeader.FindSet(true) then
            exit;

        repeat
            OldOptionValue := OUTDESADVHeader."Send Package Data";

            case OldOptionValue of
                0:
                    OUTDESADVHeader."SendPackageData" := Enum::"BET FN EDI Send Package Data"::"No Package";
                1:
                    OUTDESADVHeader."SendPackageData" := Enum::"BET FN EDI Send Package Data"::Basic;
                2:
                    OUTDESADVHeader."SendPackageData" := Enum::"BET FN EDI Send Package Data"::Detail;
                else
                    Error('Unexpected Option Value: %1', OldOptionValue);
            end;

            OUTDESADVHeader.Modify();
        until OUTDESADVHeader.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetSendPackageDataOptionToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-37778-SendPackageDataOptionToEnumChange-20250409');
    end;

    #endregion  UpgradeSendPackageDataToEnum
    // Register the new upgrade tag for new companies when they are created.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure OnGetPerCompanyTags(var PerCompanyUpgradeTags: List of [Code[250]])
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
        PerCompanyUpgradeTags.Add(GetReplaceTrackingIdTag());
        PerCompanyUpgradeTags.Add(GetCronusWhseShipmentPostingTag());
        PerCompanyUpgradeTags.Add(GetCronusOverReceiptHandlingTag());
        PerCompanyUpgradeTags.Add(GetMovePicturesUpgradeTag());
        PerCompanyUpgradeTags.Add(GetMovePicturesMultiPickingColourUpgradeTag());
        PerCompanyUpgradeTags.Add(GetMoveWashingLabelPicturesTag());
        PerCompanyUpgradeTags.Add(GetCronusEDIFieldLengthTag());
        PerCompanyUpgradeTags.Add(GetIngredientContentTag());
        PerCompanyUpgradeTags.Add(GetCancelEntryTag());
        PerCompanyUpgradeTags.Add(GetAdjustCodeLengthStandardUnitCostTag());
        PerCompanyUpgradeTags.Add(GetBlockedForPurchaseTag());
        PerCompanyUpgradeTags.Add(GetShippingStationTag());
        PerCompanyUpgradeTags.Add(GetEDIPartnerProcTypeToEnumTag());
        PerCompanyUpgradeTags.Add(GetSourceTypeOptionToEnumTag());
        PerCompanyUpgradeTags.Add(GetEDIEventJournalFieldTag());
        PerCompanyUpgradeTags.Add(GetEDIEventTypeToEnumTag());
        PerCompanyUpgradeTags.Add(GetSendPackageDataOptionToEnumTag());
    end;


}
