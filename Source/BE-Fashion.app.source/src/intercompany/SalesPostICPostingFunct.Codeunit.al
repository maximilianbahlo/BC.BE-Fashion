/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
/// <summary>
/// Codeunit contains functions that are called from: - codeunit 80 "Sales-Post" 
///                                                   - codeunit 81 "Sales-Post (Yes/No)".
/// Module: [intercompany]
/// </summary>
codeunit 5079225 "Sales-Post IC-Posting Funct."
{
    /// <summary>
    /// Prüfung auf "IC Source No."/Verarbeitung der IC Inbox.
    /// </summary>
    /// <param name="SalesHeader_PT"></param>
    procedure CheckICSourceNo(var SalesHeader_PT: Record "Sales Header")
    var
        ICPartner_LT: Record "IC Partner";
        CannotBeEmptyInErr: Label '''%1'' cannot be empty in ''%2'' ''%3''. Please check if the IC inbox transaction for document no. ''%4'' has been processed in the attached IC company ''%5''.', Comment = '%1 %2 %3 %4 %5';
    begin
        if (SalesHeader_PT."Sell-to IC Partner Code" <> '') and (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order) then
            if SalesHeader_PT."IC Source No." = '' then begin
                ICPartner_LT.Get(SalesHeader_PT."Sell-to IC Partner Code");
                Error(CannotBeEmptyInErr, SalesHeader_PT.FieldCaption("IC Source No."),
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
    procedure DeactivateSendICDocument(var SalesHeader: Record "Sales Header"; var ModifyHeader: Boolean; var IsHandled: Boolean)
    var
        ICSetup_LT: Record "IC Setup";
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
        ICSetup_LT: Record "IC Setup";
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
    [Scope('OnPrem')]
    procedure CheckICDocument(SalesHeader_PT: Record "Sales Header")
    var
        ICSetup_LT: Record "IC Setup";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        SalesLine_LT: Record "Sales Line";
        OnlyDocumentTypesCanBeTransferredIcErr: Label 'Only document types %1, %2, or %3 can be transferred intercompany.', Comment = '%1 %2 %3';
        CannotBeInvoicedIcErr: Label 'Only shipped Items and not shipped G/L Accounts can be invoiced intercompany.';
    begin
        ICSetup_LT.Get();
        if not ICSetup_LT."Use Fashion IC" then
            exit;

        if SalesHeader_PT."Sell-to IC Partner Code" = '' then
            exit;

        // Skip check if IC source document is a posted purchase return order
        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order") and
          (SalesHeader_PT."IC Source No." <> '') then begin
            ReturnShipmentHeader_LT.ChangeCompany(SalesHeader_PT."IC Source Company");
            if ReturnShipmentHeader_LT.Get(SalesHeader_PT."IC Source No.") then
                exit;
        end;

        if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice,
           SalesHeader_PT."Document Type"::"Credit Memo", SalesHeader_PT."Document Type"::Order]) then
            Error(OnlyDocumentTypesCanBeTransferredIcErr,
                Format(SalesHeader_PT."Document Type"::Invoice),
                Format(SalesHeader_PT."Document Type"::"Credit Memo"),
                Format(SalesHeader_PT."Document Type"::Order));

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        // BEDAV THK 17.02.17...
        SalesLine_LT.SetFilter(Type, '%1|%2', SalesLine_LT.Type::Resource, SalesLine_LT.Type::"Fixed Asset");
        //statt:
        //SalesLine_LT.SetFilter(Type,'%1|%2|%3',SalesLine_LT.Type::Resource,SalesLine_LT.Type::"Fixed Asset",
        //  SalesLine_LT.Type::"Charge (Item)");
        // ...BEDAV THK 17.02.17
        if not SalesLine_LT.IsEmpty() then
            Error(CannotBeInvoicedIcErr);

        case SalesHeader_PT."Document Type" of
            SalesHeader_PT."Document Type"::Invoice:
                begin

                    if not ICSetup_LT."Allow SalesInv no prev. Shipm." then begin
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

                    if not ICSetup_LT."Allow SalesCM no prev. RetRec" then begin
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
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        NotSupportedForDirectlyPostedOrdersErr: Label 'Intercompany posting is not supported for directly posted orders (ship/invoice). Please use a warehouse shipment document for posting.';
    begin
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
