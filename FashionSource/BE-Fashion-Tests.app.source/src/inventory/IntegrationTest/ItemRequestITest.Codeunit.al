namespace BeTerna.Fashion.Test.Inventory;

using System.Threading;
using Microsoft.Sales.Pricing;
using Microsoft.Inventory.Transfer;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Test.Sales;
using BeTerna.Fashion.Test.Warehouse;
using Microsoft.Pricing.Calculation;
using System.TestLibraries.Utilities;
//[FEATURE] [item-request]
codeunit 92032 "Item Request ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        ItemRequest: Codeunit "ItemRequestScenario";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        StrMenuHandlerChoice: Integer;
        IsInitialized: Boolean;
        ItemRequestSetupRead: Boolean;
        IsCreated: Boolean;

    [Test]
    procedure CreateItemRequest()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestStatus: Enum "BET FN Item Request Status";

    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Create item request with fashion data.
        Initialize();

        // [WHEN] Create Item Request.
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [THEN] Verify Item Request created.
        ItemRequest.VerifyItemRequestFields(BETFNItemRequestHeader, BETFNItemRequestStatus::Open);
    end;

    [Test]
    procedure ItemRequestScanUpdatesDisplayAndCancelsLine()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        TempScanDocumentBuffer: Record "BET FN Scan Document Buffer";
        Assert: Codeunit Assert;
        BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
        MDEItemFactory: Codeunit MDEItemFactory;
        ItemRequestCreated: Boolean;
        Barcode: Code[20];
        OriginalTotalQuantity: Decimal;
    begin
        Initialize();
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, ItemRequestCreated);
        Barcode := MDEItemFactory.CreateItemWithVariantAndGTIN(Item, ItemVariant);

        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestLine.SetRange(Type, BETFNItemRequestLine.Type::Item);
        BETFNItemRequestLine.CalcSums(Quantity);
        OriginalTotalQuantity := BETFNItemRequestLine.Quantity;

        TempScanDocumentBuffer."Scan Input" := Barcode;
        TempScanDocumentBuffer.Barcode := Barcode;
        BETFNItemRequestMgt.ProcessItemRequestScan(BETFNItemRequestHeader, TempScanDocumentBuffer);
        BETFNItemRequestMgt.GetLastScanInformation(BETFNItemRequestHeader, Barcode, TempScanDocumentBuffer);

        BETFNItemRequestHeader.TestField("Item No.", Item."No.");
        BETFNItemRequestHeader.TestField(Size, ItemVariant."BET FN Size");
        BETFNItemRequestHeader.TestField(Colour, ItemVariant."BET FN Colour");
        TempScanDocumentBuffer.TestField("Last Item No.", Item."No.");
        TempScanDocumentBuffer.TestField("Last Barcode", Barcode);
        TempScanDocumentBuffer.TestField("Last Variant Quantity", 1);
        TempScanDocumentBuffer.TestField("Total Quantity", OriginalTotalQuantity + 1);

        BETFNItemRequestLine.SetRange("Item No.", Item."No.");
        BETFNItemRequestLine.SetRange("Variant Code", ItemVariant.Code);
        Assert.IsTrue(BETFNItemRequestLine.FindFirst(), 'The scan must create a line for the selected variant.');
        BETFNItemRequestLine.TestField(Quantity, 1);

        TempScanDocumentBuffer.Barcode := Barcode;
        TempScanDocumentBuffer.Cancel := true;
        BETFNItemRequestMgt.ProcessItemRequestScan(BETFNItemRequestHeader, TempScanDocumentBuffer);
        BETFNItemRequestMgt.GetLastScanInformation(BETFNItemRequestHeader, Barcode, TempScanDocumentBuffer);

        Assert.IsTrue(BETFNItemRequestLine.IsEmpty(), 'Cancelling the last unit must remove the scanned line.');
        TempScanDocumentBuffer.TestField("Last Variant Quantity", 0);
        TempScanDocumentBuffer.TestField("Total Quantity", OriginalTotalQuantity);
    end;

    [Test]
    procedure DeleteItemRequest()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Create item request with fashion data and delete the item request.
        Initialize();

        // [GIVEN] Create Item Request.
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] delete item request
        ItemRequest.DeleteItemRequest(BETFNItemRequestHeader, IsCreated);

        // [THEN] item request and transfer order rejections should been deleted
        ItemRequest.VerifyItemRequestCompletelyDeleted(BETFNItemRequestHeader."No.");
    end;

    [Test]
    procedure CreateNewContact()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestStatus: Enum "BET FN Item Request Status";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Create a new contact from item request header.
        Initialize();

        // [GIVEN] Set mandatory contact fields in item request setup. 
        ItemRequest.SetMandatoryContactFields();

        // [WHEN] Create Item Request with a new contact.
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', true, IsCreated);

        // [THEN] Verify Item Request fields.
        ItemRequest.VerifyItemRequestFields(BETFNItemRequestHeader, BETFNItemRequestStatus::Open);
    end;

    [Test]
    procedure ArchiveItemRequest()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        //[SCENARIO] create an item request and archiv it archiv it after deleation.
        Initialize();

        // [GIVEN] Create Item Request.
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] Archiv item Request is active 
        GetItemRequestSetup();
        BETFNItemRequestSetup."Archive Document" := true;
        BETFNItemRequestSetup.Modify();

        // [WHEN] delete item request
        ItemRequest.DeleteItemRequest(BETFNItemRequestHeader, IsCreated);

        // [THEN] item request archived
        ItemRequest.VerifyItemRequestArchived(BETFNItemRequestHeader."No.", true);
    end;

    [Test]
    procedure NotArchiveItemRequest()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] create an item request and dont archiv it after deleation.
        Initialize();

        // [GIVEN] Create Item Request.
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] Archiv item Request is not active
        GetItemRequestSetup();
        BETFNItemRequestSetup."Archive Document" := false;
        BETFNItemRequestSetup.Modify();

        // [WHEN] delete item request
        ItemRequest.DeleteItemRequest(BETFNItemRequestHeader, IsCreated);

        // [THEN] item request dont archived
        ItemRequest.VerifyItemRequestArchived(BETFNItemRequestHeader."No.", false);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure IncrementVersionNumberOfItemRequestArchiveEntry()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] archive version number increment of item request
        Initialize();

        // [GIVEN] Create Item Request.
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] Archiv item Request is active
        GetItemRequestSetup();
        BETFNItemRequestSetup."Archive Document" := true;
        BETFNItemRequestSetup.Modify();

        // [WHEN] archive twice
        ItemRequest.ArchiveItemRequestWithButton(BETFNItemRequestHeader);
        ItemRequest.ArchiveItemRequestWithButton(BETFNItemRequestHeader);

        // [THEN] "Version No." of item request archiv header are increased.
        ItemRequest.VerifyVersionNumberIncreased(BETFNItemRequestHeader);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure ReleaseAndCheckStatus()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Release document and Check if Status is "Released"
        Initialize();

        // [GIVEN] Create Item Request.
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] Release the item request header 
        ItemRequest.ReleaseItemRequest(BETFNItemRequestHeader);

        // [THEN] Item request header status is "Released"
        ItemRequest.VerifyItemRequestFields(BETFNItemRequestHeader, BETFNItemRequestHeader.Status::Released);

        // [THEN] throw error if item request header is not editable
        asserterror ItemRequest.VerifyDocumentEditable(BETFNItemRequestHeader);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure ReopenAndCheckStatus()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Reopen document and Check if Status is "Open"
        Initialize();

        // [GIVEN] Create Item Request.
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Item request header  is released
        ItemRequest.ReleaseItemRequest(BETFNItemRequestHeader);

        // [WHEN] Reopen the item request header 
        ItemRequest.ReOpenItemRequest(BETFNItemRequestHeader);

        // [THEN] Item request header status is "Open"
        ItemRequest.VerifyItemRequestFields(BETFNItemRequestHeader, BETFNItemRequestHeader.Status::Open);

        // [THEN] Item request header is editable
        ItemRequest.VerifyDocumentEditable(BETFNItemRequestHeader);
    end;

    // #region transfer-order
    [Test]
    [HandlerFunctions('StrMenuHandler')]
    procedure CreateTransferOrdersFromItemRequest()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Create Transfer Order when Item Request is processed
        Initialize();

        // [GIVEN] Create Item Request.
        IsCreated := false;
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] Create Transfer Orders from Item Request
        StrMenuHandlerChoice := 1;
        ItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [THEN] transfer orders are created
        ItemRequest.VerifyTransferOrder(BETFNItemRequestHeader);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler')]
    procedure UpdateItemRequestOnTransferShipmentAll()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when a transfer shipped with all qty.
        Initialize();

        // [GIVEN] Create Item Request and Transfer Orders from Item Request
        CreateItemRequestAndTransferOrders(BETFNItemRequestHeader);

        // [WHEN] Transfer orders received (complete)
        StrMenuHandlerChoice := 1;
        ItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, true);

        // [THEN] Quantity fields are updated in item request 
        ItemRequest.VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader, false);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler,MessageHandler')]
    procedure UpdateItemRequestOnTransferReceiptAll()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when a transfer received with all qty.
        Initialize();

        // [GIVEN] Create Item Request and Transfer Orders from Item Request
        CreateItemRequestAndTransferOrders(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders received (complete)
        StrMenuHandlerChoice := 1;
        ItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, true);
        StrMenuHandlerChoice := 2;
        ItemRequest.PostReceiveTransferOrder(BETFNItemRequestHeader, true);

        // [THEN] Quantity fields are updated in Item Request 
        ItemRequest.VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader, false);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler')]
    procedure UpdateItemRequestOnTransferShipmentSubset()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when a transfer receipt shipped with a subset of qty.
        Initialize();

        // [GIVEN] Dont delete transfer order after posted subset.
        ItemRequest.SetCompleteTransferOrder(false);

        // [GIVEN] Create Item Request and Transfer Orders from Item Request
        CreateItemRequestAndTransferOrders(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders received (subset)
        StrMenuHandlerChoice := 1;
        ItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Quantity fields are updated in Item Request 
        ItemRequest.VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader, true);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler')]
    procedure UpdateItemRequestOnTransferReceiptSubset()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when a transfer receipt received with a subset of qty.
        Initialize();

        // [GIVEN] Dont delete transfer order after posted subset.
        ItemRequest.SetCompleteTransferOrder(false);

        // [GIVEN] Create Item Request and Transfer Orders from Item Request
        CreateItemRequestAndTransferOrders(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders received (subset)
        StrMenuHandlerChoice := 1;
        ItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);
        StrMenuHandlerChoice := 2;
        ItemRequest.PostReceiveTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Quantity fields are updated in Item Request 
        ItemRequest.VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader, true);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler')]
    procedure UpdateItemRequestOnTransferRejectionAll()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when a transfer order is rejected with all qty.
        Initialize();

        // [GIVEN] Unset Forwarding
        GetItemRequestSetup();
        BETFNItemRequestSetup."Forward Cancel Transfer Order" := false;
        BETFNItemRequestSetup.Modify();

        // [GIVEN] Create Item Request and Transfer Orders from Item Request.
        CreateItemRequestAndTransferOrders(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders canceled (definitively with all qty).
        ItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [THEN] Quantity fields updated in Item Request.
        ItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, false);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler')]
    procedure UpdateItemRequestOnTransferRejectionAndForwardAll()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when a transfer order is rejected 
        // and forwarded to a new transfer-from-location with all qty.
        Initialize();

        // [GIVEN] Set Forwarding
        GetItemRequestSetup();
        BETFNItemRequestSetup."Forward Cancel Transfer Order" := true;
        BETFNItemRequestSetup.Modify();

        // [GIVEN] Create Item Request and Transfer Orders from Item Request.
        CreateItemRequestAndTransferOrders(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders canceled (reject and forward with all qty).
        ItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [THEN] Quantity fields updated in Item Request.
        ItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, true);

        // [THEN] New Transfer Order created
        ItemRequest.VerifyTransferOrder(BETFNItemRequestHeader);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler')]
    procedure TransferRejectionFailsWithShipQty()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when transfer order rejects 
        //  with shipped Qty. 
        Initialize();

        // [GIVEN] Create Item Request and Transfer Orders from Item Request.
        CreateItemRequestAndTransferOrders(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders are shipped.
        StrMenuHandlerChoice := 1;
        ItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Transfer Order can't get rejected (definitively)
        asserterror ItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler')]
    procedure UpdateItemRequestOnTransferRejectionAndForwardWithShipQty()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when transfer order rejects 
        // and forward order to another location with shipped Qty. 
        Initialize();

        // [GIVEN] Set Forwarding
        GetItemRequestSetup();
        BETFNItemRequestSetup."Forward Cancel Transfer Order" := true;
        BETFNItemRequestSetup.Modify();

        // [GIVEN] Create Item Request.
        IsCreated := false;
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request.
        StrMenuHandlerChoice := 1;
        ItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Update total quantity on Transfer Order 
        ItemRequest.UpdateTotalQtyOnTransferOrder(BETFNItemRequestHeader);

        // [WHEN] Transfer Order get rejected (and forward)
        ItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [WHEN] Transfer Orders are shipped.
        StrMenuHandlerChoice := 1;
        ItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Quantity fields updated in Item Request.
        ItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, true);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler')]
    procedure UpdateItemRequestOnTransferRejectionWithReceiveQty()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when transfer order rejects 
        // with received Qty. 
        Initialize();

        // [GIVEN] Unset Forwarding
        GetItemRequestSetup();
        BETFNItemRequestSetup."Forward Cancel Transfer Order" := false;
        BETFNItemRequestSetup.Modify();

        // [GIVEN] Do not delete transfer order after posted subset.
        ItemRequest.SetCompleteTransferOrder(false);

        // [GIVEN] Create Item Request.
        IsCreated := false;
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request.
        StrMenuHandlerChoice := 1;
        ItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Update total quantity on Transfer Order 
        ItemRequest.UpdateTotalQtyOnTransferOrder(BETFNItemRequestHeader);

        // [WHEN] Transfer Order get rejected
        ItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [WHEN] Transfer Orders are shipped and received.
        StrMenuHandlerChoice := 1;
        ItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);
        StrMenuHandlerChoice := 2;
        ItemRequest.PostReceiveTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Quantity fields updated in Item Request.
        ItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, false);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler,MessageHandler')]
    procedure UpdateItemRequestOnTransferRejectionAndForwardWithReceiveQty()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when transfer order rejects 
        // and forward order to another location with shipped Qty. 
        Initialize();

        // [GIVEN] Set Forwarding
        GetItemRequestSetup();
        BETFNItemRequestSetup."Forward Cancel Transfer Order" := true;
        BETFNItemRequestSetup.Modify();

        // [GIVEN] Do not delete transfer order after posted subset.
        ItemRequest.SetCompleteTransferOrder(false);

        // [GIVEN] Create Item Request.
        IsCreated := false;
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request.
        StrMenuHandlerChoice := 1;
        ItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Update total quantity on Transfer Order 
        ItemRequest.UpdateTotalQtyOnTransferOrder(BETFNItemRequestHeader);

        // [WHEN] Transfer Order get rejected (and forward)
        ItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [WHEN] Transfer Orders are shipped and received.
        StrMenuHandlerChoice := 1;
        ItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);
        StrMenuHandlerChoice := 2;
        ItemRequest.PostReceiveTransferOrder(BETFNItemRequestHeader, true);

        // [THEN] Quantity fields updated in Item Request.
        ItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, true);
    end;


    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler,ConfirmHandler')]
    procedure CancelTransferOrderWithoutReasonCode()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Cancel transfer order without a required cancel reason given.
        Initialize();

        // [GIVEN] Unset Forwarding
        GetItemRequestSetup();
        BETFNItemRequestSetup."Forward Cancel Transfer Order" := false;
        BETFNItemRequestSetup.Modify();

        // [GIVEN] Set cancel reason is required.
        GetItemRequestSetup();
        BETFNItemRequestSetup."Cancel Reason necessary" := true;
        BETFNItemRequestSetup.Modify();

        // [GIVEN] Create Item Request.
        IsCreated := false;
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request
        StrMenuHandlerChoice := 1;
        ItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Transfer orders are canceled (completely).
        ItemRequest.RejectTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Quantity fields are updated in Item Request 
        ItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, false);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler')]
    procedure CreateNewTransferOrderAfterTransferReceiptSubset()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when a second transfer order is created,
        // after a first one posted a subset of the quantity.
        Initialize();

        // [GIVEN] Dont delete transfer order after posted subset.
        ItemRequest.SetCompleteTransferOrder(false);

        // [GIVEN] Create Item Request.
        IsCreated := false;
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request
        StrMenuHandlerChoice := 1;
        ItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [GIVEN] Transfer Orders received (subset)
        StrMenuHandlerChoice := 1;
        ItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);
        StrMenuHandlerChoice := 2;
        ItemRequest.PostReceiveTransferOrder(BETFNItemRequestHeader, true);

        // [WHEN] item request reopen.
        ItemRequest.ReOpenItemRequest(BETFNItemRequestHeader);

        // [WHEN] Quantity on item request lines are increased.
        ItemRequest.IncreaseQuantity(BETFNItemRequestHeader, 10);

        // [WHEN] Create transfer orders from item request again
        StrMenuHandlerChoice := 1;
        ItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [THEN] New (second) transfer order created.
        ItemRequest.VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader, true);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler,MessageHandler')]
    procedure DeleteAndArchivItemRequestAfterJobQueue()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        JobQueueEntry: Record "Job Queue Entry";
        JobQueueEntryCard: TestPage "Job Queue Entry Card";
        DocumentNo: Code[20];
    begin
        // [FEATURE] [item-request]
        // [SCENARIO] Updates the item request when a transfer order is canceled.
        Initialize();

        // [GIVEN] Create the job queue.
        ItemRequest.CreateDeleteItemRequestsJobQueue(JobQueueEntry);

        // [GIVEN] Create item request.
        IsCreated := false;
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create transfer orders from item request.
        StrMenuHandlerChoice := 1;
        ItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [GIVEN] Transfer orders canceled (completely).
        ItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [GIVEN] Contact is informed.
        ItemRequest.SetContactInformed(BETFNItemRequestHeader);
        DocumentNo := BETFNItemRequestHeader."No.";

        // [WHEN] Job queue are done 
        Clear(JobQueueEntryCard);
        JobQueueEntryCard.OpenEdit();
        JobQueueEntryCard.GoToRecord(JobQueueEntry);
        JobQueueEntryCard.RunInForeground.Invoke();

        // [THEN] Item request deleted and archived        
        ItemRequest.VerifyItemRequestCompletelyDeleted(DocumentNo);
        ItemRequest.VerifyItemRequestArchived(DocumentNo, true);
    end;

    local procedure Initialize()
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNLocationGroup: Record "BET FN Location Group";
        TransferRoutes: Record "Transfer Route";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        SalesFactory: Codeunit "SalesFactory";
    begin
        if IsInitialized then
            exit;

        // use v16 price calculation
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No Series
        BETFNItemRequestSetup.Get();
        BETFNItemRequestSetup.Validate("Item Request Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNItemRequestSetup.Modify();

        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // Clear item journals. FN tests post with the first journal and post any captured lines with it.
        BETFNHelpersSetup.DeleteItemJournalLines();

        // Create Location Group.
        ItemRequest.CreateLocationGroup(BETFNLocationGroup, 5);
        BETFNItemRequestSetup.Validate("Availability Location Group", BETFNLocationGroup.Code);
        BETFNItemRequestSetup.Modify();

        // Transfer routes
        ItemRequest.CreateTransferRoutes(TransferRoutes);

        IsInitialized := true;
        Commit();
    end;

    local procedure CreateItemRequestAndTransferOrders(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        IsCreated := false;
        ItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        StrMenuHandlerChoice := 1;
        ItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);
    end;

    local procedure GetItemRequestSetup()
    begin
        if ItemRequestSetupRead then
            exit;
        BETFNItemRequestSetup.Get();
        ItemRequestSetupRead := true;
    end;

    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [StrMenuHandler]
    procedure StrMenuHandler(_Options: Text[1024]; var Choice: Integer; _Instruction: Text[1024])
    begin
        Choice := StrMenuHandlerChoice;
    end;

    [MessageHandler]
    procedure MessageHandler(_Message: Text[1024])
    begin

    end;
}


