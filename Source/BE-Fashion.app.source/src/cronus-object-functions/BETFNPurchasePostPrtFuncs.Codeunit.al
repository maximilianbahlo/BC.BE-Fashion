/// <summary>
/// [cronus-object-functions]
/// Modules: [intercompany]
/// </summary>
codeunit 5079449 "BET FN Purchase Post Prt Funcs"
{
    // beterna CLI 10.05.19 Objekte angelegt, Code-Isolierung: FN-Code aus COD92 ausgelagert
    // beterna CLI 13.05.19 Anpassung analog Verarbeitung in COD81 / COD5407838 / COD5079430
    // beterna CLI 14.05.19 keine Änderung


    trigger OnRun()
    begin
    end;

    [Obsolete('#18569', '20.4')]
    procedure PurchPostPrint_FN(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean; var IsHandled_P: Boolean)
    begin
        // beterna CLI 13.05.19
        // FN Funktion zum Aufruf von COD 90 ohne commit Sales-Post. Ersetzt COD 92 Code().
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

    [Obsolete('#18569', '20.4')]
    procedure CallPurchPostWithSupressedCommit_FN(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean)
    var
        PurchSetup_LT: Record "Purchases & Payables Setup";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        FunctionalityNotSupportedErr: Label 'Posting without a COMMIT is currently not supported.';
    begin
        // beterna CLI 13.05.19
        // Buchung CU 90 ohne COMMIT.
        PurchSetup_LT.Get();
        if PurchSetup_LT."Post with Job Queue" then
            //PurchSetup_LT.TestField("Post with Job Queue",false); // PurchPostViaJobQueue_LC bucht ohne Commit - daher vorerst keine Unterstützung
            Error(FunctionalityNotSupportedErr)
        // PurchPostViaJobQueue_LC.EnqueuePurchDoc(PurchaseHeader_PT)
        else
            BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader_PT);
    end;

    [Obsolete('#18569', '20.4')]
    procedure GetReport_FN(var PurchaseHeader_PT: Record "Purchase Header"; var IsHandled_P: Boolean)
    begin
        // beterna CLI 13.05.19
        // ersetzt COD 92 GetReport() zum setzen der Commits vor Belegdruck
        if IsHandled_P then
            exit;

        case PurchaseHeader_PT."Document Type" of
            PurchaseHeader_PT."Document Type"::Order:
                begin
                    if PurchaseHeader_PT.Receive then
                        PrintReceive_FN(PurchaseHeader_PT);
                    if PurchaseHeader_PT.Invoice then
                        PrintInvoice_FN(PurchaseHeader_PT);
                end;
            PurchaseHeader_PT."Document Type"::Invoice:
                PrintInvoice_FN(PurchaseHeader_PT);
            PurchaseHeader_PT."Document Type"::"Return Order":
                begin
                    if PurchaseHeader_PT.Ship then
                        PrintShip_FN(PurchaseHeader_PT);
                    if PurchaseHeader_PT.Invoice then
                        PrintCrMemo_FN(PurchaseHeader_PT);
                end;
            PurchaseHeader_PT."Document Type"::"Credit Memo":
                PrintCrMemo_FN(PurchaseHeader_PT);
        end;
        IsHandled_P := true;
    end;

    [Obsolete('#18569', '20.4')]
    local procedure ConfirmPost_FN(var PurchHeader: Record "Purchase Header"): Boolean
    var
        Selection: Integer;
        ReceiveInvoiceQst: Label '&Receive,&Invoice,Receive &and Invoice';
        PostAndPrintQst: Label 'Do you want to post and print the %1?', Comment = '%1 = Document Type';
        ShipInvoiceQst: Label '&Ship,&Invoice,Ship &and Invoice';
    begin
        // beterna CLI 13.05.19
        // analog CU 92 ConfirmPost().
        case PurchHeader."Document Type" of
            PurchHeader."Document Type"::Order:
                begin
                    Selection := StrMenu(ReceiveInvoiceQst, 3);
                    if Selection = 0 then
                        exit(false);
                    PurchHeader.Receive := Selection in [1, 3];
                    PurchHeader.Invoice := Selection in [2, 3];
                end;
            PurchHeader."Document Type"::"Return Order":
                begin
                    Selection := StrMenu(ShipInvoiceQst, 3);
                    if Selection = 0 then
                        exit(false);
                    PurchHeader.Ship := Selection in [1, 3];
                    PurchHeader.Invoice := Selection in [2, 3];
                end
            else
                if not Confirm(PostAndPrintQst, false, PurchHeader."Document Type") then
                    exit(false);
        end;
        PurchHeader."Print Posted Documents" := true;

        exit(true);
    end;

    [Obsolete('#18569', '20.4')]
    local procedure AskConfirmIC_FN(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean): Boolean
    var
        PostAndPrintQst: Label 'Do you want to post and print the %1?', Comment = '%1 = Document Type';
    begin
        // beterna CLI 13.05.19
        // Confirm vor Buchung aus COD 92.
        if not HideDialog_P then
            case PurchaseHeader_PT."Document Type" of
                PurchaseHeader_PT."Document Type"::"Return Order":
                    if PurchaseHeader_PT."Buy-from IC Partner Code" <> '' then begin
                        if not Confirm(PostAndPrintQst, false, PurchaseHeader_PT."Document Type") then
                            exit(false);

                        PurchaseHeader_PT.Ship := true;
                        PurchaseHeader_PT.Invoice := false;
                    end;
            end;
        exit(true);
    end;

    [Obsolete('#18569', '20.4')]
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

    [Obsolete('#18569', '20.4')]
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

    [Obsolete('#18569', '20.4')]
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

    [Obsolete('#18569', '20.4')]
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

    procedure SetPostingFlagsForICPurchaseOrder(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PostAndPrintQst: Label 'Do you want to post and print the %1?', Comment = '%1 = Document Type';
    begin
        // [intercompany]
        if PurchaseHeader."Buy-from IC Partner Code" <> '' then begin
            IsHandled := true;
            if not Confirm(PostAndPrintQst, false, PurchaseHeader."Document Type") then
                exit;

            PurchaseHeader.Ship := true;
            PurchaseHeader.Invoice := false;
        end
    end;

    /// <summary>
    /// Call codeunit 90 without commits
    /// </summary>
    /// <param name="PurchHeader"></param>
    /// <param name="IsHandled"></param>
    procedure RunPurchPostWithSuppressCommit(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
    begin
        IsHandled := true;
        BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
    end;
}

