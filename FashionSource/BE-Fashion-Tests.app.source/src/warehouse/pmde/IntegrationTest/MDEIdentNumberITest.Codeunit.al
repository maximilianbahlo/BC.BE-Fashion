namespace BeTerna.Fashion.Test.Warehouse;

codeunit 92151 MDEIdentNumberITest
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        IdentTrackingScenarioLib: Codeunit MDEIdentTrackingScenario;
        MDEProcessType: Enum "BET FN MDE Process Type";
        FreeTakeReferenceTarget: Option DifferentItem,DifferentVariant,SameSKU;
        InformationScenario: Option UnknownInput,Overlength,EmptyInput,SerialReference,LotReference,PairReference,PairLot,MissingCard,StandardSerial,StandardLot,StandardPair,StandardLedgerSerial,StandardLedgerLot,StandardLedgerPair,BothSwitchesOff,StandardSwitchesOff,RefSwitchOff,IdentSwitchOff,VendorReference,DuplicateReference,AmbiguousReference,LeadingZeros,LocationCollision,OtherLocation,NoLocation,RepeatedLocation,ClosedIdentity,TwoIdentities,FollowScans,InvalidVariant,InvalidCardPair,BinFilters,BinBaseUnits,ProjectValid,ProjectInvalid,ProjectRejected,UnauthorizedLocation,NumericIdentity,SerialGTIN,LotGTIN,PairGTIN,LocationScan,ProjectTrackingInvalid;

    #region Warehouse Receipt Tests

    [Test]
    procedure Receipt_Serial_TransfersToReceiptAndPurchase()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] S1: Receipt scanning retains the mandatory serial card identity.
        // [GIVEN] An unposted receipt with no prefilled target tracking or receiving quantity.
        // [WHEN] Its serial number is scanned through the receipt process.
        // [THEN] Posted warehouse/purchase receipts and actual stock entries retain the scanned variant, tracking and quantity.
        IdentTrackingScenarioLib.VerifyReceiptTracking(true, false, false, false);
    end;

    [Test]
    procedure Receipt_Lot_TransfersToReceiptAndPurchase()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] L1: Receipt scanning retains the group identity and quantity three.
        // [GIVEN] An unposted receipt with no prefilled target tracking or receiving quantity.
        // [WHEN] Its lot number is scanned through the receipt process.
        // [THEN] Posted warehouse/purchase receipts and actual stock entries retain the scanned variant, tracking and quantity.
        IdentTrackingScenarioLib.VerifyReceiptTracking(false, true, false, false);
    end;

    [Test]
    procedure Receipt_SerialLot_TransfersToReceiptAndPurchase()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] SL1: Receipt scanning derives and retains the serial's associated lot.
        // [GIVEN] An unposted receipt with no prefilled target tracking or receiving quantity.
        // [WHEN] Only its serial number is scanned.
        // [THEN] Posted warehouse/purchase receipts and actual stock entries retain the scanned variant, tracking and quantity.
        IdentTrackingScenarioLib.VerifyReceiptTracking(true, true, false, false);
    end;

    [Test]
    procedure Receipt_BrcodeRef_TransfersToReceiptAndPurchase()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] R1: Receipt completion transfers the scanned reference quantity to the real receipt.
        // [GIVEN] An unposted receipt with no prefilled target tracking or receiving quantity.
        // [WHEN] The reference is scanned and scan completion reaches the receipt handoff.
        // [THEN] Posted warehouse/purchase receipts and actual stock entries retain the scanned variant, quantity and no artificial tracking.
        IdentTrackingScenarioLib.VerifyReceiptTracking(false, false, true, false);
    end;

    [Test]
    procedure Receipt_GTIN_TransfersToReceiptAndPurchase()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Receipt scanning retains the existing GTIN process.
        // [GIVEN] An unposted receipt for an untracked Fashion variant with a genuine GTIN.
        // [WHEN] The GTIN is scanned and the receipt is completed and posted.
        // [THEN] Posted warehouse/purchase receipts retain the variant and quantity without artificial tracking.
        IdentTrackingScenarioLib.VerifyReceiptTracking(false, false, false, false);
    end;

    [Test]
    procedure Receipt_Standard_GTIN_TransfersToReceiptAndPurchase()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item GTIN completes the real receipt without a variant.
        // [GIVEN] An untracked Standard item without variants and an unposted receipt.
        // [WHEN] Its GTIN reference is scanned and the receipt is completed and posted.
        // [THEN] Posted receipts and stock retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyReceiptTracking(false, false, false, true);
    end;

    [Test]
    procedure Receipt_Standard_BarcodeRef_TransfersToReceiptAndPurchase()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item barcode reference completes the real receipt.
        // [GIVEN] An untracked Standard item without variants and a Bar Code reference.
        // [WHEN] The barcode reference is scanned and the receipt is completed and posted.
        // [THEN] Posted receipts and stock retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyReceiptTracking(false, false, true, true);
    end;

    #endregion Warehouse Receipt Tests

    #region Put-away Tests

    [Test]
    procedure PutAway_Serial_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] S1: Put-away registers the serial in the destination bin.
        // [GIVEN] Received serial-tracked stock and a target bin.
        // [WHEN] The serial and target bin are scanned.
        // [THEN] The actual journal and registered source/target warehouse entries retain tracking and the full movement quantity.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Put-away from Receipt", true, false, false, false);
    end;

    [Test]
    procedure PutAway_Lot_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] L1: Put-away registers three units of a lot in the destination bin.
        // [GIVEN] Received lot-tracked stock and a target bin.
        // [WHEN] Three lot-plus-bin scan cycles are completed.
        // [THEN] The actual journal and registered source/target warehouse entries retain tracking and the full movement quantity.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Put-away from Receipt", false, true, false, false);
    end;

    [Test]
    procedure PutAway_SerialLot_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] SL1: Put-away registers both tracking numbers together.
        // [GIVEN] Received stock with a serial and its associated lot.
        // [WHEN] The serial and target bin are scanned.
        // [THEN] The actual journal and registered source/target warehouse entries retain tracking and the full movement quantity.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Put-away from Receipt", true, true, false, false);
    end;

    [Test]
    procedure PutAway_BrcodeRef_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] R1: Put-away resolves a reference without forwarding artificial tracking.
        // [GIVEN] Received untracked stock with a maintained reference.
        // [WHEN] Three reference-plus-bin scan cycles are completed.
        // [THEN] The actual journal and registered source/target warehouse entries retain the variant and quantity without artificial tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Put-away from Receipt", false, false, true, false);
    end;

    [Test]
    procedure PutAway_GTIN_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Put-away retains the existing GTIN process.
        // [GIVEN] Received untracked stock with a genuine GTIN and a target bin.
        // [WHEN] Three GTIN-plus-bin scan cycles are completed.
        // [THEN] The journal and registered warehouse entries retain the variant and quantity without tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Put-away from Receipt", false, false, false, false);
    end;

    [Test]
    procedure PutAway_Standard_GTIN_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item GTIN registers put-away without a variant.
        // [GIVEN] Received untracked Standard stock without variants and a GTIN reference.
        // [WHEN] Three GTIN-plus-bin scan cycles are completed.
        // [THEN] The journal and registered stock retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Put-away from Receipt", false, false, false, true);
    end;

    [Test]
    procedure PutAway_Standard_BarcodeRef_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item barcode reference registers put-away without a variant.
        // [GIVEN] Received untracked Standard stock without variants and a Bar Code reference.
        // [WHEN] Three barcode-reference-plus-bin scan cycles are completed.
        // [THEN] The journal and registered stock retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Put-away from Receipt", false, false, true, true);
    end;

    #endregion Put-away Tests

    #region Free Take Tests

    [Test]
    procedure FreeTake_Serial_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] S1: Free take registers a serial-tracked movement.
        // [GIVEN] Received stock and source/target bins.
        // [WHEN] The bins and serial are scanned through Free Take.
        // [THEN] The actual journal and registered source/target warehouse entries retain tracking and the full movement quantity.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Take", true, false, false, false);
    end;

    [Test]
    procedure FreeTake_Lot_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] L1: Free take registers a lot-tracked quantity of three.
        // [GIVEN] Received lot stock and source/target bins.
        // [WHEN] Three complete target-bin, source-bin and lot scan cycles run through Free Take.
        // [THEN] The actual journal and registered source/target warehouse entries retain tracking and the full movement quantity.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Take", false, true, false, false);
    end;

    [Test]
    procedure FreeTake_SerialLot_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] SL1: Free take retains the serial and its derived lot.
        // [GIVEN] Received stock with combined tracking.
        // [WHEN] The bins and serial are scanned through Free Take.
        // [THEN] The actual journal and registered source/target warehouse entries retain tracking and the full movement quantity.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Take", true, true, false, false);
    end;

    [Test]
    procedure FreeTake_BrcodeRef_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] R1: Free take resolves a reference to its real variant.
        // [GIVEN] Untracked received stock and a maintained reference.
        // [WHEN] Three complete target-bin, source-bin and reference scan cycles run through Free Take.
        // [THEN] The actual journal and registered source/target warehouse entries retain the variant and quantity without artificial tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Take", false, false, true, false);
    end;

    [Test]
    procedure FreeTake_GTIN_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Free take retains the existing GTIN process.
        // [GIVEN] Received untracked stock with a genuine GTIN and source/target bins.
        // [WHEN] Three complete target-bin, source-bin and GTIN scan cycles run through Free Take.
        // [THEN] The journal and registered warehouse entries retain the variant and quantity without tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Take", false, false, false, false);
    end;

    [Test]
    procedure FreeTake_Standard_GTIN_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item GTIN registers free take without a variant.
        // [GIVEN] Received untracked Standard stock without variants and a GTIN reference.
        // [WHEN] Three target-bin, source-bin and GTIN scan cycles are completed.
        // [THEN] The journal and registered stock retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Take", false, false, false, true);
    end;

    [Test]
    procedure FreeTake_Standard_BarcodeRef_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item barcode reference registers free take without a variant.
        // [GIVEN] Received untracked Standard stock without variants and a Bar Code reference.
        // [WHEN] Three target-bin, source-bin and barcode reference scan cycles are completed.
        // [THEN] The journal and registered stock retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Take", false, false, true, true);
    end;

    [Test]
    procedure FreeTake_Reference_DifferentItemsAreRejected()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] A reference identifying different items must not move an arbitrary SKU.
        // [GIVEN] Received stock and the same reference assigned to another item.
        // [WHEN] The reference is resolved and scanned, followed by a unique reference.
        // [THEN] Ambiguity changes no persisted data; the unique follow-up registers the correct movement.
        IdentTrackingScenarioLib.VerifyFreeTakeReferenceUniqueness(false, FreeTakeReferenceTarget::DifferentItem);
    end;

    [Test]
    procedure FreeTake_Reference_DifferentVariantsAreRejected()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] A reference identifying different variants must not move an arbitrary SKU.
        // [GIVEN] Received stock and the same reference assigned to another variant of that item.
        // [WHEN] The reference is resolved and scanned, followed by a unique reference.
        // [THEN] Ambiguity changes no persisted data; the unique follow-up registers the correct movement.
        IdentTrackingScenarioLib.VerifyFreeTakeReferenceUniqueness(false, FreeTakeReferenceTarget::DifferentVariant);
    end;

    [Test]
    procedure FreeTake_Reference_DuplicateSameSKUIsAccepted()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Duplicate reference rows for one SKU do not create false ambiguity.
        // [GIVEN] Received stock and two reference rows identifying the same item and variant.
        // [WHEN] The reference is resolved and scanned through Free Take.
        // [THEN] Resolution succeeds without treating the reference as GTIN; the actual movement is registered.
        IdentTrackingScenarioLib.VerifyFreeTakeReferenceUniqueness(false, FreeTakeReferenceTarget::SameSKU);
    end;

    [Test]
    procedure FreeTake_GTIN_DifferentItemsAreRejected()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] A GTIN identifying different items must not move an arbitrary SKU.
        // [GIVEN] Received stock and the same GTIN assigned to another item.
        // [WHEN] The GTIN is resolved and scanned, followed by a unique reference.
        // [THEN] Ambiguity changes no persisted data; the unique follow-up registers the correct movement.
        IdentTrackingScenarioLib.VerifyFreeTakeReferenceUniqueness(true, FreeTakeReferenceTarget::DifferentItem);
    end;

    [Test]
    procedure FreeTake_GTIN_DifferentVariantsAreRejected()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] A GTIN identifying different variants must not move an arbitrary SKU.
        // [GIVEN] Received stock and the same GTIN assigned to another variant of that item.
        // [WHEN] The GTIN is resolved and scanned, followed by a unique reference.
        // [THEN] Ambiguity changes no persisted data; the unique follow-up registers the correct movement.
        IdentTrackingScenarioLib.VerifyFreeTakeReferenceUniqueness(true, FreeTakeReferenceTarget::DifferentVariant);
    end;

    [Test]
    procedure FreeTake_GTIN_DuplicateSameSKUIsAccepted()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Duplicate GTIN rows for one SKU do not create false ambiguity.
        // [GIVEN] Received stock and two GTIN rows identifying the same item and variant.
        // [WHEN] The GTIN is resolved and scanned through Free Take.
        // [THEN] Resolution retains the genuine GTIN; the actual movement is registered.
        IdentTrackingScenarioLib.VerifyFreeTakeReferenceUniqueness(true, FreeTakeReferenceTarget::SameSKU);
    end;

    #endregion Free Take Tests

    #region Free Put-away Tests

    [Test]
    procedure FreePutAway_Serial_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] S1: Free put-away registers a serial-tracked movement.
        // [GIVEN] Received stock and source/target bins.
        // [WHEN] The source, serial and target are scanned through Free Put-away.
        // [THEN] The actual journal and registered source/target warehouse entries retain tracking and the full movement quantity.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Put-away", true, false, false, false);
    end;

    [Test]
    procedure FreePutAway_Lot_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] L1: Free put-away accumulates three units of the same lot.
        // [GIVEN] Received lot stock and source/target bins.
        // [WHEN] Three lot-plus-target cycles are completed.
        // [THEN] The actual journal and registered source/target warehouse entries retain tracking and the full movement quantity.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Put-away", false, true, false, false);
    end;

    [Test]
    procedure FreePutAway_SerialLot_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] SL1: Free put-away retains both tracking numbers.
        // [GIVEN] Received stock with combined tracking.
        // [WHEN] The source, serial and target are scanned through Free Put-away.
        // [THEN] The actual journal and registered source/target warehouse entries retain tracking and the full movement quantity.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Put-away", true, true, false, false);
    end;

    [Test]
    procedure FreePutAway_BrcodeRef_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] R1: Free put-away resolves a reference without persisting it as tracking.
        // [GIVEN] Untracked received stock and a maintained reference.
        // [WHEN] Three reference-plus-target cycles are completed.
        // [THEN] The actual journal and registered source/target warehouse entries retain the variant and quantity without artificial tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Put-away", false, false, true, false);
    end;

    [Test]
    procedure FreePutAway_GTIN_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Free put-away retains the existing GTIN process.
        // [GIVEN] Received untracked stock with a genuine GTIN and source/target bins.
        // [WHEN] The source bin and three GTIN-plus-target cycles are scanned.
        // [THEN] The journal and registered warehouse entries retain the variant and quantity without tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Put-away", false, false, false, false);
    end;

    [Test]
    procedure FreePutAway_Standard_GTIN_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item GTIN registers free put-away without a variant.
        // [GIVEN] Received untracked Standard stock without variants and a GTIN reference.
        // [WHEN] The source bin and three GTIN-plus-target-bin cycles are scanned.
        // [THEN] The journal and registered stock retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Put-away", false, false, false, true);
    end;

    [Test]
    procedure FreePutAway_Standard_BarcodeRef_TransfersToWarehouseJournal()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item barcode reference registers free put-away without a variant.
        // [GIVEN] Received untracked Standard stock without variants and a Bar Code reference.
        // [WHEN] The source bin and three barcode-reference-plus-target-bin cycles are scanned.
        // [THEN] The journal and registered stock retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyWarehouseMovement(MDEProcessType::"Free Put-away", false, false, true, true);
    end;

    #endregion Free Put-away Tests

    #region Single-order Picking Tests

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_Serial_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] S1: Single-order picking retains serial tracking.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] Bin and serial are scanned through single-order picking.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain matching tracking and quantity.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::Picking, true, false, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_Lot_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] L1: Single-order picking retains lot tracking and quantity three.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] Three lot units are scanned through single-order picking.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain matching tracking and quantity.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::Picking, false, true, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_SerialLot_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] SL1: Single-order picking derives and retains the associated lot.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] The serial is scanned through single-order picking.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain matching tracking and quantity.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::Picking, true, true, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_BrcodeRef_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] R1: Single-order picking resolves an alternative reference.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] The reference is scanned through single-order picking.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain the variant and quantity without artificial tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::Picking, false, false, true, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_GTIN_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Single-order picking retains the existing GTIN process.
        // [GIVEN] Untracked stock with a genuine GTIN, real Take/Place lines and a package.
        // [WHEN] Bin and GTIN are scanned per unit through single-order picking.
        // [THEN] Registered Take/Place and package lines retain the variant and quantity without tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::Picking, false, false, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_Standard_GTIN_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item GTIN completes single-order picking without a variant.
        // [GIVEN] Untracked Standard stock without variants and a real released sales-order pick.
        // [WHEN] Bin and GTIN scans complete the picking process.
        // [THEN] Registered activity and package lines retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::Picking, false, false, false, true);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_Standard_BarcodeRef_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item barcode reference completes single-order picking.
        // [GIVEN] Untracked Standard stock without variants, a Bar Code reference and a real pick.
        // [WHEN] Bin and barcode reference scans complete the picking process.
        // [THEN] Registered activity and package lines retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::Picking, false, false, true, true);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_Lot_PostRegistrationFailureRollsBackAndRetries()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Real registered picking, package and source tracking are rolled back together and retried once.
        IdentTrackingScenarioLib.VerifyAdditionalPicking('rollback', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_Transfer_InnerTrackingRollsBackAndRetries()
    begin
        // [FEATURE] [MDE] [Identification] [Transfer] [AB50655]
        // [SCENARIO] Existing incoming transfer tracking forces the inner synchronization branch before a real post-registration fault.
        // [GIVEN] A real transfer warehouse pick and a two-unit incoming assignment for the known lot.
        // [WHEN] A one-unit pick changes incoming tracking through the observed standard page and then fails.
        // [THEN] All package, tracking and warehouse writes roll back; a fresh retry registers exactly once without posting the transfer.
        IdentTrackingScenarioLib.VerifyAdditionalPicking('transfer-rollback', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_Lot_PartialQuantityLeavesCleanRemainder()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] A two-unit lot scan splits real Take/Place lines before tracking and leaves a usable untracked remainder.
        IdentTrackingScenarioLib.VerifyAdditionalPicking('partial-lot', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_SameSKU_SourceLinesStayPaired()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] The same SKU on two sales/shipment lines remains balanced per actual source during registration.
        IdentTrackingScenarioLib.VerifyAdditionalPicking('source-lines', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_Lot_CompatiblePreassignedTrackingRegisters()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Compatible preassigned lot tracking is retained on selected portions and their remainders.
        IdentTrackingScenarioLib.VerifyAdditionalPicking('preassigned', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_Lot_ConflictingPlaceIsNotOverwritten()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Conflicting Place tracking rejects the real scan atomically; correction permits a fresh retry.
        IdentTrackingScenarioLib.VerifyAdditionalPicking('conflicting-place', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_LongReference_BothSwitchesOffRegisters()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] A full fifty-character Fashion reference works with both optional switches off and never pollutes the package.
        IdentTrackingScenarioLib.VerifyAdditionalPicking('long-reference', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure Picking_StandardLongReference_BothSwitchesOffRegisters()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A full fifty-character Standard reference works without a variant or either optional switch.
        IdentTrackingScenarioLib.VerifyAdditionalPicking('long-reference', true);
    end;

    #endregion Single-order Picking Tests

    #region Multi-order Picking Tests

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_Serial_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] S1: Multi-order picking retains serial tracking.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] Bin, serial and container are scanned in that order.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain matching tracking and quantity.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"Multi Picking", true, false, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_Lot_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] L1: Multi-order picking retains the lot and quantity three.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] Three complete bin, lot and container scan cycles run through the actual scan manager.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain matching tracking and quantity.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"Multi Picking", false, true, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_SerialLot_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] SL1: Multi-order picking derives and retains both tracking numbers.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] Serial and container are scanned through multi-order picking.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain matching tracking and quantity.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"Multi Picking", true, true, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_BrcodeRef_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] R1: Multi-order picking resolves an alternative reference.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] Reference and container are scanned through multi-order picking.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain the variant and quantity without artificial tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"Multi Picking", false, false, true, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_GTIN_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Multi-order picking retains the existing GTIN process.
        // [GIVEN] Untracked stock with a genuine GTIN, real Take/Place lines and a picking carriage.
        // [WHEN] Bin, GTIN and container are scanned per unit through multi-order picking.
        // [THEN] Registered Take/Place and package lines retain the variant and quantity without tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"Multi Picking", false, false, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_Standard_GTIN_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item GTIN completes multi-order picking without a variant.
        // [GIVEN] Untracked Standard stock without variants, a real pick and a picking carriage.
        // [WHEN] Bin, GTIN and container scans complete multi-order picking.
        // [THEN] Registered activity and package lines retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"Multi Picking", false, false, false, true);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_Standard_BarcodeRef_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item barcode reference completes multi-order picking.
        // [GIVEN] Untracked Standard stock without variants, a Bar Code reference and a real pick.
        // [WHEN] Bin, barcode reference and container scans complete multi-order picking.
        // [THEN] Registered activity and package lines retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"Multi Picking", false, false, true, true);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_LongReference_BothSwitchesOffRegisters()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] The full fifty-character Fashion reference remains pending until its matching container with both optional switches off.
        IdentTrackingScenarioLib.VerifyAdditionalMultiPicking('long-reference', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_StandardLongReference_BothSwitchesOffRegisters()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] The full fifty-character Standard reference registers after its container without requiring a variant or a short barcode.
        IdentTrackingScenarioLib.VerifyAdditionalMultiPicking('long-reference', true);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_WrongContainer_DiscardsIdentityAndRetries()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] A different real trolley container rejects the pending identity without writes; a fresh item and container scan succeeds.
        IdentTrackingScenarioLib.VerifyAdditionalMultiPicking('wrong-container', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_ChangedQuantity_RequiresFreshIdentity()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Changing quantity between item and container discards the frozen scan; restoring quantity alone cannot reuse it.
        IdentTrackingScenarioLib.VerifyAdditionalMultiPicking('changed-quantity', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_Lot_PostRegistrationFailureRollsBackAndRetries()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Failure after real standard registration rolls back the container scan and permits a fresh item/container cycle exactly once.
        IdentTrackingScenarioLib.VerifyAdditionalMultiPicking('multi-rollback', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure MultiPicking_SameSKU_SourceLinesStayPaired()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] The exact suggested MultiPicking Take line registers only its own source-related Place quantity.
        IdentTrackingScenarioLib.VerifyAdditionalMultiPicking('source-lines', false);
    end;

    #endregion Multi-order Picking Tests

    #region One-item Picking Tests

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_Serial_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] S1: One-item picking retains serial tracking.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] Container, bin and serial are scanned in that order.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain matching tracking and quantity.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"One Item Picking", true, false, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_Lot_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] L1: One-item picking retains lot tracking and quantity three.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] Three lot units are scanned through one-item picking.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain matching tracking and quantity.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"One Item Picking", false, true, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_SerialLot_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] SL1: One-item picking derives and retains the associated lot.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] Only the serial is scanned after container and bin.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain matching tracking and quantity.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"One Item Picking", true, true, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_BrcodeRef_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] R1: One-item picking resolves an alternative reference.
        // [GIVEN] Real stock, untracked Take/Place lines and the required package/container assignment.
        // [WHEN] The reference is scanned after container and bin.
        // [THEN] Picking completes and actual registered Take/Place and package lines retain the variant and quantity without artificial tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"One Item Picking", false, false, true, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_GTIN_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] One-item picking retains the existing GTIN process.
        // [GIVEN] Untracked stock with a genuine GTIN, real Take/Place lines and a single-container carriage.
        // [WHEN] The container, bin and per-unit GTIN are scanned through one-item picking.
        // [THEN] Registered Take/Place and package lines retain the variant and quantity without tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"One Item Picking", false, false, false, false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_Standard_GTIN_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item GTIN completes one-item picking without a variant.
        // [GIVEN] Untracked Standard stock without variants, a real pick and a one-item carriage.
        // [WHEN] Container, bin and GTIN scans complete one-item picking.
        // [THEN] Registered activity and package lines retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"One Item Picking", false, false, false, true);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_Standard_BarcodeRef_TransfersToActivityAndPackage()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item barcode reference completes one-item picking.
        // [GIVEN] Untracked Standard stock without variants, a Bar Code reference and a real pick.
        // [WHEN] Container, bin and barcode reference scans complete one-item picking.
        // [THEN] Registered activity and package lines retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyPicking(MDEProcessType::"One Item Picking", false, false, true, true);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_LongReference_BothSwitchesOffRegisters()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] The full fifty-character Fashion reference registers in the confirmed container with both optional switches off.
        IdentTrackingScenarioLib.VerifyAdditionalOneItemPicking('long-reference', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_StandardLongReference_BothSwitchesOffRegisters()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] The full fifty-character Standard reference registers without requiring a variant or a short barcode.
        IdentTrackingScenarioLib.VerifyAdditionalOneItemPicking('long-reference', true);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_MissingContainer_RejectsBinAndItem()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Bin and item scans cannot replace the initial container confirmation; confirming it permits the real workflow.
        IdentTrackingScenarioLib.VerifyAdditionalOneItemPicking('missing-container', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_WrongContainer_RejectsOtherTrolley()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] A real container on another trolley is rejected without writes; the assigned container permits subsequent item scans.
        IdentTrackingScenarioLib.VerifyAdditionalOneItemPicking('wrong-one-container', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_Lot_PostRegistrationFailureRollsBackAndRetries()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Failure after real standard registration rolls back all writes and discards tracking while retaining the confirmed container for a fresh item retry.
        IdentTrackingScenarioLib.VerifyAdditionalOneItemPicking('one-rollback', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_Lot_PartialQuantityLeavesCleanRemainder()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Partial lot registration leaves an untracked open remainder and retains the once-confirmed container for the remaining quantity.
        IdentTrackingScenarioLib.VerifyAdditionalOneItemPicking('partial-lot', false);
    end;

    [Test]
    [HandlerFunctions('PickingFinishedMessage')]
    procedure OneItemPicking_SameSKU_SourceLinesStayPaired()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Successive scans of the same SKU preserve each selected Take/Place source without reconfirming the container.
        IdentTrackingScenarioLib.VerifyAdditionalOneItemPicking('source-lines', false);
    end;

    #endregion One-item Picking Tests

    #region Warehouse Correction Tests

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Serial_TransfersToCorrectionAndJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] S1: A successful warehouse correction retains serial tracking.
        // [GIVEN] Real serial-tracked stock and correction setup.
        // [WHEN] The serial is scanned and a stock reduction is posted.
        // [THEN] The real correction and journal retain tracking; posting reduces stock and clears the scanned correction buffer.
        IdentTrackingScenarioLib.VerifyCorrection(true, false, false, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Lot_TransfersToCorrectionAndJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] L1: A successful warehouse correction retains lot tracking.
        // [GIVEN] Real lot-tracked stock and correction setup.
        // [WHEN] Three lot units are scanned and a stock reduction is posted.
        // [THEN] The real correction and journal retain tracking; posting reduces stock and clears the scanned correction buffer.
        IdentTrackingScenarioLib.VerifyCorrection(false, true, false, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_SerialLot_TransfersToCorrectionAndJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] SL1: A successful correction retains both tracking numbers.
        // [GIVEN] Real combined-tracking stock and correction setup.
        // [WHEN] Only the serial is scanned and a stock reduction is posted.
        // [THEN] The real correction and journal retain tracking; posting reduces stock and clears the scanned correction buffer.
        IdentTrackingScenarioLib.VerifyCorrection(true, true, false, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_BrcodeRef_TransfersToCorrectionAndJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] R1: A successful correction resolves an alternative reference.
        // [GIVEN] Untracked stock, reference and correction setup.
        // [WHEN] The reference is scanned and a stock reduction is posted.
        // [THEN] The real correction posts the correct variant and quantity without artificial tracking, and clears its scan buffer.
        IdentTrackingScenarioLib.VerifyCorrection(false, false, true, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_GTIN_TransfersToCorrectionAndJournal()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Correction retains the existing GTIN scan through posting.
        // [GIVEN] Untracked stock with a genuine GTIN and valid correction posting setup.
        // [WHEN] The GTIN is scanned per unit and the actual correction is completed and posted.
        // [THEN] Correction, journal and posted entries retain the variant and quantity without tracking.
        IdentTrackingScenarioLib.VerifyCorrection(false, false, false, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Standard_GTIN_TransfersToCorrectionAndJournal()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item GTIN completes the real correction including posting.
        // [GIVEN] Untracked Standard stock without variants and a GTIN reference.
        // [WHEN] The GTIN is scanned and the actual correction completion is called.
        // [THEN] Posted correction and item entries retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyCorrection(false, false, false, true);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Standard_BarcodeRef_TransfersToCorrectionAndJournal()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item barcode reference completes the real correction including posting.
        // [GIVEN] Untracked Standard stock without variants and a Bar Code reference.
        // [WHEN] The barcode reference is scanned and the actual correction completion is called.
        // [THEN] Posted correction and item entries retain the item and quantity without variants or tracking.
        IdentTrackingScenarioLib.VerifyCorrection(false, false, true, true);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Serial_MultipleIdentitiesAndUntrackedLine()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Two serials of one variant and a subsequent untracked scan post together.
        // [GIVEN] Two real serial identities of one item/variant/location and untracked stock.
        // [WHEN] Both serials and the untracked GTIN are scanned and the complete correction is posted.
        // [THEN] One posted document and its item entries retain three separate lines without tracking leakage.
        IdentTrackingScenarioLib.VerifyCorrectionLines(true, false, false, true, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Lot_MultipleIdentitiesAndUntrackedLine()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Two lots of one variant aggregate separately and post with an untracked line.
        // [GIVEN] Two real lots of three units each and one unit of untracked stock in the same location.
        // [WHEN] All seven units are scanned and the complete correction is posted.
        // [THEN] One posted document and its item entries retain each lot quantity and blank tracking on the untracked line.
        IdentTrackingScenarioLib.VerifyCorrectionLines(false, true, false, true, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_SerialLot_MultipleIdentitiesAndUntrackedLine()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Two serial/lot pairs post independently before an untracked line.
        // [GIVEN] Two real combined-tracking identities of one variant and untracked stock.
        // [WHEN] The two serials and untracked GTIN are scanned and the complete correction is posted.
        // [THEN] Posted correction lines and item entries retain both exact pairs without leaking tracking.
        IdentTrackingScenarioLib.VerifyCorrectionLines(true, true, false, true, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Lot_FailureAfterFirstPostingRollsBackAndRetries()
    begin
        // [FEATURE] [MDE] [Identification] [Rollback] [AB50655]
        // [SCENARIO] A late posting failure rolls back the complete multi-line lot correction.
        // [GIVEN] Two real lots, untracked stock and their actual correction scans.
        // [WHEN] The second tracked line fails after the first created real item entries, then the same scans are retried.
        // [THEN] Persisted data and temporary input are unchanged after failure; retry posts all lines exactly once.
        IdentTrackingScenarioLib.VerifyCorrectionLines(false, true, false, true, true);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_SerialLot_FailureAfterFirstPostingRollsBackAndRetries()
    begin
        // [FEATURE] [MDE] [Identification] [Rollback] [AB50655]
        // [SCENARIO] A late posting failure rolls back the complete combined-tracking correction.
        // [GIVEN] Two real serial/lot pairs, untracked stock and their actual correction scans.
        // [WHEN] The second tracked line fails after the first created real item entries, then the same scans are retried.
        // [THEN] Entries, reservations, cards and correction documents roll back; retained scans post exactly once on retry.
        IdentTrackingScenarioLib.VerifyCorrectionLines(true, true, false, true, true);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Directed_Serial_PositiveRegistersScannedBin()
    begin
        // [FEATURE] [MDE] [Identification] [DirectedWarehouse] [AB50655]
        // [SCENARIO] Directed positive correction registers two serials and untracked stock.
        // [GIVEN] Known serial cards from real stock, an empty directed target bin and actual correction scans.
        // [WHEN] The scanned correction is completed as a positive warehouse adjustment.
        // [THEN] Correctly signed bin/adjustment-bin entries retain each identity without automatic item posting.
        IdentTrackingScenarioLib.VerifyCorrectionLines(true, false, true, false, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Directed_Serial_NegativeRegistersScannedBin()
    begin
        // [FEATURE] [MDE] [Identification] [DirectedWarehouse] [AB50655]
        // [SCENARIO] Directed negative correction registers two serials and untracked stock.
        // [GIVEN] Known serial cards, directed bin stock and actual correction scans.
        // [WHEN] The scanned correction is completed as a negative warehouse adjustment.
        // [THEN] The scanned bin decreases and the adjustment bin increases per identity without item posting.
        IdentTrackingScenarioLib.VerifyCorrectionLines(true, false, true, true, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Directed_Lot_PositiveRegistersScannedBin()
    begin
        // [FEATURE] [MDE] [Identification] [DirectedWarehouse] [AB50655]
        // [SCENARIO] Directed positive correction retains separate aggregated lot quantities.
        // [GIVEN] Two known lots from real stock, an empty directed target bin and an untracked scan.
        // [WHEN] The scanned correction is completed as a positive warehouse adjustment.
        // [THEN] Warehouse entries register exact lot quantities in the correct bins without item posting.
        IdentTrackingScenarioLib.VerifyCorrectionLines(false, true, true, false, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Directed_Lot_NegativeRegistersScannedBin()
    begin
        // [FEATURE] [MDE] [Identification] [DirectedWarehouse] [AB50655]
        // [SCENARIO] Directed negative correction retains separate aggregated lot quantities.
        // [GIVEN] Two known lots of three units each, directed stock and an untracked scan.
        // [WHEN] The scanned correction is completed as a negative warehouse adjustment.
        // [THEN] Warehouse entries reduce exact lot quantities in the scanned bin without item posting.
        IdentTrackingScenarioLib.VerifyCorrectionLines(false, true, true, true, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Directed_SerialLot_PositiveRegistersScannedBin()
    begin
        // [FEATURE] [MDE] [Identification] [DirectedWarehouse] [AB50655]
        // [SCENARIO] Directed positive correction retains two complete serial/lot pairs.
        // [GIVEN] Two known pairs from real stock, an empty directed target bin and an untracked scan.
        // [WHEN] The scanned correction is completed as a positive warehouse adjustment.
        // [THEN] Both bins receive opposite signed quantities with exact pairs and no additional item entries.
        IdentTrackingScenarioLib.VerifyCorrectionLines(true, true, true, false, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Directed_SerialLot_NegativeRegistersScannedBin()
    begin
        // [FEATURE] [MDE] [Identification] [DirectedWarehouse] [AB50655]
        // [SCENARIO] Directed negative correction retains two complete serial/lot pairs.
        // [GIVEN] Two known pairs, directed bin stock and an untracked scan.
        // [WHEN] The scanned correction is completed as a negative warehouse adjustment.
        // [THEN] Both bins receive opposite signed quantities with exact pairs and no additional item entries.
        IdentTrackingScenarioLib.VerifyCorrectionLines(true, true, true, true, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmCorrection')]
    procedure Correction_Directed_FailureAfterFirstRegistrationRollsBackAndRetries()
    begin
        // [FEATURE] [MDE] [Identification] [DirectedWarehouse] [Rollback] [AB50655]
        // [SCENARIO] A late directed registration failure rolls back every warehouse correction line.
        // [GIVEN] Two known serial/lot pairs, directed bin stock and an untracked scan.
        // [WHEN] The second tracked line fails after real warehouse entries exist for the first, then the scans are retried.
        // [THEN] Warehouse data and original input remain unchanged after failure; retry registers each quantity once without item posting.
        IdentTrackingScenarioLib.VerifyCorrectionLines(true, true, true, true, true);
    end;

    #endregion Warehouse Correction Tests

    #region Information Tests

    [Test]
    procedure Information_Serial_ResolvesVariantWithoutWrites()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] S1: Information classifier/backend coverage; the private Control Add-in page path remains untested.
        // [GIVEN] Real serial stock and its mandatory identification card.
        // [WHEN] The SKU information backend resolves the serial.
        // [THEN] Item, variant and Fashion attributes are correct; persisted data is unchanged.
        IdentTrackingScenarioLib.VerifyInformation(true, false, false, false);
    end;

    [Test]
    procedure Information_Lot_ResolvesVariantWithoutWrites()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] L1: Information classifier/backend coverage; the private Control Add-in page path remains untested.
        // [GIVEN] Real lot stock and its mandatory identification card.
        // [WHEN] The SKU information backend resolves the lot.
        // [THEN] Item, variant and Fashion attributes are correct; persisted data is unchanged.
        IdentTrackingScenarioLib.VerifyInformation(false, true, false, false);
    end;

    [Test]
    procedure Information_SerialLot_ResolvesVariantWithoutWrites()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] SL1: Information classifier/backend coverage; the private Control Add-in page path remains untested.
        // [GIVEN] Real combined-tracking stock and its mandatory card.
        // [WHEN] The SKU information backend resolves the serial.
        // [THEN] The correct variant is returned and both tracked stock identities remain unchanged.
        IdentTrackingScenarioLib.VerifyInformation(true, true, false, false);
    end;

    [Test]
    procedure Information_BrcodeRef_ResolvesVariantWithoutWrites()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] R1: Information classifier/backend coverage; the private Control Add-in page path remains untested.
        // [GIVEN] Untracked stock and an enabled maintained reference.
        // [WHEN] The SKU information backend resolves the reference.
        // [THEN] The correct Fashion variant is returned without creating business documents.
        IdentTrackingScenarioLib.VerifyInformation(false, false, true, false);
    end;

    [Test]
    procedure Information_GTIN_ResolvesVariantWithoutWrites()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] SKU information retains the existing GTIN resolution without writes.
        // [GIVEN] Untracked stock with a genuine GTIN for a Fashion variant.
        // [WHEN] The information classifier and resolver process the GTIN.
        // [THEN] The correct variant and stock are returned without persisted changes.
        IdentTrackingScenarioLib.VerifyInformation(false, false, false, false);
    end;

    [Test]
    procedure Information_Standard_GTIN_ResolvesItemWithoutWrites()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item GTIN resolves information without a variant or writes.
        // [GIVEN] Untracked Standard stock without variants and a GTIN reference.
        // [WHEN] The information classifier and resolver process the GTIN.
        // [THEN] The item and stock are resolved without variants, tracking or persisted changes.
        IdentTrackingScenarioLib.VerifyInformation(false, false, false, true);
    end;

    [Test]
    procedure Information_Standard_BarcodeRef_ResolvesItemWithoutWrites()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item barcode reference resolves information without writes.
        // [GIVEN] Untracked Standard stock without variants and a Bar Code reference.
        // [WHEN] The information classifier and resolver process the barcode reference.
        // [THEN] The item and stock are resolved without variants, tracking or persisted changes.
        IdentTrackingScenarioLib.VerifyInformation(false, false, true, true);
    end;

    [Test]
    procedure Information_Unknown_ClearsStateWithoutWrites()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] An unknown identity cannot become information or write business data.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::UnknownInput);
    end;

    [Test]
    procedure Information_Overlength_RejectsWithoutTruncation()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A 51-character scan is rejected without prefix resolution.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::Overlength);
    end;

    [Test]
    procedure Information_Empty_RejectsWithoutWrites()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Empty input provides an error and leaves no previous identity.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::EmptyInput);
    end;

    [Test]
    procedure Information_Serial_RejectsReferenceInsteadOfIdentity()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A tracked serial item requires its serial scan instead of a reference.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::SerialReference);
    end;

    [Test]
    procedure Information_Lot_RejectsReferenceInsteadOfIdentity()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A tracked lot item requires its lot scan instead of a reference.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::LotReference);
    end;

    [Test]
    procedure Information_SerialLot_RejectsReferenceInsteadOfSerial()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Combined tracking cannot be bypassed with an item reference.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::PairReference);
    end;

    [Test]
    procedure Information_SerialLot_RejectsLotOnlyScan()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Combined tracking requires a serial rather than a group identity.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::PairLot);
    end;

    [Test]
    procedure Information_MissingFashionCard_RejectsLedgerFallback()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Existing stock cannot replace a missing mandatory Fashion card.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::MissingCard);
    end;

    [Test]
    procedure Information_Standard_Serial_WithoutVariant()
    begin
        // [FEATURE] [MDE] [Information] [Standard] [AB50655]
        // [SCENARIO] Standard serial tracking resolves without a fabricated variant.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::StandardSerial);
    end;

    [Test]
    procedure Information_Standard_Lot_WithoutVariant()
    begin
        // [FEATURE] [MDE] [Information] [Standard] [AB50655]
        // [SCENARIO] Standard lot tracking resolves without a fabricated variant.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::StandardLot);
    end;

    [Test]
    procedure Information_Standard_SerialLot_WithoutVariant()
    begin
        // [FEATURE] [MDE] [Information] [Standard] [AB50655]
        // [SCENARIO] Standard combined tracking retains both identities without variants.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::StandardPair);
    end;

    [Test]
    procedure Information_Standard_Serial_ResolvesLedgerWithoutCard()
    begin
        // [FEATURE] [MDE] [Information] [Standard] [AB50655]
        // [SCENARIO] Existing standard serial stock resolves read-only without Fashion identification.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::StandardLedgerSerial);
    end;

    [Test]
    procedure Information_Standard_Lot_ResolvesLedgerWithoutCard()
    begin
        // [FEATURE] [MDE] [Information] [Standard] [AB50655]
        // [SCENARIO] Existing standard lot stock resolves read-only without a mandatory Fashion card.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::StandardLedgerLot);
    end;

    [Test]
    procedure Information_Standard_SerialLot_ResolvesLedgerWithoutCard()
    begin
        // [FEATURE] [MDE] [Information] [Standard] [AB50655]
        // [SCENARIO] The existing standard ledger supplies the complete serial and lot pair.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::StandardLedgerPair);
    end;

    [Test]
    procedure Information_Reference_BothSwitchesOff_RemainsAvailable()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Fashion references remain available with both scan switches disabled.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::BothSwitchesOff);
    end;

    [Test]
    procedure Information_StandardReference_BothSwitchesOff_RemainsAvailable()
    begin
        // [FEATURE] [MDE] [Information] [Standard] [AB50655]
        // [SCENARIO] Standard references retain their variant-free path with both switches disabled.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::StandardSwitchesOff);
    end;

    [Test]
    procedure Information_Reference_RefSwitchOff_RemainsAvailable()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] The reference switch does not disable information references.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::RefSwitchOff);
    end;

    [Test]
    procedure Information_IdentSwitchOff_DoesNotResolveTracking()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Disabling the identity switch stops the additional identity lookup path.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::IdentSwitchOff);
    end;

    [Test]
    procedure Information_VendorReference_ResolvesWithoutBarcodeType()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A maintained vendor reference remains valid without a barcode-type row.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::VendorReference);
    end;

    [Test]
    procedure Information_DuplicateReference_SameTargetIsAccepted()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Multiple reference rows for one SKU are not a false ambiguity.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::DuplicateReference);
    end;

    [Test]
    procedure Information_AmbiguousReference_DifferentTargetsAreRejected()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Different reference targets are rejected without selecting the first row.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::AmbiguousReference);
    end;

    [Test]
    procedure Information_Reference_PreservesLeadingZerosAndAll50Characters()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A complete 50-character reference preserves leading zeros in page state.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::LeadingZeros);
    end;

    [Test]
    procedure Information_ItemLocationCollision_RequiresExplicitSelection()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] An item and permitted location collision cannot silently switch context.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::LocationCollision);
    end;

    [Test]
    procedure Information_OtherLocation_ShowsZeroWithoutLosingIdentity()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A known identity remains resolvable with zero stock at the selected location.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::OtherLocation);
    end;

    [Test]
    procedure Information_NoLocation_ShowsAllLocations()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] No chosen location removes rather than blanks the location filter.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::NoLocation);
    end;

    [Test]
    procedure Information_RepeatedLocationSelection_ClearsIdentity()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Explicit selection of the same location clears the previous information result.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::RepeatedLocation);
    end;

    [Test]
    procedure Information_ClosedSerial_ShowsZeroWithoutConsumingStock()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A closed known serial remains displayable with zero SKU balance.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::ClosedIdentity);
    end;

    [Test]
    procedure Information_TwoSerials_ShowsSKUInsteadOfSerialBalance()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Information shows both serial quantities in the exact SKU inventory.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::TwoIdentities);
    end;

    [Test]
    procedure Information_FollowScans_ClearTrackingAndRecoverAfterError()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Serial, lot, standard, error and retry each use only the current identity.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::FollowScans);
    end;

    [Test]
    procedure Information_InvalidCardVariant_IsRejected()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A card with a missing variant cannot become a successful scan.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::InvalidVariant);
    end;

    [Test]
    procedure Information_InvalidCardPair_IsRejected()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A serial card missing its mandatory lot is rejected.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::InvalidCardPair);
    end;

    [Test]
    [HandlerFunctions('InformationPageHandler,InformationBinsHandler')]
    procedure Information_Bins_ActualActionRestrictsItemAndLocation()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] The real information action opens the exact standard SKU and location.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::BinFilters);
    end;

    [Test]
    [HandlerFunctions('InformationPageHandler,InformationBinsHandler')]
    procedure Information_Bins_ActualPageShowsBaseUnitOutboundBalance()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Real warehouse and transfer outbound quantities are deducted in base units.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::BinBaseUnits);
    end;

    [Test]
    procedure Information_Project_ReadOnlyHookReceivesCompleteContext()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] The actual extension event receives all 50 characters and read-only context.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::ProjectValid);
    end;

    [Test]
    procedure Information_Project_InvalidSuccessfulResultIsRejected()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A subscriber success flag cannot bypass identity validation.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::ProjectInvalid);
    end;

    [Test]
    procedure Information_Project_ExplicitRejectionRemainsFailure()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] An explicit read-only project rejection retains a meaningful error.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::ProjectRejected);
    end;

    [Test]
    procedure Information_UnauthorizedLocation_DoesNotSwitchContext()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] An unassigned location cannot silently replace the user's current location.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::UnauthorizedLocation);
    end;

    [Test]
    procedure Information_NumericSerial_IsNotInterpretedAsQuantity()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A short numeric serial resolves to the article instead of quantity input.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::NumericIdentity);
    end;

    [ModalPageHandler]
    procedure InformationPageHandler(var InformationPage: TestPage "BET FN MDE SKU Information")
    begin
        IdentTrackingScenarioLib.AssertInformationPage(InformationPage);
    end;

    [Test]
    procedure Information_Serial_RejectsGTINInsteadOfIdentity()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] GTIN cannot bypass required serial tracking.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::SerialGTIN);
    end;

    [Test]
    procedure Information_Lot_RejectsGTINInsteadOfIdentity()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] GTIN cannot bypass required lot tracking.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::LotGTIN);
    end;

    [Test]
    procedure Information_SerialLot_RejectsGTINInsteadOfIdentity()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] GTIN cannot bypass the required serial and lot pair.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::PairGTIN);
    end;

    [Test]
    procedure Information_LocationScan_ClearsPreviousItem()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] Scanning another permitted location adopts the context and clears the previous article.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::LocationScan);
    end;

    [Test]
    procedure Information_Project_RejectsUnpostedTrackingIdentity()
    begin
        // [FEATURE] [MDE] [Information] [AB50655]
        // [SCENARIO] A project success flag cannot invent a serial for a standard tracked article.
        IdentTrackingScenarioLib.VerifyInformationRegression(InformationScenario::ProjectTrackingInvalid);
    end;

    [ModalPageHandler]
    procedure InformationBinsHandler(var BinContents: TestPage "BET FN MDE Bin Contents")
    begin
        IdentTrackingScenarioLib.AssertInformationBins(BinContents);
    end;

    #endregion Information Tests

    #region Inventory Tests

    [Test]
    procedure Inventory_Serial_WithIdentCard_TransfersToRecording()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] S1: A serial number with an identification card reaches the inventory recording with quantity one.
        // [GIVEN] Serial-tracked stock and its identification card.
        // [WHEN] The serial number is scanned through inventory processing.
        // [THEN] The variant and serial number reach both the scan buffer and the recording.
        IdentTrackingScenarioLib.VerifyInventoryTracking(true, false, false, false);
    end;

    [Test]
    procedure Inventory_Lot_WithIdentCard_TransfersToRecording()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] L1: A lot with an identification card reaches the inventory recording with quantity three.
        // [GIVEN] Lot-tracked stock and its group identification card.
        // [WHEN] Three units of the lot are scanned through inventory processing.
        // [THEN] Both the scan buffer and recording contain the lot and quantity three.
        IdentTrackingScenarioLib.VerifyInventoryTracking(false, true, false, false);
    end;

    [Test]
    procedure Inventory_SerialLot_WithIdentCard_TransfersBothToRecording()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] SL1: Scanning a single identification card derives its Main Ident No. as the lot.
        // [GIVEN] Combined serial and lot tracking with a single identification card.
        // [WHEN] Only the serial number is scanned through inventory processing.
        // [THEN] The recording contains the serial number and its associated lot on the same line.
        IdentTrackingScenarioLib.VerifyInventoryTracking(true, true, false, false);
    end;

    [Test]
    procedure Inventory_BrcodeRef_ResolvesVariantWithoutTracking()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] R1: A barcode reference resolves a Fashion variant without forwarding the reference to the recording.
        // [GIVEN] An untracked Fashion item with an enabled alternative reference.
        // [WHEN] The reference is scanned through inventory processing.
        // [THEN] The variant reaches the recording without reference or tracking identity.
        IdentTrackingScenarioLib.VerifyInventoryReference(true, true, false);
    end;

    [Test]
    procedure Inventory_Standard_BarcodeRef_ResolvesItemWithoutVariant()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] A Standard item reference works without any Item Variant record.
        // [GIVEN] An untracked Standard item without a variant and an enabled reference.
        // [WHEN] The reference is scanned through inventory processing.
        // [THEN] The item reaches the recording with no invented variant or tracking identity.
        IdentTrackingScenarioLib.VerifyInventoryReference(false, true, false);
    end;

    [Test]
    procedure Inventory_DisabledOptionalBranches_PreservesGTIN()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Disabling both optional branches preserves the existing GTIN recording integration.
        // [GIVEN] An untracked Fashion variant and its GTIN with both optional branches disabled.
        // [WHEN] The regular GTIN is scanned against an actual inventory recording.
        // [THEN] Item, variant, quantity and GTIN reach the recording without artificial tracking.
        IdentTrackingScenarioLib.VerifyGTINRecording(true);
    end;

    [Test]
    procedure Inventory_GTIN_TransfersToRecording()
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] Inventory retains genuine GTIN scanning with the optional recognition branches enabled.
        // [GIVEN] An untracked Fashion variant with a genuine GTIN and a real inventory recording.
        // [WHEN] The GTIN is scanned and the recording is finished.
        // [THEN] Item, variant, quantity and GTIN reach the recording without artificial tracking.
        IdentTrackingScenarioLib.VerifyGTINRecording(false);
    end;

    [Test]
    procedure Inventory_Standard_GTIN_TransfersToRecording()
    begin
        // [FEATURE] [MDE] [Identification] [Standard] [AB50655]
        // [SCENARIO] A Standard item GTIN reaches a real finished inventory recording.
        // [GIVEN] An untracked Standard item without variants, a GTIN reference and a recording.
        // [WHEN] The GTIN is scanned and the actual recording is finished.
        // [THEN] Item, quantity and GTIN reach the recording without variants or tracking.
        IdentTrackingScenarioLib.VerifyInventoryReference(false, false, false);
    end;

    [Test]
    procedure Inventory_Serial_CancelRecountAndQuantity()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] A serial recording supports cancellation, recounting and valid zero/one quantities.
        // [GIVEN] Posted serial stock and a real inventory recording.
        // [WHEN] The identity is counted, cancelled, recounted and assigned valid quantities.
        // [THEN] The finished recording retains the serial and quantity one.
        IdentTrackingScenarioLib.VerifyInventoryTracking(true, false, false, true);
    end;

    [Test]
    procedure Inventory_Lot_CancelRecountAndQuantity()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] A lot recording preserves its accumulated quantity through cancellation and recounting.
        // [GIVEN] Posted lot stock and a real inventory recording.
        // [WHEN] Three scans are followed by cancellation, recounting and a quantity change.
        // [THEN] The finished recording retains the lot and quantity three.
        IdentTrackingScenarioLib.VerifyInventoryTracking(false, true, false, true);
    end;

    [Test]
    procedure Inventory_SerialLot_CancelRecountAndQuantity()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] Cancellation and recounting preserve both serial and associated lot on the recording.
        // [GIVEN] Posted combined tracking and a real inventory recording.
        // [WHEN] The serial is counted, cancelled and recounted.
        // [THEN] The finished recording retains both identities on one line.
        IdentTrackingScenarioLib.VerifyInventoryTracking(true, true, false, true);
    end;

    [Test]
    procedure Inventory_Bin_Serial_RegistersCountedIdentity()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] A real whole-bin inventory registers the counted serial after cancellation and recounting.
        // [GIVEN] A directed bin with real registered serial stock.
        // [WHEN] The serial is counted and cancelled, then the actual bin inventory is registered.
        // [THEN] Warehouse entries retain the serial and the counted balance.
        IdentTrackingScenarioLib.VerifyInventoryTracking(true, false, true, true);
    end;

    [Test]
    procedure Inventory_Bin_Lot_RegistersCountedIdentity()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] A real whole-bin inventory registers the counted lot quantity through the warehouse journal.
        // [GIVEN] A directed bin with real registered lot stock.
        // [WHEN] Lot scans and quantity changes are followed by actual registration.
        // [THEN] Warehouse entries retain the lot and the counted balance.
        IdentTrackingScenarioLib.VerifyInventoryTracking(false, true, true, true);
    end;

    [Test]
    procedure Inventory_Bin_SerialLot_RegistersBothIdentities()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] A real whole-bin inventory retains serial and associated lot on its registered warehouse entries.
        // [GIVEN] A directed bin with real registered combined tracking.
        // [WHEN] Counting and cancellation are followed by actual registration.
        // [THEN] Warehouse entries retain both tracking fields and the counted balance.
        IdentTrackingScenarioLib.VerifyInventoryTracking(true, true, true, true);
    end;

    [Test]
    procedure Inventory_Bin_BarcodeReference_WithoutSwitches()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] A complete Fashion barcode reference counts in a bin independently of both switches.
        // [GIVEN] A Fashion reference of fifty characters and disabled scan switches.
        // [WHEN] The complete reference is scanned through bin inventory.
        // [THEN] The count contains the complete Fashion identity without a fabricated GTIN.
        IdentTrackingScenarioLib.VerifyInventoryReference(true, true, true);
    end;

    [Test]
    procedure Inventory_Bin_StandardReference_WithoutVariant()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] A complete Standard barcode reference counts in a bin without inventing a variant.
        // [GIVEN] A Standard reference of fifty characters and no variants.
        // [WHEN] The complete reference is scanned through bin inventory.
        // [THEN] The count retains the item without a variant or tracking.
        IdentTrackingScenarioLib.VerifyInventoryReference(false, true, true);
    end;

    [Test]
    procedure Inventory_Bin_GTIN_RetainsFashionVariant()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] A genuine GTIN retains the complete Fashion identity in the bin count.
        // [GIVEN] A Fashion variant with a genuine GTIN and disabled scan switches.
        // [WHEN] The GTIN is scanned through bin inventory.
        // [THEN] The count retains GTIN, variant and Fashion attributes.
        IdentTrackingScenarioLib.VerifyInventoryReference(true, false, true);
    end;

    [Test]
    procedure Inventory_Bin_StandardGTIN_WithoutVariant()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] A genuine Standard GTIN counts in a bin without a variant.
        // [GIVEN] A Standard item with a genuine GTIN and no variants.
        // [WHEN] The GTIN is scanned through bin inventory.
        // [THEN] The count retains the genuine GTIN without a fabricated variant.
        IdentTrackingScenarioLib.VerifyInventoryReference(false, false, true);
    end;

    [Test]
    procedure Inventory_Project_FullContextReachesRecording()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] A project mapping receives all context and finishes its validated result on the actual recording.
        // [GIVEN] An unknown fifty-character reference and a project mapping to an existing Standard item.
        // [WHEN] The project result is counted and the real recording is finished.
        // [THEN] Context, order linkage and quantity are preserved and a new recording resets identity.
        IdentTrackingScenarioLib.VerifyInventoryProject();
    end;

    [Test]
    procedure Inventory_FollowScans_SeparateSerialsAndReset()
    begin
        // [FEATURE] [MDE] [Inventory] [AB50655]
        // [SCENARIO] Distinct serials remain separate and a subsequent Standard reference clears the previous tracking identity.
        // [GIVEN] Two posted serials, two posted lots and an untracked Standard reference.
        // [WHEN] All identities are scanned consecutively and the bin is selected again.
        // [THEN] Count lines remain separate and the displayed identity is reset without deleting counts.
        IdentTrackingScenarioLib.VerifyInventoryFollowScans();
    end;

    #endregion Inventory Tests

    [MessageHandler]
    procedure PickingFinishedMessage(Message: Text[1024])
    var
        PickingFinishedMsg: Label 'Picking finished', Locked = true;
    begin
        Assert.AreEqual(PickingFinishedMsg, Message, 'Picking completion must report the expected completion message.');
    end;

    [ConfirmHandler]
    procedure ConfirmCorrection(Question: Text[1024]; var Reply: Boolean)
    begin
        Assert.AreNotEqual('', Question, 'Correction confirmation must identify the actual process or document.');
        Reply := true;
    end;
}