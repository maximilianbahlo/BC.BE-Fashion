namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.Fashion.Demo.Inventory;

/// <summary>
/// Seeds open item request documents for the merchandise demo module.
/// </summary>
/// <remarks>
/// This codeunit creates user-facing item requests only. It intentionally does not
/// create transfer orders or posted follow-up documents.
/// </remarks>
codeunit 5399165 "Create Item Requests"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Item Request Header" = RIMD,
        tabledata "BET FN Item Request Line" = RIMD;

    var
        LocationModule: Codeunit "Create Fashion Location";
        FashionItem: Codeunit "Create Fashion Item";
        VariantModule: Codeunit "Create Item Variant";
        DemoLeipzigItemRequestSourceNoTok: Label 'DEMO-IR-LEI-01', Locked = true;
        DemoViennaItemRequestSourceNoTok: Label 'DEMO-IR-VIE-01', Locked = true;
        DemoMunichItemRequestSourceNoTok: Label 'DEMO-IR-MUC-01', Locked = true;


    trigger OnRun()
    begin
        CreateLeipzigItemRequest();
        CreateViennaItemRequest();
        CreateMunichItemRequest();
    end;

    local procedure CreateLeipzigItemRequest()
    var
        ItemRequestHeader: Record "BET FN Item Request Header";
    begin
        if not InitializeItemRequest(
            ItemRequestHeader,
            DemoLeipzigItemRequestSourceNoTok,
            LocationModule.CreateLocationLeipzig(),
            CalcDate('<-5D>', WorkDate()),
            'Lina',
            'Hartmann',
            'lina.hartmann@example.com',
            '+49 341 555 0101')
        then
            exit;

        InsertItemRequestLine(
            ItemRequestHeader,
            FashionItem.CreateItemPantsSlimRift(),
            CopyStr(VariantModule.CreateItemPantsSlimRiftVariant100().Code, 1, 10),
            2);
    end;

    local procedure CreateViennaItemRequest()
    var
        ItemRequestHeader: Record "BET FN Item Request Header";
    begin
        if not InitializeItemRequest(
            ItemRequestHeader,
            DemoViennaItemRequestSourceNoTok,
            LocationModule.CreateLocationVienna(),
            CalcDate('<-3D>', WorkDate()),
            'Mara',
            'Steiner',
            'mara.steiner@example.com',
            '+43 1 555 0102')
        then
            exit;

        InsertItemRequestLine(
            ItemRequestHeader,
            FashionItem.CreateItemJeggingsSlimFitEnigma(),
            CopyStr(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant1().Code, 1, 10),
            1);
    end;

    local procedure CreateMunichItemRequest()
    var
        ItemRequestHeader: Record "BET FN Item Request Header";
    begin
        if not InitializeItemRequest(
            ItemRequestHeader,
            DemoMunichItemRequestSourceNoTok,
            LocationModule.CreateLocationMunich(),
            CalcDate('<-1D>', WorkDate()),
            'Nora',
            'Keller',
            'nora.keller@example.com',
            '+49 89 555 0103')
        then
            exit;

        InsertItemRequestLine(
            ItemRequestHeader,
            FashionItem.CreateItemPantPerfectSlimQuasar(),
            CopyStr(VariantModule.CreateItemPantPerfectSlimQuasarVariant2().Code, 1, 10),
            3);
    end;

    local procedure InitializeItemRequest(var ItemRequestHeader: Record "BET FN Item Request Header"; SourceNo: Code[20]; LocationCode: Code[10]; OrderDate: Date; FirstName: Text[30]; LastName: Text[30]; EmailAddress: Text[80]; PhoneNo: Text[30]): Boolean
    begin
        ItemRequestHeader.Reset();
        ItemRequestHeader.SetRange("Source Type", 0);
        ItemRequestHeader.SetRange("Source Subtype", 0);
        ItemRequestHeader.SetRange("Source No.", SourceNo);
        if ItemRequestHeader.FindFirst() then
            exit(false);

        Clear(ItemRequestHeader);
        ItemRequestHeader.Init();
        ItemRequestHeader.Validate("No.");
        ItemRequestHeader.Insert(true);
        ItemRequestHeader.Validate("Order Date", OrderDate);
        ItemRequestHeader.Validate("Location Code", LocationCode);
        ItemRequestHeader.Validate("Is New Contact", true);
        ItemRequestHeader.Validate("First Name", FirstName);
        ItemRequestHeader.Validate(Surname, LastName);
        ItemRequestHeader."E-Mail" := EmailAddress;
        ItemRequestHeader."Phone No." := PhoneNo;
        ItemRequestHeader."Source Type" := 0;
        ItemRequestHeader."Source Subtype" := 0;
        ItemRequestHeader."Source No." := SourceNo;
        ItemRequestHeader.Modify(false);

        exit(true);
    end;

    local procedure InsertItemRequestLine(ItemRequestHeader: Record "BET FN Item Request Header"; ItemNo: Code[20]; VariantCode: Code[10]; RequestedQuantity: Decimal)
    var
        ItemRequestLine: Record "BET FN Item Request Line";
        ReleaseItemRequest: Codeunit "BET FN Release Item Request";
        TransferFromCode: Code[10];
        NextLineNo: Integer;
    begin
        ItemRequestLine.Reset();
        ItemRequestLine.SetRange("Document No.", ItemRequestHeader."No.");
        ItemRequestLine.ReadIsolation := ItemRequestLine.ReadIsolation::UpdLock;

        if ItemRequestLine.FindLast() then
            NextLineNo := ItemRequestLine."Line No." + 10000
        else
            NextLineNo := 10000;

        ItemRequestLine.Init();
        ItemRequestLine."Document No." := ItemRequestHeader."No.";
        ItemRequestLine."Line No." := NextLineNo;
        ItemRequestLine.Validate(Type, ItemRequestLine.Type::Item);
        ItemRequestLine.Validate("Item No.", ItemNo);
        ItemRequestLine.Validate("Variant Code", VariantCode);
        ItemRequestLine.Validate(Quantity, RequestedQuantity);
        ItemRequestLine.Insert(true);

        TransferFromCode := ReleaseItemRequest.CalcTransferFromLocation(ItemRequestLine);
        if TransferFromCode <> '' then begin
            ItemRequestLine.Validate("Transfer-from Code", TransferFromCode);
            ItemRequestLine.Modify(true);
        end;
    end;
}