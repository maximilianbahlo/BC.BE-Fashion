/// <summary>
/// This codeunit handles interactions with the source documents of Item Requests.
/// [item-request]
/// Modules: 
/// </summary>
codeunit 5079344 "BET FN Item Req. Source Mgt."
{
    Access = Public;
    Permissions = tabledata "Sales Header" = r,
                      tabledata "Sales Line" = rm;

    /// <summary>
    /// Handles the source document changes after an update of the "Quantity Received".
    /// </summary>
    /// <param name="BETFNItemRequestLine">The modified Item Request Line</param>
    procedure UpdateSourceForQuantityReceived(var BETFNItemRequestLine: Record "BET FN Item Request Line")
    var
        SalesLine: Record "Sales Line";
    begin
        case BETFNItemRequestLine."Source Type" of
            Database::"Sales Line":
                if (BETFNItemRequestLine."Quantity Received" > 0) then
                    if SalesLine.Get(Enum::"Sales Document Type".FromInteger(BETFNItemRequestLine."Source Subtype"), BETFNItemRequestLine."Source No.", BETFNItemRequestLine."Source Line No.") then
                        UpdateSalesOrderFromQtyReceived(BETFNItemRequestLine, SalesLine);
        end;
    end;

    /// <summary>
    /// Updates a Sales Order Line when quantities are received. Attempts to release the Sales Order if there are no remaining Item Request quantities.
    /// </summary>
    /// <param name="BETFNItemRequestLine">VAR Record "BET FN Item Request Line".</param>
    /// <param name="SalesLine">Record "Sales Line".</param>
    local procedure UpdateSalesOrderFromQtyReceived(var BETFNItemRequestLine: Record "BET FN Item Request Line"; SalesLine: Record "Sales Line")
    var
        SalesHeader: Record "Sales Header";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        QuantityInRequest: Decimal;
    begin
        SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");

        QuantityInRequest := BETFNItemRequestLine.Quantity - BETFNItemRequestLine."Quantity Received" - BETFNItemRequestLine."Canceled Quantity";
        if SalesLine."BET FN Quantity in Request" <> QuantityInRequest then begin
            SalesLine."BET FN Quantity in Request" := QuantityInRequest;
            SalesLine.Modify();

            SalesLine.Reset();
            SalesLine.SetRange("Document Type", SalesHeader."Document Type");
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.CalcSums("BET FN Quantity in Request");

            if (SalesLine."BET FN Quantity in Request" = 0) then
                ReleaseSalesDocument.Run(SalesHeader);
        end;
    end;

    /// <summary>
    /// Handles the source document changes after an update of the "Expected Receipt Date".
    /// </summary>
    /// <param name="BETFNItemRequestLine">The modified Item Request Line</param>
    procedure UpdateSourceForExpectedReceiptDate(var BETFNItemRequestLine: Record "BET FN Item Request Line")
    var
        SalesLine: Record "Sales Line";
    begin
        case BETFNItemRequestLine."Source Type" of
            Database::"Sales Line":
                if (BETFNItemRequestLine."Expected Receipt Date" <> 0D) then
                    if SalesLine.Get(Enum::"Sales Document Type".FromInteger(BETFNItemRequestLine."Source Subtype"), BETFNItemRequestLine."Source No.", BETFNItemRequestLine."Source Line No.") then
                        UpdateSalesOrderFromExpectedReceiptDate(SalesLine, BETFNItemRequestLine."Expected Receipt Date");
        end;
    end;

    /// <summary>
    /// Updates a Sales Order Line when the expected receipt date is updated.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="ExpectedReceiptDate">Updated date.</param>
    local procedure UpdateSalesOrderFromExpectedReceiptDate(SalesLine: Record "Sales Line"; ExpectedReceiptDate: Date)
    begin
        if ExpectedReceiptDate > SalesLine."Shipment Date" then begin
            SalesLine.Validate("Shipment Date", ExpectedReceiptDate);
            SalesLine.Modify();
        end;
    end;

    /// <summary>
    /// Handles the source document changes when a ine is deleted.
    /// </summary>
    /// <param name="BETFNItemRequestLine">The deleted Item Request Line.</param>
    procedure UpdateSourceLineFromDelete(var BETFNItemRequestLine: Record "BET FN Item Request Line")
    var
        SalesLine: Record "Sales Line";
    begin
        case BETFNItemRequestLine."Source Type" of
            Database::"Sales Line":
                if SalesLine.Get(Enum::"Sales Document Type".FromInteger(BETFNItemRequestLine."Source Subtype"), BETFNItemRequestLine."Source No.", BETFNItemRequestLine."Source Line No.") then
                    UpdateSalesOrderFromDelete(SalesLine);
        end;
    end;

    /// <summary>
    /// Updates a Sales Order Line when an Item Request Line is deleted.
    /// </summary>
    /// <param name="SalesLine">Record "Sales Line".</param>
    local procedure UpdateSalesOrderFromDelete(SalesLine: Record "Sales Line")
    begin
        SalesLine."BET FN Quantity in Request" := 0;
        SalesLine.Modify();
    end;

    /// <summary>
    /// Handles the source document changes when a ine is cancelled.
    /// </summary>
    /// <param name="BETFNItemRequestLine">The deleted Item Request Line.</param>
    procedure UpdateSourceLineFromLineCancel(var BETFNItemRequestLine: Record "BET FN Item Request Line")
    var
        SalesLine: Record "Sales Line";
    begin
        case BETFNItemRequestLine."Source Type" of
            Database::"Sales Line":
                if SalesLine.Get(Enum::"Sales Document Type".FromInteger(BETFNItemRequestLine."Source Subtype"), BETFNItemRequestLine."Source No.", BETFNItemRequestLine."Source Line No.") then
                    UpdateSalesOrderFromLineCancel(SalesLine, BETFNItemRequestLine);
        end;
    end;

    /// <summary>
    /// Updates a Sales Order Line when an Item Request Line is cancelled.
    /// </summary>
    /// <param name="SalesLine">Record "Sales Line".</param>
    /// <param name="BETFNItemRequestLine">Record "BET FN Item Request Line".</param>
    local procedure UpdateSalesOrderFromLineCancel(SalesLine: Record "Sales Line"; BETFNItemRequestLine: Record "BET FN Item Request Line")
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        QuantityInRequest: Decimal;
    begin
        QuantityInRequest := BETFNItemRequestLine.Quantity - BETFNItemRequestLine."Quantity Received" - BETFNItemRequestLine."Canceled Quantity";

        SalesLine."BET FN Cancel Reason Code" := BETFNItemRequestLine."Cancel Reason Code";

        if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
            SalesLine.Validate("BET FN Canceled Quantity", BETFNItemRequestLine."Canceled Quantity")
        else
            SalesLine.Validate("BET FN Qty. to Cancel", BETFNItemRequestLine."Canceled Quantity");
        SalesLine."BET FN Quantity in Request" := QuantityInRequest;
        SalesLine.Modify();
    end;
}
