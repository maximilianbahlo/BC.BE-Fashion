namespace BeTerna.Fashion.Test.Inventory;

using System.Threading;
using Microsoft.Sales.Pricing;
using Microsoft.Inventory.Transfer;
using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Pricing.Calculation;
//[FEATURE] [item-request]
codeunit 92032 "BET FN Item Request"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNLibraryItemRequest: Codeunit "BET FN Library - Item Request";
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
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [THEN] Verify Item Request created.
        BETFNLibraryItemRequest.VerifyItemRequestFields(BETFNItemRequestHeader, BETFNItemRequestStatus::Open);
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
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] delete item request
        BETFNLibraryItemRequest.DeleteItemRequest(BETFNItemRequestHeader, IsCreated);

        // [THEN] item request and transfer order rejections should been deleted
        BETFNLibraryItemRequest.VerifyItemRequestCompletelyDeleted(BETFNItemRequestHeader."No.");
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
        BETFNLibraryItemRequest.SetMandatoryContactFields();

        // [WHEN] Create Item Request with a new contact.
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', true, IsCreated);

        // [THEN] Verify Item Request fields.
        BETFNLibraryItemRequest.VerifyItemRequestFields(BETFNItemRequestHeader, BETFNItemRequestStatus::Open);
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
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] Archiv item Request is active 
        GetItemRequestSetup();
        BETFNItemRequestSetup."Archive Document" := true;
        BETFNItemRequestSetup.Modify();

        // [WHEN] delete item request
        BETFNLibraryItemRequest.DeleteItemRequest(BETFNItemRequestHeader, IsCreated);

        // [THEN] item request archived
        BETFNLibraryItemRequest.VerifyItemRequestArchived(BETFNItemRequestHeader."No.", true);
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
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] Archiv item Request is not active
        GetItemRequestSetup();
        BETFNItemRequestSetup."Archive Document" := false;
        BETFNItemRequestSetup.Modify();

        // [WHEN] delete item request
        BETFNLibraryItemRequest.DeleteItemRequest(BETFNItemRequestHeader, IsCreated);

        // [THEN] item request dont archived
        BETFNLibraryItemRequest.VerifyItemRequestArchived(BETFNItemRequestHeader."No.", false);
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
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] Archiv item Request is active
        GetItemRequestSetup();
        BETFNItemRequestSetup."Archive Document" := true;
        BETFNItemRequestSetup.Modify();

        // [WHEN] archive twice
        BETFNLibraryItemRequest.ArchiveItemRequestWithButton(BETFNItemRequestHeader);
        BETFNLibraryItemRequest.ArchiveItemRequestWithButton(BETFNItemRequestHeader);

        // [THEN] "Version No." of item request archiv header are increased.
        BETFNLibraryItemRequest.VerifyVersionNumberIncreased(BETFNItemRequestHeader);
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
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] Release the item request header 
        BETFNLibraryItemRequest.ReleaseItemRequest(BETFNItemRequestHeader);

        // [THEN] Item request header status is "Released"
        BETFNLibraryItemRequest.VerifyItemRequestFields(BETFNItemRequestHeader, BETFNItemRequestHeader.Status::Released);

        // [THEN] throw error if item request header is not editable
        asserterror BETFNLibraryItemRequest.VerifyDocumentEditable(BETFNItemRequestHeader);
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
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Item request header  is released
        BETFNLibraryItemRequest.ReleaseItemRequest(BETFNItemRequestHeader);

        // [WHEN] Reopen the item request header 
        BETFNLibraryItemRequest.ReOpenItemRequest(BETFNItemRequestHeader);

        // [THEN] Item request header status is "Open"
        BETFNLibraryItemRequest.VerifyItemRequestFields(BETFNItemRequestHeader, BETFNItemRequestHeader.Status::Open);

        // [THEN] Item request header is editable
        BETFNLibraryItemRequest.VerifyDocumentEditable(BETFNItemRequestHeader);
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
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [WHEN] Create Transfer Orders from Item Request
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [THEN] transfer orders are created
        BETFNLibraryItemRequest.VerifyTransferOrder(BETFNItemRequestHeader);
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

        // [GIVEN] Create Item Request.
        IsCreated := false;
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Transfer orders received (complete)
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, true);

        // [THEN] Quantity fields are updated in item request 
        BETFNLibraryItemRequest.VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader, false);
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

        // [GIVEN] Create Item Request.
        IsCreated := false;
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders received (complete)
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, true);
        StrMenuHandlerChoice := 2;
        BETFNLibraryItemRequest.PostReceiveTransferOrder(BETFNItemRequestHeader, true);

        // [THEN] Quantity fields are updated in Item Request 
        BETFNLibraryItemRequest.VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader, false);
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
        BETFNLibraryItemRequest.SetCompleteTransferOrder(false);

        // [GIVEN] Create Item Request.
        IsCreated := false;
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders received (subset)
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Quantity fields are updated in Item Request 
        BETFNLibraryItemRequest.VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader, true);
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
        BETFNLibraryItemRequest.SetCompleteTransferOrder(false);

        // [GIVEN] Create Item Request.
        IsCreated := false;
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders received (subset)
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);
        StrMenuHandlerChoice := 2;
        BETFNLibraryItemRequest.PostReceiveTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Quantity fields are updated in Item Request 
        BETFNLibraryItemRequest.VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader, true);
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

        // [GIVEN] Create Item Request.
        IsCreated := false;
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request.
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders canceled (definitively with all qty).
        BETFNLibraryItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [THEN] Quantity fields updated in Item Request.
        BETFNLibraryItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, false);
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

        // [GIVEN] Create Item Request.
        IsCreated := false;
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request.
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders canceled (reject and forward with all qty).
        BETFNLibraryItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [THEN] Quantity fields updated in Item Request.
        BETFNLibraryItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, true);

        // [THEN] New Transfer Order created
        BETFNLibraryItemRequest.VerifyTransferOrder(BETFNItemRequestHeader);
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

        // [GIVEN] Create Item Request.
        IsCreated := false;
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request.
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Transfer Orders are shipped.
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Transfer Order can't get rejected (definitively)
        asserterror BETFNLibraryItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);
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
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request.
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Update total quantity on Transfer Order 
        BETFNLibraryItemRequest.UpdateTotalQtyOnTransferOrder(BETFNItemRequestHeader);

        // [WHEN] Transfer Order get rejected (and forward)
        BETFNLibraryItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [WHEN] Transfer Orders are shipped.
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Quantity fields updated in Item Request.
        BETFNLibraryItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, true);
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
        BETFNLibraryItemRequest.SetCompleteTransferOrder(false);

        // [GIVEN] Create Item Request.
        IsCreated := false;
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request.
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Update total quantity on Transfer Order 
        BETFNLibraryItemRequest.UpdateTotalQtyOnTransferOrder(BETFNItemRequestHeader);

        // [WHEN] Transfer Order get rejected
        BETFNLibraryItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [WHEN] Transfer Orders are shipped and received.
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);
        StrMenuHandlerChoice := 2;
        BETFNLibraryItemRequest.PostReceiveTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Quantity fields updated in Item Request.
        BETFNLibraryItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, false);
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
        BETFNLibraryItemRequest.SetCompleteTransferOrder(false);

        // [GIVEN] Create Item Request.
        IsCreated := false;
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request.
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Update total quantity on Transfer Order 
        BETFNLibraryItemRequest.UpdateTotalQtyOnTransferOrder(BETFNItemRequestHeader);

        // [WHEN] Transfer Order get rejected (and forward)
        BETFNLibraryItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [WHEN] Transfer Orders are shipped and received.
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);
        StrMenuHandlerChoice := 2;
        BETFNLibraryItemRequest.PostReceiveTransferOrder(BETFNItemRequestHeader, true);

        // [THEN] Quantity fields updated in Item Request.
        BETFNLibraryItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, true);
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
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [WHEN] Transfer orders are canceled (completely).
        BETFNLibraryItemRequest.RejectTransferOrder(BETFNItemRequestHeader, false);

        // [THEN] Quantity fields are updated in Item Request 
        BETFNLibraryItemRequest.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, false);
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
        BETFNLibraryItemRequest.SetCompleteTransferOrder(false);

        // [GIVEN] Create Item Request.
        IsCreated := false;
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create Transfer Orders from Item Request
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [GIVEN] Transfer Orders received (subset)
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.PostShipTransferOrder(BETFNItemRequestHeader, false);
        StrMenuHandlerChoice := 2;
        BETFNLibraryItemRequest.PostReceiveTransferOrder(BETFNItemRequestHeader, true);

        // [WHEN] item request reopen.
        BETFNLibraryItemRequest.ReOpenItemRequest(BETFNItemRequestHeader);

        // [WHEN] Quantity on item request lines are increased.
        BETFNLibraryItemRequest.IncreaseQuantity(BETFNItemRequestHeader, 10);

        // [WHEN] Create transfer orders from item request again
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [THEN] New (second) transfer order created.
        BETFNLibraryItemRequest.VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader, true);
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
        BETFNLibraryItemRequest.CreateDeleteItemRequestsJobQueue(JobQueueEntry);

        // [GIVEN] Create item request.
        IsCreated := false;
        BETFNLibraryItemRequest.CreateItemRequest(BETFNItemRequestHeader, '', false, IsCreated);

        // [GIVEN] Create transfer orders from item request.
        StrMenuHandlerChoice := 1;
        BETFNLibraryItemRequest.CreateTransferOrdersFromItemRequest(BETFNItemRequestHeader);

        // [GIVEN] Transfer orders canceled (completely).
        BETFNLibraryItemRequest.RejectTransferOrder(BETFNItemRequestHeader, true);

        // [GIVEN] Contact is informed.
        BETFNLibraryItemRequest.SetContactInformed(BETFNItemRequestHeader);
        DocumentNo := BETFNItemRequestHeader."No.";

        // [WHEN] Job queue are done 
        Clear(JobQueueEntryCard);
        JobQueueEntryCard.OpenEdit();
        JobQueueEntryCard.GoToRecord(JobQueueEntry);
        JobQueueEntryCard.RunInForeground.Invoke();

        // [THEN] Item request deleted and archived        
        BETFNLibraryItemRequest.VerifyItemRequestCompletelyDeleted(DocumentNo);
        BETFNLibraryItemRequest.VerifyItemRequestArchived(DocumentNo, true);
    end;

    local procedure Initialize()
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNLocationGroup: Record "BET FN Location Group";
        TransferRoutes: Record "Transfer Route";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LIbSales: Codeunit "Lib Sales";
    begin
        if IsInitialized then
            exit;

        // use v16 price calculation
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No Series
        BETFNItemRequestSetup.get();
        BETFNItemRequestSetup.Validate("Item Request Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNItemRequestSetup.Modify();

        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // Clear item journals. FN tests post with the first journal and post any captured lines with it.
        BETFNHelpersSetup.DeleteItemJournalLines();

        // Create Location Group.
        BETFNLibraryItemRequest.CreateLocationGroup(BETFNLocationGroup, 5);
        BETFNItemRequestSetup.Validate("Availability Location Group", BETFNLocationGroup.Code);
        BETFNItemRequestSetup.Modify();

        // Transfer routes
        BETFNLibraryItemRequest.CreateTransferRoutes(TransferRoutes);

        IsInitialized := true;
        Commit();
    end;

    local procedure GetItemRequestSetup()
    begin
        if ItemRequestSetupRead then
            exit;
        BETFNItemRequestSetup.Get();
        ItemRequestSetupRead := true;
    end;

    [ConfirmHandler]
    procedure ConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [StrMenuHandler]
    procedure StrMenuHandler(Options: Text[1024]; var Choice: Integer; Instruction: Text[1024])
    begin
        Choice := StrMenuHandlerChoice;
    end;

    [MessageHandler]
    procedure MessageHandler(Message: Text[1024])
    begin

    end;
}