namespace BeTerna.Fashion.Foundation.VisualDocOverview;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Transfer;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using Microsoft.Utilities;
using Microsoft.Warehouse.Document;
using System.Utilities;

codeunit 5407623 "Visual Doc. Mgt."
{
    Access = Public;

    internal procedure GetVisualDocBufferBySource(SourceType: Integer; SourceSubType: Integer; SourceNo: Code[20]; var VisualDocBuffer: Record "Visual Doc. Buffer"; VisualDocSortingBy: Enum BeTerna.Fashion.Foundation.VisualDocOverview."Visual Doc. Sorting By")
    var
        NextEntryNo: Integer;
    begin
        NextEntryNo := 1;
        VisualDocBuffer.Reset();
        VisualDocBuffer.DeleteAll();

        case SourceType of
            Database::"Sales Line":
                GetVisualDocBufferFromSalesLine(SourceSubType, SourceNo, VisualDocBuffer, NextEntryNo);
            Database::"Purchase Line":
                GetVisualDocBufferFromPurchaseLine(SourceSubType, SourceNo, VisualDocBuffer, NextEntryNo);
            Database::"Transfer Line":
                GetVisualDocBufferFromTransferLine(SourceNo, VisualDocBuffer, NextEntryNo);
            Database::"Warehouse Receipt Line":
                GetVisualDocBufferFromWarehouseReceiptLine(SourceNo, VisualDocBuffer, NextEntryNo);
            Database::"Warehouse Shipment Line":
                GetVisualDocBufferFromWarehouseShipmentLine(SourceNo, VisualDocBuffer, NextEntryNo);
            Database::"BET FN Collection Header":
                GetVisualDocBufferFromCollection(SourceNo, VisualDocBuffer, NextEntryNo);
            else
                OnGetVisualDocBufferBySourceElseCase(SourceType, SourceSubType, SourceNo, VisualDocBuffer, NextEntryNo);
        end;

        SortVisualDocBuffer(VisualDocBuffer, VisualDocSortingBy);
        if VisualDocBuffer.FindFirst() then;
    end;

    internal procedure ShowVisualDocOverview(SourceType: Integer; SourceSubType: Integer; SourceNo: Code[20]; VisualDocSortingBy: Enum BeTerna.Fashion.Foundation.VisualDocOverview."Visual Doc. Sorting By")
    var
        TempVisualDocBuffer: Record "Visual Doc. Buffer" temporary;
        VisualDocOverviewPage: Page "Visual Doc. Overview";
    begin
        GetVisualDocBufferBySource(SourceType, SourceSubType, SourceNo, TempVisualDocBuffer, VisualDocSortingBy);

        Clear(VisualDocOverviewPage);
        VisualDocOverviewPage.SetSortingBy(VisualDocSortingBy);
        VisualDocOverviewPage.FillBuffer(TempVisualDocBuffer);
        VisualDocOverviewPage.Run();
    end;

    local procedure GetVisualDocBufferFromSalesLine(SourceSubType: Integer; SourceNo: Code[20]; var VisualDocBuffer: Record "Visual Doc. Buffer" temporary; var NextEntryNo: Integer)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SourceSubType);
        SalesLine.SetRange("Document No.", SourceNo);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetFilter("No.", '<>%1', '');
        SalesLine.SetFilter("Quantity (Base)", '>%1', 0);
        if SalesLine.FindSet() then
            repeat
                if InitVisualDocBuffer(VisualDocBuffer, Database::"Sales Line", SourceSubType, SourceNo, SalesLine."No.", SalesLine."BET FN Colour", SalesLine."Shipment Date", NextEntryNo) then begin
                    CopyFieldsFromItemColour(VisualDocBuffer);
                    VisualDocBuffer.Insert();
                end;
                UpdateAmounts(VisualDocBuffer, SalesLine."Quantity (Base)", SalesLine."Outstanding Qty. (Base)", SalesLine.Amount, SalesLine."Outstanding Amount");
                VisualDocBuffer.Modify();
            until SalesLine.Next() = 0;
    end;

    local procedure GetVisualDocBufferFromPurchaseLine(SourceSubType: Integer; SourceNo: Code[20]; var VisualDocBuffer: Record "Visual Doc. Buffer" temporary; var NextEntryNo: Integer)
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", SourceSubType);
        PurchaseLine.SetRange("Document No.", SourceNo);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetFilter("No.", '<>%1', '');
        PurchaseLine.SetFilter("Quantity (Base)", '>%1', 0);
        if PurchaseLine.FindSet() then
            repeat
                if InitVisualDocBuffer(VisualDocBuffer, Database::"Purchase Line", SourceSubType, SourceNo, PurchaseLine."No.", PurchaseLine."BET FN Colour", PurchaseLine."Expected Receipt Date", NextEntryNo) then begin
                    CopyFieldsFromItemColour(VisualDocBuffer);
                    VisualDocBuffer.Insert();
                end;
                UpdateAmounts(VisualDocBuffer, PurchaseLine."Quantity (Base)", PurchaseLine."Outstanding Qty. (Base)", PurchaseLine.Amount, PurchaseLine."Outstanding Amount");
                VisualDocBuffer.Modify();
            until PurchaseLine.Next() = 0;
    end;

    local procedure GetVisualDocBufferFromTransferLine(SourceNo: Code[20]; var VisualDocBuffer: Record "Visual Doc. Buffer" temporary; var NextEntryNo: Integer)
    var
        TransferLine: Record "Transfer Line";
    begin
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", SourceNo);
        TransferLine.SetFilter("Item No.", '<>%1', '');
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetFilter("Quantity (Base)", '>%1', 0);
        if TransferLine.FindSet() then
            repeat
                if InitVisualDocBuffer(VisualDocBuffer, Database::"Transfer Line", 0, SourceNo, TransferLine."Item No.", TransferLine."BET FN Colour", TransferLine."Shipment Date", NextEntryNo) then begin
                    CopyFieldsFromItemColour(VisualDocBuffer);
                    VisualDocBuffer.Insert();
                end;
                UpdateAmounts(VisualDocBuffer, TransferLine."Quantity (Base)", TransferLine."Outstanding Qty. (Base)", 0, 0);
                VisualDocBuffer.Modify();
            until TransferLine.Next() = 0;
    end;

    local procedure GetVisualDocBufferFromWarehouseReceiptLine(SourceNo: Code[20]; var VisualDocBuffer: Record "Visual Doc. Buffer" temporary; var NextEntryNo: Integer)
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", SourceNo);
        WarehouseReceiptLine.SetFilter("Item No.", '<>%1', '');
        WarehouseReceiptLine.SetFilter("Qty. (Base)", '>%1', 0);
        if WarehouseReceiptLine.FindSet() then
            repeat
                if InitVisualDocBuffer(VisualDocBuffer, Database::"Warehouse Receipt Line", 0, SourceNo, WarehouseReceiptLine."Item No.", WarehouseReceiptLine."BET FN Colour", WarehouseReceiptLine."Starting Date", NextEntryNo) then begin
                    CopyFieldsFromItemColour(VisualDocBuffer);
                    VisualDocBuffer.Insert();
                end;
                UpdateAmounts(VisualDocBuffer, WarehouseReceiptLine."Qty. (Base)", WarehouseReceiptLine."Qty. Outstanding (Base)", WarehouseReceiptLine."BET FN Amount",
                                                WarehouseReceiptLine."BET FN Amount" / WarehouseReceiptLine."Qty. (Base)" * WarehouseReceiptLine."Qty. Outstanding (Base)");
                VisualDocBuffer.Modify();
            until WarehouseReceiptLine.Next() = 0;
    end;

    local procedure GetVisualDocBufferFromWarehouseShipmentLine(SourceNo: Code[20]; var VisualDocBuffer: Record "Visual Doc. Buffer" temporary; var NextEntryNo: Integer)
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", SourceNo);
        WarehouseShipmentLine.SetFilter("Item No.", '<>%1', '');
        WarehouseShipmentLine.SetFilter("Qty. (Base)", '>%1', 0);
        if WarehouseShipmentLine.FindSet() then
            repeat
                if InitVisualDocBuffer(VisualDocBuffer, Database::"Warehouse Shipment Line", 0, SourceNo, WarehouseShipmentLine."Item No.", WarehouseShipmentLine."BET FN Colour", WarehouseShipmentLine."Shipment Date", NextEntryNo) then begin
                    CopyFieldsFromItemColour(VisualDocBuffer);
                    VisualDocBuffer.Insert();
                end;
                UpdateAmounts(VisualDocBuffer, WarehouseShipmentLine."Qty. (Base)", WarehouseShipmentLine."Qty. Outstanding (Base)", WarehouseShipmentLine."BET FN Amount",
                                                WarehouseShipmentLine."BET FN Amount" / WarehouseShipmentLine."Qty. (Base)" * WarehouseShipmentLine."Qty. Outstanding (Base)");
                VisualDocBuffer.Modify();
            until WarehouseShipmentLine.Next() = 0;
    end;

    local procedure GetVisualDocBufferFromCollection(SourceNo: Code[20]; var VisualDocBuffer: Record "Visual Doc. Buffer" temporary; var NextEntryNo: Integer)
    var
        Item: Record Item;
        ColoursAssigned: Record "BET FN Colours Assigned";
        PurchaseLine: Record "Purchase Line";
    begin
        Item.Reset();
        Item.SetCurrentKey("BET FN Collection");
        Item.SetRange("BET FN Collection", SourceNo);
        if Item.FindSet() then
            repeat
                ColoursAssigned.Reset();
                ColoursAssigned.SetRange("Item No.", Item."No.");
                if ColoursAssigned.FindSet() then
                    repeat
                        if InitVisualDocBuffer(VisualDocBuffer, Database::"BET FN Collection Header", 0, SourceNo, ColoursAssigned."Item No.", ColoursAssigned."Colour Code", 0D, NextEntryNo) then begin
                            CopyFieldsFromItemColour(VisualDocBuffer);
                            VisualDocBuffer.Insert();
                        end;
                        GetValuesFromPurchaseLines(ColoursAssigned."Item No.", ColoursAssigned."Colour Code", PurchaseLine);
                        UpdateAmounts(VisualDocBuffer, PurchaseLine."Quantity (Base)", PurchaseLine."Outstanding Qty. (Base)", PurchaseLine."BET FN Amount LCY", PurchaseLine."Outstanding Amount (LCY)");
                        VisualDocBuffer.Modify();
                    until ColoursAssigned.Next() = 0;
            until Item.Next() = 0;
    end;

    local procedure InitVisualDocBuffer(var VisualDocBuffer: Record "Visual Doc. Buffer"; SourceType: Integer; SourceSubType: Integer; SourceNo: Code[20]; ItemNo: Code[20]; ColourCode: Code[35]; ShptRcptDate: Date; var NextEntryNo: Integer): Boolean
    begin
        VisualDocBuffer.Reset();
        VisualDocBuffer.SetRange("Source Type", SourceType);
        VisualDocBuffer.SetRange("Source SubType", SourceSubType);
        VisualDocBuffer.SetRange("Source No.", SourceNo);
        VisualDocBuffer.SetRange("Item No.", ItemNo);
        VisualDocBuffer.SetRange("Colour Code", ColourCode);
        VisualDocBuffer.SetRange("Shpt./Rcpt. Date", ShptRcptDate);
        OnInitVisualDocBufferOnBeforeFind(VisualDocBuffer);
        if not VisualDocBuffer.FindFirst() then begin
            VisualDocBuffer.Init();
            VisualDocBuffer."Entry No." := NextEntryNo;
            VisualDocBuffer.Text := Format(VisualDocBuffer."Entry No.");
            VisualDocBuffer."Source Type" := SourceType;
            VisualDocBuffer."Source SubType" := SourceSubType;
            VisualDocBuffer."Source No." := SourceNo;
            VisualDocBuffer."Item No." := ItemNo;
            VisualDocBuffer."Colour Code" := ColourCode;
            VisualDocBuffer."Shpt./Rcpt. Date" := ShptRcptDate;

            NextEntryNo += 1;
        end else
            exit(false);

        exit(true);
    end;

    local procedure CopyFieldsFromItemColour(var VisualDocBuffer: Record "Visual Doc. Buffer")
    var
        Item: Record Item;
        ColoursAssigned: Record "BET FN Colours Assigned";
    begin
        if not Item.Get(VisualDocBuffer."Item No.") then
            exit;

        VisualDocBuffer."Item Description" := Item.Description;
        VisualDocBuffer.Brand := Item."BET FN Brand";
        VisualDocBuffer."Division Code" := Item."BET FN Division";
        VisualDocBuffer."Main Waregroup Code" := Item."BET FN Main Waregroup";
        VisualDocBuffer."Item Category Code" := Item."Item Category Code";
        VisualDocBuffer."Collection Code" := Item."BET FN Collection";
        GetMediaFromSource(VisualDocBuffer, Database::Item, Item.SystemId);
        if IsNullGuid(VisualDocBuffer.Image.MediaId()) and not IsNullGuid(Item.Picture.MediaId()) then
            VisualDocBuffer.Image := Item.Picture;

        if ColoursAssigned.Get(VisualDocBuffer."Item No.", VisualDocBuffer."Colour Code") then begin
            VisualDocBuffer."Colour Description" := ColoursAssigned."Colour Description";
            VisualDocBuffer."Statistic Colour" := ColoursAssigned."Statistic Colour Code";
            GetMediaFromSource(VisualDocBuffer, Database::"BET FN Colours Assigned", ColoursAssigned.SystemId);
        end;
    end;

    local procedure GetMediaFromSource(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary; SourceType: Integer; SourceId: Guid)
    var
        FashionDocument: Record "BET FN Fashion Document";
        BETFNAzureBlobStorageMgt: Codeunit "BET FN FN Doc Az Blob Stor. Ex";
        BETFNUrlStorageMgt: Codeunit "BET FN FN Doc URL Storage Ex";
        TempBlob: Codeunit "Temp Blob";
        InStr: InStream;
    begin
        FashionDocument.Reset();
        FashionDocument.SetRange("Source Table", SourceType);
        FashionDocument.SetRange("Source SystemId", SourceId);
        if FashionDocument.FindFirst() then
            case FashionDocument."Storage Type Ex" of
                FashionDocument."Storage Type Ex"::Database:
                    if not IsNullGuid(FashionDocument.Media.MediaId()) then
                        VisualDocBuffer.Image := FashionDocument.Media;
                FashionDocument."Storage Type Ex"::"Azure Blob Storage":
                    if FashionDocument."Storage Pointer" <> '' then begin
                        BETFNAzureBlobStorageMgt.FetchFileFromRemote(FashionDocument, TempBlob);
                        TempBlob.CreateInStream(InStr);
                        VisualDocBuffer.Image.ImportStream(InStr, FashionDocument.Description);
                    end;
                FashionDocument."Storage Type Ex"::URL:
                    if FashionDocument."Storage Pointer" <> '' then begin
                        BETFNUrlStorageMgt.FetchFileFromRemote(FashionDocument, TempBlob);
                        TempBlob.CreateInStream(InStr);
                        VisualDocBuffer.Image.ImportStream(InStr, FashionDocument.Description);
                    end;
            end;
    end;

    local procedure UpdateAmounts(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary; QuantityBase: Decimal; OutstandingQtyBase: Decimal; Amount: Decimal; OutstandingAmount: Decimal)
    begin
        VisualDocBuffer."Quantity (Base)" += QuantityBase;
        VisualDocBuffer."Outst. Quantity (Base)" += OutstandingQtyBase;
        VisualDocBuffer.Amount += Amount;
        VisualDocBuffer."Outst. Amount" += OutstandingAmount;
    end;

    internal procedure SortVisualDocBuffer(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary; VisualDocSortingBy: Enum BeTerna.Fashion.Foundation.VisualDocOverview."Visual Doc. Sorting By")
    var
        i: Integer;
    begin
        VisualDocBuffer.Reset();
        case VisualDocSortingBy of
            VisualDocSortingBy::" ":
                VisualDocBuffer.SetCurrentKey("Entry No.");
            VisualDocSortingBy::Item:
                VisualDocBuffer.SetCurrentKey("Item No.");
            VisualDocSortingBy::"Statistic Colour":
                VisualDocBuffer.SetCurrentKey("Statistic Colour");
            VisualDocSortingBy::Division:
                VisualDocBuffer.SetCurrentKey("Division Code");
            VisualDocSortingBy::"Main Waregroup":
                VisualDocBuffer.SetCurrentKey("Main Waregroup Code");
            VisualDocSortingBy::"Item Category":
                VisualDocBuffer.SetCurrentKey("Item Category Code");
            VisualDocSortingBy::Brand:
                VisualDocBuffer.SetCurrentKey(Brand);
            VisualDocSortingBy::Collection:
                VisualDocBuffer.SetCurrentKey("Collection Code");
            VisualDocSortingBy::"Shpt./Rcpt. Date":
                VisualDocBuffer.SetCurrentKey("Shpt./Rcpt. Date");
        end;

        if VisualDocBuffer.FindSet() then begin
            i := 1;
            repeat
                case VisualDocSortingBy of
                    VisualDocSortingBy::" ":
                        VisualDocBuffer.Text := Format(VisualDocBuffer."Entry No.");
                    VisualDocSortingBy::Item:
                        VisualDocBuffer.Text := Format(VisualDocSortingBy) + ' ' + VisualDocBuffer."Item No.";
                    VisualDocSortingBy::"Statistic Colour":
                        VisualDocBuffer.Text := Format(VisualDocSortingBy) + ' ' + VisualDocBuffer."Statistic Colour";
                    VisualDocSortingBy::Division:
                        VisualDocBuffer.Text := Format(VisualDocSortingBy) + ' ' + VisualDocBuffer."Division Code";
                    VisualDocSortingBy::"Main Waregroup":
                        VisualDocBuffer.Text := Format(VisualDocSortingBy) + ' ' + VisualDocBuffer."Main Waregroup Code";
                    VisualDocSortingBy::"Item Category":
                        VisualDocBuffer.Text := Format(VisualDocSortingBy) + ' ' + VisualDocBuffer."Item Category Code";
                    VisualDocSortingBy::Brand:
                        VisualDocBuffer.Text := Format(VisualDocSortingBy) + ' ' + VisualDocBuffer.Brand;
                    VisualDocSortingBy::Collection:
                        VisualDocBuffer.Text := Format(VisualDocSortingBy) + ' ' + VisualDocBuffer."Collection Code";
                    VisualDocSortingBy::"Shpt./Rcpt. Date":
                        VisualDocBuffer.Text := Format(VisualDocSortingBy) + ' ' + Format(VisualDocBuffer."Shpt./Rcpt. Date");
                end;
                VisualDocBuffer."Sequence No." := i;
                VisualDocBuffer.Modify();
                i += 1;
            until VisualDocBuffer.Next() = 0;

            VisualDocBuffer.SetCurrentKey("Sequence No.");
            VisualDocBuffer.FindFirst();
        end;
    end;

    internal procedure OpenItemCard(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        Item: Record Item;
    begin
        Item.Get(VisualDocBuffer."Item No.");
        Item.SetRecFilter();

        Page.Run(Page::"Item Card", Item);
    end;

    internal procedure CancelPosition(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary; VisualDocSortingBy: Enum BeTerna.Fashion.Foundation.VisualDocOverview."Visual Doc. Sorting By")
    var
        NotSupportedErr: Label 'Cancel position is only supported for sales and purchase documents.';
    begin
        case VisualDocBuffer."Source Type" of
            Database::"Sales Line",
            Database::"Purchase Line":
                CancelDocumentLine(VisualDocBuffer);
            else
                Error(NotSupportedErr);
        end;

        ShowVisualDocOverview(VisualDocBuffer."Source Type", VisualDocBuffer."Source SubType", VisualDocBuffer."Source No.", VisualDocSortingBy);
    end;

    local procedure CancelDocumentLine(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        NothingToCancelErr: Label 'The selected position has no outstanding quantity and cannot be cancelled.';
    begin
        if VisualDocBuffer."Outst. Quantity (Base)" = 0 then
            Error(NothingToCancelErr);

        case VisualDocBuffer."Source Type" of
            Database::"Sales Line":
                CancelSalesLine(VisualDocBuffer);
            Database::"Purchase Line":
                CancelPurchaseLine(VisualDocBuffer);
        end;
    end;

    local procedure CancelSalesLine(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        SalesLine: Record "Sales Line";
        SalesLineFunctions: Codeunit "BET FN Sales Line Functions";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", VisualDocBuffer."Source SubType");
        SalesLine.SetRange("Document No.", VisualDocBuffer."Source No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", VisualDocBuffer."Item No.");
        SalesLine.SetRange("BET FN Colour", VisualDocBuffer."Colour Code");
        SalesLine.SetRange("Shipment Date", VisualDocBuffer."Shpt./Rcpt. Date");
        if not SalesLine.IsEmpty() then
            SalesLineFunctions.BETFNCancelSelectedLines(SalesLine, true);
    end;

    local procedure CancelPurchaseLine(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        PurchaseLine: Record "Purchase Line";
        PurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", VisualDocBuffer."Source SubType");
        PurchaseLine.SetRange("Document No.", VisualDocBuffer."Source No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", VisualDocBuffer."Item No.");
        PurchaseLine.SetRange("BET FN Colour", VisualDocBuffer."Colour Code");
        PurchaseLine.SetRange("Expected Receipt Date", VisualDocBuffer."Shpt./Rcpt. Date");
        if not PurchaseLine.IsEmpty() then
            PurchaseLineFunctions.BETFNCancelSelectedLines(PurchaseLine, true);
    end;

    local procedure GetValuesFromPurchaseLines(ItemNo: Code[20]; ColourCode: Code[35]; var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("No.", Type);
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", ItemNo);
        PurchaseLine.SetRange("BET FN Colour", ColourCode);
        if not PurchaseLine.IsEmpty() then
            PurchaseLine.CalcSums("Quantity (Base)", "Outstanding Qty. (Base)", "BET FN Amount LCY", "Outstanding Amount (LCY)")
        else
            Clear(PurchaseLine);
    end;

    internal procedure OpenAvailability(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        BETFNItemAvailabilityMtx: Page "BET FN Item Availability Mtx";
    begin
        Clear(BETFNItemAvailabilityMtx);
        BETFNItemAvailabilityMtx.SetItemNoFilter(VisualDocBuffer."Item No.");
        if VisualDocBuffer."Colour Code" <> '' then
            BETFNItemAvailabilityMtx.SetColourFilter(VisualDocBuffer."Colour Code");
        BETFNItemAvailabilityMtx.RunModal();
    end;

    internal procedure OpenAdvancedInventoryInformation(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        BETFNAdvancedInvtInfo: Page "BET FN Advanced Invt Info";
    begin
        Clear(BETFNAdvancedInvtInfo);
        BETFNAdvancedInvtInfo.SetItemFilter(VisualDocBuffer."Item No.");
        if VisualDocBuffer."Colour Code" <> '' then
            BETFNAdvancedInvtInfo.SetColourFilter(VisualDocBuffer."Colour Code");
        BETFNAdvancedInvtInfo.Run();
    end;

    internal procedure OpenItemsByColoursAndSizes(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        BETFNInventoryMatrix: Page "BET FN Inventory Matrix";
    begin
        Clear(BETFNInventoryMatrix);
        BETFNInventoryMatrix.SetItemFilter(VisualDocBuffer."Item No.");
        if VisualDocBuffer."Colour Code" <> '' then
            BETFNInventoryMatrix.SetColourFilter(VisualDocBuffer."Colour Code");
        BETFNInventoryMatrix.RunModal();
    end;

    internal procedure OpenPurchaseOrders(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
    begin
        PurchLine.Reset();
        PurchLine.SetCurrentKey("Document Type", Type, "No.");
        PurchLine.FilterGroup(3);
        PurchLine.SetRange("Document Type", VisualDocBuffer."Source SubType");
        PurchLine.SetRange(Type, PurchLine.Type::Item);
        PurchLine.SetRange("No.", VisualDocBuffer."Item No.");
        PurchLine.SetRange("BET FN Colour", VisualDocBuffer."Colour Code");
        PurchLine.FilterGroup(0);

        if VisualDocBuffer."Source Type" = Database::"Purchase Line" then begin
            PurchHeader.Get(Enum::"Purchase Document Type".FromInteger(VisualDocBuffer."Source SubType"), VisualDocBuffer."Source No.");
            PurchLine.SetRange("Buy-from Vendor No.", PurchHeader."Buy-from Vendor No.");
        end;

        Page.Run(Page::"Purchase Orders", PurchLine);
    end;

    internal procedure OpenPurchaseReceipts(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        PurchHeader: Record "Purchase Header";
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        PurchRcptLine.Reset();
        PurchRcptLine.SetCurrentKey(Type, "No.");
        PurchRcptLine.FilterGroup(3);
        PurchRcptLine.SetRange(Type, PurchRcptLine.Type::Item);
        PurchRcptLine.SetRange("No.", VisualDocBuffer."Item No.");
        PurchRcptLine.SetRange("BET FN Colour", VisualDocBuffer."Colour Code");
        PurchRcptLine.FilterGroup(0);

        if VisualDocBuffer."Source Type" = Database::"Purchase Line" then begin
            PurchHeader.Get(Enum::"Purchase Document Type".FromInteger(VisualDocBuffer."Source SubType"), VisualDocBuffer."Source No.");
            PurchRcptLine.SetRange("Buy-from Vendor No.", PurchHeader."Buy-from Vendor No.");
        end;

        Page.Run(Page::"Purch. Receipt Lines", PurchRcptLine);
    end;

    internal procedure OpenPurchaseInvoices(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        PurchHeader: Record "Purchase Header";
        PurchInvoiceLine: Record "Purch. Inv. Line";
    begin
        PurchInvoiceLine.Reset();
        PurchInvoiceLine.SetCurrentKey(Type, "No.");
        PurchInvoiceLine.FilterGroup(3);
        PurchInvoiceLine.SetRange(Type, PurchInvoiceLine.Type::Item);
        PurchInvoiceLine.SetRange("No.", VisualDocBuffer."Item No.");
        PurchInvoiceLine.SetRange("BET FN Colour", VisualDocBuffer."Colour Code");
        PurchInvoiceLine.FilterGroup(0);

        if VisualDocBuffer."Source Type" = Database::"Purchase Line" then begin
            PurchHeader.Get(Enum::"Purchase Document Type".FromInteger(VisualDocBuffer."Source SubType"), VisualDocBuffer."Source No.");
            PurchInvoiceLine.SetRange("Buy-from Vendor No.", PurchHeader."Buy-from Vendor No.");
        end;

        Page.Run(Page::"Posted Purchase Invoice Lines", PurchInvoiceLine);
    end;

    internal procedure OpenSalesOrders(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetCurrentKey("Document Type", Type, "No.");
        SalesLine.FilterGroup(3);
        SalesLine.SetRange("Document Type", VisualDocBuffer."Source SubType");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", VisualDocBuffer."Item No.");
        SalesLine.SetRange("BET FN Colour", VisualDocBuffer."Colour Code");
        SalesLine.FilterGroup(0);

        if VisualDocBuffer."Source Type" = Database::"Sales Line" then begin
            SalesHeader.Get(Enum::"Sales Document Type".FromInteger(VisualDocBuffer."Source SubType"), VisualDocBuffer."Source No.");
            SalesLine.SetRange("Sell-to Customer No.", SalesHeader."Sell-to Customer No.");
        end;

        Page.Run(Page::"Sales Orders", SalesLine);
    end;

    internal procedure OpenSalesShipments(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        SalesHeader: Record "Sales Header";
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetCurrentKey(Type, "No.");
        SalesShipmentLine.FilterGroup(3);
        SalesShipmentLine.SetRange(Type, SalesShipmentLine.Type::Item);
        SalesShipmentLine.SetRange("No.", VisualDocBuffer."Item No.");
        SalesShipmentLine.SetRange("BET FN Colour", VisualDocBuffer."Colour Code");
        SalesShipmentLine.FilterGroup(0);

        if VisualDocBuffer."Source Type" = Database::"Sales Line" then begin
            SalesHeader.Get(Enum::"Sales Document Type".FromInteger(VisualDocBuffer."Source SubType"), VisualDocBuffer."Source No.");
            SalesShipmentLine.SetRange("Sell-to Customer No.", SalesHeader."Sell-to Customer No.");
        end;

        Page.Run(Page::"Sales Shipment Lines", SalesShipmentLine);
    end;

    internal procedure OpenSalesInvoices(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    var
        SalesHeader: Record "Sales Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetCurrentKey(Type, "No.");
        SalesInvoiceLine.FilterGroup(3);
        SalesInvoiceLine.SetRange(Type, SalesInvoiceLine.Type::Item);
        SalesInvoiceLine.SetRange("No.", VisualDocBuffer."Item No.");
        SalesInvoiceLine.SetRange("BET FN Colour", VisualDocBuffer."Colour Code");
        SalesInvoiceLine.FilterGroup(0);

        if VisualDocBuffer."Source Type" = Database::"Sales Line" then begin
            SalesHeader.Get(Enum::"Sales Document Type".FromInteger(VisualDocBuffer."Source SubType"), VisualDocBuffer."Source No.");
            SalesInvoiceLine.SetRange("Sell-to Customer No.", SalesHeader."Sell-to Customer No.");
        end;

        Page.Run(Page::"Posted Sales Invoice Lines", SalesInvoiceLine);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetVisualDocBufferBySourceElseCase(SourceType: Integer; SourceSubType: Integer; SourceNo: Code[20]; var VisualDocBuffer: Record "Visual Doc. Buffer" temporary; NextEntryNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitVisualDocBufferOnBeforeFind(var VisualDocBuffer: Record "Visual Doc. Buffer" temporary)
    begin
    end;
}