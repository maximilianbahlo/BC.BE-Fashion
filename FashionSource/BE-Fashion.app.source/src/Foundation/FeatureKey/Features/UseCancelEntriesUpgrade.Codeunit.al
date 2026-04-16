namespace BeTerna.Fashion.Foundation.FeatureKey;

using Microsoft.Purchases.Archive;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Archive;
using Microsoft.Sales.Document;
using System.Environment;

codeunit 5407607 "Use Cancel Entries Upgrade"
{
    Access = Internal;
    Permissions = tabledata "Company" = r,
                  tabledata "BET FN Sales Cancel Entry" = rid,
                  tabledata "BET FN Sales Canc. Entry Ar." = rid,
                  tabledata "BET FN Purchase Cancel Entry" = rid,
                  tabledata "BET FN Purch. Canc. Entry Ar." = rid,
                  tabledata "Sales Line" = rm,
                  tabledata "Sales Line Archive" = rm,
                  tabledata "Purchase Line" = rm,
                  tabledata "Purchase Line Archive" = rm;

    trigger OnRun()
    begin
        BETFNCancelEntryConversion();
    end;

    procedure GetUpgradeEstimate(): Duration
    var
#pragma warning disable AL0432
        Company: Record Company;
#pragma warning restore AL0432
        TotalCount: Integer;
        EstimatedMillisecondsPerRecord: Integer;
    begin
        if Company.FindSet() then
            repeat
                TotalCount += GetUpgradeEstimateForCompany(Company.Name);
            until Company.Next() = 0;

        EstimatedMillisecondsPerRecord := 20; // 20ms per record (modify + potential insert)

        exit(TotalCount * EstimatedMillisecondsPerRecord); // Duration in milliseconds
    end;

    local procedure GetUpgradeEstimateForCompany(TargetCompanyName: Text[30]): Integer
    var
        SalesLine: Record "Sales Line";
        SalesLineArchive: Record "Sales Line Archive";
        PurchaseLine: Record "Purchase Line";
        PurchaseLineArchive: Record "Purchase Line Archive";
        TotalCount: Integer;
    begin
        SalesLine.ChangeCompany(TargetCompanyName);
        SalesLineArchive.ChangeCompany(TargetCompanyName);
        PurchaseLine.ChangeCompany(TargetCompanyName);
        PurchaseLineArchive.ChangeCompany(TargetCompanyName);

        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        TotalCount += SalesLine.Count();

        SalesLineArchive.SetRange("Document Type", SalesLineArchive."Document Type"::Order);
        SalesLineArchive.SetRange(Type, SalesLineArchive.Type::Item);
        TotalCount += SalesLineArchive.Count();

        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        TotalCount += PurchaseLine.Count();

        PurchaseLineArchive.SetRange("Document Type", PurchaseLineArchive."Document Type"::Order);
        PurchaseLineArchive.SetRange(Type, PurchaseLineArchive.Type::Item);
        TotalCount += PurchaseLineArchive.Count();

        exit(TotalCount);
    end;

    local procedure BETFNCancelEntryConversion()
    var
#pragma warning disable AL0432
        Company: Record Company;
        FeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
#pragma warning restore AL0432
        IsHandled: Boolean;
    begin
        FeatureKeyMgt.OnBeforeBETFNCancelEntryConversion(IsHandled);
        if IsHandled then
            exit;

        if Company.FindSet() then
            repeat
                BETFNCancelEntryConversionForCompany(Company.Name);
            until Company.Next() = 0;
    end;

    local procedure BETFNCancelEntryConversionForCompany(TargetCompanyName: Text[30])
    var
        BETFNSalesCancelEntry: Record "BET FN Sales Cancel Entry";
        BETFNSalesCancEntryAr: Record "BET FN Sales Canc. Entry Ar.";
        SalesLine: Record "Sales Line";
        SalesLineArchive: Record "Sales Line Archive";
        BETFNPurchaseCancelEntry: Record "BET FN Purchase Cancel Entry";
        BETFNPurchCancEntryAr: Record "BET FN Purch. Canc. Entry Ar.";
        PurchaseLine: Record "Purchase Line";
        PurchaseLineArchive: Record "Purchase Line Archive";
        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
    begin
        BETFNSalesCancelEntry.ChangeCompany(TargetCompanyName);
        BETFNSalesCancEntryAr.ChangeCompany(TargetCompanyName);
        SalesLine.ChangeCompany(TargetCompanyName);
        SalesLineArchive.ChangeCompany(TargetCompanyName);
        BETFNPurchaseCancelEntry.ChangeCompany(TargetCompanyName);
        BETFNPurchCancEntryAr.ChangeCompany(TargetCompanyName);
        PurchaseLine.ChangeCompany(TargetCompanyName);
        PurchaseLineArchive.ChangeCompany(TargetCompanyName);

        BETFNSalesCancelEntry.Reset();
        if not BETFNSalesCancelEntry.IsEmpty() then
            BETFNSalesCancelEntry.DeleteAll();

        BETFNSalesCancEntryAr.Reset();
        if not BETFNSalesCancEntryAr.IsEmpty() then
            BETFNSalesCancEntryAr.DeleteAll();

        BETFNPurchaseCancelEntry.Reset();
        if not BETFNPurchaseCancelEntry.IsEmpty() then
            BETFNPurchaseCancelEntry.DeleteAll();

        BETFNPurchCancEntryAr.Reset();
        if not BETFNPurchCancEntryAr.IsEmpty() then
            BETFNPurchCancEntryAr.DeleteAll();

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesLine.FindSet() then
            repeat
                if SalesLine."BET FN Canceled Quantity" <> 0 then begin
                    Clear(BETFNSalesCancelEntry);
                    BETFNSalesCancelEntry.Init();
                    BETFNSalesCancelEntry."Document Type" := SalesLine."Document Type";
                    BETFNSalesCancelEntry."Document No." := SalesLine."Document No.";
                    BETFNSalesCancelEntry."Document Line No." := SalesLine."Line No.";
                    BETFNSalesCancelEntry."Quantity" := Abs(SalesLine."BET FN Canceled Quantity");
                    BETFNSalesCancelEntry."Cancel Reason Code" := SalesLine."BET FN Cancel Reason Code";
                    BETFNSalesCancelEntry."Cancel (User)" := CopyStr(UserId(), 1, MaxStrLen(BETFNSalesCancelEntry."Cancel (User)"));
                    BETFNSalesCancelEntry."Cancel (Date)" := SalesLine."BET FN Cancel Date";
                    BETFNSalesCancelEntry."Cancel (Time)" := Time;
                    BETFNSalesCancelEntry.Insert();

                    SalesLine."BET FN Quantity Canceled" := SalesLine."BET FN Canceled Quantity";
                    SalesLine."BET FN Canceled Quantity" := 0;
                    SalesLine."BET FN Cancel Date" := 0D;
                    SalesLine."BET FN Cancel Reason Code" := '';
                    SalesLine."BET FN Canceled" := true;
                    BETFNSalesLineFunctions.UpdateCanceledAmounts(SalesLine);
                end else begin
                    SalesLine."BET FN Canceled Quantity" := 0;
                    SalesLine."BET FN Cancel Date" := 0D;
                    SalesLine."BET FN Cancel Reason Code" := '';
                    SalesLine."BET FN Canceled" := false;
                    BETFNSalesLineFunctions.UpdateCanceledAmounts(SalesLine);
                end;
                SalesLine.Modify();
            until SalesLine.Next() = 0;


        SalesLineArchive.Reset();
        SalesLineArchive.SetRange("Document Type", SalesLineArchive."Document Type"::Order);
        SalesLineArchive.SetRange(Type, SalesLineArchive.Type::Item);
        if SalesLineArchive.FindSet() then
            repeat
                if SalesLineArchive."BET FN Canceled Quantity" <> 0 then begin
                    Clear(BETFNSalesCancEntryAr);
                    BETFNSalesCancEntryAr.Init();
                    BETFNSalesCancEntryAr."Document Type" := SalesLineArchive."Document Type";
                    BETFNSalesCancEntryAr."Document No." := SalesLineArchive."Document No.";
                    BETFNSalesCancEntryAr."Document Line No." := SalesLineArchive."Line No.";
                    BETFNSalesCancEntryAr."Doc. No. Occurrence" := SalesLineArchive."Doc. No. Occurrence";
                    BETFNSalesCancEntryAr."Version No." := SalesLineArchive."Version No.";
                    BETFNSalesCancEntryAr."Quantity" := Abs(SalesLineArchive."BET FN Canceled Quantity");
                    BETFNSalesCancEntryAr."Cancel Reason Code" := SalesLineArchive."BET FN Cancel Reason Code";
                    BETFNSalesCancEntryAr."Cancel (User)" := CopyStr(UserId(), 1, MaxStrLen(BETFNSalesCancEntryAr."Cancel (User)"));
                    BETFNSalesCancEntryAr."Cancel (Date)" := Today;
                    BETFNSalesCancEntryAr."Cancel (Time)" := Time;
                    BETFNSalesCancEntryAr.Insert();

                    SalesLineArchive."BET FN Quantity Canceled" := SalesLineArchive."BET FN Canceled Quantity";
                    SalesLineArchive."BET FN Canceled Quantity" := 0;
                    SalesLineArchive."BET FN Cancel Date" := 0D;
                    SalesLineArchive."BET FN Cancel Reason Code" := '';
                    SalesLineArchive."BET FN Canceled" := true;
                end else begin
                    SalesLineArchive."BET FN Canceled Quantity" := 0;
                    SalesLineArchive."BET FN Cancel Date" := 0D;
                    SalesLineArchive."BET FN Cancel Reason Code" := '';
                    SalesLineArchive."BET FN Canceled" := false;
                end;
                SalesLineArchive.Modify();
            until SalesLineArchive.Next() = 0;

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        if PurchaseLine.FindSet() then
            repeat
                if PurchaseLine."BET FN Canceled Quantity" <> 0 then begin
                    Clear(BETFNPurchaseCancelEntry);
                    BETFNPurchaseCancelEntry.Init();
                    BETFNPurchaseCancelEntry."Document Type" := PurchaseLine."Document Type";
                    BETFNPurchaseCancelEntry."Document No." := PurchaseLine."Document No.";
                    BETFNPurchaseCancelEntry."Document Line No." := PurchaseLine."Line No.";
                    BETFNPurchaseCancelEntry."Quantity" := Abs(PurchaseLine."BET FN Canceled Quantity");
                    BETFNPurchaseCancelEntry."Cancel Reason Code" := PurchaseLine."BET FN Cancel Reason Code";
                    BETFNPurchaseCancelEntry."Cancel (User)" := PurchaseLine."BET FN Cancel User";
                    BETFNPurchaseCancelEntry."Cancel (Date)" := PurchaseLine."BET FN Cancel Date";
                    BETFNPurchaseCancelEntry."Cancel (Time)" := Time;
                    BETFNPurchaseCancelEntry.Insert();

                    PurchaseLine."BET FN Quantity Canceled" := PurchaseLine."BET FN Canceled Quantity";
                    PurchaseLine."BET FN Canceled Quantity" := 0;
                    PurchaseLine."BET FN Cancel Date" := 0D;
                    PurchaseLine."BET FN Cancel Reason Code" := '';
                    PurchaseLine."BET FN Cancel User" := '';
                    PurchaseLine."BET FN Canceled" := true;
                    BETFNPurchaseLineFunctions.UpdateCanceledAmounts(PurchaseLine);
                end else begin
                    PurchaseLine."BET FN Canceled Quantity" := 0;
                    PurchaseLine."BET FN Cancel Date" := 0D;
                    PurchaseLine."BET FN Cancel Reason Code" := '';
                    PurchaseLine."BET FN Cancel User" := '';
                    PurchaseLine."BET FN Canceled" := false;
                    BETFNPurchaseLineFunctions.UpdateCanceledAmounts(PurchaseLine);
                end;
                PurchaseLine.Modify();
            until PurchaseLine.Next() = 0;

        PurchaseLineArchive.Reset();
        PurchaseLineArchive.SetRange("Document Type", PurchaseLineArchive."Document Type"::Order);
        PurchaseLineArchive.SetRange(Type, PurchaseLineArchive.Type::Item);
        if PurchaseLineArchive.FindSet() then
            repeat
                if PurchaseLineArchive."BET FN Canceled Quantity" <> 0 then begin
                    Clear(BETFNPurchCancEntryAr);
                    BETFNPurchCancEntryAr.Init();
                    BETFNPurchCancEntryAr."Document Type" := PurchaseLineArchive."Document Type";
                    BETFNPurchCancEntryAr."Document No." := PurchaseLineArchive."Document No.";
                    BETFNPurchCancEntryAr."Document Line No." := PurchaseLineArchive."Line No.";
                    BETFNPurchCancEntryAr."Doc. No. Occurrence" := PurchaseLineArchive."Doc. No. Occurrence";
                    BETFNPurchCancEntryAr."Version No." := PurchaseLineArchive."Version No.";
                    BETFNPurchCancEntryAr."Quantity" := Abs(PurchaseLineArchive."BET FN Canceled Quantity");
                    BETFNPurchCancEntryAr."Cancel Reason Code" := PurchaseLineArchive."BET FN Cancel Reason Code";
                    BETFNPurchCancEntryAr."Cancel (User)" := PurchaseLineArchive."BET FN Cancel User";
                    BETFNPurchCancEntryAr."Cancel (Date)" := Today;
                    BETFNPurchCancEntryAr."Cancel (Time)" := Time;
                    BETFNPurchCancEntryAr.Insert();

                    PurchaseLineArchive."BET FN Quantity Canceled" := PurchaseLineArchive."BET FN Canceled Quantity";
                    PurchaseLineArchive."BET FN Canceled Quantity" := 0;
                    PurchaseLineArchive."BET FN Cancel Date" := 0D;
                    PurchaseLineArchive."BET FN Cancel Reason Code" := '';
                    PurchaseLineArchive."BET FN Cancel User" := '';
                    PurchaseLineArchive."BET FN Canceled" := true;
                end else begin
                    PurchaseLineArchive."BET FN Canceled Quantity" := 0;
                    PurchaseLineArchive."BET FN Cancel Date" := 0D;
                    PurchaseLineArchive."BET FN Cancel Reason Code" := '';
                    PurchaseLineArchive."BET FN Cancel User" := '';
                    PurchaseLineArchive."BET FN Canceled" := false;
                end;
                PurchaseLineArchive.Modify();
            until PurchaseLineArchive.Next() = 0;
    end;
}