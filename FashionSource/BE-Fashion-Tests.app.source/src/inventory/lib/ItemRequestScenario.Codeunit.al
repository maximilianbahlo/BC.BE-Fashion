namespace BeTerna.Fashion.Test.Inventory;

using System.Threading;
using Microsoft.CRM.Contact;
using Microsoft.Inventory.Item;
using Microsoft.Pricing.PriceList;
using Microsoft.Warehouse.Setup;
using Microsoft.Inventory.Transfer;
/// <summary>
/// This codeunit provides a library for item request related functionality.
/// 
/// [FEATURE] [item-request]
/// </summary>
codeunit 92128 ItemRequestScenario
{
    Access = Public;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        InventoryScenario: Codeunit InventoryScenario;
        LibraryRandom: Codeunit "Library - Random";
        InventoryItemRequestHelper: Codeunit InventoryItemRequestHelper;
        ItemRequestAssert: Codeunit ItemRequestAssert;
        DocumentNo: Code[20];
        LocationGroupCodeGlobal: Code[10];
        ItemRequestSetupRead: Boolean;
        FashionSetupRead: Boolean;

    #region Create procedues

    procedure CreateLocationGroup(var BETFNLocationGroup: Record "BET FN Location Group"; NoLocationAssigned: Integer)
    var
        LocationGroupCode: Code[10];
    begin
        LocationGroupCode := InventoryItemRequestHelper.CreateLocationGroupWithAssignments(BETFNLocationGroup, NoLocationAssigned);
        SetLocationGroupCode(LocationGroupCode);
    end;

    procedure InitItemRequestSetup(BETFNLocationGroupCode: Code[10])
    begin
        GetSetup();

    end;

    procedure CreateItemRequest(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; ContactNo: Code[20]; isNewContact: Boolean; var IsCreated: Boolean)
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        if IsCreated then begin
            BETFNItemRequestHeader.Get(DocumentNo);
            exit
        end;
        Clear(BETFNItemRequestHeader);
        CreateItemRequestHeader(BETFNItemRequestHeader, ContactNo, isNewContact);
        CreateItemRequestLines(BETFNItemRequestLine, BETFNItemRequestHeader."No.", 3);
        DocumentNo := BETFNItemRequestHeader."No.";
        IsCreated := true;
    end;

    local procedure CreateItemRequestHeader(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; ContactNo: Code[20]; IsNewContact: Boolean)
    var
        Contact: Record Contact;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeValidateItemRequestHeaders(BETFNItemRequestHeader, IsHandled);
        if not IsHandled then begin
            InventoryItemRequestHelper.InitializeItemRequestHeader(BETFNItemRequestHeader);

            InventoryItemRequestHelper.AssignSalespersonOnItemRequestHeader(BETFNItemRequestHeader);

            // Contact fields
            InventoryItemRequestHelper.ResolveOrCreatePersonContact(Contact, ContactNo);
            InventoryItemRequestHelper.ApplyContactOnItemRequestHeader(BETFNItemRequestHeader, Contact, IsNewContact);
        end;
    end;

    local procedure CreateItemRequestLines(var BETFNItemRequestLine: Record "BET FN Item Request Line"; DocumentNo2: Code[20]; LinesAmount: Integer)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        NextLineNo: Integer;
        Counter: Integer;
        Quantity: Integer;
    begin
        NextLineNo := InventoryItemRequestHelper.GetNextItemRequestLineNo(BETFNItemRequestLine);

        for Counter := 1 to LinesAmount do begin
            Quantity := LibraryRandom.RandIntInRange(10, 20);
            InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

            InventoryItemRequestHelper.CreateRetailSalesPriceListForItem(Item."No.", PriceListHeader, PriceListLine);

            InventoryItemRequestHelper.PostPositiveAdjustmentForLocationGroup(Item."No.", ItemVariant.Code, LocationGroupCodeGlobal, Quantity * LinesAmount);

            // Fill the Lines on the item request
            InventoryItemRequestHelper.InsertItemRequestLine(BETFNItemRequestLine, DocumentNo2, NextLineNo, Item."No.", ItemVariant.Code, Quantity);
            NextLineNo += 10000;
        end;
    end;

    procedure CreateTransferOrdersFromItemRequest(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestPage: TestPage "BET FN Item Request";
    begin
        BETFNItemRequestPage.OpenView();
        BETFNItemRequestPage.GoToRecord(BETFNItemRequestHeader);
        BETFNItemRequestPage."Create Transfer Orders".Invoke();
    end;

    procedure CreateWarehouseEmployee(var WarehouseEmployee: Record "Warehouse Employee")
    begin
        InventoryItemRequestHelper.CreateWarehouseEmployee(WarehouseEmployee);
    end;

    procedure CreateTransferRoutes(var TransferRoutes: Record "Transfer Route")
    begin
        InventoryItemRequestHelper.CreateTransferRoutesForLocationGroup(TransferRoutes, LocationGroupCodeGlobal);
    end;

    procedure CreateDeleteItemRequestsJobQueue(var JobQueueEntry: Record "Job Queue Entry")
    begin
        InventoryItemRequestHelper.CreateDeleteItemRequestsJobQueueEntry(JobQueueEntry);
    end;

    #endregion

    #region Delete procedures

    procedure DeleteItemRequest(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; var IsCreated: Boolean)
    begin
        if IsCreated = false then
            exit;
        BETFNItemRequestHeader.Delete(true);
        IsCreated := false;
    end;

    #endregion

    #region verify procedures

    procedure VerifyItemRequestFields(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; DocStatus: Enum "BET FN Item Request Status")
    begin
        GetSetup();
        ItemRequestAssert.VerifyItemRequestFields(BETFNItemRequestHeader, DocStatus, BETFNItemRequestSetup);
    end;

    procedure VerifyItemRequestCompletelyDeleted(DocumentNo2: Code[20])
    begin
        ItemRequestAssert.VerifyItemRequestCompletelyDeleted(DocumentNo2);
    end;

    procedure VerifyItemRequestArchived(DocumentNo2: Code[20]; ArchivIsActive: Boolean)
    begin
        ItemRequestAssert.VerifyItemRequestArchived(DocumentNo2, ArchivIsActive);
    end;

    procedure VerifyVersionNumberIncreased(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        ItemRequestAssert.VerifyVersionNumberIncreased(BETFNItemRequestHeader);
    end;

    procedure VerifyDocumentEditable(BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        BETFNItemRequestHeader.Validate("Contact No.", '');
        BETFNItemRequestHeader.Modify();
        InventoryItemRequestHelper.SetRandomQuantityOnItemRequestLines(BETFNItemRequestHeader."No.", 20);
    end;

    procedure VerifyTransferOrder(BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        ItemRequestAssert.VerifyTransferOrder(BETFNItemRequestHeader);
    end;

    procedure VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader: Record "BET FN Item Request Header"; isSubset: Boolean)
    begin
        ItemRequestAssert.VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader, isSubset);
    end;

    procedure VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader: Record "BET FN Item Request Header"; IsForwarding: Boolean)
    begin
        ItemRequestAssert.VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader, IsForwarding);
    end;

    #endregion

    #region process procedures

    procedure ArchiveItemRequestWithButton(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestsPage: TestPage "BET FN Item Requests";
    begin
        BETFNItemRequestsPage.OpenView();
        BETFNItemRequestsPage.GoToRecord(BETFNItemRequestHeader);
        BETFNItemRequestsPage.ArchiveDocument.Invoke();
    end;

    procedure ReleaseItemRequest(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestPage: TestPage "BET FN Item Request";
    begin
        BETFNItemRequestPage.OpenView();
        BETFNItemRequestPage.GoToRecord(BETFNItemRequestHeader);
        BETFNItemRequestPage.Release.Invoke();
    end;

    procedure ReOpenItemRequest(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestPage: TestPage "BET FN Item Request";
    begin
        BETFNItemRequestPage.OpenView();
        BETFNItemRequestPage.GoToRecord(BETFNItemRequestHeader);
        BETFNItemRequestPage.ReOpen.Invoke();
    end;

    procedure PostShipTransferOrder(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; PostAll: Boolean)
    var
        TransferHeader: Record "Transfer Header";
        TransferOrderPage: TestPage "Transfer Order";
    begin
        InventoryItemRequestHelper.PrepareTransferLinesForShip(BETFNItemRequestHeader."No.", PostAll);

        TransferHeader.Reset();
        TransferHeader.SetRange("BET FN Source Type2", TransferHeader."BET FN Source Type2"::"Item Request");
        TransferHeader.SetRange("BET FN Source No", BETFNItemRequestHeader."No.");
        TransferHeader.FindSet(true);
        repeat
            Clear(TransferOrderPage);
            TransferOrderPage.OpenEdit();
            TransferOrderPage.GoToRecord(TransferHeader);
            TransferOrderPage.Post.Invoke();
            TransferOrderPage.Close();
        until TransferHeader.Next() = 0;
    end;

    procedure PostReceiveTransferOrder(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; PostAll: Boolean)
    var
        TransferHeader: Record "Transfer Header";
        TransferOrderPage: TestPage "Transfer Order";
    begin
        InventoryItemRequestHelper.PrepareTransferLinesForReceive(BETFNItemRequestHeader."No.", PostAll);

        TransferHeader.Reset();
        TransferHeader.SetRange("BET FN Source Type2", TransferHeader."BET FN Source Type2"::"Item Request");
        TransferHeader.SetRange("BET FN Source No", BETFNItemRequestHeader."No.");
        TransferHeader.FindSet(true);
        repeat
            Clear(TransferOrderPage);
            TransferOrderPage.OpenEdit();
            TransferOrderPage.GoToRecord(TransferHeader);
            TransferOrderPage.Post.Invoke();
        until TransferHeader.Next() = 0;
    end;

    procedure UpdateTotalQtyOnTransferOrder(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        InventoryItemRequestHelper.ReduceTransferOrderLineQtyByOne(BETFNItemRequestHeader."No.");
    end;

    procedure RejectTransferOrder(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; CancelReasonNecessary: Boolean)
    var
        TransferHeader: Record "Transfer Header";
        TransferOrderPage: TestPage "Transfer Order";
        Count, i : Integer;
    begin
        if CancelReasonNecessary then
            AddCancelReasonOnLines(BETFNItemRequestHeader);

        TransferHeader.Reset();
        TransferHeader.SetRange("BET FN Source Type2", TransferHeader."BET FN Source Type2"::"Item Request");
        TransferHeader.SetRange("BET FN Source No", BETFNItemRequestHeader."No.");
        Count := TransferHeader.Count();

        TransferHeader.FindSet(true);
        repeat
            Clear(TransferOrderPage);
            TransferOrderPage.OpenEdit();
            TransferOrderPage.GoToRecord(TransferHeader);
            TransferOrderPage."BET FN Reject Item Request Def".Invoke();
            i += 1;
            if i = Count then // needed because we create every time a new TransferHeader which we would loop over
                break;
        until TransferHeader.Next() = 0;
    end;

    procedure IncreaseQuantity(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; IncreasedQuantity: Integer)
    begin
        InventoryItemRequestHelper.IncreaseItemRequestLineQty(BETFNItemRequestHeader."No.", IncreasedQuantity);
    end;

    #endregion

    #region Set & Get procedures

    local procedure SetLocationGroupCode(LocationGroupCode: Code[10])
    begin
        LocationGroupCodeGlobal := LocationGroupCode;
    end;

    local procedure GetSetup()
    begin
        if ItemRequestSetupRead then
            exit;
        BETFNItemRequestSetup.Get();
        ItemRequestSetupRead := true;
    end;

    procedure SetMandatoryContactFields()
    begin
        GetSetup();
        InventoryItemRequestHelper.SetMandatoryContactFieldsRandom(BETFNItemRequestSetup);
    end;

    procedure SetContactInformed(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        InventoryItemRequestHelper.SetContactInformedOnItemRequest(BETFNItemRequestHeader);
    end;

    internal procedure SetCompleteTransferOrder(isComplete: Boolean)
    begin
        GetFashionSetup();
        InventoryItemRequestHelper.SetCompleteTransferOrderOnFashionSetup(BETFNFashionSetup, isComplete);
    end;

    local procedure GetFashionSetup()
    begin
        if FashionSetupRead then
            exit;
        BETFNFashionSetup.Get();
        FashionSetupRead := true;
    end;

    procedure AddCancelReasonOnLines(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        InventoryItemRequestHelper.AddCancelReasonOnItemRequestLines(BETFNItemRequestHeader."No.");
    end;

    #endregion

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateItemRequestHeaders(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; var IsHandled: Boolean)
    begin
    end;
}