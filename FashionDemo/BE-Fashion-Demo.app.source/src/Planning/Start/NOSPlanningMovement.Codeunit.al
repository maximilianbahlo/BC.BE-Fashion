namespace BeTerna.Fashion.Demo.Planning;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Purchase;
using BeTerna.Fashion.Demo.Sales;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoData.Inventory;
using Microsoft.DemoTool.Helpers;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Posting;
using Microsoft.Purchases.Vendor;
using Microsoft.Sales.Customer;

codeunit 5399193 "NOS Planning Movement"
{
    Access = Internal;
    Permissions =
        tabledata Customer = r,
        tabledata Item = r,
        tabledata "Item Ledger Entry" = r,
        tabledata Location = r,
        tabledata Vendor = r;

    var
        MissingRecordErr: Label '%1 %2 required for NOS demo data was not found.', Comment = '%1 = table caption, %2 = record key';

    internal procedure PostItemMovement(ItemNo: Code[20]; ColourCode: Code[35]; EntryType: Enum "Item Ledger Entry Type"; SourceNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; PostingDate: Date; DocumentNo: Code[20]; Quantity: Decimal)
    var
        Item: Record Item;
        Location: Record Location;
        ItemJournalLine: Record "Item Journal Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        CreateItemJournalTemplate: Codeunit "Create Item Journal Template";
        EnsureItemJournalBatch: Codeunit "Ensure Item Journal Batch";
        ContosoUtilities: Codeunit "Contoso Utilities";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        ExpectedQuantity: Decimal;
        PostingErr: Label 'The NOS demo posting %1 did not create the expected quantity for variant %2 at location %3.', Comment = '%1 = document number, %2 = variant code, %3 = location code';
    begin
        ItemLedgerEntry.SetRange("Document No.", DocumentNo);
        ItemLedgerEntry.SetRange("Entry Type", EntryType);
        ItemLedgerEntry.SetRange("Item No.", ItemNo);
        ItemLedgerEntry.SetRange("Variant Code", VariantCode);
        ItemLedgerEntry.SetRange("Location Code", LocationCode);
        if not ItemLedgerEntry.IsEmpty() then
            exit;
        Location.SetLoadFields("Bin Mandatory", "Directed Put-away and Pick");
        if not Location.Get(LocationCode) then
            Error(MissingRecordErr, Location.TableCaption(), LocationCode);
        Location.TestField("Bin Mandatory", false);
        Location.TestField("Directed Put-away and Pick", false);
        Item.SetLoadFields("No.", "Unit Cost", "Unit Price");
        if not Item.Get(ItemNo) then
            Error(MissingRecordErr, Item.TableCaption(), ItemNo);
        EnsureItemJournalBatch.EnsureDefaultItemJournalBatch();
        ItemJournalLine.Init();
        ItemJournalLine.Validate("Journal Template Name", CreateItemJournalTemplate.ItemJournalTemplate());
        ItemJournalLine.Validate("Journal Batch Name", ContosoUtilities.GetDefaultBatchNameLbl());
        ItemJournalLine.Validate("Posting Date", PostingDate);
        ItemJournalLine.Validate("Entry Type", EntryType);
        ItemJournalLine.Validate("Document No.", DocumentNo);
        ItemJournalLine.Validate("Item No.", Item."No.");
        ItemJournalLine.Validate("Variant Code", VariantCode);
        ItemJournalLine.Validate("Location Code", LocationCode);
        SetItemJournalSource(ItemJournalLine, SourceNo);
        ItemJournalLine.Validate(Quantity, Quantity);
        if EntryType = EntryType::Sale then
            ItemJournalLine.Validate("Unit Amount", Item."Unit Price")
        else
            ItemJournalLine.Validate("Unit Amount", Item."Unit Cost");
        ItemJnlPostLine.RunWithCheck(ItemJournalLine);

        ExpectedQuantity := Quantity;
        if EntryType = EntryType::Sale then
            ExpectedQuantity := -ExpectedQuantity;
        ItemLedgerEntry.SetRange("Posting Date", PostingDate);
        ItemLedgerEntry.SetRange("Source Type", ItemJournalLine."Source Type");
        ItemLedgerEntry.SetRange("Source No.", SourceNo);
        ItemLedgerEntry.SetRange("BET FN Colour", ColourCode);
        ItemLedgerEntry.CalcSums(Quantity);
        if ItemLedgerEntry.Quantity <> ExpectedQuantity then
            Error(PostingErr, DocumentNo, VariantCode, LocationCode);
    end;

    internal procedure GetCustomerNo(): Code[20]
    var
        Customer: Record Customer;
        CustomerNameLabels: Codeunit "Customer Name Labels";
        AllAddressLabels: Codeunit "All Address Labels";
        ShippingLabels: Codeunit "Shipping Labels";
    begin
        Customer.SetLoadFields("No.");
        Customer.SetRange(Name, CustomerNameLabels.GetCustomerNameTrendyWaysGmbHLbl());
        Customer.SetRange(Address, AllAddressLabels.GetAddressKarlLiebknechtStrae456Lbl());
        Customer.SetRange("Shipment Method Code", ShippingLabels.GetCostAndFreightShipmentMethodCode());
        if not Customer.FindFirst() then
            Error(MissingRecordErr, Customer.TableCaption(), CustomerNameLabels.GetCustomerNameTrendyWaysGmbHLbl());
        exit(Customer."No.");
    end;

    local procedure SetItemJournalSource(var ItemJournalLine: Record "Item Journal Line"; SourceNo: Code[20])
    var
        Customer: Record Customer;
        Vendor: Record Vendor;
    begin
        if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Sale then begin
            Customer.SetLoadFields("Gen. Bus. Posting Group");
            if not Customer.Get(SourceNo) then
                Error(MissingRecordErr, Customer.TableCaption(), SourceNo);
            ItemJournalLine."Source Type" := ItemJournalLine."Source Type"::Customer;
            ItemJournalLine.Validate("Gen. Bus. Posting Group", Customer."Gen. Bus. Posting Group");
        end else begin
            Vendor.SetLoadFields("Gen. Bus. Posting Group");
            if not Vendor.Get(SourceNo) then
                Error(MissingRecordErr, Vendor.TableCaption(), SourceNo);
            ItemJournalLine."Source Type" := ItemJournalLine."Source Type"::Vendor;
            ItemJournalLine.Validate("Gen. Bus. Posting Group", Vendor."Gen. Bus. Posting Group");
        end;
        ItemJournalLine.Validate("Source No.", SourceNo);
    end;
}