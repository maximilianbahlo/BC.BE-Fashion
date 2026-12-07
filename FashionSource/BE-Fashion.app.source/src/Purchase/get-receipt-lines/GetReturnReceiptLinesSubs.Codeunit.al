namespace BeTerna.Fashion.Purchase.GetReceiptLines;

using Microsoft.Sales.Document;
using Microsoft.Sales.History;

codeunit 5581088 GetReturnReceiptLinesSubs
{
    Access = Internal;
    SingleInstance = true;
    
    var
        ShowOnlyReturnReceiptHeaders: Boolean;

    /// <summary>
    /// Sets the flag to show only return receipt headers.
    /// </summary>
    /// <param name="NewValue">The new value for the flag.</param>
    internal procedure SetShowOnlyReturnReceiptHeaders(NewValue: Boolean)
    begin
        ShowOnlyReturnReceiptHeaders := NewValue;
    end;

[EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Return Receipts", OnCreateInvLinesOnAfterReturnRcptLine2SetFilters, '', false, false)]
local procedure SalesGetReturnReceipts_OnCreateInvLinesOnAfterReturnRcptLine2SetFilters(var ReturnReceiptLine: Record "Return Receipt Line"; var SalesHeader: Record "Sales Header")
    var
        ReturnReceiptNoList: List of [Code[20]];
        SelectedReturnReceiptNoFilter: Text;
    begin
        if not ShowOnlyReturnReceiptHeaders then
            exit;

        ReturnReceiptLine.SetCurrentKey("Document No.", "Line No.");
        if ReturnReceiptLine.FindSet(false) then
            repeat
                if (ReturnReceiptLine."Document No." <> '') and (not ReturnReceiptNoList.Contains(ReturnReceiptLine."Document No.")) then begin
                    if SelectedReturnReceiptNoFilter <> '' then
                        SelectedReturnReceiptNoFilter += '|';
                    SelectedReturnReceiptNoFilter += ReturnReceiptLine."Document No.";

                    ReturnReceiptNoList.Add(ReturnReceiptLine."Document No.");
                end;
            until ReturnReceiptLine.Next() = 0;

        if SelectedReturnReceiptNoFilter = '' then
            exit;

        ReturnReceiptLine.MarkedOnly(false);
        ReturnReceiptLine.SetRange("Line No.");
        ReturnReceiptLine.SetFilter("Document No.", SelectedReturnReceiptNoFilter);
    end;

}
