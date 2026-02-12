namespace BeTerna.Fashion.Test.Inventory;

using System.Threading;
using Microsoft.Inventory.Location;
using Microsoft.CRM.Contact;
using Microsoft.CRM.Team;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Pricing.PriceList;
using BeTerna.Fashion.Test.Pricing;
using Microsoft.Inventory.Posting;
using Microsoft.Warehouse.Setup;
using Microsoft.Inventory.Transfer;
/// <summary>
/// This codeunit provides a library for item request related functionality.
/// 
/// [FEATURE] [item-request]
/// </summary>
codeunit 92033 "BET FN Library - Item Request"
{
    Access = Public;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryRandom: Codeunit "Library - Random";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryAssert: Codeunit Assert;
        DocumentNo: Code[20];
        LocationGroupCodeGlobal: Code[10];
        ItemRequestSetupRead: Boolean;
        FashionSetupRead: Boolean;

    #region Create procedues

    procedure CreateLocationGroup(var BETFNLocationGroup: Record "BET FN Location Group"; NoLocationAssigned: Integer)
    var
        Location: Record Location;
        BETFNLocationAssigned: Record "BET FN Location Assigned";
        LocationGroupCode: Code[10];
        I: Integer;
    begin
        BETFNLocationGroup.Init();
        LocationGroupCode := LibraryUtility.GenerateRandomCode(BETFNLocationGroup.FieldNo(Code), Database::"BET FN Location Group");
        BETFNLocationGroup.Code := LocationGroupCode;
        BETFNLocationGroup.Insert();

        for I := 1 to NoLocationAssigned do begin
            Clear(Location);
            LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
            BETFNLocationAssigned.Init();
            BETFNLocationAssigned."Location Code" := Location.Code;
            BETFNLocationAssigned."Location Group Code" := LocationGroupCode;
            BETFNLocationAssigned.Insert();
        end;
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
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        LibrarySales: Codeunit "Library - Sales";
        LibraryMarketing: Codeunit "Library - Marketing";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeValidateItemRequestHeaders(BETFNItemRequestHeader, IsHandled);
        if not IsHandled then begin

            // mandatory fields
            Clear(BETFNItemRequestHeader);
            BETFNItemRequestHeader.Init();
            BETFNItemRequestHeader."No." := '';
            BETFNItemRequestHeader.Insert(true);

            LibrarySales.CreateSalesperson(SalespersonPurchaser);
            BETFNItemRequestHeader."Salesperson Code" := SalespersonPurchaser.Code;

            // Contact fields
            if ContactNo = '' then
                ContactNo := LibraryMarketing.CreatePersonContactNo();

            Contact.Get(ContactNo);
            BETFNItemRequestHeader.LockTable();
            if IsNewContact then begin
                BETFNItemRequestHeader."Is New Contact" := true;
                BETFNItemRequestHeader.Validate("First Name", Contact."First Name");
                BETFNItemRequestHeader.Validate(Surname, Contact.Surname);
                BETFNItemRequestHeader."Address" := 'Contact Address';
                BETFNItemRequestHeader.Validate("Post Code", 'Post Code');
                BETFNItemRequestHeader.Validate(City, 'City Name');
                BETFNItemRequestHeader."County" := 'County';
                BETFNItemRequestHeader."Country/Region Code" := 'DE';
                BETFNItemRequestHeader."E-Mail" := 'E-Mail@mail.de';
                BETFNItemRequestHeader."Phone No." := '0123409889';
            end else begin
                BETFNItemRequestHeader."Is New Contact" := false;
                BETFNItemRequestHeader.Validate("Contact No.", Contact."No.");
            end;
            BETFNItemRequestHeader.Modify();
        end;
    end;

    local procedure CreateItemRequestLines(var BETFNItemRequestLine: Record "BET FN Item Request Line"; DocumentNo2: Code[20]; LinesAmount: Integer)
    var
        BETFNLocationAssigned: Record "BET FN Location Assigned";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemJournalLine: Record "Item Journal Line";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        LibPriceList: Codeunit "Lib Price List";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NextLineNo: Integer;
        Counter: Integer;
        Quantity: Integer;
    begin
        BETFNItemRequestLine.Reset();
        if BETFNItemRequestLine.FindLast() then
            NextLineNo := BETFNItemRequestLine."Line No." + 10000
        else
            NextLineNo := 10000;

        for Counter := 1 to LinesAmount do begin
            Quantity := LibraryRandom.RandIntInRange(10, 20);
            BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

            LibPriceList.CreateSalesPriceListForItemWithRandomPrices(
                PriceListHeader,
                PriceListLine,
                PriceListHeader."Source Type"::"Customer Price Group",
                BETFNHelpersSetup.GetRetailPriceGroup(),
                Item."No.",
                '',
                '',
                ''
            );

            BETFNLocationAssigned.Reset();
            BETFNLocationAssigned.SetRange("Location Group Code", LocationGroupCodeGlobal);
            BETFNLocationAssigned.FindSet();
            repeat
                // Post positive adjustment
                LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", BETFNLocationAssigned."Location Code", '', Quantity * LinesAmount);
                ItemJournalLine.LockTable();
                ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
                ItemJournalLine.Validate("BET FN Valuation Price", 1);
                ItemJournalLine.Modify();
                Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);
            until BETFNLocationAssigned.Next() = 0;

            // Fill the Lines on the item request
            BETFNItemRequestLine.LockTable();
            BETFNItemRequestLine.Init();
            BETFNItemRequestLine."Document No." := DocumentNo2;
            BETFNItemRequestLine."Line No." := NextLineNo;
            NextLineNo += 10000;
            BETFNItemRequestLine.Validate("Item No.", Item."No.");
            BETFNItemRequestLine.Validate("Variant Code", ItemVariant.Code);
            BETFNItemRequestLine.Validate(Quantity, Quantity);
            BETFNItemRequestLine.Insert();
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
    var
        Location: Record Location;
    begin
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, true);
    end;

    procedure CreateTransferRoutes(var TransferRoutes: Record "Transfer Route")
    var
        Location: Record Location;
        BETFNLocationAssigned: Record "BET FN Location Assigned";
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        LibraryWarehouse.CreateInTransitLocation(Location);
        CreateWarehouseEmployee(WarehouseEmployee);

        BETFNLocationAssigned.SetRange("Location Group Code", LocationGroupCodeGlobal);
        BETFNLocationAssigned.FindSet();
        repeat
            TransferRoutes.Init();
            TransferRoutes."In-Transit Code" := Location.Code;
            TransferRoutes."Transfer-from Code" := BETFNLocationAssigned."Location Code";
            TransferRoutes."Transfer-to Code" := WarehouseEmployee."Location Code";
            TransferRoutes.Insert();
        until BETFNLocationAssigned.Next() = 0;
    end;

    procedure CreateDeleteItemRequestsJobQueue(var JobQueueEntry: Record "Job Queue Entry")
    begin
        JobQueueEntry.Init();
        JobQueueEntry.Validate("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
        JobQueueEntry.Validate("Object ID to Run", Codeunit::"BET FN Del Rec Item Requests");
        JobQueueEntry.Insert();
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
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestHeader.Get(BETFNItemRequestHeader."No.");
        BETFNItemRequestHeader.TestField(Status, DocStatus);
        BETFNItemRequestHeader.TestField("Salesperson Code");
        BETFNItemRequestHeader.TestField("Location Code");
        if not BETFNItemRequestHeader."Is New Contact" then
            BETFNItemRequestHeader.TestField("Contact No.")
        else
            VerifyContactFields(BETFNItemRequestHeader);
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                BETFNItemRequestLine.TestField("Item No.");
                BETFNItemRequestLine.TestField("Size Run");
                BETFNItemRequestLine.TestField("Size");
                BETFNItemRequestLine.TestField("Colour");
                BETFNItemRequestLine.TestField(Quantity);
                BETFNItemRequestLine.TestField("Unit Price");
            until BETFNItemRequestLine.Next() = 0;
    end;

    local procedure VerifyContactFields(BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        GetSetup();
        if BETFNItemRequestSetup."Salesperson mandatory" then
            BETFNItemRequestHeader.TestField("Salesperson Code");
        if BETFNItemRequestSetup."Address mandatory" then
            BETFNItemRequestHeader.TestField(Address);
        if BETFNItemRequestSetup."Post-Code mandatory" then
            BETFNItemRequestHeader.TestField("Post Code");
        if BETFNItemRequestSetup."City mandatory" then
            BETFNItemRequestHeader.TestField(City);
        if BETFNItemRequestSetup."Country/Region mandatory" then
            BETFNItemRequestHeader.TestField("Country/Region Code");
        if BETFNItemRequestSetup."E-Mail mandatory" then
            BETFNItemRequestHeader.TestField("E-Mail");
        if BETFNItemRequestSetup."Phone No. mandatory" then
            BETFNItemRequestHeader.TestField("Phone No.");

    end;

    procedure VerifyItemRequestCompletelyDeleted(DocumentNo2: Code[20])
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNTransOrderRejection: Record "BET FN Trans Order Rejection";
    begin
        BETFNItemRequestHeader.Reset();
        BETFNItemRequestHeader.SetRange("No.", DocumentNo2);
        LibraryAssert.RecordIsEmpty(BETFNItemRequestHeader);

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", DocumentNo2);
        LibraryAssert.RecordIsEmpty(BETFNItemRequestLine);

        BETFNTransOrderRejection.Reset();
        BETFNTransOrderRejection.SetRange("Document No.", DocumentNo2);
        LibraryAssert.RecordIsEmpty(BETFNTransOrderRejection);
    end;

    procedure VerifyItemRequestArchived(DocumentNo2: Code[20]; ArchivIsActive: Boolean)
    var
        BETFNItemRequestHeadArchiv: Record "BET FN Item Request Head Arch";
    begin
        BETFNItemRequestHeadArchiv.Reset();
        BETFNItemRequestHeadArchiv.SetRange("No.", DocumentNo2);

        if ArchivIsActive then
            LibraryAssert.RecordIsNotEmpty(BETFNItemRequestHeadArchiv)
        else
            LibraryAssert.RecordIsEmpty(BETFNItemRequestHeadArchiv);
    end;

    procedure VerifyVersionNumberIncreased(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestHeadArchiv: Record "BET FN Item Request Head Arch";
    begin
        BETFNItemRequestHeadArchiv.Reset();
        BETFNItemRequestHeadArchiv.SetRange("No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestHeadArchiv.SetRange("Version No.", 1);
        LibraryAssert.RecordIsNotEmpty(BETFNItemRequestHeadArchiv);

        BETFNItemRequestHeadArchiv.Reset();
        BETFNItemRequestHeadArchiv.SetRange("No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestHeadArchiv.SetRange("Version No.", 2);
        LibraryAssert.RecordIsNotEmpty(BETFNItemRequestHeadArchiv);
    end;

    procedure VerifyDocumentEditable(BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestHeader.Validate("Contact No.", '');
        BETFNItemRequestHeader.Modify();

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                BETFNItemRequestLine.Validate(Quantity, LibraryRandom.RandInt(20));
                BETFNItemRequestLine.Modify();
            until BETFNItemRequestLine.Next() = 0;
    end;

    procedure VerifyTransferOrder(BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        TransferOrderNotFoundErr: Label 'Transfer Order %1 for item request %2 not found.', Comment = '%1 = transfer order, %2 = Item Request Header';
        TransferOrderLineNotFoundErr: Label 'Transfer Order %1 %2 for item request %3 %4 not found.', Comment = '%1 = transfer order, %2 = transfer order line, %3 = item request, %4 = item request line';
        InequalQtyErr: Label 'The Quantity of transfer order %1 %2 and item request %3 %4 are inequal!', Comment = '%1 = transfer order, %2 = transfer order line, %3 = item request, %4 = item request line';
    begin
        TransferHeader.Reset();
        TransferHeader.SetRange("BET FN Source No", BETFNItemRequestHeader."No.");
        if TransferHeader.IsEmpty() then
            Error(TransferOrderNotFoundErr, TransferHeader."No.", BETFNItemRequestLine."Document No.");

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                TransferLine.Reset();
                TransferLine.SetRange("BET FN Source Type", Database::"BET FN Item Request Line");
                TransferLine.SetRange("BET FN Source No", BETFNItemRequestLine."Document No.");
                TransferLine.SetRange("BET FN Source Line No", BETFNItemRequestLine."Line No.");
                TransferLine.CalcSums(Quantity);

                if TransferLine.IsEmpty() then
                    Error(TransferOrderLineNotFoundErr, TransferLine."Document No.", TransferLine."Line No.", BETFNItemRequestLine."Document No.", BETFNItemRequestLine."Line No.");
                if TransferLine.Quantity <> BETFNItemRequestLine.Quantity then
                    Error(InequalQtyErr, TransferLine."Document No.", TransferLine."Line No.", BETFNItemRequestLine."Document No.", BETFNItemRequestLine."Line No.");
            until BETFNItemRequestLine.Next() = 0;
    end;

    procedure VerifyItemRequestQtyAfterTransOrdPost(BETFNItemRequestHeader: Record "BET FN Item Request Header"; isSubset: Boolean)
    var
        TransferLine: Record "Transfer Line";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        QuantityNotEqualErr: Label 'Quantity of item request %1 and transfer order %2 are not equal!', Comment = '%1 = BETFNItemRequestHeaderNo, %2 = TransferHeaderNo';
        ShippedQuantityNotEqualErr: Label 'Shipped quantity of item request %1 and transfer order %2 are not equal!', Comment = '%1 = BETFNItemRequestHeaderNo, %2 = TransferHeaderNo';
        ReceivedQuantityNotEqualErr: Label 'Received quantity of item request %1 and transfer order %2 are not equal!', Comment = '%1 = BETFNItemRequestHeaderNo, %2 = TransferHeaderNo';
    begin
        // Calc. Qty. of Item Request
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestLine.CalcSums(Quantity);
        BETFNItemRequestLine.CalcSums("Quantity Shipped");
        BETFNItemRequestLine.CalcSums("Quantity Received");

        // Calc. Qty. of Transfer Order 
        TransferLine.Reset();
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetRange("BET FN Source Type", Database::"BET FN Item Request Line");
        TransferLine.SetRange("BET FN Source No", BETFNItemRequestHeader."No.");
        TransferLine.CalcSums(Quantity);
        TransferLine.CalcSums("Quantity Shipped");
        TransferLine.CalcSums("Quantity Received");

        // Compare Qty. 
        if not TransferLine.IsEmpty() then begin
            if not isSubset then
                LibraryAssert.AreEqual(BETFNItemRequestLine.Quantity, TransferLine.Quantity,
                StrSubstNo(QuantityNotEqualErr, BETFNItemRequestHeader."No.", TransferLine."Document No."));
            LibraryAssert.AreEqual(BETFNItemRequestLine."Quantity Shipped", TransferLine."Quantity Shipped",
            StrSubstNo(ShippedQuantityNotEqualErr, BETFNItemRequestHeader."No.", TransferLine."Document No."));
            LibraryAssert.AreEqual(BETFNItemRequestLine."Quantity Received", TransferLine."Quantity Received",
            StrSubstNo(ReceivedQuantityNotEqualErr, BETFNItemRequestHeader."No.", TransferLine."Document No."));
        end else begin
            BETFNItemRequestLine.TestField("Outstanding Quantity", 0);
            BETFNItemRequestLine.TestField("Quantity Shipped");
            BETFNItemRequestLine.TestField("Quantity Received");
        end;
    end;

    procedure VerifyItemRequestQtyAfterTransOrdRejection(BETFNItemRequestHeader: Record "BET FN Item Request Header"; IsForwarding: Boolean)
    var
        TransferLine: Record "Transfer Line";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        NoTransferOrderErr: Label 'No transfer order found for item request %1!', Comment = '%1 = Item Request Header No';
        InvalidQtyErr: Label 'The item request %1 has invalid quantities.',
        Comment = '%1 = BETFNItemRequestHeaderNo';
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");

        BETFNItemRequestLine.CalcSums(Quantity);
        BETFNItemRequestLine.CalcSums("Outstanding Quantity");
        BETFNItemRequestLine.CalcSums("Quantity Shipped");
        BETFNItemRequestLine.CalcSums("Quantity Received");
        BETFNItemRequestLine.CalcSums("Canceled Quantity");

        if BETFNItemRequestLine.Quantity <> BETFNItemRequestLine."Outstanding Quantity" +
                                            BETFNItemRequestLine."Quantity Shipped" +
                                            BETFNItemRequestLine."Canceled Quantity"
        then
            Error(InvalidQtyErr, BETFNItemRequestHeader."No.");

        if IsForwarding then begin
            if TransferLine.IsEmpty() then
                Error(NoTransferOrderErr, BETFNItemRequestHeader."No.");

            BETFNItemRequestLine.TestField("Canceled Quantity", 0);
            BETFNItemRequestLine.TestField("Outstanding Quantity");
        end else
            if BETFNItemRequestLine."Canceled Quantity" = 0 then
                Error(InvalidQtyErr, BETFNItemRequestHeader."No.")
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
        TransferLine: Record "Transfer Line";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TransferOrderPage: TestPage "Transfer Order";
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                TransferLine.Reset();
                TransferLine.LockTable();
                TransferLine.SetRange("BET FN Source No", BETFNItemRequestLine."Document No.");
                TransferLine.SetRange("BET FN Source Line No", BETFNItemRequestLine."Line No.");
                TransferLine.FindFirst();
                if PostAll then
                    TransferLine.Validate("Qty. to Ship", TransferLine."Outstanding Quantity")
                else
                    if TransferLine."Outstanding Quantity" > 1 then
                        TransferLine.Validate("Qty. to Ship", TransferLine."Outstanding Quantity" - 1)
                    else
                        TransferLine.Validate("Qty. to Ship", TransferLine."Outstanding Quantity");
                TransferLine.Modify();
            until BETFNItemRequestLine.Next() = 0;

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
        TransferLine: Record "Transfer Line";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TransferOrderPage: TestPage "Transfer Order";
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                TransferLine.Reset();
                TransferLine.LockTable();
                TransferLine.SetRange("BET FN Source No", BETFNItemRequestLine."Document No.");
                TransferLine.SetRange("BET FN Source Line No", BETFNItemRequestLine."Line No.");
                TransferLine.FindFirst();
                if PostAll then
                    TransferLine.Validate("Qty. to Receive", TransferLine."Quantity Shipped")
                else
                    if TransferLine."Quantity Shipped" > 1 then
                        TransferLine.Validate("Qty. to Receive", TransferLine."Quantity Shipped" - 1)
                    else
                        TransferLine.Validate("Qty. to Receive", TransferLine."Quantity Shipped");
                TransferLine.Modify();
            until BETFNItemRequestLine.Next() = 0;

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
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
    begin
        TransferHeader.Reset();
        TransferHeader.SetRange("BET FN Source Type2", TransferHeader."BET FN Source Type2"::"Item Request");
        TransferHeader.SetRange("BET FN Source No", BETFNItemRequestHeader."No.");
        TransferHeader.FindSet();
        repeat
            TransferLine.Reset();
            TransferLine.SetRange("Document No.", TransferHeader."No.");
            if TransferLine.FindSet() then
                repeat
                    TransferLine.Validate(Quantity, TransferLine.Quantity - 1);
                    TransferLine.Modify();
                until TransferLine.Next() = 0;
        until TransferHeader.Next() = 0;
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
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                BETFNItemRequestLine.Validate(Quantity, BETFNItemRequestLine.Quantity + IncreasedQuantity);
                BETFNItemRequestLine.Modify();
            until BETFNItemRequestLine.Next() = 0;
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

    local procedure RandBool(): Boolean
    var
        RandInt: Integer;
    begin
        RandInt := LibraryRandom.RandIntInRange(0, 1);

        if RandInt = 0 then
            exit(false);
        exit(true);
    end;

    procedure SetMandatoryContactFields()
    begin
        GetSetup();
        BETFNItemRequestSetup."Salesperson mandatory" := RandBool();
        BETFNItemRequestSetup."Address mandatory" := RandBool();
        BETFNItemRequestSetup."Post-Code mandatory" := RandBool();
        BETFNItemRequestSetup."City mandatory" := RandBool();
        BETFNItemRequestSetup."Country/Region mandatory" := RandBool();
        BETFNItemRequestSetup."E-Mail mandatory" := RandBool();
        BETFNItemRequestSetup."Phone No. mandatory" := RandBool();
        BETFNItemRequestSetup.Modify();
    end;

    procedure SetContactInformed(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        BETFNItemRequestHeader."Contact informed" := true;
        BETFNItemRequestHeader.Modify();
    end;

    internal procedure SetCompleteTransferOrder(isComplete: Boolean)
    begin
        GetFashionSetup();
        BETFNFashionSetup."Complete Transfer Order" := isComplete;
        BETFNFashionSetup.Modify();
    end;

    local procedure GetFashionSetup()
    begin
        if FashionSetupRead then
            exit;
        BETFNFashionSetup.Get();
        FashionSetupRead := true;
    end;

    procedure AddCancelReasonOnLines(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        TransferLine: Record "Transfer Line";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNCancelReason: Record "BET FN Cancel Reason";
    begin
        BETFNCancelReason.Init();
        BETFNCancelReason.Code := LibraryUtility.GenerateRandomCode(BETFNCancelReason.FieldNo(Code), Database::"BET FN Cancel Reason");
        BETFNCancelReason.Description := 'Test Reason';
        BETFNCancelReason.Insert();

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                TransferLine.Reset();
                TransferLine.SetRange("BET FN Source No", BETFNItemRequestLine."Document No.");
                TransferLine.SetRange("BET FN Source Line No", BETFNItemRequestLine."Line No.");
                TransferLine.FindSet(true);
                repeat
                    TransferLine.Validate("BET FN Cancel Reason Code", BETFNCancelReason.Code);
                    TransferLine.Modify();
                until TransferLine.Next() = 0;
            until BETFNItemRequestLine.Next() = 0;
    end;

    #endregion

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateItemRequestHeaders(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; var IsHandled: Boolean)
    begin
    end;
}