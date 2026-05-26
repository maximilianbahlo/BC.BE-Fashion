#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594437 "BET FD Create OUT DESADV"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateOUTDESADVs();
    end;

    /// <summary>
    /// Creates EDI document OUT DESADV
    /// </summary>
    local procedure CreateOUTDESADVs()
    begin
        CreateOUTDESADV('10200', '203-0048');
        CreateOUTDESADV('11000', '141508');
    end;

    /// <summary>
    /// Creates OUT DESADV
    /// </summary>
    /// <param name="CustomerNo"></param>
    /// <param name="ItemNo"></param>
    local procedure CreateOUTDESADV(CustomerNo: Code[20]; ItemNo: Text[20])
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        SalesShipmentHeader: Record "Sales Shipment Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        SalesPost: Codeunit "Sales-Post";
        BETFNEDIOutProcessingType: Enum "BET FN EDI OUT Processing Type";
    begin
        Customer.Get(CustomerNo);

        BETFNEDIPartner.Get(Customer."BET FN EDI Partner Code");
        BETFNEDIPartner."Create OUT DESADV" := true;
        BETFNEDIPartner.Modify();

        CreateSalesOrder(SalesHeader, CustomerNo, ItemNo, '101', '1');
        ReleaseSalesDocument.PerformManualRelease(SalesHeader);

        SalesHeader.Ship := true;
        SalesHeader.Receive := true;
        SalesHeader.Invoice := true;
        SalesHeader.Modify(true);

        SalesPost.SetSuppressCommit(true);
        SalesPost.Run(SalesHeader);

        SalesShipmentHeader.Reset();
        SalesShipmentHeader.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentHeader.FindFirst();
        BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Shipment Header", 0, SalesShipmentHeader."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, BETFNEDIOutProcessingType::"Sales Order Release");
        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);
    end;


    /// <summary>
    /// Creates fashion Sales Order
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="CustomerCode"></param>
    /// <param name="ItemNo"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VariantCode"></param>
    local procedure CreateSalesOrder(var SalesHeader: Record "Sales Header"; CustomerCode: Code[20]; ItemNo: Code[20]; LocationCode: Code[10]; VariantCode: Code[10])
    var
        SalesLine: Record "Sales Line";
        BETFNOrderType: Record "BET FN Order Type";
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";
        RecordRef: RecordRef;
    begin
        //Header
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", CustomerCode);
        SalesHeader.Modify(true);
        BETFNOrderType.Reset();
        BETFNOrderType.SetRange(Type, BETFNOrderType.Type::Sale);
        BETFNOrderType.SetRange("Check Availability", false);
        BETFNOrderType.FindLast();
        SalesHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        SalesHeader."BET FN Order Season" := '24/1';
        SalesHeader.Validate("Location Code", LocationCode);
        SalesHeader.Modify(true);

        //Line
        SalesLine.Init();
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        RecordRef.GetTable(SalesLine);
        SalesLine."Line No." := BETFDLibUtility.GetNewLineNo(RecordRef, SalesLine.FieldNo("Line No."));
        SalesLine.Validate(Type, SalesLine.Type::Item);
        SalesLine.Validate("No.", ItemNo);
        SalesLine.Validate("Variant Code", VariantCode);
        SalesLine.Validate(Quantity, 10);
        SalesLine.Validate("Qty. to Ship", 10);
        SalesLine.Validate("Qty. to Invoice", 10);
        SalesLine.Insert(true);
    end;
}