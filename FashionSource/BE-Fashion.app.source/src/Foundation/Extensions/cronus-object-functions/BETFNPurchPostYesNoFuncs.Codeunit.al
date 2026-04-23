/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079451 "BET FN Purch Post Yes No Funcs"
{
    Access = Public;
    Permissions = tabledata "Purchase Header" = r,
                      tabledata "Purchases & Payables Setup" = r;

    /// <summary>
    /// PurchPostYesNo_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="HideDialog_P">Boolean.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
#pragma warning disable AA0150
    procedure PurchPostYesNo_FN(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean; var IsHandled_P: Boolean)
#pragma warning restore AA0150
    var
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
    begin
        // FN Funktion zum Aufruf von COD 90 "Purch-Post" ohne commit. Ersetzt COD 91 Code().
        if IsHandled_P then
            exit;

        // [scancheck] Check if scan header exists
        if PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Return Order" then
            BETFNScanCheckMgt.ExistsScanDocumentPostAbout(PurchaseHeader_PT."No.", true);

        // Buchung ohne Commit
        if (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Return Order") and
           (PurchaseHeader_PT."Buy-from IC Partner Code" <> '') then begin
            if not AskConfirmIC_FN(PurchaseHeader_PT, HideDialog_P) then begin
                IsHandled_P := true;
                exit;
            end;
            CallPurchPostWithSupressedCommit_FN(PurchaseHeader_PT);
        end else begin
            if not ConfirmPost_FN(PurchaseHeader_PT, HideDialog_P) then begin
                IsHandled_P := true;
                exit;
            end;
            CallPurchPostWithSupressedCommit_FN(PurchaseHeader_PT);
        end;
        IsHandled_P := true;
    end;

    local procedure CallPurchPostWithSupressedCommit_FN(var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchSetup_LT: Record "Purchases & Payables Setup";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        FunctionalityNotSupportedErr: Label 'Posting without a COMMIT is currently not supported.';
    begin
        // Buchung CU 90 ohne COMMIT.
        PurchSetup_LT.Get();
        if PurchSetup_LT."Post with Job Queue" then
            //PurchSetup_LT.TestField("Post with Job Queue",false); // PurchPostViaJobQueue_LC bucht ohne Commit - daher vorerst keine Unterstützung
            Error(FunctionalityNotSupportedErr)
        // PurchPostViaJobQueue_LC.EnqueuePurchDoc(PurchaseHeader_PT)
        else
            BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader_PT);
    end;

    local procedure ConfirmPost_FN(var PurchaseHeader: Record "Purchase Header"; HideDialog_P: Boolean): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        Selection: Integer;
        DefaultOption: Integer;
        PostConfirmQst: Label 'Do you want to post the %1?', Comment = '%1 = Document Type';
        ReceiveInvoiceQst: Label '&Receive,&Invoice,Receive &and Invoice';
        ShipInvoiceQst: Label '&Ship,&Invoice,Ship &and Invoice';
    begin
        // analog CU 91 ConfirmPost().
        DefaultOption := 3;

        OnBeforeConfirmPost_FN(PurchaseHeader, DefaultOption);

        // Skip dialog if HideDialog_P is true OR GUI is not available
        if HideDialog_P or (not GuiAllowed()) then
            exit(true);

        case PurchaseHeader."Document Type" of
            PurchaseHeader."Document Type"::Order:
                begin
                    Selection := StrMenu(ReceiveInvoiceQst, DefaultOption);
                    if Selection = 0 then
                        exit(false);
                    PurchaseHeader.Receive := Selection in [1, 3];
                    PurchaseHeader.Invoice := Selection in [2, 3];
                end;
            PurchaseHeader."Document Type"::"Return Order":
                begin
                    Selection := StrMenu(ShipInvoiceQst, DefaultOption);
                    if Selection = 0 then
                        exit(false);
                    PurchaseHeader.Ship := Selection in [1, 3];
                    PurchaseHeader.Invoice := Selection in [2, 3];
                end
            else
                if not ConfirmManagement.GetResponse(StrSubstNo(PostConfirmQst, Format(PurchaseHeader."Document Type")), false) then
                    exit(false);
        end;

        PurchaseHeader."Print Posted Documents" := false;

        exit(true);
    end;

    local procedure AskConfirmIC_FN(var PurchaseHeader_PT: Record "Purchase Header"; HideDialog_P: Boolean): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        PostConfirmQst: Label 'Do you want to post the %1?', Comment = '%1 = Document Type';
    begin
        // Confirm vor Buchung aus COD 91.
        if not HideDialog_P then
            case PurchaseHeader_PT."Document Type" of
                PurchaseHeader_PT."Document Type"::"Return Order":
                    if PurchaseHeader_PT."Buy-from IC Partner Code" <> '' then begin
                        if not ConfirmManagement.GetResponse(StrSubstNo(PostConfirmQst, PurchaseHeader_PT."Document Type"), false) then
                            exit(false);

                        PurchaseHeader_PT.Ship := true;
                        PurchaseHeader_PT.Invoice := false;
                    end;
            end;
        exit(true);
    end;

    /// <summary>
    /// OnRunPreview.
    /// </summary>
    /// <param name="RecVariant">Variant.</param>
    /// <param name="Result">VAR Boolean.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure OnRunPreview(RecVariant: Variant; var Result: Boolean; var IsHandled: Boolean)
    var
        PurchaseHeader: Record "Purchase Header";
        PurchPost: Codeunit "Purch.-Post";
    begin
        PurchaseHeader.Copy(RecVariant);
        PurchaseHeader.Ship := PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Return Order";
        PurchaseHeader.Receive := PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Order;
        PurchaseHeader.Invoice := true;

        PurchPost.SetPreviewMode(true);
        Result := PurchPost.Run(PurchaseHeader);
        IsHandled := true;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeConfirmPost_FN(var PurchaseHeader: Record "Purchase Header"; var DefaultOption: Integer)
    begin
    end;
}

