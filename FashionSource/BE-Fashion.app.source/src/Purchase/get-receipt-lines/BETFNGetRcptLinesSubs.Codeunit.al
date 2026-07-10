namespace BeTerna.Fashion.Purchase.GetReceiptLines;

using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;

codeunit 5407901 "BET FN Get Rcpt Lines Subs"
{
    Access = Internal;
    SingleInstance = true;

    var
        ShowOnlyReceiptHeaders: Boolean;

    /// <summary>
    /// Sets the flag to show only receipt headers.
    /// </summary>
    /// <param name="NewValue">The new value for the flag.</param>
    internal procedure SetShowOnlyReceiptHeaders(NewValue: Boolean)
    begin
        ShowOnlyReceiptHeaders := NewValue;
    end;

    /// <summary>
    /// Handles the event before creating invoice lines from purchase receipt lines.
    /// </summary>
    /// <param name="PurchRcptLine">The purchase receipt line record.</param>
    /// <param name="TransferLine">Indicates whether the receipt line should be transferred to the invoice.</param>
    /// <param name="IsHandled">Indicates whether the event has been handled.</param>
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", OnBeforeCreateInvLines, '', false, false)]
    local procedure OnBeforeCreateInvLines(var PurchRcptLine: Record "Purch. Rcpt. Line"; var TransferLine: Boolean; var IsHandled: Boolean)
    var
        ReceiptNoList: List of [Code[20]];
        SelectedReceiptNoFilter: Text;
    begin
        if not ShowOnlyReceiptHeaders then
            exit;

        PurchRcptLine.SetCurrentKey("Document No.", "Line No.");
        if PurchRcptLine.FindSet(false) then
            repeat
                if (PurchRcptLine."Document No." <> '') and (not ReceiptNoList.Contains(PurchRcptLine."Document No.")) then begin
                    if SelectedReceiptNoFilter <> '' then
                        SelectedReceiptNoFilter += '|';
                    SelectedReceiptNoFilter += PurchRcptLine."Document No.";

                    ReceiptNoList.Add(PurchRcptLine."Document No.");
                end;
            until PurchRcptLine.Next() = 0;

        if SelectedReceiptNoFilter = '' then
            exit;

        PurchRcptLine.MarkedOnly(false);
        PurchRcptLine.SetRange("Line No.");
        PurchRcptLine.SetRange("Order Line No.");
        PurchRcptLine.SetRange("Order No.");
        PurchRcptLine.SetFilter("Document No.", SelectedReceiptNoFilter);
    end;
}
