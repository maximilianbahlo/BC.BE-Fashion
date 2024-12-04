/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232586 "BET FN Purchase Rcpt Ln Funcs"
{

    /// <summary>
    /// SetVendorItemNoToUppercase.
    /// </summary>
    /// <param name="PurchRcptLine_PT">VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="xPurchRcptLine_PT">VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    [Obsolete('#30470', '23.4')]
    procedure SetVendorItemNoToUppercase(var PurchRcptLine_PT: Record "Purch. Rcpt. Line"; var xPurchRcptLine_PT: Record "Purch. Rcpt. Line"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 09.09.2019
        // Übernommen aus TAB121 "Purch. Rcpt. Line" Vendor Item No. - OnValidate().
        PurchRcptLine_PT."Vendor Item No." := UpperCase(PurchRcptLine_PT."Vendor Item No.");
    end;

    /// <summary>
    /// PostedWhseRcptShown_FN.
    /// </summary>
    /// <param name="PostedWhseRcptLine_PT">Record "Posted Whse. Receipt Line".</param>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure PostedWhseRcptShown_FN(PostedWhseRcptLine_PT: Record "Posted Whse. Receipt Line"; PurchaseLine_PT: Record "Purchase Line"): Boolean
    var
        PostedWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
        PurchaseLine_LT: Record "Purchase Line";
        LastDocNo_L: Code[20];
    begin
        // beterna KWE 09.09.2019
        // Übernommen aus TAB121 "Purch. Rcpt. Line"
        PostedWhseRcptLine_LT.Reset();
        PostedWhseRcptLine_LT.SetRange("No.", PostedWhseRcptLine_PT."No.");
        PostedWhseRcptLine_LT.SetRange("Posted Source Document", PostedWhseRcptLine_PT."Posted Source Document");
        if not PostedWhseRcptLine_LT.IsEmpty() then begin
            PostedWhseRcptLine_LT.SetFilter("Posted Source No.", '<>%1', PostedWhseRcptLine_PT."Posted Source No.");
            if not PostedWhseRcptLine_LT.IsEmpty() then begin
                PostedWhseRcptLine_LT.SetRange("Posted Source No.");
                PostedWhseRcptLine_LT.FindFirst();
                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
                PurchaseLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
                PurchaseLine_LT.SetRange("Receipt No.", PostedWhseRcptLine_LT."Posted Source No.");
                if not PurchaseLine_LT.IsEmpty() then
                    exit(true);
            end else begin
                LastDocNo_L := '';
                PostedWhseRcptLine_LT.SetRange("Posted Source No.");
                PostedWhseRcptLine_LT.Find('-');
                repeat
                    if LastDocNo_L <> PostedWhseRcptLine_LT."Posted Source No." then begin
                        PurchaseLine_LT.Reset();
                        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
                        PurchaseLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
                        PurchaseLine_LT.SetRange("Receipt No.", PostedWhseRcptLine_LT."Posted Source No.");
                        if not PurchaseLine_LT.IsEmpty() then
                            exit(true);
                        LastDocNo_L := PostedWhseRcptLine_LT."Posted Source No.";
                    end;
                until PostedWhseRcptLine_LT.Next() = 0;
            end;
        end;
    end;

    /// <summary>
    /// InsertDescLineForSourceDocs.
    /// </summary>
    /// <param name="PurchRcptLine">VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="PurchLine">VAR Record "Purchase Line".</param>
    /// <param name="NextLineNo">VAR Integer.</param>
    /// <param name="Handled">VAR Boolean.</param>
    procedure InsertDescLineForSourceDocs(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; var NextLineNo: Integer; var Handled: Boolean)
    var
        PostedWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
        PurchInvHeader: Record "Purchase Header";
        NewPurchLine_LT: Record "Purchase Line";
        PurchRcptLineFunctions_LC: Codeunit "BET FN Purchase Rcpt Ln Funcs";
        Language_LC: Codeunit Language;
        PostedWhseReceiptNoDELbl: Label 'Geb. Wareneingang %1 (%2):', Comment = '%1 %2';
        PostedWhseReceiptNoLbl: Label 'Posted Whse. Receipt %1 (%2):', Comment = '%1 %2';
        PurchRcptNoDELbl: Label 'Einkaufslieferung %1 (%2):', Comment = '%1 %2';
        PurchRcptNoLbl: Label 'Purchase Receipt %1 (%2):', Comment = '%1 %2';
        IsHandled: Boolean;
    begin
        // beterna SKe 02.01.2020
        // insert description line with order no. and warehouse receipt no.
        Handled := false;

        PurchInvHeader.Get(PurchLine."Document Type", PurchLine."Document No.");

        PostedWhseRcptLine_LT.Reset();
        PostedWhseRcptLine_LT.SetCurrentKey("Posted Source No.", "Posting Date");
        PostedWhseRcptLine_LT.SetRange("Posted Source No.", PurchRcptLine."Document No.");
        PostedWhseRcptLine_LT.SetRange("Posted Source Document", PostedWhseRcptLine_LT."Posted Source Document"::"Posted Receipt");
        if PostedWhseRcptLine_LT.FindFirst() then begin
            if not PurchRcptLineFunctions_LC.PostedWhseRcptShown_FN(PostedWhseRcptLine_LT, PurchLine) then begin
                OnBeforeInsertTextFromPostedWhse(PostedWhseRcptLine_LT, PurchInvHeader, PurchRcptLine, PurchLine, NextLineNo, IsHandled);
                if IsHandled then
                    exit;

                NewPurchLine_LT.Init();
                NewPurchLine_LT."Line No." := NextLineNo;
                NewPurchLine_LT."Document Type" := PurchLine."Document Type";
                NewPurchLine_LT."Document No." := PurchLine."Document No.";

                if Language_LC.GetLanguageIdOrDefault(PurchInvHeader."Language Code") = 1031 then
                    NewPurchLine_LT.Description := StrSubstNo(PostedWhseReceiptNoDELbl, PostedWhseRcptLine_LT."No.", PostedWhseRcptLine_LT."Posting Date")
                else
                    NewPurchLine_LT.Description := StrSubstNo(PostedWhseReceiptNoLbl, PostedWhseRcptLine_LT."No.", PostedWhseRcptLine_LT."Posting Date");

                NewPurchLine_LT.Insert();
                NextLineNo := NextLineNo + 10000;

                PurchLine."Line No." := NextLineNo;
                NextLineNo := NextLineNo + 10000;
            end;
        end else begin
            OnBeforeInsertTextFromPostedReceipt(PurchInvHeader, PurchRcptLine, PurchLine, NextLineNo, IsHandled);
            if IsHandled then
                exit;
            NewPurchLine_LT.Init();
            NewPurchLine_LT."Line No." := NextLineNo;
            NewPurchLine_LT."Document Type" := PurchLine."Document Type";
            NewPurchLine_LT."Document No." := PurchLine."Document No.";

            if Language_LC.GetLanguageIdOrDefault(PurchInvHeader."Language Code") = 1031 then
                NewPurchLine_LT.Description := StrSubstNo(PurchRcptNoDELbl, PurchRcptLine."Document No.", PurchRcptLine."Posting Date")
            else
                NewPurchLine_LT.Description := StrSubstNo(PurchRcptNoLbl, PurchRcptLine."Document No.", PurchRcptLine."Posting Date");

            NewPurchLine_LT.Insert();
            NextLineNo := NextLineNo + 10000;

            PurchLine."Line No." := NextLineNo;
            NextLineNo := NextLineNo + 10000;
        end;

    end;

    /// <summary>
    /// CalcDirectUnitCostAndLineDiscount.
    /// </summary>
    /// <param name="PurchRcptLine">VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="PurchLine">VAR Record "Purchase Line".</param>
    /// <param name="PurchOrderLine">Record "Purchase Line".</param>
    procedure CalcDirectUnitCostAndLineDiscount(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; PurchOrderLine: Record "Purchase Line")
    var
        PostedWhseRcptLine2_LT: Record "Posted Whse. Receipt Line";
        PurchReceiptLine_LT: Record "Purch. Rcpt. Line";
    begin
        // beterna SKe 02.01.2020
        // use direct unit cost and line discount from pst. whse receipt instead of purch. order
        PurchReceiptLine_LT.Get(PurchRcptLine."Document No.", PurchRcptLine."Line No.");
        if PurchRcptLine."BET FN Warehouse Receipt No" <> '' then begin
            PostedWhseRcptLine2_LT.Reset();
            PostedWhseRcptLine2_LT.SetCurrentKey("Posted Source No.");
            PostedWhseRcptLine2_LT.SetRange("Posted Source No.", PurchRcptLine."Document No.");
            PostedWhseRcptLine2_LT.SetRange("Whse. Receipt No.", PurchReceiptLine_LT."BET FN Warehouse Receipt No");
            PostedWhseRcptLine2_LT.SetRange("Source No.", PurchReceiptLine_LT."Order No.");
            PostedWhseRcptLine2_LT.SetRange("Source Line No.", PurchReceiptLine_LT."Order Line No.");
            if PostedWhseRcptLine2_LT.FindFirst() then begin
                PurchLine.Validate("Direct Unit Cost", PostedWhseRcptLine2_LT."BET FN Direct Unit Cost");
                PurchLine.Validate("Line Discount %", PostedWhseRcptLine2_LT."BET FN Line Discount Pctg");
            end;
        end;

    end;

    /// <summary>
    /// SetStatusFromHeader.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    procedure SetStatusFromHeader(var PurchaseLine: Record "Purchase Line")
    var
        PurchInvHeader: Record "Purchase Header";
    begin
        // beterna SKe 02.01.2020
        // copy status from header to new line
        PurchInvHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
        PurchaseLine."BET FN Status" := PurchInvHeader.Status;
    end;

    /// <summary>
    /// SetPurchLineQty.
    /// </summary>
    /// <param name="PurchRecLine">Record "Purch. Rcpt. Line".</param>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure SetPurchLineQty(PurchRecLine: Record "Purch. Rcpt. Line"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        // beterna SKe 03.01.2020
        // Validate only quantity that is not in another invoice
        if (Abs(PurchRecLine.Quantity) - Abs(PurchRecLine."BET FN Quantity In Invoice")) > 0 then begin
            PurchaseLine.Validate(Quantity, PurchRecLine.Quantity - PurchRecLine."BET FN Quantity In Invoice");
            IsHandled := true;
        end;
    end;

    /// <summary>
    /// CheckIfInsertPurchLine.
    /// </summary>
    /// <param name="PurchRecLine">Record "Purch. Rcpt. Line".</param>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure CheckIfInsertPurchLine(PurchRecLine: Record "Purch. Rcpt. Line"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        // beterna SKe 03.01.2020
        // Check if purchase line has enough quantity to be relevant
        if (Abs(PurchRecLine.Quantity) - Abs(PurchRecLine."BET FN Quantity In Invoice")) > 0 then
            IsHandled := false
        else
            IsHandled := true // skip line
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTextFromPostedWhse(PostedWhseRcptLine_LT: Record "Posted Whse. Receipt Line"; PurchInvHeader: Record "Purchase Header"; var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; var NextLineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTextFromPostedReceipt(PurchInvHeader: Record "Purchase Header"; var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; var NextLineNo: Integer; var IsHandled: Boolean)
    begin
    end;
}

