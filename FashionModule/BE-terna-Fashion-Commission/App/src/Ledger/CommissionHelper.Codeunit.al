namespace BeTerna.Fashion.Commission.Ledger;

using Microsoft.Foundation.NoSeries;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Purchases.Vendor;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using System.Utilities;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission;

codeunit 5595065 CommissionHelper
{
    Access = Public;
    Permissions =
        tabledata "BET FN Agent" = r,
        tabledata CommissionCalculationHeader = r,
        tabledata CommissionCalculationLine = r,
        tabledata CommissionSetup = r,
        tabledata Customer = r,
        tabledata "Purch. Inv. Header" = r,
        tabledata "Purchase Header" = r,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Header" = r,
        tabledata Vendor = r;

    var
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        CloseCommissionQst: Label 'Do you really want to close the commission document?';
        NoCommissionLinesErr: Label 'No commission lines recorded.';

    internal procedure AssistEdit(var Rec: Record CommissionCalculationHeader): Boolean
    var
        CommissionSetup: Record CommissionSetup;
        NoSeries: Codeunit "No. Series";
        SetupSubscriber: Codeunit CommHelpersSetupSubscriber;
    begin
        SetupSubscriber.GetCommissionSetup(CommissionSetup);
        CommissionSetup.TestField("Commission Nos.");
        if NoSeries.LookupRelatedNoSeries(CommissionSetup."Commission Nos.",
                                              Rec."No. Series",
                                              Rec."No. Series") then begin
#pragma warning disable PC0037
            Rec."No." := NoSeries.GetNextNo(Rec."No. Series");
#pragma warning restore PC0037
            exit(true);
        end;
    end;

    internal procedure ApplyAgentConfiguration(var Rec: Record CommissionCalculationHeader)
    var
        Agent: Record "BET FN Agent";
    begin
        if Rec."Agent No." = '' then
            exit;

        if not Agent.Get(Rec."Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Agent.TableCaption(), Rec."Agent No.");
        Agent.TestField("No Commission", false);
        Rec.Validate("Only Paid Documents", Agent."Only Paid Documents");
#pragma warning disable PC0037 // OnValidate side effects not wanted here
        Rec."Personal Accounting" := Agent."Personal Accounting";
#pragma warning restore PC0037
        if Rec."Personal Accounting" then begin
#pragma warning disable PC0037 // OnValidate side effects not wanted here
            Rec."Currency Code (Agent)" := '';
#pragma warning restore PC0037
            exit;
        end;

        ApplyAgentCurrency(Rec, Agent);
    end;

    local procedure ApplyAgentCurrency(var Rec: Record CommissionCalculationHeader; Agent: Record "BET FN Agent")
    begin
        case Agent."Accounting Type" of
            Agent."Accounting Type"::"Sales Credit Memo":
                ApplyCustomerCurrency(Rec, Agent."Assigned No.");
            Agent."Accounting Type"::"Purchase Invoice":
                ApplyVendorCurrency(Rec, Agent."Assigned No.");
            else
                Agent.TestField("Accounting Type");
        end;
    end;

    local procedure ApplyCustomerCurrency(var Rec: Record CommissionCalculationHeader; CustomerNo: Code[20])
    var
        Customer: Record Customer;
    begin
        Customer.SetLoadFields("Currency Code");
        if not Customer.Get(CustomerNo) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Customer.TableCaption(), CustomerNo);
#pragma warning disable PC0037 // OnValidate side effects not wanted here
        Rec."Currency Code (Agent)" := Customer."Currency Code";
#pragma warning restore PC0037
    end;

    local procedure ApplyVendorCurrency(var Rec: Record CommissionCalculationHeader; VendorNo: Code[20])
    var
        Vendor: Record Vendor;
    begin
        Vendor.SetLoadFields("Currency Code");
        if not Vendor.Get(VendorNo) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Vendor.TableCaption(), VendorNo);
#pragma warning disable PC0037 // OnValidate side effects not wanted here
        Rec."Currency Code (Agent)" := Vendor."Currency Code";
#pragma warning restore PC0037
    end;

    internal procedure ValidateCommissionStatusChange(var Rec: Record CommissionCalculationHeader; PreviousStatus: Enum DocCommissionCalcStatus)
    var
        CommissionLine: Record CommissionCalculationLine;
        ConfirmManagement: Codeunit "Confirm Management";
        CommissionCannotBeEditedErr: Label 'The commission document can no longer be edited.';
        CommissionCanOnlyBeClosedErr: Label 'The commission document can only be closed. ';
    begin
        case PreviousStatus of
            Rec.Status::open:
                if Rec.Status = Rec.Status::closed then
                    CloseCommissionDocument(Rec, CommissionLine, ConfirmManagement)
                else
                    if Rec.Status <> Rec.Status::open then
                        Error(CommissionCanOnlyBeClosedErr);
            Rec.Status::closed:
                if not (Rec.Status in [Rec.Status::open, Rec.Status::closed]) then
                    Error(CommissionCannotBeEditedErr);
        end;
    end;

    local procedure CloseCommissionDocument(Rec: Record CommissionCalculationHeader; var CommissionLine: Record CommissionCalculationLine; ConfirmManagement: Codeunit "Confirm Management")
    begin
        CommissionLine.Reset();
        CommissionLine.SetRange("Document No.", Rec."No.");
        if CommissionLine.IsEmpty() then
            Error(NoCommissionLinesErr);

        if not ConfirmManagement.GetResponse(CloseCommissionQst, false) then
            Error('');
    end;

    internal procedure ShowAppliedDocument(var Rec: Record CommissionCalculationHeader)
    begin
        if Rec.Status = Rec.Status::"in Invoice/Credit Memo" then
            case Rec."Applies to Document Type" of
                Rec."Applies to Document Type"::"Sales Credit Memo":
                    ShowOpenSalesCreditMemo(Rec);
                Rec."Applies to Document Type"::"Purchase Invoice":
                    ShowOpenPurchaseInvoice(Rec);
            end;
        if Rec.Status = Rec.Status::"posted" then
            case Rec."Applies to Document Type" of
                Rec."Applies to Document Type"::"Sales Credit Memo":
                    ShowPostedSalesCreditMemo(Rec);
                Rec."Applies to Document Type"::"Purchase Invoice":
                    ShowPostedPurchaseInvoice(Rec);
            end;
    end;

    local procedure ShowOpenSalesCreditMemo(Rec: Record CommissionCalculationHeader)
    var
        SalesHeader: Record "Sales Header";
        SalesCreditMemo: Page "Sales Credit Memo";
    begin
        if not SalesHeader.Get(SalesHeader."Document Type"::"Credit Memo", Rec."Applies to Document No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesHeader.TableCaption(), SalesHeader."Document Type"::"Credit Memo", Rec."Applies to Document No.");
        Clear(SalesCreditMemo);
        SalesCreditMemo.SetRecord(SalesHeader);
        SalesCreditMemo.Run();
    end;

    local procedure ShowOpenPurchaseInvoice(Rec: Record CommissionCalculationHeader)
    var
        PurchaseHeader: Record "Purchase Header";
        FashionPurchaseInvoice: Page "Purchase Invoice";
    begin
        if not PurchaseHeader.Get(PurchaseHeader."Document Type"::Invoice, Rec."Applies to Document No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchaseHeader.TableCaption(), PurchaseHeader."Document Type"::Invoice, Rec."Applies to Document No.");
        Clear(FashionPurchaseInvoice);
        FashionPurchaseInvoice.SetRecord(PurchaseHeader);
        FashionPurchaseInvoice.Run();
    end;

    local procedure ShowPostedSalesCreditMemo(Rec: Record CommissionCalculationHeader)
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        PostedSalesCreditMemo: Page "Posted Sales Credit Memo";
    begin
        if not SalesCrMemoHeader.Get(Rec."Applies to Document No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesCrMemoHeader.TableCaption(), Rec."Applies to Document No.");
        Clear(PostedSalesCreditMemo);
        PostedSalesCreditMemo.SetRecord(SalesCrMemoHeader);
        PostedSalesCreditMemo.Run();
    end;

    local procedure ShowPostedPurchaseInvoice(Rec: Record CommissionCalculationHeader)
    var
        PurchInvHeader: Record "Purch. Inv. Header";
        PostedPurchaseInvoice: Page "Posted Purchase Invoice";
    begin
        if not PurchInvHeader.Get(Rec."Applies to Document No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchInvHeader.TableCaption(), Rec."Applies to Document No.");
        Clear(PostedPurchaseInvoice);
        PostedPurchaseInvoice.SetRecord(PurchInvHeader);
        PostedPurchaseInvoice.Run();
    end;
}