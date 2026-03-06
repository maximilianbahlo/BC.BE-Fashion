namespace BeTerna.Fashion.Test.Inventory;

using System.Threading;
using Microsoft.CRM.Contact;
using Microsoft.CRM.Team;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Posting;
using Microsoft.Pricing.PriceList;
using Microsoft.Warehouse.Setup;
using Microsoft.Inventory.Transfer;
using BeTerna.Fashion.Test.Pricing;

codeunit 92130 InventoryItemRequestHelper
{
    Access = Public;

    var
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryRandom: Codeunit "Library - Random";
        LibraryInventory: Codeunit "Library - Inventory";

    procedure CreateLocationGroupWithAssignments(var BETFNLocationGroup: Record "BET FN Location Group"; NoLocationAssigned: Integer): Code[10]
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

        exit(LocationGroupCode);
    end;

    procedure CreateWarehouseEmployee(var WarehouseEmployee: Record "Warehouse Employee")
    var
        Location: Record Location;
    begin
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, true);
    end;

    procedure CreateTransferRoutesForLocationGroup(var TransferRoutes: Record "Transfer Route"; LocationGroupCode: Code[10])
    var
        Location: Record Location;
        BETFNLocationAssigned: Record "BET FN Location Assigned";
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        LibraryWarehouse.CreateInTransitLocation(Location);
        CreateWarehouseEmployee(WarehouseEmployee);

        BETFNLocationAssigned.SetRange("Location Group Code", LocationGroupCode);
        BETFNLocationAssigned.FindSet();
        repeat
            TransferRoutes.Init();
            TransferRoutes."In-Transit Code" := Location.Code;
            TransferRoutes."Transfer-from Code" := BETFNLocationAssigned."Location Code";
            TransferRoutes."Transfer-to Code" := WarehouseEmployee."Location Code";
            TransferRoutes.Insert();
        until BETFNLocationAssigned.Next() = 0;
    end;

    procedure CreateDeleteItemRequestsJobQueueEntry(var JobQueueEntry: Record "Job Queue Entry")
    begin
        JobQueueEntry.Init();
        JobQueueEntry.Validate("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
        JobQueueEntry.Validate("Object ID to Run", Codeunit::"BET FN Del Rec Item Requests");
        JobQueueEntry.Insert();
    end;

    procedure GetNextItemRequestLineNo(var BETFNItemRequestLine: Record "BET FN Item Request Line"): Integer
    begin
        BETFNItemRequestLine.Reset();
        if BETFNItemRequestLine.FindLast() then
            exit(BETFNItemRequestLine."Line No." + 10000);

        exit(10000);
    end;

    procedure InsertItemRequestLine(var BETFNItemRequestLine: Record "BET FN Item Request Line"; DocumentNo: Code[20]; LineNo: Integer; ItemNo: Code[20]; VariantCode: Code[10]; LineQuantity: Integer)
    begin
        BETFNItemRequestLine.LockTable();
        BETFNItemRequestLine.Init();
        BETFNItemRequestLine."Document No." := DocumentNo;
        BETFNItemRequestLine."Line No." := LineNo;
        BETFNItemRequestLine.Validate("Item No.", ItemNo);
        BETFNItemRequestLine.Validate("Variant Code", VariantCode);
        BETFNItemRequestLine.Validate(Quantity, LineQuantity);
        BETFNItemRequestLine.Insert();
    end;

    procedure InitializeItemRequestHeader(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        Clear(BETFNItemRequestHeader);
        BETFNItemRequestHeader.Init();
        BETFNItemRequestHeader."No." := '';
        BETFNItemRequestHeader.Insert(true);
    end;

    procedure AssignSalespersonOnItemRequestHeader(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        LibrarySales: Codeunit "Library - Sales";
    begin
        LibrarySales.CreateSalesperson(SalespersonPurchaser);
        BETFNItemRequestHeader."Salesperson Code" := SalespersonPurchaser.Code;
    end;

    procedure ResolveOrCreatePersonContact(var Contact: Record Contact; var ContactNo: Code[20])
    var
        LibraryMarketing: Codeunit "Library - Marketing";
    begin
        if ContactNo = '' then
            ContactNo := LibraryMarketing.CreatePersonContactNo();

        Contact.Get(ContactNo);
    end;

    procedure PostPositiveAdjustmentForLocationGroup(ItemNo: Code[20]; VariantCode: Code[10]; LocationGroupCode: Code[10]; QuantityToPost: Integer)
    var
        BETFNLocationAssigned: Record "BET FN Location Assigned";
        ItemJournalLine: Record "Item Journal Line";
    begin
        BETFNLocationAssigned.Reset();
        BETFNLocationAssigned.SetRange("Location Group Code", LocationGroupCode);
        BETFNLocationAssigned.FindSet();
        repeat
            LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemNo, BETFNLocationAssigned."Location Code", '', QuantityToPost);
            ItemJournalLine.LockTable();
            ItemJournalLine.Validate("Variant Code", VariantCode);
            ItemJournalLine.Validate("BET FN Valuation Price", 1);
            ItemJournalLine.Modify();
            Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);
        until BETFNLocationAssigned.Next() = 0;
    end;

    procedure CreateRetailSalesPriceListForItem(ItemNo: Code[20]; var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line")
    var
        LibPriceList: Codeunit PriceListFactory;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        LibPriceList.CreateSalesPriceListForItemWithRandomPrices(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            BETFNHelpersSetup.GetRetailPriceGroup(),
            ItemNo,
            '',
            '',
            ''
        );
    end;

    procedure SetMandatoryContactFieldsRandom(var BETFNItemRequestSetup: Record "BET FN Item Request Setup")
    begin
        BETFNItemRequestSetup."Salesperson mandatory" := RandBool();
        BETFNItemRequestSetup."Address mandatory" := RandBool();
        BETFNItemRequestSetup."Post-Code mandatory" := RandBool();
        BETFNItemRequestSetup."City mandatory" := RandBool();
        BETFNItemRequestSetup."Country/Region mandatory" := RandBool();
        BETFNItemRequestSetup."E-Mail mandatory" := RandBool();
        BETFNItemRequestSetup."Phone No. mandatory" := RandBool();
        BETFNItemRequestSetup.Modify();
    end;

    procedure SetContactInformedOnItemRequest(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        BETFNItemRequestHeader."Contact informed" := true;
        BETFNItemRequestHeader.Modify();
    end;

    procedure SetCompleteTransferOrderOnFashionSetup(var BETFNFashionSetup: Record "BET FN Fashion Setup"; IsComplete: Boolean)
    begin
        BETFNFashionSetup."Complete Transfer Order" := IsComplete;
        BETFNFashionSetup.Modify();
    end;

    procedure SetNewContactFieldsOnItemRequestHeader(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; Contact: Record Contact)
    begin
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
    end;

    procedure SetExistingContactOnItemRequestHeader(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; ContactNo: Code[20])
    begin
        BETFNItemRequestHeader."Is New Contact" := false;
        BETFNItemRequestHeader.Validate("Contact No.", ContactNo);
    end;

    procedure ApplyContactOnItemRequestHeader(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; Contact: Record Contact; IsNewContact: Boolean)
    begin
        BETFNItemRequestHeader.LockTable();
        if IsNewContact then
            SetNewContactFieldsOnItemRequestHeader(BETFNItemRequestHeader, Contact)
        else
            SetExistingContactOnItemRequestHeader(BETFNItemRequestHeader, Contact."No.");
        BETFNItemRequestHeader.Modify();
    end;

    procedure AddCancelReasonOnItemRequestLines(ItemRequestDocumentNo: Code[20])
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
        BETFNItemRequestLine.SetRange("Document No.", ItemRequestDocumentNo);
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

    procedure PrepareTransferLinesForShip(ItemRequestDocumentNo: Code[20]; PostAll: Boolean)
    var
        TransferLine: Record "Transfer Line";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", ItemRequestDocumentNo);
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
    end;

    procedure PrepareTransferLinesForReceive(ItemRequestDocumentNo: Code[20]; PostAll: Boolean)
    var
        TransferLine: Record "Transfer Line";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", ItemRequestDocumentNo);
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
    end;

    procedure ReduceTransferOrderLineQtyByOne(ItemRequestDocumentNo: Code[20])
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
    begin
        TransferHeader.Reset();
        TransferHeader.SetRange("BET FN Source Type2", TransferHeader."BET FN Source Type2"::"Item Request");
        TransferHeader.SetRange("BET FN Source No", ItemRequestDocumentNo);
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

    procedure IncreaseItemRequestLineQty(ItemRequestDocumentNo: Code[20]; IncreasedQuantity: Integer)
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestLine.SetRange("Document No.", ItemRequestDocumentNo);
        if BETFNItemRequestLine.FindSet() then
            repeat
                BETFNItemRequestLine.Validate(Quantity, BETFNItemRequestLine.Quantity + IncreasedQuantity);
                BETFNItemRequestLine.Modify();
            until BETFNItemRequestLine.Next() = 0;
    end;

    procedure SetRandomQuantityOnItemRequestLines(ItemRequestDocumentNo: Code[20]; MaxRandomQty: Integer)
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", ItemRequestDocumentNo);
        if BETFNItemRequestLine.FindSet() then
            repeat
                BETFNItemRequestLine.Validate(Quantity, LibraryRandom.RandInt(MaxRandomQty));
                BETFNItemRequestLine.Modify();
            until BETFNItemRequestLine.Next() = 0;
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
}
