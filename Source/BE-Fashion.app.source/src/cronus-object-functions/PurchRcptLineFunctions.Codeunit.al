codeunit 5232586 "Purch. Rcpt. Line Functions"
{
    // beterna KWE 09.09.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnBeforeValidateVendorItemNo_FN(var PurchRcptLine_PT: Record "Purch. Rcpt. Line"; var xPurchRcptLine_PT: Record "Purch. Rcpt. Line"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 09.09.2019
        // Übernommen aus TAB121 "Purch. Rcpt. Line" Vendor Item No. - OnValidate().
        with PurchRcptLine_PT do
            "Vendor Item No." := UpperCase("Vendor Item No.");
    end;

    [Scope('OnPrem')]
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

    procedure InsertDescLineForSourceDocs(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; var NextLineNo: Integer; var Handled: Boolean)
    var
        PostedWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
        PurchInvHeader: Record "Purchase Header";
        NewPurchLine_LT: Record "Purchase Line";
        PurchRcptLineFunctions_LC: Codeunit "Purch. Rcpt. Line Functions";
        Language_LC: Codeunit Language;
        ReceiptNoDELbl: Label 'Wareneingangsnr. %1 (%2):';
        ReceiptNoLbl: Label 'Receipt No. %1 (%2):', Comment = '%1 %2';
    begin
        // beterna SKe 02.01.2020
        // insert description line with order no. and warehouse receipt no.
        Handled := false;

        PurchInvHeader.Get(PurchLine."Document Type", PurchLine."Document No.");

        with PurchRcptLine do begin
            PostedWhseRcptLine_LT.Reset();
            PostedWhseRcptLine_LT.SetCurrentKey("Posted Source No.", "Posting Date");
            PostedWhseRcptLine_LT.SetRange("Posted Source No.", "Document No.");
            PostedWhseRcptLine_LT.SetRange("Posted Source Document", PostedWhseRcptLine_LT."Posted Source Document"::"Posted Receipt");
            if PostedWhseRcptLine_LT.FindFirst() then begin
                if not PurchRcptLineFunctions_LC.PostedWhseRcptShown_FN(PostedWhseRcptLine_LT, PurchLine) then begin
                    NewPurchLine_LT.Init();
                    NewPurchLine_LT."Line No." := NextLineNo;
                    NewPurchLine_LT."Document Type" := PurchLine."Document Type";
                    NewPurchLine_LT."Document No." := PurchLine."Document No.";

                    if Language_LC.GetLanguageIdOrDefault(PurchInvHeader."Language Code") = 1031 then
                        NewPurchLine_LT.Description := StrSubstNo(ReceiptNoDELbl, PostedWhseRcptLine_LT."No.", PostedWhseRcptLine_LT."Posting Date")
                    else
                        NewPurchLine_LT.Description := StrSubstNo(ReceiptNoLbl, PostedWhseRcptLine_LT."No.", PostedWhseRcptLine_LT."Posting Date");

                    NewPurchLine_LT.Insert();
                    NextLineNo := NextLineNo + 10000;

                    PurchLine."Line No." := NextLineNo;
                    NextLineNo := NextLineNo + 10000;
                end;
            end else begin
                NewPurchLine_LT.Init();
                NewPurchLine_LT."Line No." := NextLineNo;
                NewPurchLine_LT."Document Type" := PurchLine."Document Type";
                NewPurchLine_LT."Document No." := PurchLine."Document No.";

                if Language_LC.GetLanguageIdOrDefault(PurchInvHeader."Language Code") = 1031 then
                    NewPurchLine_LT.Description := StrSubstNo(ReceiptNoDELbl, "Document No.", "Posting Date")
                else
                    NewPurchLine_LT.Description := StrSubstNo(ReceiptNoLbl, "Document No.", "Posting Date");

                NewPurchLine_LT.Insert();
                NextLineNo := NextLineNo + 10000;

                PurchLine."Line No." := NextLineNo;
                NextLineNo := NextLineNo + 10000;
            end;
        end;
    end;

    procedure CalcDirectUnitCostAndLineDiscount(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; PurchOrderLine: Record "Purchase Line")
    var
        PostedWhseRcptLine2_LT: Record "Posted Whse. Receipt Line";
        PurchReceiptLine_LT: Record "Purch. Rcpt. Line";
    begin
        // beterna SKe 02.01.2020
        // use direct unit cost and line discount from pst. whse receipt instead of purch. order
        with PurchRcptLine do begin
            PurchReceiptLine_LT.Get("Document No.", "Line No.");
            if PurchRcptLine."Whse. Receipt No." <> '' then begin
                PostedWhseRcptLine2_LT.Reset();
                PostedWhseRcptLine2_LT.SetCurrentKey("Posted Source No.");
                PostedWhseRcptLine2_LT.SetRange("Posted Source No.", "Document No.");
                PostedWhseRcptLine2_LT.SetRange("Whse. Receipt No.", PurchReceiptLine_LT."Whse. Receipt No.");
                PostedWhseRcptLine2_LT.SetRange("Source No.", PurchReceiptLine_LT."Order No.");
                PostedWhseRcptLine2_LT.SetRange("Source Line No.", PurchReceiptLine_LT."Order Line No.");
                if PostedWhseRcptLine2_LT.FindFirst() then begin
                    PurchLine.Validate("Direct Unit Cost", PostedWhseRcptLine2_LT."Direct Unit Cost");
                    PurchLine.Validate("Line Discount %", PostedWhseRcptLine2_LT."Line Discount %");
                end;
            end;
        end;
    end;

    procedure SetStatusFromHeader(var PurchaseLine: Record "Purchase Line")
    var
        PurchInvHeader: Record "Purchase Header";
    begin
        // beterna SKe 02.01.2020
        // copy status from header to new line
        PurchInvHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
        PurchaseLine.Status := PurchInvHeader.Status;
    end;

    procedure SetPurchLineQty(PurchRecLine: Record "Purch. Rcpt. Line"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        // beterna SKe 03.01.2020
        // Validate only quantity that is not in another invoice
        with PurchRecLine do
            if (Abs(Quantity) - Abs("Quantity in Invoice")) > 0 then begin
                PurchaseLine.Validate(Quantity, Quantity - "Quantity in Invoice");
                IsHandled := true;
            end;
    end;

    procedure CheckIfInsertPurchLine(PurchRecLine: Record "Purch. Rcpt. Line"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        // beterna SKe 03.01.2020
        // Check if purchase line has enough quantity to be relevant
        with PurchRecLine do
            if (Abs(Quantity) - Abs("Quantity in Invoice")) > 0 then
                IsHandled := false
            else
                IsHandled := true // skip line
    end;
}

