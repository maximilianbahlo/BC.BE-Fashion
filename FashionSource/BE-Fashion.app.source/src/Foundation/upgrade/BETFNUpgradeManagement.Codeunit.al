codeunit 5407534 "BET FN Upgrade Management"
{
    Access = Internal;
    Subtype = Upgrade;
    Permissions = tabledata "BET FN Advice Header" = rm,
        tabledata "BET FN Commission Line" = r,
        tabledata "BET FN Commission Line 2" = ri,
        tabledata "BET FN Container Type" = ri,
        tabledata "BET FN Deficiency Header" = ri,
        tabledata "BET FN Deficiency Line" = ri,
        tabledata "BET FN Deficiency Task" = ri,
        tabledata "BET FN Deficiency Tmplt Header" = ri,
        tabledata "BET FN Deficiency Tmplt Line" = ri,
        tabledata "BET FN EDI Event Journal" = rm,
        tabledata "BET FN EDI Partner" = rm,
        tabledata "BET FN EDI Partner Order Type" = rm,
        tabledata "BET FN EDI Setup" = rm,
        tabledata "BET FN Email Document Entry" = rm,
        tabledata "BET FN Export Schedule" = rm,
        tabledata "BET FN Fashion Doc Typ Assgd" = rm,
        tabledata "BET FN Fashion Setup" = rm,
        tabledata "BET FN GLN Participants" = rm,
        tabledata "BET FN Intercompany Setup" = rm,
        tabledata "BET FN Lot Header" = rm,
        tabledata "BET FN Model Proc Tmplt Ln" = rm,
#pragma warning disable AL0432
        tabledata "BET FN Multipicking Colour" = rm,
#pragma warning restore AL0432
        tabledata "BET FN OUT DESADV Header" = rm,
        tabledata "BET FN OUT INVOIC Hdr Ext" = rm,
        tabledata "BET FN Package Header Archive" = r,
        tabledata "BET FN Posted Advice Header" = rm,
        tabledata "BET FN Posted Price Mgt Header" = r,
        tabledata "BET FN Price Mgt Header" = r,
        tabledata "BET FN Price Notif. Entry" = rm,
        tabledata "BET FN Sales Bonus Item" = r,
        tabledata "BET FN Sanction Header" = r,
        tabledata "BET FN Sanction Line" = r,
        tabledata "BET FN Sanction Task" = r,
        tabledata "BET FN Sanction Template Hdr" = r,
        tabledata "BET FN Sanction Template Line" = r,
        tabledata "BET FN Ship. Cost" = ri,
        tabledata "BET FN Shipping Cost" = r,
        tabledata "BET FN Standard Unit Cost" = r,
        tabledata "BET FN Std Unit Cost" = i,
        tabledata "BET FN Washing Labels" = rm,
        tabledata "BET FN Washing Labels Assigned" = rm,
        tabledata "Customer" = r,
        tabledata "Location" = rm,
        tabledata "Posted Whse. Receipt Header" = rm,
        tabledata "Posted Whse. Shipment Header" = r,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Header" = rm,
        tabledata "Sales Header Archive" = rm,
        tabledata "Sales Invoice Header" = r,
        tabledata "Vendor" = rm,
        tabledata "Warehouse Receipt Header" = rm,
        tabledata "BET FN Shop Class Assgd" = r,
        tabledata "BET FN Shop Class Assigned" = rim;

    trigger OnUpgradePerCompany()
    var
        BETFNRetentionPolicySetup: Codeunit "BET FN Reten. Pol. Setup";
        UpgradeTagMgt: Codeunit "Upgrade Tag";
    begin
        BETFNRetentionPolicySetup.InsertAllowedTables();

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

        // Update Fashion Setup Check Identcard Existing
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateFashionSetupCheckIdentcardExistingTag()) then begin
            UpdateFashionSetupCheckIdentcardExisting();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateFashionSetupCheckIdentcardExistingTag());
        end;

        // Create Cronus Whse Posting feature
        if not UpgradeTagMgt.HasUpgradeTag(GetCronusWhseShipmentPostingTag()) then begin
            CreateCronusWhseShipmentPostingFeature();
            UpgradeTagMgt.SetUpgradeTag(GetCronusWhseShipmentPostingTag());
        end;

        // Set "Use FN Production Handling" flag
        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateUseFNProductionHandlingTag()) then begin
            UpdateUseFNProductionHandling();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateUseFNProductionHandlingTag());
        end;

        // Copy Item and Colour Description OUT DESADV
#pragma warning disable AL0432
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
#pragma warning restore AL0432

        // Remove BET FN Vendor Item No. field from Purchase Line
        if not UpgradeTagMgt.HasUpgradeTag(GetRemoveBETFNVendorItemNoFromPurchLineTag()) then begin
            RemoveBETFNVendorItemNoFromPurchLine();
            UpgradeTagMgt.SetUpgradeTag(GetRemoveBETFNVendorItemNoFromPurchLineTag());
        end;

        // Replace Scan Check Line Type Option -> Enum
        if not UpgradeTagMgt.HasUpgradeTag(GetReplaceScanCheckLineTypeOptionToEnumTag()) then begin
            ReplaceScanCheckLineTypeOptionToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetReplaceScanCheckLineTypeOptionToEnumTag());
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

        // Change Import/Export File Encoding Option to Enum in "BET FN EDI Setup"
        if not UpgradeTagMgt.HasUpgradeTag(GetEDIFileEncodingToEnumTag()) then begin
            ChangeEDIFileEncodingToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetEDIFileEncodingToEnumTag());
        end;

        // Change Export File Line Break Option to Enum in "BET FN EDI Setup"
        if not UpgradeTagMgt.HasUpgradeTag(GetExportFileLineBreakToEnumTag()) then begin
            ChangeExportFileLineBreakToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetExportFileLineBreakToEnumTag());
        end;

        // Change OUT DESADV Source Type Option to Enum in "BET FN EDI Setup"
        if not UpgradeTagMgt.HasUpgradeTag(GetOUTDESADVSourceTypeToEnumTag()) then begin
            ChangeOUTDESADVSourceTypeToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetOUTDESADVSourceTypeToEnumTag());
        end;

        // Change Recurrence Option to Interval Enum in "BET FN Export Schedule"
        if not UpgradeTagMgt.HasUpgradeTag(GetRecurrenceOptionToEnumTag()) then begin
            UpgradeRecurrenceToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetRecurrenceOptionToEnumTag());
        end;

        // Change OUT INVOIC Source Type Option to Enum in "BET FN OUT INVOIC Hdr Ext"
        if not UpgradeTagMgt.HasUpgradeTag(GetOUTINVOICSourceTypeToEnumTag()) then begin
            ChangeOUTINVOICSourceTypeToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetOUTINVOICSourceTypeToEnumTag());
        end;

        // Change "Create OUT ORDER" and "Create OUT PRICAT" Option to Enum in "BET FN EDI Partner Order Type"
        if not UpgradeTagMgt.HasUpgradeTag(GetOUTProcessingOptionToEnumTag()) then begin
            UpgradeOUTProcessingTypeOptionsToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetOUTProcessingOptionToEnumTag());
        end;

        // Change Message Sender Type and Message Receiver Type Option to Enum in "BET FN EDI Partner"
        if not UpgradeTagMgt.HasUpgradeTag(GetMessageEntityTypesToEnumTag()) then begin
            ChangeMessageEntityTypesToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetMessageEntityTypesToEnumTag());
        end;

        // Change Item Hierarchy and Product Group Conversion Allocation Type to Enum and switch to new Table + Page
        if not UpgradeTagMgt.HasUpgradeTag(GetEDIPtnrAllocTypeEnumTag()) then begin
            CreateEDIPtnrAllocTypeEnumFeature();
            UpgradeTagMgt.SetUpgradeTag(GetEDIPtnrAllocTypeEnumTag());
        end;

        if not UpgradeTagMgt.HasUpgradeTag(GetConsignmentLocationTag()) then begin
            SetConsignmentLocationField();
            UpgradeTagMgt.SetUpgradeTag(GetConsignmentLocationTag());
        end;
        // Transfer Commission Line
        if not UpgradeTagMgt.HasUpgradeTag(GetTransferCommissionLineTag()) then begin
            TransferCommissionLineAndFields();
            UpgradeTagMgt.SetUpgradeTag(GetTransferCommissionLineTag());
        end;

        // Replace "Buy-From Vendor Name" in "BET FN Posted Advice Header" with "Buy-From Vendor Name 100"
        if not UpgradeTagMgt.HasUpgradeTag(GetReplaceBuyFromVendorNameFromPostedAdviceTag()) then begin
            ReplaceBuyFromVendorNamePostedAdvHdr();
            UpgradeTagMgt.SetUpgradeTag(GetReplaceBuyFromVendorNameFromPostedAdviceTag());
        end;

        //Upgrade FN Replenishment By
        if not UpgradeTagMgt.HasUpgradeTag(GetUpgradeFNReplenishmentByTag()) then begin
            UpgradeFNReplenishmentBy();
            UpgradeTagMgt.SetUpgradeTag(GetUpgradeFNReplenishmentByTag());
        end;

        // copy EAN to Item Reference table and update tables
        if not UpgradeTagMgt.HasUpgradeTag(GetEANToItemReferenceTag()) then begin
            CopyEANToItemReferenceAndUpdateTables();
            UpgradeTagMgt.SetUpgradeTag(GetEANToItemReferenceTag());
        end;

        // Add Source No. to BET FN Email Document Entry
        if not UpgradeTagMgt.HasUpgradeTag(GetUpgradeBETFNEmailDocumentEntryTag()) then begin
            UpgradeBETFNEmailDocumentEntryWithSourceNo();
            UpgradeTagMgt.SetUpgradeTag(GetUpgradeBETFNEmailDocumentEntryTag());
        end;

        // Change BET FN Return Type Option to Enum in "BET FN Sales Header Ext"
        if not UpgradeTagMgt.HasUpgradeTag(GetReturnTypesToEnumTag()) then begin
            ChangeReturnTypesToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetReturnTypesToEnumTag());
        end;

        // Upgrade BET FN Lot
        if not UpgradeTagMgt.HasUpgradeTag(GetUpgradeBETFNLotTag()) then begin
            UpgradeBETFNLotWithSourceNo();
            UpgradeTagMgt.SetUpgradeTag(GetUpgradeBETFNLotTag());
        end;

        // Upgrade BET FN Freight List Header
        if not UpgradeTagMgt.HasUpgradeTag(GetUpgradeFreightListHeaderShipToContactTag()) then begin
            UpgradeFreightListHeaderShipToContact();
            UpgradeTagMgt.SetUpgradeTag(GetUpgradeFreightListHeaderShipToContactTag());
        end;

        // Switch to Modern EDI General Implementation
        if not UpgradeTagMgt.HasUpgradeTag(GetModernEDIGeneralTag()) then begin
            CreateModernEDIGeneralFeature();
            UpgradeTagMgt.SetUpgradeTag(GetModernEDIGeneralTag());
        end;

        // Upgrade Order Correction Line and Archive field "Substitute Item Description" to "Substitute Item Descr." (length 50 to 100)
        if not UpgradeTagMgt.HasUpgradeTag(GetOrderCorrSubstItemDescrTag()) then begin
            UpgradeOrderCorrSubstItemDescr();
            UpgradeTagMgt.SetUpgradeTag(GetOrderCorrSubstItemDescrTag());
        end;

        // intercompany - set default value for new field "Post Whse-Rcpt Return-Shipment" in "BET FN Intercompany Setup"
        if not UpgradeTagMgt.HasUpgradeTag(GetDefaultIcPostWhseRcptReturnShipmentTag()) then begin
            SetDefaultIcPostWhseRcptReturnShipment();
            UpgradeTagMgt.SetUpgradeTag(GetDefaultIcPostWhseRcptReturnShipmentTag());
        end;

        // Upgrade Ident Numbers Type Option to Enum - #43220
        if not UpgradeTagMgt.HasUpgradeTag(GetIdentNosTypeToEnumTag()) then begin
            UpgradeIdentNosTypeToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetIdentNosTypeToEnumTag());
        end;

        // Copy Printers in BET FN Shpg Stations Rel Rpt
        if not UpgradeTagMgt.HasUpgradeTag(GetCopyPrintersBETFNShippingStationsRelRptTag()) then begin
            CopyPrinterFromPrinterNameBETFNShpgStationsRelRpt();
            UpgradeTagMgt.SetUpgradeTag(GetCopyPrintersBETFNShippingStationsRelRptTag());
        end;

        // Upgrade Type of Calculation Option to Enum and move data from "BET FN Shipping Cost" to "BET FN Shpt. Cost"
        if not UpgradeTagMgt.HasUpgradeTag(GetShippingCostTypeOfCalculationEnumTag()) then begin
            UpgradeShippingCostTypeOfCalculationToEnum();
            UpgradeTagMgt.SetUpgradeTag(GetShippingCostTypeOfCalculationEnumTag());
        end;

        if not UpgradeTagMgt.HasUpgradeTag(GetContainerTypeWhseReceiptAdviceTag()) then begin
            UpgradeContainerTypeWhseReceiptAdvice();
            UpgradeTagMgt.SetUpgradeTag(GetContainerTypeWhseReceiptAdviceTag());
        end;

        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateOrderTypeVariableICSetupTag()) then begin
            UpdateOrderTypeVariableICSetup();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateOrderTypeVariableICSetupTag());
        end;

        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateLocationCodeOnResultsDailySalesComparisonTag()) then begin
            UpdateLocationCodeOnResultsDailySalesComparison();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateLocationCodeOnResultsDailySalesComparisonTag());
        end;

        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateEmptyOnWarehouseAddCstTag()) then begin
            UpdateEmptyOnWarehouseAddCst();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateEmptyOnWarehouseAddCstTag());
        end;

        if not UpgradeTagMgt.HasUpgradeTag(GetUpdateWarehouseShipmentNoOnPostedWarehouseAddCstTag()) then begin
            UpdateWarehouseShipmentNoOnPostedWarehouseAddCst();
            UpgradeTagMgt.SetUpgradeTag(GetUpdateWarehouseShipmentNoOnPostedWarehouseAddCstTag());
        end;

        if not UpgradeTagMgt.HasUpgradeTag(GetSalesBonusCalculationTag()) then begin
            UpgradeSalesBonusCalculation();
            UpgradeTagMgt.SetUpgradeTag(GetSalesBonusCalculationTag());
        end;

        if not UpgradeTagMgt.HasUpgradeTag(GetUpgradeCreateWhseShipStartAtTag()) then begin
            UpgradeCreateWarehouseShipmentStartAt();
            UpgradeTagMgt.SetUpgradeTag(GetUpgradeCreateWhseShipStartAtTag());
        end;

        //Change Code length of field "Location Code" in Shop Class Assigned Table
        //Copy existing Table in new, adjusted one
        if not UpgradeTagMgt.HasUpgradeTag(GetTransferShopClassAssgdToNewTableTag()) then begin
            TransferShopClassAssgdToNewTable();
            UpgradeTagMgt.SetUpgradeTag(GetTransferShopClassAssgdToNewTableTag());
        end;
        if not UpgradeTagMgt.HasUpgradeTag(GetWhseReceiptBookCleanupUpgradeTag()) then begin
            UpgradeWhseReceiptBookCleanup();
            UpgradeTagMgt.SetUpgradeTag(GetWhseReceiptBookCleanupUpgradeTag());
        end;

        if not UpgradeTagMgt.HasUpgradeTag(GetBillOfLadingNoCode50UpgradeTag()) then begin
            UpgradeBillOfLadingNoCode50();
            UpgradeTagMgt.SetUpgradeTag(GetBillOfLadingNoCode50UpgradeTag());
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
        // exit('Be-Fashion-37720-InsertEDIINInterfaceImplementations-20250407');
        // exit('Be-Fashion-38174-InsertEDIINInterfaceImplementations-20250512');
        // exit('Be-Fashion-38215-InsertEDIINInterfaceImplementations-20250513');
        // exit('Be-Fashion-38242-InsertEDIINInterfaceImplementations-20250514');
        // exit('Be-Fashion-38284-InsertEDIINInterfaceImplementations-20250521');
        exit('Be-Fashion-38245-InsertEDIINInterfaceImplementations-20250521');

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

    #region VendorItemNo50
    local procedure CopyFields(TableNo: Integer; SourceFieldNo: Integer; DestinationFieldNo: Integer)
    var
        DataTransferCopyFields: DataTransfer;
    begin
        DataTransferCopyFields.SetTables(TableNo, TableNo);
        DataTransferCopyFields.AddFieldValue(SourceFieldNo, DestinationFieldNo);
        DataTransferCopyFields.CopyFields();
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

    local procedure GetReplaceScanCheckLineTypeOptionToEnumTag(): Code[250]
    begin
        // #31360
        // [CompanyPrefix]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-ReplaceScanCheckLineTypeOptionToEnum-20240723');
    end;
    #endregion VendorItemNo50

    #region Empty Warehouse No
    procedure UpdateEmptyOnWarehouseAddCst()
    var
        BETFNWarehouseAddCst: Record "BET FN Warehouse Add Cst";
    begin
        if BETFNWarehouseAddCst.FindSet(true) then
            repeat
                BETFNWarehouseAddCst."EmptyNo" := CopyStr(Format(BETFNWarehouseAddCst.Empty), 1, MaxStrLen(BETFNWarehouseAddCst."EmptyNo"));
                BETFNWarehouseAddCst.Modify();
            until BETFNWarehouseAddCst.Next() = 0;
    end;

    local procedure GetUpdateEmptyOnWarehouseAddCstTag(): Code[250]
    begin
        // #48402
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-48402-UpdateEmptyOnWarehouseAddCst-20260409');

    end;
    #endregion Empty Warehouse No

    #region Warehouse Shipment No
    procedure UpdateWarehouseShipmentNoOnPostedWarehouseAddCst()
    var
        BETFNPostedWarehouseAddCst: Record "BET FN Posted Whse Add Cst";
    begin
        // if BETFNPostedWarehouseAddCst.Get() then begin
        //     BETFNPostedWarehouseAddCst."Warehouse Shipment No" := CopyStr(Format(BETFNPostedWarehouseAddCst."Warehouse Shipment No."), 1, MaxStrLen(BETFNPostedWarehouseAddCst."Warehouse Shipment No"));
        //     BETFNPostedWarehouseAddCst.Modify();
        // end;

        CopyFields(Database::"BET FN Posted Whse Add Cst", BETFNPostedWarehouseAddCst.FieldNo("Warehouse Shipment No."), BETFNPostedWarehouseAddCst.FieldNo("Warehouse Shipment No"));
    end;

    local procedure GetUpdateWarehouseShipmentNoOnPostedWarehouseAddCstTag(): Code[250]
    begin
        // #48402
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-48402-UpdateWarehouseShipmentNoOnPostedWarehouseAddCst-20260409');
    end;
    #endregion Warehouse Shipment No

    #region Location Code on Results Daily Sales Comparison
    procedure UpdateLocationCodeOnResultsDailySalesComparison()
    var
        BETFNResultsDlySalesCmpsn: Record "BET FN Results Dly Sales Cmpsn";
    begin
        if BETFNResultsDlySalesCmpsn.FindSet(true) then
            repeat
                BETFNResultsDlySalesCmpsn."Loc. Code" := CopyStr(BETFNResultsDlySalesCmpsn."Location Code", 1, MaxStrLen(BETFNResultsDlySalesCmpsn."Loc. Code"));
                BETFNResultsDlySalesCmpsn.Modify();
            until BETFNResultsDlySalesCmpsn.Next() = 0;
    end;

    local procedure GetUpdateLocationCodeOnResultsDailySalesComparisonTag(): Code[250]
    begin
        // #48489
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-48489-UpdateLocationCodeOnResultsDailySalesComparison-20260408');
    end;

    #endregion Location Code on Results Daily Sales Comparison

    #region OrderTypeVariable
    procedure UpdateOrderTypeVariableICSetup()
    var
        BETFNICSetup: Record "BET FN Intercompany Setup";
    begin
        if BETFNICSetup.Get() then begin
            BETFNICSetup."Purchase Order Type Var" := CopyStr(BETFNICSetup."Order Type Variable", 1, MaxStrLen(BETFNICSetup."Purchase Order Type Var"));
            BETFNICSetup.Modify();
        end
    end;

    local procedure GetUpdateOrderTypeVariableICSetupTag(): Code[250]
    begin
        // #48425
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-48425-UpdateOrderTypeVariableICSetup-20260331');
    end;
    #endregion OrderTypeVariable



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

    [Obsolete('#37755 Pending removal - Reason (29.0)', '26.0')]
    procedure UpdateItemAndColourDescription()
    var
        BETFNOUTDESADVLine: Record "BET FN OUT DESADV Line";
        DataTransferCopyfields: DataTransfer;
    begin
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

    local procedure GetUpdateColourAndItemDescriptionTag(): Code[250]
    begin
        // #29640
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-29640-UpdateColourAndItemDescription-20240131');
    end;

    [Obsolete('#37755 Pending removal - Reason (29.0)', '26.0')]
    procedure UpdateColourAndItemDescription()
    var
        BETFNOUTORDRSPLine: Record "BET FN OUT ORDRSP Line";
        DataTransferCopyfields: DataTransfer;
    begin
        DataTransferCopyfields.SetTables(Database::"BET FN OUT ORDRSP Line", Database::"BET FN OUT ORDRSP Line");
        DataTransferCopyfields.AddFieldValue(BETFNOUTORDRSPLine.FieldNo("Item Description"), BETFNOUTORDRSPLine.FieldNo("Item Descr."));
        DataTransferCopyfields.AddFieldValue(BETFNOUTORDRSPLine.FieldNo("Colour Description"), BETFNOUTORDRSPLine.FieldNo("Colour Descr."));
        DataTransferCopyfields.CopyFields();
    end;

    local procedure GetTransferINORDERSLineArchiveTag(): Code[250]
    begin
        // #30818
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-30818-TransferINORDERSLineArchive-20240313');
    end;

    [Obsolete('#37755 Pending removal - is removed (29.0)', '26.0')]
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
#pragma warning disable AL0432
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
#pragma warning restore AL0432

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

    #region TransferShopClassAssgdToNewTable
    local procedure GetTransferShopClassAssgdToNewTableTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-5079433-TransferShopClassAssgdToNewTable-20260805');
    end;

    internal procedure TransferShopClassAssgdToNewTable()
    var
        BETFNShopClassAssgd: Record "BET FN Shop Class Assgd";
        BETFNShopClassAssigned: Record "BET FN Shop Class Assigned";
        NewLocationCode: Code[10];
        InvalidLocationCodeRows: Text;
        InvalidLocationCodeCount: Integer;
        TooLongLocationCodeErr: Label 'Cannot transfer %1 record(s) from %2 to %3. Field "%4" exceeds max length %5 for these keys: %6', Comment = '%1=count,%2=source table,%3=target table,%4=field caption,%5=max length,%6=list of keys';
        KeyTokenLbl: Label '%1|%2', Comment = '%1=Location Code,%2=Item Category Code';
    begin
        if BETFNShopClassAssgd.FindSet() then
            repeat
                if StrLen(BETFNShopClassAssgd."Location Code") <= MaxStrLen(BETFNShopClassAssigned."Location Code") then begin
                    Evaluate(NewLocationCode, Format(BETFNShopClassAssgd."Location Code"));

                    if BETFNShopClassAssigned.Get(NewLocationCode, BETFNShopClassAssgd."Item Category Code") then begin
                        BETFNShopClassAssigned."Shop Class Code" := BETFNShopClassAssgd."Shop Class Code";
                        BETFNShopClassAssigned."Location Turnover" := BETFNShopClassAssgd."Location Turnover";
                        BETFNShopClassAssigned.Modify(false);
                    end else begin
                        BETFNShopClassAssigned.Init();
                        BETFNShopClassAssigned.Validate("Location Code", NewLocationCode);
                        BETFNShopClassAssigned.Validate("Item Category Code", BETFNShopClassAssgd."Item Category Code");
                        BETFNShopClassAssigned."Shop Class Code" := BETFNShopClassAssgd."Shop Class Code";
                        BETFNShopClassAssigned."Location Turnover" := BETFNShopClassAssgd."Location Turnover";
                        BETFNShopClassAssigned.Insert(false);
                    end;
                end else begin
                    InvalidLocationCodeCount += 1;
                    if InvalidLocationCodeRows <> '' then
                        InvalidLocationCodeRows += ', ';
                    InvalidLocationCodeRows += StrSubstNo(KeyTokenLbl, BETFNShopClassAssgd."Location Code", BETFNShopClassAssgd."Item Category Code");
                end;
            until BETFNShopClassAssgd.Next() = 0;

        if InvalidLocationCodeCount > 0 then
            Error(
                TooLongLocationCodeErr,
                InvalidLocationCodeCount,
                BETFNShopClassAssgd.TableCaption(),
                BETFNShopClassAssigned.TableCaption(),
                BETFNShopClassAssigned.FieldCaption("Location Code"),
                MaxStrLen(BETFNShopClassAssigned."Location Code"),
                InvalidLocationCodeRows);
    end;

    #endregion TransferShopClassAssgdToNewTable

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
        UnexpectedOptionValueErr: Label 'Unexpected Option Value: %1', Comment = '%1';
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
                4, 6, 7, 8:
                    GLNParticipants."SourceType" := Enum::"BET FN EDI Source Part. Type"::" ";
                else
                    Error(UnexpectedOptionValueErr, OldOptionValue);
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
        UnexpectedOptionValueErr: Label 'Unexpected Option Value: %1', Comment = '%1';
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
                2, 3:
                    EDIPartner."SendPackageData" := Enum::"BET FN EDI Send Package Data"::Detail;
                else
                    Error(UnexpectedOptionValueErr, OldOptionValue);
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
                2, 3:
                    OUTDESADVHeader."SendPackageData" := Enum::"BET FN EDI Send Package Data"::Detail;
                else
                    Error(UnexpectedOptionValueErr, OldOptionValue);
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

    #region EDISetupFileEncoding

    /// <summary>
    /// Change File Encoding Option to Enum. #37882
    /// </summary>
    procedure ChangeEDIFileEncodingToEnum()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Reset();

        if not BETFNEDISetup.FindSet(true) then
            exit;

        repeat
            BETFNEDISetup."ImportFileEncoding" := Enum::"BET FN EDI File Encoding".FromInteger(BETFNEDISetup."Import File Encoding" + 1);
            BETFNEDISetup."ExportFileEncoding" := Enum::"BET FN EDI File Encoding".FromInteger(BETFNEDISetup."Export File Encoding" + 1);
            BETFNEDISetup.Modify();
        until BETFNEDISetup.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetEDIFileEncodingToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-37882-FileEncodingToEnum-20250415');
    end;

    #endregion EDISetupFileEncoding


    #region ExportFileLineBreakToEnum

    /// <summary>
    /// Change Export File Line Break to Enum. #37883
    /// </summary>
    procedure ChangeExportFileLineBreakToEnum()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Reset();

        if not BETFNEDISetup.FindSet(true) then
            exit;

        repeat
            BETFNEDISetup.ExportFileLineBreak := Enum::"BET FN EDI File Line Break".FromInteger(BETFNEDISetup."Export File Line Break" + 1);
            BETFNEDISetup.Modify();
        until BETFNEDISetup.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetExportFileLineBreakToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-37883-EDILineBreakEnum-20250415');
    end;

    #endregion ExportFileLineBreakToEnum

    #region OUTDESADVSourceTypeToEnum

    /// <summary>
    /// Change OUT DESADV Source Type to Enum. #37921
    /// </summary>
    procedure ChangeOUTDESADVSourceTypeToEnum()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Reset();

        if not BETFNEDISetup.FindSet(true) then
            exit;

        repeat
            BETFNEDISetup."OUT DESADV SourceType" := Enum::"BET FN EDI OUTDESADV SrcTyp.".FromInteger(BETFNEDISetup."OUT DESADV Source Type" + 1);
            BETFNEDISetup.Modify();
        until BETFNEDISetup.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetOUTDESADVSourceTypeToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-37921-OUTDESADVSourceTypeEnum-20250417');
    end;

    #endregion OUTDESADVSourceTypeToEnum


    #region  UpgradeEDIRecurrenceToEnum
    procedure UpgradeRecurrenceToEnum()
    var
        EDIExportSchedule: Record "BET FN Export Schedule";
        OldOptionValue: Integer;
        UnexpectedOptionValueErr: Label 'Unexpected Option Value: %1', Comment = '%1';
    begin
        EDIExportSchedule.Reset();
        if not EDIExportSchedule.FindSet(true) then
            exit;

        repeat
            OldOptionValue := EDIExportSchedule.Recurrence;

            case OldOptionValue of
                0:
                    EDIExportSchedule.Interval := Enum::"BET FN EDI Interval"::Day;
                1:
                    EDIExportSchedule.Interval := Enum::"BET FN EDI Interval"::Week;
                2:
                    EDIExportSchedule.Interval := Enum::"BET FN EDI Interval"::"Monthly First";
                3:
                    EDIExportSchedule.Interval := Enum::"BET FN EDI Interval"::Year;
                else
                    Error(UnexpectedOptionValueErr, OldOptionValue);
            end;

            EDIExportSchedule.Modify();
        until EDIExportSchedule.Next() = 0;

    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetRecurrenceOptionToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-37884-RecurrenceOptionToIntervalEnumChange-20250415');
    end;

    #endregion  UpgradeSendPackageDataToEnum

    #region OUTINVOICSourceTypeToEnum

    /// <summary>
    /// Change OUT DESADV Source Type to Enum. #37921
    /// </summary>
    procedure ChangeOUTINVOICSourceTypeToEnum()
    var
        BETFNOUTINVOICHdrExt: Record "BET FN OUT INVOIC Hdr Ext";
    begin
        BETFNOUTINVOICHdrExt.Reset();

        if not BETFNOUTINVOICHdrExt.FindSet(true) then
            exit;

        repeat
#pragma warning disable AL0603
            BETFNOUTINVOICHdrExt."SourceType" := Enum::"BET FN EDI OUT INVOIC SrcType".FromInteger(BETFNOUTINVOICHdrExt."Source Type" + 1);
#pragma warning restore AL0603
            BETFNOUTINVOICHdrExt.Modify();
        until BETFNOUTINVOICHdrExt.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetOUTINVOICSourceTypeToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-37924-OUTINVOICSourceTypeEnum-20250422');
    end;

    #endregion OUTINVOICSourceTypeToEnum

    #region EDIPtnrAllocTypeEnumChange

    local procedure CreateEDIPtnrAllocTypeEnumFeature()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNFeatureKeyMgt.CreateEDIPtnrAllocTypeEnumFeatureKey();
    end;

    local procedure GetEDIPtnrAllocTypeEnumTag(): Code[50]
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // #37881-ItemHrchyConvEnumFeature
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit(BETFNFeatureKeyMgt.GetEDIPtnrAllocTypeEnumFeatureKey());
    end;
    #endregion EDIPtnrAllocTypeEnumChange


    #region UpgradeOUTProcessingTypeOptionsToEnum

    procedure UpgradeOUTProcessingTypeOptionsToEnum()

    var
        EDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        OldOptionValue: Integer;
        UnexpectedOptionValueErr: Label 'Unexpected Option Value: %1', Comment = '%1';

    begin

        EDIPartnerOrderType.Reset();

        if not EDIPartnerOrderType.FindSet(true) then
            exit;

        repeat

            OldOptionValue := EDIPartnerOrderType."Create OUT PRICAT";
            case OldOptionValue of
                0:
                    EDIPartnerOrderType."CreateOUTPRICAT" := Enum::"BET FN EDI OUT Processing Type"::" ";
                1:
                    EDIPartnerOrderType."CreateOUTPRICAT" := Enum::"BET FN EDI OUT Processing Type"::"Sales Order Release";
                2:
                    EDIPartnerOrderType."CreateOUTPRICAT" := Enum::"BET FN EDI OUT Processing Type"::"Whse. Shipment Post";
                else
                    Error(UnexpectedOptionValueErr, OldOptionValue);
            end;

            OldOptionValue := EDIPartnerOrderType."Create OUT ORDER";
            case OldOptionValue of
                0:
                    EDIPartnerOrderType."CreateOUTORDERS" := Enum::"BET FN EDI OUT Processing Type"::Manual;
                1:
                    EDIPartnerOrderType."CreateOUTORDERS" := Enum::"BET FN EDI OUT Processing Type"::"Purchase Order Release";
                else
                    Error(UnexpectedOptionValueErr, OldOptionValue);
            end;

            EDIPartnerOrderType.Modify();

        until EDIPartnerOrderType.Next() = 0;

    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetOUTProcessingOptionToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-37987-OUTProcessingOptionsToEnumChange-20250424');
    end;

    #endregion UpgradeOUTProcessingTypeOptionsToEnum


    #region  UpgradeParticipantSourceTypeToEnum
    procedure ChangeMessageEntityTypesToEnum()
    var
        EDIPartner: Record "BET FN EDI Partner";
        OldOptionValue: Integer;
        UnexpectedOptionValueErr: Label 'Unexpected Option Value: %1', Comment = '%1';
    begin

        EDIPartner.Reset();
        if not EDIPartner.FindSet(true) then
            exit;

        repeat
            OldOptionValue := EDIPartner."Message Sender Type";

            case OldOptionValue of
                0:
                    EDIPartner.MessageSenderType := Enum::"BET FN EDI Message Entity Type"::"Own GLN";
                1:
                    EDIPartner.MessageSenderType := Enum::"BET FN EDI Message Entity Type"::Customer;
                2:
                    EDIPartner.MessageSenderType := Enum::"BET FN EDI Message Entity Type"::Vendor;
                3:
                    EDIPartner.MessageSenderType := Enum::"BET FN EDI Message Entity Type"::" ";
                else
                    Error(UnexpectedOptionValueErr, OldOptionValue);
            end;

            EDIPartner.Modify();
        until EDIPartner.Next() = 0;

        EDIPartner.Reset();
        if not EDIPartner.FindSet(true) then
            exit;

        repeat
            OldOptionValue := EDIPartner."Message Receiver Type";

            case OldOptionValue of
                0:
                    EDIPartner.MessageReceiverType := Enum::"BET FN EDI Message Entity Type"::"Own GLN";
                1:
                    EDIPartner.MessageReceiverType := Enum::"BET FN EDI Message Entity Type"::Customer;
                2:
                    EDIPartner.MessageReceiverType := Enum::"BET FN EDI Message Entity Type"::Vendor;
                3, 4:
                    EDIPartner.MessageReceiverType := Enum::"BET FN EDI Message Entity Type"::" ";
                else
                    Error(UnexpectedOptionValueErr, OldOptionValue);
            end;

            EDIPartner.Modify();
        until EDIPartner.Next() = 0;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetMessageEntityTypesToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-37902-MessageEntityTypesToEnumChange-20250416');
    end;

    #endregion  UpgradeParticipantSourceTypeToEnum

    #region ConsignmentLocationField
    local procedure GetConsignmentLocationTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-38136-ConsignmentLocation-20250514');
    end;

    local procedure SetConsignmentLocationField()
    var
        Location: Record Location;
        Customer: Record Customer;
    begin
        Customer.SetRange("BET FN Transfer Customer", true);
        if Customer.FindSet() then
            repeat
                if (Location.Get(Customer."BET FN Transfer Cust Loc Code")) and (Location."BET FN Consignment Location" <> true) then begin
                    Location."BET FN Consignment Location" := true;
                    Location.Modify();
                end
            until Customer.Next() = 0;
    end;
    #endregion ConsignmentLocationField

    #region ModernEDIGeneral
    local procedure CreateModernEDIGeneralFeature()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNFeatureKeyMgt.CreateModernEDIGeneralFeatureKey();
    end;

    local procedure GetModernEDIGeneralTag(): Code[50]
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        // #38743-ModernEDIGeneralFeature
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit(BETFNFeatureKeyMgt.GetModernEDIGeneralFeatureKey());
    end;
    #endregion ModernEDIGeneral

    local procedure GetEANToItemReferenceTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-38558-EANToItemReference-20250731');
    end;


    local procedure CopyEANToItemReferenceAndUpdateTables()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEAN: Record "BET FN EAN";
        ItemReference: Record "Item Reference";
        BETFNINDESADVCorProt: Record "BET FN IN DESADV Cor Prot";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent";
        AssemblyHeader: Record "Assembly Header";
        AssemblyLine: Record "Assembly Line";
        ItemJournalLine: Record "Item Journal Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        PhysInventoryLedgerEntry: Record "Phys. Inventory Ledger Entry";
        PhysInvtOrderLine: Record "Phys. Invt. Order Line";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        PostedAssemblyHeader: Record "Posted Assembly Header";
        PostedAssemblyLine: Record "Posted Assembly Line";
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        ProdOrderComponent: Record "Prod. Order Component";
        ProdOrderLine: Record "Prod. Order Line";
        PstdPhysInvtOrderLine: Record "Pstd. Phys. Invt. Order Line";
        PstdPhysInvtRecordLine: Record "Pstd. Phys. Invt. Record Line";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseLine: Record "Purchase Line";
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
        PurchInvLine: Record "Purch. Inv. Line";
        PurchaseLineArchive: Record "Purchase Line Archive";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        ReturnShipmentLine: Record "Return Shipment Line";
        SalesLine: Record "Sales Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesLineArchive: Record "Sales Line Archive";
        SalesShipmentLine: Record "Sales Shipment Line";
        ReturnReceiptLine: Record "Return Receipt Line";
        RegisteredWhseActivityLine: Record "Registered Whse. Activity Line";
        RequisitionLine: Record "Requisition Line";
        TransferLine: Record "Transfer Line";
        TransferReceiptLine: Record "Transfer Receipt Line";
        TransferShipmentLine: Record "Transfer Shipment Line";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseJournalLine: Record "Warehouse Journal Line";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNItemRequestLineArch: Record "BET FN Item Request Line Arch";
        BETFNLotHeader: Record "BET FN Lot Header";
        BETFNPostedPriceMgtDtlLn: Record "BET FN Posted Price Mgt Dtl Ln";
        BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
        BETFNStockValueEntry: Record "BET FN Stock Value Entry";
        BETFNPickgPrpslPreselDtl: Record "BET FN Pickg Prpsl Presel Dtl";
        BETFNPickingProposalAgg: Record "BET FN Picking Proposal Agg";
        BETFNPickingProposalLine: Record "BET FN Picking Proposal Line";
        BETFNPickingPrpslLnArch: Record "BET FN Picking Prpsl Ln Arch";
        BETFNAdviceLine: Record "BET FN Advice Line";
        BETFNPostedAdviceLine: Record "BET FN Posted Advice Line";
        BETFNRegdWhseActivRqst: Record "BET FN Regd Whse Activ Rqst";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
        BETFNLogisticCorrectionLn: Record "BET FN Logistic Correction Ln";
        BETFNPostedLogisticCorLn: Record "BET FN Posted Logistic Cor Ln";
        BETFNPackageLine: Record "BET FN Package Line";
        BETFNPackageLineArchive: Record "BET FN Package Line Archive";
        BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line";
        BETFNMDEProcess: Record "BET FN MDE Process";
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        BETFNStockShlfProtEnt: Record "BET FN Stock Shlf Prot Ent";
        BETFNEDIExportLine: Record "BET FN EDI Export Line";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        BETFNINPRICATLineArchive: Record "BET FN IN PRICAT Line Archive";
        BETFNWarehouseActivityRqst: Record "BET FN Warehouse Activity Rqst";
        EANDataTransfer: DataTransfer;
    begin
        // Fashion Setup

        if BETFNFashionSetup.Get() then begin
            BETFNFashionSetup."GTIN Codes" := BETFNFashionSetup."EAN Codes";
            BETFNFashionSetup."Create GTIN automatically" := BETFNFashionSetup."Create EAN card automaticly";
            BETFNFashionSetup.Modify();
        end;

        // old fields Item Reference
        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Item Reference", Database::"Item Reference");
        EANDataTransfer.AddFieldValue(ItemReference.FieldNo("BET FN Size Run tmp."), ItemReference.FieldNo("BET FN Size Run"));
        EANDataTransfer.AddFieldValue(ItemReference.FieldNo("BET FN Size tmp."), ItemReference.FieldNo("BET FN Size"));
        EANDataTransfer.AddFieldValue(ItemReference.FieldNo("BET FN Colour tmp."), ItemReference.FieldNo("BET FN Colour"));
        EANDataTransfer.CopyFields();

        // Item Variant EANs
        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"BET FN EAN", Database::"Item Reference");
        EANDataTransfer.AddSourceFilter(BETFNEAN.FieldNo("EAN Type"), '=%1', BETFNEAN."EAN Type"::"Item Variant");
        EANDataTransfer.AddConstantValue(ItemReference."Reference Type"::"BET FN GTIN", ItemReference.FieldNo("Reference Type"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo(Code), ItemReference.FieldNo("Reference No."));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Item No."), ItemReference.FieldNo("Item No."));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Variant Code"), ItemReference.FieldNo("Variant Code"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Size Run"), ItemReference.FieldNo("BET FN Size Run"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo(Size), ItemReference.FieldNo("BET FN Size"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Colour Code"), ItemReference.FieldNo("BET FN Colour"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("No. Series"), ItemReference.FieldNo("BET FN No. Series"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Description"), ItemReference.FieldNo("Description"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Unit of Measure Code"), ItemReference.FieldNo("Unit of Measure"));
        EANDataTransfer.CopyRows();

        // Lot EANs
        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"BET FN EAN", Database::"Item Reference");
        EANDataTransfer.AddSourceFilter(BETFNEAN.FieldNo("EAN Type"), '=%1', BETFNEAN."EAN Type"::Lot);
        EANDataTransfer.AddConstantValue(ItemReference."Reference Type"::"BET FN Lot GTIN", ItemReference.FieldNo("Reference Type"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo(Code), ItemReference.FieldNo("Reference No."));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Item No."), ItemReference.FieldNo("Item No."));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Variant Code"), ItemReference.FieldNo("Variant Code"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Lot Code"), ItemReference.FieldNo("Reference Type No."));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Size Run"), ItemReference.FieldNo("BET FN Size Run"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Size"), ItemReference.FieldNo("BET FN Size"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Colour Code"), ItemReference.FieldNo("BET FN Colour"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("No. Series"), ItemReference.FieldNo("BET FN No. Series"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Description"), ItemReference.FieldNo("Description"));
        EANDataTransfer.AddFieldValue(BETFNEAN.FieldNo("Unit of Measure Code"), ItemReference.FieldNo("Unit of Measure"));
        EANDataTransfer.CopyRows();

        CopyFields(Database::"BET FN IN DESADV Cor Prot", BETFNINDESADVCorProt.FieldNo(EAN), BETFNINDESADVCorProt.FieldNo(GTIN));
        CopyFields(Database::"BET FN EDI Export Entry", BETFNEDIExportEntry.FieldNo(EAN), BETFNEDIExportEntry.FieldNo(GTIN));
        CopyFields(Database::"BET FN IN SLSRPT Statistic Ent", BETFNINSLSRPTStatisticEnt.FieldNo(EAN), BETFNINSLSRPTStatisticEnt.FieldNo(GTIN));
        CopyFields(Database::"Assembly Header", AssemblyHeader.FieldNo("BET FN EAN Code"), AssemblyHeader.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Assembly Line", AssemblyLine.FieldNo("BET FN EAN Code"), AssemblyLine.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Item Journal Line", ItemJournalLine.FieldNo("BET FN EAN Code"), ItemJournalLine.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Item Ledger Entry", ItemLedgerEntry.FieldNo("BET FN EAN Code"), ItemLedgerEntry.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Phys. Inventory Ledger Entry", PhysInventoryLedgerEntry.FieldNo("BET FN EAN Code"), PhysInventoryLedgerEntry.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Phys. Invt. Order Line", PhysInvtOrderLine.FieldNo("BET FN EAN Code"), PhysInvtOrderLine.FieldNo("BET FN GTIN Code"));

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Phys. Invt. Record Line", Database::"Phys. Invt. Record Line");
        EANDataTransfer.AddFieldValue(PhysInvtRecordLine.FieldNo("BET FN EAN Code"), PhysInvtRecordLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddFieldValue(PhysInvtRecordLine.FieldNo("BET FN EAN Code Phys Invt File"), PhysInvtRecordLine.FieldNo("BET FN GTIN Code Phys Inv File"));
        EANDataTransfer.CopyFields();

        CopyFields(Database::"Posted Assembly Header", PostedAssemblyHeader.FieldNo("BET FN EAN Code"), PostedAssemblyHeader.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Posted Assembly Line", PostedAssemblyLine.FieldNo("BET FN EAN Code"), PostedAssemblyLine.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Posted Whse. Shipment Line", PostedWhseShipmentLine.FieldNo("BET FN EAN Code"), PostedWhseShipmentLine.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Prod. Order Component", ProdOrderComponent.FieldNo("BET FN EAN Code"), ProdOrderComponent.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Prod. Order Line", ProdOrderLine.FieldNo("BET FN EAN Code"), ProdOrderLine.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Pstd. Phys. Invt. Order Line", PstdPhysInvtOrderLine.FieldNo("BET FN EAN Code"), PstdPhysInvtOrderLine.FieldNo("BET FN GTIN Code"));

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Pstd. Phys. Invt. Record Line", Database::"Pstd. Phys. Invt. Record Line");
        EANDataTransfer.AddFieldValue(PstdPhysInvtRecordLine.FieldNo("BET FN EAN Code"), PstdPhysInvtRecordLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddFieldValue(PstdPhysInvtRecordLine.FieldNo("BET FN EAN Code Phys Invt File"), PstdPhysInvtRecordLine.FieldNo("BET FN GTIN Code Phys Inv File"));
        EANDataTransfer.CopyFields();

        CopyFields(Database::"Posted Whse. Receipt Line", PostedWhseReceiptLine.FieldNo("BET FN EAN Code"), PostedWhseReceiptLine.FieldNo("BET FN GTIN Code"));

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Purchase Line", Database::"Purchase Line");
        EANDataTransfer.AddFieldValue(PurchaseLine.FieldNo("BET FN EAN Code"), PurchaseLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(PurchaseLine.FieldNo(Type), '=%1', PurchaseLine.Type::Item);
        EANDataTransfer.CopyFields();

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Purch. Cr. Memo Line", Database::"Purch. Cr. Memo Line");
        EANDataTransfer.AddFieldValue(PurchCrMemoLine.FieldNo("BET FN EAN Code"), PurchCrMemoLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(PurchCrMemoLine.FieldNo(Type), '=%1', PurchCrMemoLine.Type::Item);
        EANDataTransfer.CopyFields();

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Purch. Inv. Line", Database::"Purch. Inv. Line");
        EANDataTransfer.AddFieldValue(PurchInvLine.FieldNo("BET FN EAN Code"), PurchInvLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(PurchInvLine.FieldNo(Type), '=%1', PurchInvLine.Type::Item);
        EANDataTransfer.CopyFields();

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Purchase Line Archive", Database::"Purchase Line Archive");
        EANDataTransfer.AddFieldValue(PurchaseLineArchive.FieldNo("BET FN EAN Code"), PurchaseLineArchive.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(PurchaseLineArchive.FieldNo(Type), '=%1', PurchaseLineArchive.Type::Item);
        EANDataTransfer.CopyFields();

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Purch. Rcpt. Line", Database::"Purch. Rcpt. Line");
        EANDataTransfer.AddFieldValue(PurchRcptLine.FieldNo("BET FN EAN Code"), PurchRcptLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(PurchRcptLine.FieldNo(Type), '=%1', PurchRcptLine.Type::Item);
        EANDataTransfer.CopyFields();

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Return Shipment Line", Database::"Return Shipment Line");
        EANDataTransfer.AddFieldValue(ReturnShipmentLine.FieldNo("BET FN EAN Code"), ReturnShipmentLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(ReturnShipmentLine.FieldNo(Type), '=%1', ReturnShipmentLine.Type::Item);
        EANDataTransfer.CopyFields();

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Sales Line", Database::"Sales Line");
        EANDataTransfer.AddFieldValue(SalesLine.FieldNo("BET FN EAN Code"), SalesLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(SalesLine.FieldNo(Type), '=%1', SalesLine.Type::Item);
        EANDataTransfer.CopyFields();

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Sales Cr.Memo Line", Database::"Sales Cr.Memo Line");
        EANDataTransfer.AddFieldValue(SalesCrMemoLine.FieldNo("BET FN EAN Code"), SalesCrMemoLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(SalesCrMemoLine.FieldNo(Type), '=%1', SalesCrMemoLine.Type::Item);
        EANDataTransfer.CopyFields();

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Sales Invoice Line", Database::"Sales Invoice Line");
        EANDataTransfer.AddFieldValue(SalesInvoiceLine.FieldNo("BET FN EAN Code"), SalesInvoiceLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(SalesInvoiceLine.FieldNo(Type), '=%1', SalesInvoiceLine.Type::Item);
        EANDataTransfer.CopyFields();

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Sales Line Archive", Database::"Sales Line Archive");
        EANDataTransfer.AddFieldValue(SalesLineArchive.FieldNo("BET FN EAN Code"), SalesLineArchive.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(SalesLineArchive.FieldNo(Type), '=%1', SalesLineArchive.Type::Item);
        EANDataTransfer.CopyFields();

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Sales Shipment Line", Database::"Sales Shipment Line");
        EANDataTransfer.AddFieldValue(SalesShipmentLine.FieldNo("BET FN EAN Code"), SalesShipmentLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(SalesShipmentLine.FieldNo(Type), '=%1', SalesShipmentLine.Type::Item);
        EANDataTransfer.CopyFields();

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Return Receipt Line", Database::"Return Receipt Line");
        EANDataTransfer.AddFieldValue(ReturnReceiptLine.FieldNo("BET FN EAN Code"), ReturnReceiptLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(ReturnReceiptLine.FieldNo(Type), '=%1', ReturnReceiptLine.Type::Item);
        EANDataTransfer.CopyFields();

        CopyFields(Database::"Registered Whse. Activity Line", RegisteredWhseActivityLine.FieldNo("BET FN EAN Code"), RegisteredWhseActivityLine.FieldNo("BET FN GTIN Code"));

        Clear(EANDataTransfer);
        EANDataTransfer.SetTables(Database::"Requisition Line", Database::"Requisition Line");
        EANDataTransfer.AddFieldValue(RequisitionLine.FieldNo("BET FN EAN Code"), RequisitionLine.FieldNo("BET FN GTIN Code"));
        EANDataTransfer.AddSourceFilter(RequisitionLine.FieldNo(Type), '=%1', RequisitionLine.Type::Item);
        EANDataTransfer.CopyFields();

        CopyFields(Database::"Transfer Line", TransferLine.FieldNo("BET FN EAN Code"), TransferLine.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Transfer Receipt Line", TransferReceiptLine.FieldNo("BET FN EAN Code"), TransferReceiptLine.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Transfer Shipment Line", TransferShipmentLine.FieldNo("BET FN EAN Code"), TransferShipmentLine.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Warehouse Activity Line", WarehouseActivityLine.FieldNo("BET FN EAN Code"), WarehouseActivityLine.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Warehouse Journal Line", WarehouseJournalLine.FieldNo("BET FN EAN"), WarehouseJournalLine.FieldNo("BET FN GTIN"));
        CopyFields(Database::"Warehouse Receipt Line", WarehouseReceiptLine.FieldNo("BET FN EAN Code"), WarehouseReceiptLine.FieldNo("BET FN GTIN Code"));
        CopyFields(Database::"Warehouse Shipment Line", WarehouseShipmentLine.FieldNo("BET FN EAN Code"), WarehouseShipmentLine.FieldNo("BET FN GTIN Code"));

        CopyFields(Database::"BET FN Item Request Line", BETFNItemRequestLine.FieldNo("EAN-Code"), BETFNItemRequestLine.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Item Request Line Arch", BETFNItemRequestLineArch.FieldNo("EAN-Code"), BETFNItemRequestLineArch.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Lot Header", BETFNLotHeader.FieldNo("EAN-Code"), BETFNLotHeader.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Posted Price Mgt Dtl Ln", BETFNPostedPriceMgtDtlLn.FieldNo("EAN-Code"), BETFNPostedPriceMgtDtlLn.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Price Mgt Detail Line", BETFNPriceMgtDetailLine.FieldNo("EAN-Code"), BETFNPriceMgtDetailLine.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Stock Value Entry", BETFNStockValueEntry.FieldNo("EAN-Code"), BETFNStockValueEntry.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Pickg Prpsl Presel Dtl", BETFNPickgPrpslPreselDtl.FieldNo("EAN-Code"), BETFNPickgPrpslPreselDtl.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Picking Proposal Agg", BETFNPickingProposalAgg.FieldNo("EAN-Code"), BETFNPickingProposalAgg.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Picking Proposal Line", BETFNPickingProposalLine.FieldNo("EAN-Code"), BETFNPickingProposalLine.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Picking Prpsl Ln Arch", BETFNPickingPrpslLnArch.FieldNo("EAN-Code"), BETFNPickingPrpslLnArch.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Advice Line", BETFNAdviceLine.FieldNo("EAN-Code"), BETFNAdviceLine.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Posted Advice Line", BETFNPostedAdviceLine.FieldNo("EAN-Code"), BETFNPostedAdviceLine.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Regd Whse Activ Rqst", BETFNRegdWhseActivRqst.FieldNo("EAN-Code"), BETFNRegdWhseActivRqst.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Label Print Job Line", BETFNLabelPrintJobLine.FieldNo(EAN), BETFNLabelPrintJobLine.FieldNo(GTIN));
        CopyFields(Database::"BET FN Logistic Correction Ln", BETFNLogisticCorrectionLn.FieldNo("EAN-Code"), BETFNLogisticCorrectionLn.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Posted Logistic Cor Ln", BETFNPostedLogisticCorLn.FieldNo("EAN-Code"), BETFNPostedLogisticCorLn.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Package Line", BETFNPackageLine.FieldNo("EAN-Code"), BETFNPackageLine.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Package Line Archive", BETFNPackageLineArchive.FieldNo("EAN-Code"), BETFNPackageLineArchive.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Package Pre. S. B. Line", BETFNPackagePreSBLine.FieldNo("EAN Code"), BETFNPackagePreSBLine.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN MDE Process", BETFNMDEProcess.FieldNo(EAN), BETFNMDEProcess.FieldNo(GTIN));
        CopyFields(Database::"BET FN Scan Check Line", BETFNScanCheckLine.FieldNo("EAN-Code"), BETFNScanCheckLine.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN Stock Shlf Prot Ent", BETFNStockShlfProtEnt.FieldNo("EAN-Code"), BETFNStockShlfProtEnt.FieldNo("GTIN Code"));
        CopyFields(Database::"BET FN EDI Export Line", BETFNEDIExportLine.FieldNo(EAN), BETFNEDIExportLine.FieldNo(GTIN));
        CopyFields(Database::"BET FN IN PRICAT Line", BETFNINPRICATLine.FieldNo("New internal EAN-Code"), BETFNINPRICATLine.FieldNo("New internal GTIN Code"));
        CopyFields(Database::"BET FN IN PRICAT Line Archive", BETFNINPRICATLineArchive.FieldNo("New internal EAN-Code"), BETFNINPRICATLineArchive.FieldNo("New internal GTIN Code"));
        CopyFields(Database::"BET FN Warehouse Activity Rqst", BETFNWarehouseActivityRqst.FieldNo("EAN-Code"), BETFNWarehouseActivityRqst.FieldNo("GTIN Code"));
    end;

    #region CommissionCodeUpgrade
    procedure TransferCommissionLineAndFields()
    var
        BETFNCommissionLine: Record "BET FN Commission Line";
        BETFNCommissionLine2: Record "BET FN Commission Line 2";
        BETFNCommissionCalcuLn: Record "BET FN Commission Calcu Ln";
        BETFNCommissionEntry: Record "BET FN Commission Entry";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
        BETFNDocumentCommLnArch: Record "BET FN Document Comm Ln Arch";
        BETFNPostedDocumentCommLn: Record "BET FN Posted Document Comm Ln";
        DataTransferCopyFields: DataTransfer;

    begin
        BETFNCommissionLine.Reset();
        if BETFNCommissionLine.FindSet(true) then
            repeat
                if not BETFNCommissionLine2.Get(BETFNCommissionLine."Commission Code", BETFNCommissionLine."Minimum Amount (Document)", BETFNCommissionLine."Maximum Line Discount %") then begin
                    BETFNCommissionLine2.Init();
                    BETFNCommissionLine2.TransferFields(BETFNCommissionLine);
                    BETFNCommissionLine2.SystemId := BETFNCommissionLine.SystemId;
                    BETFNCommissionLine2.Insert(false, true);
                end;
            until BETFNCommissionLine.Next() = 0;

        CopyFields(Database::"BET FN Commission Calcu Ln", BETFNCommissionCalcuLn.FieldNo("Original Commission Code"), BETFNCommissionCalcuLn.FieldNo("Original Commission Code 20"));
        CopyFields(Database::"BET FN Commission Entry", BETFNCommissionEntry.FieldNo("Original Commission Code"), BETFNCommissionEntry.FieldNo("Original Commission Code 20"));


        Clear(DataTransferCopyFields);
        DataTransferCopyFields.SetTables(Database::"BET FN Document Commission Ln", Database::"BET FN Document Commission Ln");
        DataTransferCopyFields.AddFieldValue(BETFNDocumentCommissionLn.FieldNo("Commission Code"), BETFNDocumentCommissionLn.FieldNo("Commission Code 20"));
        DataTransferCopyFields.AddFieldValue(BETFNDocumentCommissionLn.FieldNo("Original Commission Code"), BETFNDocumentCommissionLn.FieldNo("Original Commission Code 20"));
        DataTransferCopyFields.CopyFields();

        Clear(DataTransferCopyFields);
        DataTransferCopyFields.SetTables(Database::"BET FN Document Comm Ln Arch", Database::"BET FN Document Comm Ln Arch");
        DataTransferCopyFields.AddFieldValue(BETFNDocumentCommLnArch.FieldNo("Commission Code"), BETFNDocumentCommLnArch.FieldNo("Commission Code 20"));
        DataTransferCopyFields.AddFieldValue(BETFNDocumentCommLnArch.FieldNo("Original Commission Code"), BETFNDocumentCommLnArch.FieldNo("Original Commission Code 20"));
        DataTransferCopyFields.CopyFields();

        Clear(DataTransferCopyFields);
        DataTransferCopyFields.SetTables(Database::"BET FN Posted Document Comm Ln", Database::"BET FN Posted Document Comm Ln");
        DataTransferCopyFields.AddFieldValue(BETFNPostedDocumentCommLn.FieldNo("Commission Code"), BETFNPostedDocumentCommLn.FieldNo("Commission Code 20"));
        DataTransferCopyFields.AddFieldValue(BETFNPostedDocumentCommLn.FieldNo("Original Commission Code"), BETFNPostedDocumentCommLn.FieldNo("Original Commission Code 20"));
        DataTransferCopyFields.CopyFields();
    end;

    local procedure GetTransferCommissionLineTag(): Code[250]
    begin
        // #35780
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-35780-TransferCommissionLine-20250626');
    end;
    #endregion CommissionCodeUpgrade

    #region UpgradePostedAdviceBuyFromVendorName100
    local procedure ReplaceBuyFromVendorNamePostedAdvHdr()
    var
        PostedAdviceHdr: Record "BET FN Posted Advice Header";
        AdviceHdr: Record "BET FN Advice Header";
        DataTransferModifyAll: DataTransfer;
    begin
        CopyFields((Database::"BET FN Posted Advice Header"), PostedAdviceHdr.FieldNo("Buy-from Vendor Name"), PostedAdviceHdr.FieldNo("Buy-from Vend. Name"));
        CopyFields((Database::"BET FN Advice Header"), AdviceHdr.FieldNo("Buy-from Vendor Name"), AdviceHdr.FieldNo("Buy-from Vend. Name"));

        Clear(DataTransferModifyAll);
        DataTransferModifyAll.SetTables(Database::"BET FN Posted Advice Header", Database::"BET FN Posted Advice Header");
        DataTransferModifyAll.AddConstantValue('', PostedAdviceHdr.FieldNo("Buy-from Vendor Name"));
        DataTransferModifyAll.CopyFields();

        Clear(DataTransferModifyAll);
        DataTransferModifyAll.SetTables(Database::"BET FN Advice Header", Database::"BET FN Advice Header");
        DataTransferModifyAll.AddConstantValue('', AdviceHdr.FieldNo("Buy-from Vendor Name"));
        DataTransferModifyAll.CopyFields();
    end;

    local procedure GetReplaceBuyFromVendorNameFromPostedAdviceTag(): Code[250]
    begin
        // #38868
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-38868-ReplaceBuyFromVendorNamePostedAdvHdr-20250711');
    end;
    #endregion UpgradePostedAdviceBuyFromVendorName100

    #region Upgrade FN Replenishment By
    local procedure UpgradeFNReplenishmentBy()
    var
        ColoursAssigned: Record "BET FN Colours Assigned";
        Item: Record Item;
        DataTransfer: DataTransfer;
    begin
        //Item
        Clear(DataTransfer);
        DataTransfer.SetTables(Database::Item, Database::Item);
        DataTransfer.AddSourceFilter(Item.FieldNo("BET FN Replenishment By"), '1');
        DataTransfer.AddConstantValue(Item."BET FN Replenishment By"::"Keep in Stock Quantities", Item.FieldNo("BET FN Replenishment By"));
        DataTransfer.CopyFields();

        //Colours Assigned
        Clear(DataTransfer);
        DataTransfer.SetTables(Database::"BET FN Colours Assigned", Database::"BET FN Colours Assigned");
        DataTransfer.AddSourceFilter(ColoursAssigned.FieldNo("Restocking by"), '1');
        DataTransfer.AddConstantValue(ColoursAssigned."Restocking by"::"Keep in Stock Quantities", ColoursAssigned.FieldNo("Restocking by"));
        DataTransfer.CopyFields();
    end;

    local procedure GetUpgradeFNReplenishmentByTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-38950-UpgradeFNReplenishmentBy-20250716');
    end;
    #endregion Upgrade FN Replenishment By

    #region Upgrade BET FN Email Document Entry

    local procedure GetUpgradeBETFNEmailDocumentEntryTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-35373-UpgradeBETFNEmailDocumentEntry-20250731');
    end;


    local procedure UpgradeBETFNEmailDocumentEntryWithSourceNo()
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
    begin
        if not BETFNEmailDocumentEntry.FindSet() then
            exit;

        repeat
            if BETFNEmailDocumentEntry."Source No." = '' then begin
                GetSourceNoForEmailEntry(BETFNEmailDocumentEntry);
                BETFNEmailDocumentEntry.Modify(true);
            end;
        until BETFNEmailDocumentEntry.Next() = 0;
    end;

    local procedure GetSourceNoForEmailEntry(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry")
    var
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        case BETFNEmailDocumentEntry."Source Type" of
            Database::"Sales Header":
                if SalesHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId") then
                    case BETFNEmailDocumentEntry."Entry Type" of
                        BETFNEmailDocumentEntry."Entry Type"::"Req.Start":
                            BETFNEmailDocumentEntry."Source No." := CopyStr(SalesHeader."External Document No.", 1, MaxStrLen(BETFNEmailDocumentEntry."Source No."));
                        BETFNEmailDocumentEntry."Entry Type"::"Req.Fail":
                            BETFNEmailDocumentEntry."Source No." := CopyStr(SalesHeader."External Document No.", 1, MaxStrLen(BETFNEmailDocumentEntry."Source No."));
                        else
                            BETFNEmailDocumentEntry."Source No." := SalesHeader."No.";
                    end;
            Database::"Sales Invoice Header":
                if SalesInvoiceHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId") then
                    BETFNEmailDocumentEntry."Source No." := SalesInvoiceHeader."No.";
            Database::"Sales Cr.Memo Header":
                if SalesCrMemoHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId") then
                    BETFNEmailDocumentEntry."Source No." := SalesCrMemoHeader."No.";
            Database::"BET FN Package Header Archive":
                if BETFNPackageHeaderArchive.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId") then
                    BETFNEmailDocumentEntry."Source No." := BETFNPackageHeaderArchive."No.";
            Database::"Posted Whse. Shipment Header":
                if PostedWhseShipmentHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId") then
                    case BETFNEmailDocumentEntry."Entry Type" of
                        BETFNEmailDocumentEntry."Entry Type"::"Inh.Coll.":
                            BETFNEmailDocumentEntry."Source No." := CopyStr(PostedWhseShipmentHeader."External Document No.", 1, MaxStrLen(BETFNEmailDocumentEntry."Source No."));
                        else
                            BETFNEmailDocumentEntry."Source No." := PostedWhseShipmentHeader."No.";
                    end;
        end;
    end;

    #endregion Upgrade BET FN Email Document Entry

    local procedure GetReturnTypesToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-38662-ReturnTypesToEnumChange-20250811');
    end;

    local procedure ChangeReturnTypesToEnum()
    var
        SalesHeader: Record "Sales Header";
        SalesHeaderArchive: Record "Sales Header Archive";
        OldOptionValue: Integer;
        UnexpectedReturnTypeValueErr: Label 'Unexpected value %1 in BET FN Return Type field during upgrade from option to enum.', Comment = '%1';
    begin

        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::"Return Order");
        if SalesHeader.FindSet(true) then
            repeat
                OldOptionValue := SalesHeader."BET FN Return Type";

                case OldOptionValue of
                    0:
                        SalesHeader."BET FN ReturnType" := Enum::"BET FN Return Type"::Return;
                    1:
                        SalesHeader."BET FN ReturnType" := Enum::"BET FN Return Type"::Complaint;
                    else
                        Error(UnexpectedReturnTypeValueErr, OldOptionValue);
                end;

                SalesHeader.Modify();
            until SalesHeader.Next() = 0;

        SalesHeaderArchive.Reset();
        SalesHeaderArchive.SetRange("Document Type", SalesHeaderArchive."Document Type"::"Return Order");
        if not SalesHeaderArchive.FindSet(true) then
            exit;

        repeat
            OldOptionValue := SalesHeaderArchive."BET FN Return Type";

            case OldOptionValue of
                0:
                    SalesHeaderArchive."BET FN ReturnType" := Enum::"BET FN Return Type"::Return;
                1:
                    SalesHeaderArchive."BET FN ReturnType" := Enum::"BET FN Return Type"::Complaint;
                else
                    Error(UnexpectedReturnTypeValueErr, OldOptionValue);
            end;

            SalesHeaderArchive.Modify();
        until SalesHeaderArchive.Next() = 0;


    end;

    #region Upgrade Freight List Header Ship-to Contact
    local procedure GetUpgradeFreightListHeaderShipToContactTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-39637-UpgradeBETFNFreightListHeaderShipToContactTag-20250905');
    end;

    local procedure UpgradeFreightListHeaderShipToContact()
    var
        BETFNFreightDocumentHeader: Record "BET FN Freight Document Header";
        BETFNFreightDocHdrArchive: Record "BET FN Freight Doc Hdr Arch";
        dt, dt2 : DataTransfer;
    begin
        dt.SetTables(Database::"BET FN Freight Document Header", Database::"BET FN Freight Document Header");
        dt.AddFieldValue(BETFNFreightDocumentHeader.FieldNo("Ship-to Contact"), BETFNFreightDocumentHeader.FieldNo("Ship-to Contact Name"));
        dt.CopyFields();

        dt2.SetTables(Database::"BET FN Freight Doc Hdr Arch", Database::"BET FN Freight Doc Hdr Arch");
        dt2.AddFieldValue(BETFNFreightDocHdrArchive.FieldNo("Ship-to Contact"), BETFNFreightDocHdrArchive.FieldNo("Ship-to Contact Name"));
    end;
    #endregion Upgrade Freight List Header Ship-to Contact

    #region Upgrade Order Correction Substitution Item Description
    local procedure GetOrderCorrSubstItemDescrTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-39632-UpgradeBETFNOrderCorrSubstItemDescrTag-20250905');
    end;

    local procedure UpgradeOrderCorrSubstItemDescr()
    var
        BETFNPostingOrderCorLn: Record "BET FN Posting Order Cor Ln";
        BETFNOrderCorrectionLine: Record "BET FN Order Correction Line";
        dt, dt2 : DataTransfer;
    begin
        dt.SetTables(Database::"BET FN Posting Order Cor Ln", Database::"BET FN Posting Order Cor Ln");
        dt.AddFieldValue(BETFNPostingOrderCorLn.FieldNo("Substitute Item Description"), BETFNPostingOrderCorLn.FieldNo("Substitute Item Descr."));
        dt.CopyFields();

        dt2.SetTables(Database::"BET FN Order Correction Line", Database::"BET FN Order Correction Line");
        dt2.AddFieldValue(BETFNOrderCorrectionLine.FieldNo("Substitute Item Description"), BETFNOrderCorrectionLine.FieldNo("Substitute Item Descr."));
        dt2.CopyFields();
    end;
    #endregion Upgrade Order Correction Substitution Item Description

    #region Upgrade Ident Numbers Type Option to Enum
    local procedure GetIdentNosTypeToEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BET-503821-IdentNosTypeToEnum-20251111');
    end;

    local procedure UpgradeIdentNosTypeToEnum()
    var
        IdentificationCard: Record "BET FN Identification Card";
        StockValueEntry: Record "BET FN Stock Value Entry";
        ComponentProvidingLine: Record "BET FN Component Providing Ln";
        PurchaseComponentLine: Record "BET FN Purchase Component Line";
        PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
        StockShlfProtEntry: Record "BET FN Stock Shlf Prot Ent";
        DataTransfer: DataTransfer;
    begin
        // Transfer Identification Card
        Clear(DataTransfer);
        DataTransfer.SetTables(Database::"BET FN Identification Card", Database::"BET FN Identification Card");
        DataTransfer.AddFieldValue(IdentificationCard.FieldNo("Ident Numbers Type"), IdentificationCard.FieldNo("Ident Numbers Type Enum"));
        DataTransfer.CopyFields();

        // Transfer Stock Value Entry
        Clear(DataTransfer);
        DataTransfer.SetTables(Database::"BET FN Stock Value Entry", Database::"BET FN Stock Value Entry");
        DataTransfer.AddFieldValue(StockValueEntry.FieldNo("Ident Numbers Type"), StockValueEntry.FieldNo("Ident Numbers Type Enum"));
        DataTransfer.CopyFields();

        // Transfer Component Providing Line
        Clear(DataTransfer);
        DataTransfer.SetTables(Database::"BET FN Component Providing Ln", Database::"BET FN Component Providing Ln");
        DataTransfer.AddFieldValue(ComponentProvidingLine.FieldNo("Ident Numbers Type"), ComponentProvidingLine.FieldNo("Ident Numbers Type Enum"));
        DataTransfer.CopyFields();

        // Transfer Purchase Component Line
        Clear(DataTransfer);
        DataTransfer.SetTables(Database::"BET FN Purchase Component Line", Database::"BET FN Purchase Component Line");
        DataTransfer.AddFieldValue(PurchaseComponentLine.FieldNo("Ident Numbers Type"), PurchaseComponentLine.FieldNo("Ident Numbers Type Enum"));
        DataTransfer.CopyFields();

        // Transfer Price Mgt Detail Line
        Clear(DataTransfer);
        DataTransfer.SetTables(Database::"BET FN Price Mgt Detail Line", Database::"BET FN Price Mgt Detail Line");
        DataTransfer.AddFieldValue(PriceMgtDetailLine.FieldNo("Ident Numbers Type"), PriceMgtDetailLine.FieldNo("Ident Numbers Type Enum"));
        DataTransfer.CopyFields();

        // Transfer Stock Shlf Prot Entry
        Clear(DataTransfer);
        DataTransfer.SetTables(Database::"BET FN Stock Shlf Prot Ent", Database::"BET FN Stock Shlf Prot Ent");
        DataTransfer.AddFieldValue(StockShlfProtEntry.FieldNo("Ident Numbers Type"), StockShlfProtEntry.FieldNo("Ident Numbers Type Enum"));
        DataTransfer.CopyFields();

        // Transfer Package Line
        UpgradeIdentNosTypeTableExt(Database::"BET FN Package Line", 5407510, 5079201);

        // Transfer BC Standard Table Extensions
        UpgradeIdentNosTypeTableExt(Database::Item, 5079204, 5079205);
        UpgradeIdentNosTypeTableExt(Database::"Item Category", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Purchase Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Sales Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Transfer Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Item Journal Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Requisition Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Prod. Order Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Prod. Order Component", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Purch. Rcpt. Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Purch. Inv. Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Purch. Cr. Memo Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Return Receipt Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Sales Shipment Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Sales Invoice Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Sales Cr.Memo Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Return Shipment Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Transfer Receipt Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Transfer Shipment Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Purchase Line Archive", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Sales Line Archive", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Phys. Invt. Order Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Phys. Invt. Record Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Pstd. Phys. Invt. Order Line", 5079204, 5079206);
        UpgradeIdentNosTypeTableExt(Database::"Phys. Inventory Ledger Entry", 5079204, 5079206);
    end;

    local procedure UpgradeIdentNosTypeTableExt(TableID: Integer; OldFieldNo: Integer; NewFieldNo: Integer)
    var
        DataTransfer: DataTransfer;
    begin
        Clear(DataTransfer);
        DataTransfer.SetTables(TableID, TableID);
        DataTransfer.AddFieldValue(OldFieldNo, NewFieldNo);
        DataTransfer.CopyFields();
    end;
    #endregion Upgrade Ident Numbers Type Option to Enum

    #region Upgrade BET FN Lot
    local procedure GetUpgradeBETFNLotTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-38654-UpgradeBETFNBETFNLotTag-20250826');
    end;

    local procedure UpgradeBETFNLotWithSourceNo()
    var
        BETFNLotHeader: Record "BET FN Lot Header";
    begin
        BETFNLotHeader.Reset();
        if BETFNLotHeader.FindSet(false) then
            repeat
                case true of
                    BETFNLotHeader."Size Run" <> '':
                        begin
                            BETFNLotHeader."Size Run Type" := BETFNLotHeader."Size Run Type"::"Size Run";
                            BETFNLotHeader."Size Run Type Code" := BETFNLotHeader."Size Run";
                            BETFNLotHeader.Modify(false);
                        end;
                    BETFNLotHeader."Size Run Group" <> '':
                        begin
                            BETFNLotHeader."Size Run Type" := BETFNLotHeader."Size Run Type"::"Size Run Group";
                            BETFNLotHeader."Size Run Type Code" := BETFNLotHeader."Size Run Group";
                            BETFNLotHeader.Modify(false);
                        end
                end;
            until BETFNLotHeader.Next() = 0;
    end;
    #endregion Upgrade BET FN Lot

    #region Set Default IC Post Whse Rcpt Return Shipment
    local procedure GetDefaultIcPostWhseRcptReturnShipmentTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-47086-SetDefaultIcPostWhseRcptReturnShipment-20250912');
    end;

    local procedure SetDefaultIcPostWhseRcptReturnShipment()
    var
        FnIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        if FnIntercompanySetup.Get('') then
            if not FnIntercompanySetup."Post Whse-Rcpt Return-Shipment" then begin
                FnIntercompanySetup."Post Whse-Rcpt Return-Shipment" := true;
                FnIntercompanySetup.Modify();
            end;
    end;
    #endregion Set Default IC Post Whse Rcpt Return Shipment
    #region Copy Printers in BET FN Shipping Stations Rel Rpt
    local procedure GetCopyPrintersBETFNShippingStationsRelRptTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-43304-CopyPrintersBETFNShippingStationsRelRptTag-20251203');
    end;

    local procedure CopyPrinterFromPrinterNameBETFNShpgStationsRelRpt()
    var
        BETFNShpgStationsRelRpt: Record "BET FN Shpg Stations Rel Rpt";
        dt: DataTransfer;
    begin
        dt.SetTables(Database::"BET FN Shpg Stations Rel Rpt", Database::"BET FN Shpg Stations Rel Rpt");
        dt.AddFieldValue(BETFNShpgStationsRelRpt.FieldNo("Printer Name"), BETFNShpgStationsRelRpt.FieldNo(Printer));
        dt.CopyFields();

    end;
    #endregion Copy Printers in BET FN Shipping Stations Rel Rpt

    #region Shipping Cost Type of Calculation Enum
    local procedure GetShippingCostTypeOfCalculationEnumTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-47475-ShippingCostTypeOfCalculationEnum-20260109');
    end;

    local procedure UpgradeShippingCostTypeOfCalculationToEnum()
    var
        ShippingCost: Record "BET FN Shipping Cost";
        ShptCost: Record "BET FN Ship. Cost";
    begin
        ShippingCost.Reset();
        if ShippingCost.FindSet(false) then
            repeat
                if not ShptCost.Get(ShippingCost."Type of Calculation",
                                    ShippingCost."Shipping Agent Code",
                                    ShippingCost."Shipping Agent Service Code",
                                    ShippingCost."Shipping Unit",
                                    ShippingCost."Country Code",
                                    ShippingCost."Weightto/Volumeto/No.ofShUnit",
                                    ShippingCost."Currency Code")
                then begin
                    ShptCost.Init();
                    ShptCost.TransferFields(ShippingCost);
                    ShptCost.SystemId := ShippingCost.SystemId;
                    ShptCost.Insert(false, true);
                end;
            until ShippingCost.Next() = 0;
    end;
    #endregion Shipping Cost Type of Calculation Enum

    #region ContainerTypeWhseReceiptAdvice
    local procedure GetContainerTypeWhseReceiptAdviceTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-47518-ContainerTypeWhseReceiptAdvice-20260210');
    end;

    local procedure UpgradeContainerTypeWhseReceiptAdvice()
    var
        ContainerType: Record "BET FN Container Type";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        AdviceHeader: Record "BET FN Advice Header";
        PostedAdviceHeader: Record "BET FN Posted Advice Header";
        TempAdvcInfoBufferMDE: Record "BET FN Advc Info Buffer MDE" temporary;
        OldOptionValue: Integer;
    begin
        if not ContainerType.Get('20ft Container') then begin
            ContainerType.Init();
            ContainerType.Code := '20ft Container';
            ContainerType.Description := '20ft Container';
            ContainerType.Insert(false, true);
        end;
        if not ContainerType.Get('40ft Container') then begin
            ContainerType.Init();
            ContainerType.Code := '40ft Container';
            ContainerType.Description := '40ft Container';
            ContainerType.Insert(false, true);
        end;
        if not ContainerType.Get('40ft High Cube') then begin
            ContainerType.Init();
            ContainerType.Code := '40ft High Cube';
            ContainerType.Description := '40ft High Cube';
            ContainerType.Insert(false, true);
        end;
        if not ContainerType.Get('LCL') then begin
            ContainerType.Init();
            ContainerType.Code := 'LCL';
            ContainerType.Description := 'LCL';
            ContainerType.Insert(false, true);
        end;

        if WarehouseReceiptHeader.FindSet() then
            repeat
                OldOptionValue := WarehouseReceiptHeader."BET FN Container Type";
                case OldOptionValue of
                    0:
                        WarehouseReceiptHeader."BET FN Container Type 2" := '';
                    1:
                        WarehouseReceiptHeader."BET FN Container Type 2" := '20ft Container';
                    2:
                        WarehouseReceiptHeader."BET FN Container Type 2" := '40ft Container';
                    3:
                        WarehouseReceiptHeader."BET FN Container Type 2" := '40ft High Cube';
                    4:
                        WarehouseReceiptHeader."BET FN Container Type 2" := 'LCL';
                end;
                WarehouseReceiptHeader.Modify(false);
            until WarehouseReceiptHeader.Next() = 0;

        if PostedWhseReceiptHeader.FindSet() then
            repeat
                OldOptionValue := PostedWhseReceiptHeader."BET FN Container Type";
                case OldOptionValue of
                    0:
                        PostedWhseReceiptHeader."BET FN Container Type 2" := '';
                    1:
                        PostedWhseReceiptHeader."BET FN Container Type 2" := '20ft Container';
                    2:
                        PostedWhseReceiptHeader."BET FN Container Type 2" := '40ft Container';
                    3:
                        PostedWhseReceiptHeader."BET FN Container Type 2" := '40ft High Cube';
                    4:
                        PostedWhseReceiptHeader."BET FN Container Type 2" := 'LCL';
                end;
                PostedWhseReceiptHeader.Modify(false);
            until PostedWhseReceiptHeader.Next() = 0;

        if AdviceHeader.FindSet() then
            repeat
                OldOptionValue := AdviceHeader."Container Type";
                case OldOptionValue of
                    0:
                        AdviceHeader."Container Type 2" := '';
                    1:
                        AdviceHeader."Container Type 2" := '20ft Container';
                    2:
                        AdviceHeader."Container Type 2" := '40ft Container';
                    3:
                        AdviceHeader."Container Type 2" := '40ft High Cube';
                    4:
                        AdviceHeader."Container Type 2" := 'LCL';
                end;
                AdviceHeader.Modify(false);
            until AdviceHeader.Next() = 0;

        if PostedAdviceHeader.FindSet() then
            repeat
                OldOptionValue := PostedAdviceHeader."Container Type";
                case OldOptionValue of
                    0:
                        PostedAdviceHeader."Container Type 2" := '';
                    1:
                        PostedAdviceHeader."Container Type 2" := '20ft Container';
                    2:
                        PostedAdviceHeader."Container Type 2" := '40ft Container';
                    3:
                        PostedAdviceHeader."Container Type 2" := '40ft High Cube';
                    4:
                        PostedAdviceHeader."Container Type 2" := 'LCL';
                end;
                PostedAdviceHeader.Modify(false);
            until PostedAdviceHeader.Next() = 0;

        if TempAdvcInfoBufferMDE.FindSet() then
            repeat
                OldOptionValue := TempAdvcInfoBufferMDE."Container Type";
                case OldOptionValue of
                    0:
                        TempAdvcInfoBufferMDE."Container Type 2" := '';
                    1:
                        TempAdvcInfoBufferMDE."Container Type 2" := '20ft Container';
                    2:
                        TempAdvcInfoBufferMDE."Container Type 2" := '40ft Container';
                    3:
                        TempAdvcInfoBufferMDE."Container Type 2" := '40ft High Cube';
                    4:
                        TempAdvcInfoBufferMDE."Container Type 2" := 'LCL';
                end;
                TempAdvcInfoBufferMDE.Modify(false);
            until TempAdvcInfoBufferMDE.Next() = 0;
    end;
    #endregion ContainerTypeWhseReceiptAdvice

    #region SalesBonusCalculation
    local procedure GetSalesBonusCalculationTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-35440-SalesBonusCalculation-20260423');
    end;

    local procedure UpgradeSalesBonusCalculation()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNSalesBonusItem: Record "BET FN Sales Bonus Item";
    begin
        if not BETFNSalesBonusItem.IsEmpty() then
            if BETFNFashionSetup.Get() then begin
                BETFNFashionSetup."Enable Sales Bonus" := true;
                BETFNFashionSetup.Modify();
            end;
    end;
    #endregion SalesBonusCalculation

    #region CreateWarehouseShipmentStartAt
    local procedure GetUpgradeCreateWhseShipStartAtTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-48866-CreateWhseShipStartAt-20260512');
    end;

    local procedure UpgradeCreateWarehouseShipmentStartAt()
    var
        PickingPrpslBatSetup: Record "BET FN Picking Prpsl Bat Setup";
    begin
        if PickingPrpslBatSetup.FindSet() then
            repeat
                PickingPrpslBatSetup."Create Whse.Ship start at %" := PickingPrpslBatSetup."Create Whse.Ship for till %";
                PickingPrpslBatSetup.Modify(false);
            until PickingPrpslBatSetup.Next() = 0;
    end;
    #endregion CreateWarehouseShipmentStartAt

    #region WarehouseReceiptBookCleanup
    local procedure GetWhseReceiptBookCleanupUpgradeTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('Be-Fashion-37887-WarehouseReceiptBookCleanup-20260710');
    end;

    local procedure UpgradeWhseReceiptBookCleanup()
    var
        ReceiptBook: Record "BET FN Receipt Book";
        Vendor: Record Vendor;
        Customer: Record Customer;
        PurchHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        ModifyRecord: Boolean;
    begin
        if ReceiptBook.FindSet(true) then
            repeat
                ModifyRecord := false;
                if (ReceiptBook."Vendor/Customer No." <> '') and (ReceiptBook."Vendor/Customer Name" = '') then
                    case ReceiptBook."Vendor/Customer" of
                        ReceiptBook."Vendor/Customer"::Vendor:
                            if Vendor.Get(ReceiptBook."Vendor/Customer No.") then begin
                                ReceiptBook."Vendor/Customer Name" := Vendor.Name;
                                ModifyRecord := true;
                            end;
                        ReceiptBook."Vendor/Customer"::Customer:
                            if Customer.Get(ReceiptBook."Vendor/Customer No.") then begin
                                ReceiptBook."Vendor/Customer Name" := Customer.Name;
                                ModifyRecord := true;
                            end;
                    end;

                if (ReceiptBook."Source Type" = 0) and (ReceiptBook."Source Document No." <> '') then
                    case ReceiptBook."Source Document" of
                        ReceiptBook."Source Document"::"Purchase Order":
                            if PurchHeader.Get(PurchHeader."Document Type"::Order, ReceiptBook."Source Document No.") then begin
                                ReceiptBook."Source Type" := Database::"Purchase Line";
                                ReceiptBook."Source Subtype" := PurchHeader."Document Type";
                                ModifyRecord := true;
                            end;
                        ReceiptBook."Source Document"::Advice:
                            begin
                                ReceiptBook."Source Type" := Database::"BET FN Advice Line";
                                ModifyRecord := true;
                            end;
                        ReceiptBook."Source Document"::"Sales Return Order":
                            if SalesHeader.Get(SalesHeader."Document Type"::"Return Order", ReceiptBook."Source Document No.") then begin
                                ReceiptBook."Source Type" := Database::"Sales Line";
                                ReceiptBook."Source Subtype" := SalesHeader."Document Type";
                                ModifyRecord := true;
                            end;
                    end;

                if ModifyRecord then
                    ReceiptBook.Modify(false);
            until ReceiptBook.Next() = 0;
    end;
    #endregion WarehouseReceiptBookCleanup

    #region BillOfLadingNoCode50
    local procedure GetBillOfLadingNoCode50UpgradeTag(): Code[250]
    begin
        // #50581
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-50581-BillOfLadingNoCode50-20261016');
    end;

    local procedure UpgradeBillOfLadingNoCode50()
    var
        AdviceHdr: Record "BET FN Advice Header";
        PostedAdviceHdr: Record "BET FN Posted Advice Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
    begin
#pragma warning disable AL0432
        CopyFields(Database::"BET FN Advice Header", AdviceHdr.FieldNo("Bill of Lading No."), AdviceHdr.FieldNo("Bill of Lading Number"));
        CopyFields(Database::"BET FN Posted Advice Header", PostedAdviceHdr.FieldNo("Bill of Lading No."), PostedAdviceHdr.FieldNo("Bill of Lading Number"));
        CopyFields(Database::"Warehouse Receipt Header", WarehouseReceiptHeader.FieldNo("BET FN Bill Of Freight No"), WarehouseReceiptHeader.FieldNo("BET FN Bill of Lading No."));
        CopyFields(Database::"Posted Whse. Receipt Header", PostedWhseReceiptHeader.FieldNo("BET FN Bill Of Freight No"), PostedWhseReceiptHeader.FieldNo("BET FN Bill of Lading No."));
#pragma warning restore AL0432
    end;
    #endregion BillOfLadingNoCode50

    // Register the new upgrade tag for new companies when they are created.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure UpgradeTag_OnGetPerCompanyUpgradeTags(var PerCompanyUpgradeTags: List of [Code[250]])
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
        PerCompanyUpgradeTags.Add(GetUpdateFashionSetupCheckIdentcardExistingTag());
        PerCompanyUpgradeTags.Add(GetUpdateUseFNProductionHandlingTag());
        PerCompanyUpgradeTags.Add(GetUpdateItemAndColourDescriptionTag());
        PerCompanyUpgradeTags.Add(GetUpdateColourAndItemDescriptionTag());
        PerCompanyUpgradeTags.Add(GetTransferINORDERSLineArchiveTag());
        PerCompanyUpgradeTags.Add(GetRemoveBETFNVendorItemNoFromPurchLineTag());
        PerCompanyUpgradeTags.Add(GetCronusWhseShipmentPostingTag());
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
        PerCompanyUpgradeTags.Add(GetEDIFileEncodingToEnumTag());
        PerCompanyUpgradeTags.Add(GetExportFileLineBreakToEnumTag());
        PerCompanyUpgradeTags.Add(GetOUTDESADVSourceTypeToEnumTag());
        PerCompanyUpgradeTags.Add(GetRecurrenceOptionToEnumTag());
        PerCompanyUpgradeTags.Add(GetOUTINVOICSourceTypeToEnumTag());
        PerCompanyUpgradeTags.Add(GetMessageEntityTypesToEnumTag());
        PerCompanyUpgradeTags.Add(GetEDIPtnrAllocTypeEnumTag());
        PerCompanyUpgradeTags.Add(GetEANToItemReferenceTag());
        PerCompanyUpgradeTags.Add(GetTransferCommissionLineTag());
        PerCompanyUpgradeTags.Add(GetReplaceBuyFromVendorNameFromPostedAdviceTag());
        PerCompanyUpgradeTags.Add(GetUpgradeFNReplenishmentByTag());
        PerCompanyUpgradeTags.Add(GetUpgradeBETFNEmailDocumentEntryTag());
        PerCompanyUpgradeTags.Add(GetReturnTypesToEnumTag());
        PerCompanyUpgradeTags.Add(GetUpgradeBETFNLotTag());
        PerCompanyUpgradeTags.Add(GetUpgradeFreightListHeaderShipToContactTag());
        PerCompanyUpgradeTags.Add(GetOrderCorrSubstItemDescrTag());
        PerCompanyUpgradeTags.Add(GetDefaultIcPostWhseRcptReturnShipmentTag());
        PerCompanyUpgradeTags.Add(GetIdentNosTypeToEnumTag());
        PerCompanyUpgradeTags.Add(GetCopyPrintersBETFNShippingStationsRelRptTag());
        PerCompanyUpgradeTags.Add(GetShippingCostTypeOfCalculationEnumTag());
        PerCompanyUpgradeTags.Add(GetSalesBonusCalculationTag());
        PerCompanyUpgradeTags.Add(GetUpgradeCreateWhseShipStartAtTag());
        PerCompanyUpgradeTags.Add(GetTransferShopClassAssgdToNewTableTag());
        PerCompanyUpgradeTags.Add(GetWhseReceiptBookCleanupUpgradeTag());
        PerCompanyUpgradeTags.Add(GetBillOfLadingNoCode50UpgradeTag());
    end;
}