codeunit 5079449 "Purch-Post Print Functions"
{
    // beterna CLI 10.05.19 Objekte angelegt, Code-Isolierung: FN-Code aus COD92 ausgelagert
    // beterna CLI 13.05.19 Anpassung analog Verarbeitung in COD81 / COD5407838 / COD5079430
    // beterna CLI 14.05.19 keine Änderung


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure PurchPostPrint_FN(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean; var IsHandled_P: Boolean)
    begin
        // beterna CLI 13.05.19
        // FN Funktion zum Aufruf von COD 90 Sales-Post. Ersetzt COD 92 Code().
        if IsHandled_P then
            exit;

        // Buchung ohne Commit
        if (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Return Order") and
           (PurchaseHeader_PT."Buy-from IC Partner Code" <> '') then begin
            if not AskConfirmIC_FN(PurchaseHeader_PT, HideDialog_P) then begin
                IsHandled_P := true;
                exit;
            end;
            CallPurchPostWithSupressedCommit_FN(PurchaseHeader_PT, HideDialog_P);
        end else begin
            if not ConfirmPost_FN(PurchaseHeader_PT) then begin
                IsHandled_P := true;
                exit;
            end;
            CallPurchPostWithSupressedCommit_FN(PurchaseHeader_PT, HideDialog_P);
        end;
        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure CallPurchPostWithSupressedCommit_FN(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean)
    var
        PurchSetup_LT: Record "Purchases & Payables Setup";
        PurchasePostFunctions_LC: Codeunit "PurchasePost Functions";
        FunctionalityNotSupportedErr: Label 'Funktionalität wird nicht unterstützt, da ohne COMMIT gebucht wird.';
    begin
        // beterna CLI 13.05.19
        // Buchung CU 90 ohne COMMIT.
        PurchSetup_LT.Get();
        if PurchSetup_LT."Post with Job Queue" then
            //PurchSetup_LT.TESTFIELD("Post with Job Queue",FALSE); // PurchPostViaJobQueue_LC bucht ohne Commit - daher vorerst keine Unterstützung
            Error(FunctionalityNotSupportedErr)
        // PurchPostViaJobQueue_LC.EnqueuePurchDoc(PurchaseHeader_PT)
        else
            PurchasePostFunctions_LC.CallPurchPostWithSupressedCommit(PurchaseHeader_PT);
    end;

    [Scope('OnPrem')]
    procedure GetReport_FN(var PurchaseHeader_PT: Record "Purchase Header"; var IsHandled_P: Boolean)
    begin
        // beterna CLI 13.05.19
        // ersetzt COD 92 GetReport() zum setzen der Commits vor Belegdruck
        if IsHandled_P then
            exit;

        with PurchaseHeader_PT do
            case "Document Type" of
                "Document Type"::Order:
                    begin
                        if Receive then
                            PrintReceive_FN(PurchaseHeader_PT);
                        if Invoice then
                            PrintInvoice_FN(PurchaseHeader_PT);
                    end;
                "Document Type"::Invoice:
                    PrintInvoice_FN(PurchaseHeader_PT);
                "Document Type"::"Return Order":
                    begin
                        if Ship then
                            PrintShip_FN(PurchaseHeader_PT);
                        if Invoice then
                            PrintCrMemo_FN(PurchaseHeader_PT);
                    end;
                "Document Type"::"Credit Memo":
                    PrintCrMemo_FN(PurchaseHeader_PT);
            end;
        IsHandled_P := true;
    end;

    local procedure ConfirmPost_FN(var PurchHeader: Record "Purchase Header"): Boolean
    var
        Selection: Integer;
        ReceiveInvoiceQst: Label '&Receive,&Invoice,Receive &and Invoice';
        PostAndPrintQst: Label 'Do you want to post and print the %1?', Comment = '%1 = Document Type';
        ShipInvoiceQst: Label '&Ship,&Invoice,Ship &and Invoice';
    begin
        // beterna CLI 13.05.19
        // analog CU 92 ConfirmPost().
        with PurchHeader do begin
            case "Document Type" of
                "Document Type"::Order:
                    begin
                        Selection := StrMenu(ReceiveInvoiceQst, 3);
                        if Selection = 0 then
                            exit(false);
                        Receive := Selection in [1, 3];
                        Invoice := Selection in [2, 3];
                    end;
                "Document Type"::"Return Order":
                    begin
                        Selection := StrMenu(ShipInvoiceQst, 3);
                        if Selection = 0 then
                            exit(false);
                        Ship := Selection in [1, 3];
                        Invoice := Selection in [2, 3];
                    end
                else
                    if not Confirm(PostAndPrintQst, false, "Document Type") then
                        exit(false);
            end;
            "Print Posted Documents" := true;
        end;
        exit(true);
    end;

    local procedure AskConfirmIC_FN(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean): Boolean
    var
        PostAndPrintQst: Label 'Do you want to post and print the %1?', Comment = '%1 = Document Type';
    begin
        // beterna CLI 13.05.19
        // Confirm vor Buchung aus COD 92.
        if not HideDialog_P then
            with PurchaseHeader_PT do
                case "Document Type" of
                    "Document Type"::"Return Order":
                        if "Buy-from IC Partner Code" <> '' then begin
                            if not Confirm(PostAndPrintQst, false, "Document Type") then
                                exit(false);

                            Ship := true;
                            Invoice := false;
                        end;
                end;
        exit(true);
    end;

    local procedure PrintReceive_FN(PurchHeader: Record "Purchase Header")
    var
        PurchRcptHeader: Record "Purch. Rcpt. Header";
    begin
        // beterna CLI 13.05.19
        Commit();
        PurchRcptHeader."No." := PurchHeader."Last Receiving No.";
        PurchRcptHeader.SetRecFilter();
        PurchRcptHeader.PrintRecords(false);
    end;

    local procedure PrintInvoice_FN(PurchHeader: Record "Purchase Header")
    var
        PurchInvHeader: Record "Purch. Inv. Header";
    begin
        // beterna CLI 13.05.19
        Commit();
        if PurchHeader."Last Posting No." = '' then
            PurchInvHeader."No." := PurchHeader."No."
        else
            PurchInvHeader."No." := PurchHeader."Last Posting No.";
        PurchInvHeader.SetRecFilter();
        PurchInvHeader.PrintRecords(false);
    end;

    local procedure PrintShip_FN(PurchHeader: Record "Purchase Header")
    var
        ReturnShptHeader: Record "Return Shipment Header";
    begin
        // beterna CLI 13.05.19
        Commit();
        ReturnShptHeader."No." := PurchHeader."Last Return Shipment No.";
        ReturnShptHeader.SetRecFilter();
        ReturnShptHeader.PrintRecords(false);
    end;

    local procedure PrintCrMemo_FN(PurchHeader: Record "Purchase Header")
    var
        PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
    begin
        // beterna CLI 13.05.19
        Commit();
        if PurchHeader."Last Posting No." = '' then
            PurchCrMemoHdr."No." := PurchHeader."No."
        else
            PurchCrMemoHdr."No." := PurchHeader."Last Posting No.";
        PurchCrMemoHdr.SetRecFilter();
        PurchCrMemoHdr.PrintRecords(false);
    end;
}

