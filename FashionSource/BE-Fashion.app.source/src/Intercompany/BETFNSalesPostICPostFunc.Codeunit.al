/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
/// <summary>
/// Module: [intercompany]
/// </summary>
codeunit 5079225 "BET FN Sales Post IC Post Func"
{
    Access = Public;
    Permissions = tabledata "BET FN Intercompany Setup" = r,
                      tabledata "IC Partner" = r,
                      tabledata "Return Shipment Header" = r,
                      tabledata "Sales Line" = r;

    /// <summary>
    /// Prüfung auf "IC Source No."/Verarbeitung der IC Inbox.
    /// </summary>
    /// <param name="SalesHeader_PT"></param>
    procedure CheckICSourceNo(var SalesHeader_PT: Record "Sales Header")
    var
        ICPartner_LT: Record "IC Partner";
        ICSetup: Record "BET FN Intercompany Setup";
        CannotBeEmptyInErr: Label '''%1'' cannot be empty in ''%2'' ''%3''. Please check if the IC inbox transaction for document no. ''%4'' has been processed in the attached IC company ''%5''.', Comment = '%1 %2 %3 %4 %5';
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        if (SalesHeader_PT."Sell-to IC Partner Code" <> '') and (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order) then
            if SalesHeader_PT."BET FN Intercompany Source No" = '' then begin
                ICPartner_LT.Get(SalesHeader_PT."Sell-to IC Partner Code");
                Error(CannotBeEmptyInErr, SalesHeader_PT.FieldCaption("BET FN Intercompany Source No"),
                                SalesHeader_PT.TableCaption(),
                                SalesHeader_PT."No.",
                                SalesHeader_PT."No.",
                                ICPartner_LT."Inbox Details");
            end;
    end;

    /// <summary>
    /// Cronus-Standard deaktivieren wenn Fashion IC genutzt wird
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="ModifyHeader"></param>
    /// <param name="IsHandled"></param>
#pragma warning disable AA0150
    procedure DeactivateSendICDocument(var SalesHeader: Record "Sales Header"; var ModifyHeader: Boolean; var IsHandled: Boolean)
#pragma warning restore AA0150
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
    begin
        if ICSetup_LT.Get() then
            IsHandled := ICSetup_LT."Use Fashion IC"
        else
            IsHandled := false;
    end;

    /// <summary>
    /// Cronus-Standard deaktivieren wenn Fashion IC genutzt wird
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="IsHandled"></param>
    procedure DeactivateUpdateHandledICInboxTransaction(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
    begin
        if ICSetup_LT.Get() then
            IsHandled := ICSetup_LT."Use Fashion IC"
        else
            IsHandled := false;
    end;

    /// <summary>
    /// Check if sales header can be posted via intercompany.
    /// </summary>
    /// <param name="SalesHeader_PT"></param>
    procedure CheckICDocument(SalesHeader_PT: Record "Sales Header")
    var
        ICSetup: Record "BET FN Intercompany Setup";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        SalesLine_LT: Record "Sales Line";
        CannotBeInvoicedIcErr: Label 'Only shipped Items and not shipped G/L Accounts can be invoiced intercompany.';
        OnlyDocumentTypesCanBeTransferredIcErr: Label 'Only document types %1, %2, or %3 can be transferred intercompany.', Comment = '%1 %2 %3';
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        if SalesHeader_PT."Sell-to IC Partner Code" = '' then
            exit;

        // Skip check if IC source document is a posted purchase return order
        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order") and
          (SalesHeader_PT."BET FN Intercompany Source No" <> '') then begin
            ReturnShipmentHeader_LT.ChangeCompany(SalesHeader_PT."BET FN Intercompany Source Co");
            if ReturnShipmentHeader_LT.Get(SalesHeader_PT."BET FN Intercompany Source No") then
                exit;
        end;

        if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice,
           SalesHeader_PT."Document Type"::"Credit Memo", SalesHeader_PT."Document Type"::Order, SalesHeader_PT."Document Type"::"Return Order"]) then
            Error(OnlyDocumentTypesCanBeTransferredIcErr,
                Format(SalesHeader_PT."Document Type"::Invoice),
                Format(SalesHeader_PT."Document Type"::"Credit Memo"),
                Format(SalesHeader_PT."Document Type"::Order));

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetFilter(Type, '%1|%2', SalesLine_LT.Type::Resource, SalesLine_LT.Type::"Fixed Asset");
        //statt:
        //SalesLine_LT.SetFilter(Type,'%1|%2|%3',SalesLine_LT.Type::Resource,SalesLine_LT.Type::"Fixed Asset",
        //  SalesLine_LT.Type::"Charge (Item)");
        if not SalesLine_LT.IsEmpty() then
            Error(CannotBeInvoicedIcErr);

        case SalesHeader_PT."Document Type" of
            SalesHeader_PT."Document Type"::Invoice:
                begin

                    if not ICSetup."Allow SalesInv no prev. Shipm." then begin
                        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                        SalesLine_LT.SetRange("Shipment No.", '');
                        if not SalesLine_LT.IsEmpty() then
                            Error(CannotBeInvoicedIcErr);
                    end;

                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::"G/L Account");
                    SalesLine_LT.SetFilter("Shipment No.", '<>%1', '');
                    if not SalesLine_LT.IsEmpty() then
                        Error(CannotBeInvoicedIcErr);
                end;
            SalesHeader_PT."Document Type"::"Credit Memo":
                begin

                    if not ICSetup."Allow SalesCM no prev. RetRec" then begin
                        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                        SalesLine_LT.SetRange("Return Receipt No.", '');
                        if not SalesLine_LT.IsEmpty() then
                            Error(CannotBeInvoicedIcErr);
                    end;

                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::"G/L Account");
                    SalesLine_LT.SetFilter("Return Receipt No.", '<>%1', '');
                    if not SalesLine_LT.IsEmpty() then
                        Error(CannotBeInvoicedIcErr);
                end;
        end;
    end;

    /// <summary>
    /// Create IC outbox transaction for posted sales header.
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="SalesShipmentHeader"></param>
    /// <param name="SalesInvoiceHeader"></param>
    /// <param name="SalesCrMemoHeader"></param>
    /// <param name="WhseShip"></param>
    procedure CreateICOutboxTransaction(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; WhseShip: Boolean)
    var
        ICSetup: Record "BET FN Intercompany Setup";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        NotSupportedForDirectlyPostedOrdersErr: Label 'Intercompany posting is not supported for directly posted orders (ship/invoice). Please use a warehouse shipment document for posting.';
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        if SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::Invoice] then begin
            // IC für direkte Verkaufsauftragsbuchung (lief./fakt.) wird nicht unterstützt.
            if SalesHeader."Sell-to IC Partner Code" <> '' then
                if SalesHeader.Ship and SalesHeader.Invoice and (not WhseShip) and (SalesHeader."Document Type" = SalesHeader."Document Type"::Order) then
                    Error(NotSupportedForDirectlyPostedOrdersErr);

            if SalesHeader.Ship and not WhseShip then
                // VK-Lieferung ohne WA
                ICPostingMgt_LC.CreateSalesShpmtTrans(SalesShipmentHeader);
            if SalesHeader.Invoice then
                ICPostingMgt_LC.CreateSalesInvoiceTrans(SalesInvoiceHeader);
        end;
        if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then
            if SalesHeader.Invoice then
                ICPostingMgt_LC.CreateSalesCrMemoTrans(SalesCrMemoHeader);

    end;
}
