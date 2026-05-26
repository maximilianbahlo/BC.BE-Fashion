#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594441 "BET FD Create OUT SLSRPT"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateOUTSLSRPTs();
    end;

    var
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";

    /// <summary>
    /// Creates EDI document OUT SLSRPT
    /// </summary>
    local procedure CreateOUTSLSRPTs()
    begin
        CreateOUTSLSRPT('70001', '10200', '203-0048');
        CreateOUTSLSRPT('K00100', '11000', '141508');
    end;

    /// <summary>
    /// Creates OUT SLSRPT
    /// </summary>
    /// <param name="VendorNo"></param>
    /// <param name="CustomerNo"></param>
    /// <param name="ItemNo"></param>
    local procedure CreateOUTSLSRPT(VendorNo: Code[20]; CustomerNo: Code[20]; ItemNo: Text[20])
    var
        Vendor: Record Vendor;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        SalesHeader: Record "Sales Header";
        BETFNExportSchedule: Record "BET FN Export Schedule";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        SalesPost: Codeunit "Sales-Post";
        BETFNExportScheduleMgt: Codeunit "BET FN Export Schedule Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
    begin
        Vendor.Get(VendorNo);

        BETFNEDIPartner.Get(Vendor."BET FN EDI Partner Code");
        BETFNEDIPartner."Create OUT SLSRPT" := true;
        BETFNEDIPartner.Modify();

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.FindFirst();

        CreateSalesOrder(SalesHeader, CustomerNo, ItemNo, '101', ItemVariant.Code);
        ReleaseSalesDocument.PerformManualRelease(SalesHeader);

        SalesHeader.Ship := true;
        SalesHeader.Receive := true;
        SalesHeader.Invoice := true;
        SalesHeader.Modify(true);

        SalesPost.SetSuppressCommit(true);
        SalesPost.Run(SalesHeader);

        if not BETFNExportSchedule.Get('DEMO DATA') then begin
            BETFNExportSchedule.Init();
            BETFNExportSchedule.Code := 'DEMO DATA';
            BETFNExportSchedule."Earliest Export Date" := WorkDate();
            BETFNExportSchedule."Use for OUT SLSRPT" := true;
            BETFNExportSchedule.Insert();
        end
        else begin
            BETFNExportSchedule."Earliest Export Date" := WorkDate();
            BETFNExportSchedule.Modify();
        end;

        BETFNEDIPartner."OUT SLSRPT Export Schedule" := BETFNExportSchedule.Code;
        BETFNEDIPartner.Modify();

        BETFNExportScheduleMgt.ProcessExportSchedule(BETFNExportSchedule);

        BETFNEDIExportHeader.SetRange("Document Type", BETFNEDIExportHeader."Document Type"::"OUT SLSRPT");
        BETFNEDIExportHeader.SetRange("Vendor No.", VendorNo);
        BETFNEDIExportHeader.FindLast();

        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT SLSRPT");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"BET FN EDI Export Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 1);
        BETFNEDIExportHandler.SetRange("Source No.", BETFNEDIExportHeader."No.");
        BETFNEDIExportHandler.FindFirst();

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
        RecordRef: RecordRef;
    begin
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
        SalesLine.Validate("BET FN Suggested Retail Price", SalesLine."Unit Price");
        SalesLine.Insert(true);
    end;
}