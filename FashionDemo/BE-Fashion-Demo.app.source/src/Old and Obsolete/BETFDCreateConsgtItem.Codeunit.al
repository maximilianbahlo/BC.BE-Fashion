#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594497 "BET FD Create Consgt Item"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        PostSalesOrderForConsignmentItem('81301', '10001', '0015018');
    end;

    var
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";

    /// <summary>
    /// Post Sales Order for consignment item
    /// </summary>
    /// <param name="VendorNo"></param>
    /// <param name="CustomerNo"></param>
    /// <param name="ItemNo"></param>
    local procedure PostSalesOrderForConsignmentItem(VendorNo: Code[20]; CustomerNo: Code[20]; ItemNo: Code[20])
    var
        Item: Record Item;
        ItemCategory: Record "Item Category";
        Vendor: Record Vendor;
        SalesHeader: Record "Sales Header";
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        SalesPost: Codeunit "Sales-Post";
    begin
        Item.SetRange("Vendor No.", VendorNo);
        if Item.FindSet() then
            repeat
                ItemCategory.Get(Item."Item Category Code");
                ItemCategory."BET FN Rtl Con Def Gen Prod PG" := 'HANDEL';
                ItemCategory."BET FN Rtl Con Def Inv Prod PG" := '1';
                ItemCategory.Modify(true);
            until Item.Next() = 0;
        Vendor.Get(VendorNo);
        Vendor."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type"::"Consignment (Inventory)";
        Vendor.Modify();

        CreateVendorConsgtCondition(BETFNVendorConsgtCondition, VendorNo, WorkDate(), CalcDate('<+CW>', WorkDate()), 0.3);
        BETFNConsignmentMgt.UpateItemsAssignedConsignment(Vendor, false);

        CreateSalesOrder(SalesHeader, CustomerNo, ItemNo, '101', '1');
        ReleaseSalesDocument.PerformManualRelease(SalesHeader);

        SalesHeader.Ship := true;
        SalesHeader.Receive := true;
        SalesHeader.Invoice := true;
        SalesHeader.Modify(true);

        SalesPost.SetSuppressCommit(true);
        SalesPost.Run(SalesHeader);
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

    /// <summary>
    /// Create vendor consgt condition
    /// </summary>
    /// <param name="BETFNVendorConsgtCondition"></param>
    /// <param name="VendorNo"></param>
    /// <param name="StartingDate"></param>
    /// <param name="EndingDate"></param>
    /// <param name="Margin"></param>
    local procedure CreateVendorConsgtCondition(var BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition"; VendorNo: Code[20]; StartingDate: Date; EndingDate: Date; Margin: Decimal)
    var
        RecordRef: RecordRef;
    begin
        BETFNVendorConsgtCondition.Init();
        BETFNVendorConsgtCondition."Vendor No." := VendorNo;
        RecordRef.GetTable(BETFNVendorConsgtCondition);
        BETFNVendorConsgtCondition."Line No." := BETFDLibUtility.GetNewLineNo(RecordRef, BETFNVendorConsgtCondition.FieldNo("Line No."));
        BETFNVendorConsgtCondition.Validate("Starting Date", StartingDate);
        BETFNVendorConsgtCondition.Validate("Ending Date", EndingDate);
        BETFNVendorConsgtCondition.Validate("Margin  %", Margin);
        BETFNVendorConsgtCondition.Insert(true);
    end;
}