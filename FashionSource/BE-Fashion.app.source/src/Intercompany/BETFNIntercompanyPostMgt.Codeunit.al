/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
codeunit 5232605 "BET FN Intercompany Post Mgt"
{
    // Migration --> Verwendung innerhalb der Migration um gelieferte & fakturierte Mengen initial zu übertragen
    // 

    TableNo = "IC Inbox Transaction";
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN IC Inbox Item Chrg" = rm,
                      tabledata "BET FN IC Outbx Item Chrg" = rmid,
                      tabledata "BET FN Intercompany Setup" = r,
                      tabledata "BET FN Purchase Cancel Entry" = rid,
                      tabledata "BET FN Sales Cancel Entry" = rid,
                      tabledata "Customer" = r,
                      tabledata "Field" = r,
                      tabledata "G/L Account" = r,
                      tabledata "G/L Entry" = r,
                      tabledata "General Ledger Setup" = rm,
                      tabledata "IC Inbox Transaction" = rm,
                      tabledata "IC Outbox Transaction" = rmi,
                      tabledata "IC Partner" = r,
                      tabledata "IC Setup" = r,
                      tabledata "Item Charge Assignment (Purch)" = rmd,
                      tabledata "Item Charge Assignment (Sales)" = rmd,
                      tabledata "Job Queue Entry" = rm,
                      tabledata "Posted Whse. Receipt Line" = r,
                      tabledata "Posted Whse. Shipment Line" = r,
                      tabledata "Purch. Rcpt. Header" = ri,
                      tabledata "Purch. Rcpt. Line" = r,
                      tabledata "Purchase Header" = rmid,
                      tabledata "Purchase Line" = rmid,
                      tabledata "Return Receipt Line" = r,
                      tabledata "Return Shipment Header" = r,
                      tabledata "Return Shipment Line" = r,
                      tabledata "Sales Cr.Memo Header" = r,
                      tabledata "Sales Cr.Memo Line" = ri,
                      tabledata "Sales Header" = rmid,
                      tabledata "Sales Invoice Header" = ri,
                      tabledata "Sales Invoice Line" = ri,
                      tabledata "Sales Line" = rmid,
                      tabledata "Sales Shipment Header" = ri,
                      tabledata "Sales Shipment Line" = r,
                      tabledata "Transfer Shipment Header" = r,
                      tabledata "Vendor" = r,
                      tabledata "Warehouse Receipt Header" = rmid,
                      tabledata "Warehouse Receipt Line" = rm,
                      tabledata "Warehouse Shipment Line" = r;

    trigger OnRun()
    var
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            ICSetup.Init();

        ICSetup.TestField("Use Fashion IC");

        CallCompleteICInboxAction(Rec);
    end;

    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        GotFashionICSetup: Boolean;

    /// <summary>
    /// CheckIfInboxTransIsSalesOrder.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfInboxTransIsSalesOrder(ICInboxTransaction: Record "IC Inbox Transaction"): Boolean
    begin
        exit((ICInboxTransaction."Document Type" = ICInboxTransaction."Document Type"::Order) and
          (ICInboxTransaction."IC Source Type" = ICInboxTransaction."IC Source Type"::"Sales Document") and
          (ICInboxTransaction."Line Action" = ICInboxTransaction."Line Action"::Accept));
    end;

    /// <summary>
    /// CheckIfInboxTransIsPurchRcpt.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfInboxTransIsPurchRcpt(ICInboxTransaction: Record "IC Inbox Transaction"): Boolean
    begin
        // statt "Document Type" - eigene FN-Typen
        exit((ICInboxTransaction."Document Type" = ICInboxTransaction."Document Type"::"BET FN Posted Shipment/Receipt") and
          (ICInboxTransaction."IC Source Type" = ICInboxTransaction."IC Source Type"::"Purchase Document") and
          (ICInboxTransaction."Line Action" = ICInboxTransaction."Line Action"::Accept));
    end;

    /// <summary>
    /// CheckIfInboxTransIsInvoice.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfInboxTransIsInvoice(ICInboxTransaction: Record "IC Inbox Transaction"): Boolean
    begin
        exit((ICInboxTransaction."Document Type" = ICInboxTransaction."Document Type"::Invoice) and
          (ICInboxTransaction."IC Source Type" = ICInboxTransaction."IC Source Type"::"Purchase Document") and
          (ICInboxTransaction."Line Action" = ICInboxTransaction."Line Action"::Accept));
    end;

    /// <summary>
    /// CheckIfInboxTransIsRetRcpt.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfInboxTransIsRetRcpt(ICInboxTransaction: Record "IC Inbox Transaction"): Boolean
    begin
        // statt "Document Type" - eigene FN-Typen
        exit((ICInboxTransaction."Document Type" = ICInboxTransaction."Document Type"::"BET FN Posted Return Shpt/Rcpt") and
          (ICInboxTransaction."IC Source Type" = ICInboxTransaction."IC Source Type"::"Sales Document") and
          (ICInboxTransaction."Line Action" = ICInboxTransaction."Line Action"::Accept));
    end;

    /// <summary>
    /// CheckIfInboxTransIsRetShpmt.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfInboxTransIsRetShpmt(ICInboxTransaction: Record "IC Inbox Transaction"): Boolean
    begin
        // statt "Document Type" - eigene FN-Typen
        exit((ICInboxTransaction."Document Type" = ICInboxTransaction."Document Type"::"BET FN Posted Return Shpt/Rcpt") and
          (ICInboxTransaction."IC Source Type" = ICInboxTransaction."IC Source Type"::"Purchase Document") and
          (ICInboxTransaction."Line Action" = ICInboxTransaction."Line Action"::Accept));
    end;

    /// <summary>
    /// CheckIfInboxTransIsCrMemo.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfInboxTransIsCrMemo(ICInboxTransaction: Record "IC Inbox Transaction"): Boolean
    begin
        exit((ICInboxTransaction."Document Type" = ICInboxTransaction."Document Type"::"Credit Memo") and
          (ICInboxTransaction."IC Source Type" = ICInboxTransaction."IC Source Type"::"Purchase Document") and
          (ICInboxTransaction."Line Action" = ICInboxTransaction."Line Action"::Accept));
    end;

    /// <summary>
    /// CheckIfInboxTransIsPurchOrder.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfInboxTransIsPurchOrder(ICInboxTransaction: Record "IC Inbox Transaction"): Boolean
    begin
        exit((ICInboxTransaction."Document Type" = ICInboxTransaction."Document Type"::Order) and
          (ICInboxTransaction."IC Source Type" = ICInboxTransaction."IC Source Type"::"Purchase Document") and
          (ICInboxTransaction."Line Action" = ICInboxTransaction."Line Action"::Accept));
    end;

    /// <summary>
    /// GetICPartner.
    /// </summary>
    /// <param name="ICPartnerCode">Code[20].</param>
    /// <param name="ICPartner">VAR Record "IC Partner".</param>
    procedure GetICPartner(ICPartnerCode: Code[20]; var ICPartner: Record "IC Partner")
    var
        IsHandled: Boolean;
    begin
        ICPartner.Get(ICPartnerCode);
        Clear(IsHandled);
        OnBeforeTestInboxFieldsAfterGetICPartner(ICPartner, IsHandled);
        if IsHandled then
            exit;
        ICPartner.TestField("Inbox Type", ICPartner."Inbox Type"::Database);
        ICPartner.TestField("Inbox Details");
    end;

    /// <summary>
    /// UpdateICDocsFromSourceDoc.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    procedure UpdateICDocsFromSourceDoc(ICInboxTransaction: Record "IC Inbox Transaction")
    var
        SalesHeader: Record "Sales Header";
        SourcePurchHeader: Record "Purchase Header";
        ICPartner: Record "IC Partner";
        SalesLine: Record "Sales Line";
        SourcePurchLine: Record "Purchase Line";
        SalesLineForDelete: Record "Sales Line";
        PurchaseHeader: Record "Purchase Header";
        FashionSetup: Record "BET FN Fashion Setup";
        SourceFashionSetup: Record "BET FN Fashion Setup";
        SourceGeneralLedgerSetup: Record "General Ledger Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
    begin
        GetICPartner(ICInboxTransaction."IC Partner Code", ICPartner);

        if ICInboxTransaction."BET FN Delete Sales Order No" <> '' then begin
            SalesLine.Reset();
            SalesLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
            SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
            SalesLine.SetRange("Document No.", ICInboxTransaction."BET FN Delete Sales Order No");
            SalesLine.SetFilter("Purchase Order No.", '<>%1', '');

            if SalesLine.FindFirst() and PurchaseHeader.Get(PurchaseHeader."Document Type"::Order,
                SalesLine."Purchase Order No.")
            then
                PurchaseHeader.Delete(true);

            SalesHeader.Get(SalesHeader."Document Type"::Order, ICInboxTransaction."BET FN Delete Sales Order No");
            SalesHeaderFunctions.UpdatePmtDiscDate_FN(SalesHeader);
            OnBeforeDeleteSalesHeaderUpdateICDocsFromSourceDoc(SalesHeader);
            SalesHeader.Delete(true);

            exit;
        end;

        FashionSetup.Get();

        SourceFashionSetup.ChangeCompany(ICPartner."Inbox Details");
        SourceFashionSetup.Get();

        SourceGeneralLedgerSetup.ChangeCompany(ICPartner."Inbox Details");
        SourceGeneralLedgerSetup.Get();

        GeneralLedgerSetup.Get();

        SourcePurchHeader.ChangeCompany(ICPartner."Inbox Details");
        SourcePurchHeader.Get(SourcePurchHeader."Document Type"::Order, ICInboxTransaction."Document No.");
        if SourcePurchHeader."BET FN Intercompany Dest Co" <> '' then begin
            SalesHeader.Get(Enum::"Sales Document Type".FromInteger(SourcePurchHeader."BET FN Intercompany Dest Subt"), SourcePurchHeader."BET FN Intercompany Dest No");

            SalesHeader.TestField("BET FN Intercompany Source No", SourcePurchHeader."No.");

            ReleaseSalesDocument.Reopen(SalesHeader);
            if BETFNICDSSalesMgt.IsOnlyReOpenForICDropShipping(SalesHeader, ICInboxTransaction) then
                exit;
            UpdateICSalesHeader(SalesHeader, SourcePurchHeader, ICPartner."Inbox Details");
        end else begin
            SalesHeader.SetHideValidationDialog(true);
            SalesHeader.Init();
            SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
            SalesHeader."No." := '';
            SalesHeader.Insert(true);

            if SalesHeader."Posting Date" <> SourcePurchHeader."Posting Date" then
                SalesHeader.Validate("Posting Date", SourcePurchHeader."Posting Date");

            if SalesHeader."Document Date" <> SourcePurchHeader."Document Date" then
                SalesHeader.Validate("Document Date", SourcePurchHeader."Document Date");

            SalesHeader.Validate("IC Direction", SalesHeader."IC Direction"::Outgoing);
            SalesHeader.Validate("Sell-to Customer No.", ICPartner."Customer No.");
            SalesHeader.TestField("Location Code");

            if (SourcePurchHeader."Currency Code" = '') then begin
                if (SourceGeneralLedgerSetup."LCY Code" <> GeneralLedgerSetup."LCY Code") then
                    SalesHeader.Validate("Currency Code", SourceGeneralLedgerSetup."LCY Code")
                else
                    SalesHeader.Validate("Currency Code", '');
            end else
                if SourcePurchHeader."Currency Code" <> GeneralLedgerSetup."LCY Code" then
                    SalesHeader.Validate("Currency Code", SourcePurchHeader."Currency Code")
                else
                    SalesHeader.Validate("Currency Code", '');

            SalesHeader.Validate("Shipment Date", SourcePurchHeader."Expected Receipt Date");

            SalesHeader."BET FN Order Season" := SourcePurchHeader."BET FN Order Season";

            SalesHeader."BET FN Intercompany Source Co" := CopyStr(ICPartner."Inbox Details", 1, MaxStrLen(SalesHeader."BET FN Intercompany Source Co"));
            SalesHeader."BET FN Intercompany Src Subt" := SourcePurchHeader."Document Type".AsInteger();
            SalesHeader."BET FN Intercompany Source No" := SourcePurchHeader."No.";

            case SourcePurchHeader."BET FN Order Type Variable" of
                SourceFashionSetup."Purch. Preorder Order Type":
                    SalesHeader."BET FN Order Type Variable" := FashionSetup."Sales Preorder Order Type";
                SourceFashionSetup."Purch. Reorder Order Type":
                    SalesHeader."BET FN Order Type Variable" := FashionSetup."Sales Reorder Order Type";
            end;
            BETFNICDSSalesMgt.CallSetSalesHeaderFieldsFromSourceSalesHeader(SalesHeader, SourcePurchHeader);
#pragma warning disable AL0432
            OnBeforeModifyCreatedSalesHeader_UpdateICDocsFromSourceDoc(SalesHeader, SourcePurchHeader, ICInboxTransaction);
#pragma warning restore AL0432
            OnBeforeModifyCreatedSalesHeaderUpdateICDocsFromSourceDoc(SalesHeader, SourcePurchHeader, ICInboxTransaction);
            SalesHeader.Modify();

            SourcePurchHeader."BET FN Intercompany Dest Co" := CopyStr(CompanyName(), 1, MaxStrLen(SourcePurchHeader."BET FN Intercompany Dest Co"));
            SourcePurchHeader."BET FN Intercompany Dest Subt" := SalesHeader."Document Type".AsInteger();
            SourcePurchHeader."BET FN Intercompany Dest No" := SalesHeader."No.";
            SourcePurchHeader.Modify();
        end;

        SalesLine.Reset();
        SalesLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet(true) then
            repeat
                SourcePurchLine.ChangeCompany(ICPartner."Inbox Details");
                if not SourcePurchLine.Get(Enum::"Purchase Document Type".FromInteger(SalesLine."BET FN Intercompany Src Subt"), SalesLine."BET FN Intercompany Source No", SalesLine."BET FN Intercompany Src Ln No") then begin
                    SalesLineForDelete.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.");
                    SalesLineForDelete.Delete(true);
                end;
            until SalesLine.Next() = 0;

        SourcePurchLine.Reset();
        SourcePurchLine.ChangeCompany(ICPartner."Inbox Details");
        SourcePurchLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SourcePurchLine.SetRange("Document Type", SourcePurchHeader."Document Type");
        SourcePurchLine.SetRange("Document No.", SourcePurchHeader."No.");
        if SourcePurchLine.FindSet(true) then
            repeat
                if SourcePurchLine."BET FN Intercompany Dest Co" <> '' then begin
                    SalesLine.Get(Enum::"Sales Document Type".FromInteger(SourcePurchLine."BET FN Intercompany Dest Subt"), SourcePurchLine."BET FN Intercompany Dest No", SourcePurchLine."BET FN Intercompany Dest Ln No");
                    UpdateICSalesLine(SalesLine, SourcePurchLine);
                end else begin
                    if SalesLine.Get(SalesHeader."Document Type", SalesHeader."No.", SourcePurchLine."Line No.") then begin
                        SalesLineForDelete.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.");
                        SalesLineForDelete.Delete(true);
                    end;

                    SalesLine.SetHideValidationDialog(true);
                    SalesLine.Init();
                    SalesLine."Document Type" := SalesHeader."Document Type";
                    SalesLine."Document No." := SalesHeader."No.";
                    SalesLine."Line No." := SourcePurchLine."Line No.";
                    SalesLine.Insert(true);

                    SalesLine.Validate(Type, SourcePurchLine.Type);
                    SalesLine.Validate("No.", SourcePurchLine."No.");
                    SalesLine.Validate("Variant Code", SourcePurchLine."Variant Code");

                    // MIGRATION
                    // SalesLine."Quantity Shipped" := SourcePurchLine."Quantity Received";
                    // SalesLine."Quantity Invoiced" := SourcePurchLine."Quantity Invoiced";

                    // SalesLine."Qty. Shipped (Base)" := SourcePurchLine."Qty. Received (Base)";
                    // SalesLine."Qty. Invoiced (Base)" := SourcePurchLine."Qty. Invoiced (Base)";


                    SalesLine.Validate(Quantity, SourcePurchLine.Quantity);
                    SetPriceAndDiscountToSalesLine(SalesHeader, SalesLine, SourcePurchLine);

                    SalesLine.Validate("Shipment Date", SourcePurchLine."Expected Receipt Date");

                    SalesLine."BET FN Intercompany Source Co" := CopyStr(ICPartner."Inbox Details", 1, MaxStrLen(SalesLine."BET FN Intercompany Source Co"));
                    SalesLine."BET FN Intercompany Src Subt" := SourcePurchLine."Document Type".AsInteger();
                    SalesLine."BET FN Intercompany Source No" := SourcePurchLine."Document No.";
                    SalesLine."BET FN Intercompany Src Ln No" := SourcePurchLine."Line No.";
                    BETFNICDSSalesMgt.CallSetSalesLineFieldsFromSourceSalesLine(SalesHeader, SalesLine, SourcePurchLine);
#pragma warning disable AL0432
                    OnBeforeModifyCreatedSalesLine_UpdateICDocsFromSourceDoc(SalesLine, SourcePurchLine, ICInboxTransaction);
#pragma warning restore AL0432
                    OnBeforeModifyCreatedSalesLineUpdateICDocsFromSourceDoc(SalesLine, SourcePurchLine, ICInboxTransaction);
                    SalesLine.Modify(true);

                    SourcePurchLine."BET FN Intercompany Dest Co" := CopyStr(CompanyName(), 1, MaxStrLen(SourcePurchLine."BET FN Intercompany Dest Co"));
                    SourcePurchLine."BET FN Intercompany Dest Subt" := SalesLine."Document Type".AsInteger();
                    SourcePurchLine."BET FN Intercompany Dest No" := SalesLine."Document No.";
                    SourcePurchLine."BET FN Intercompany Dest Ln No" := SalesLine."Line No.";
                    SourcePurchLine.Modify();
                end;
                // SalesLine.TestField("VAT %",SourcePurchLine."VAT %");
                SalesLine.TestField("VAT Calculation Type", SourcePurchLine."VAT Calculation Type");
                if SalesLine."VAT Calculation Type" <> SalesLine."VAT Calculation Type"::"Reverse Charge VAT" then
                    SalesLine.TestField("VAT %", SourcePurchLine."VAT %");
            until SourcePurchLine.Next() = 0;

        ReleaseSalesDocument.Run(SalesHeader);
    end;

    /// <summary>
    /// SendICPurchOrder.
    /// </summary>
    /// <param name="PurchHeader">Record "Purchase Header".</param>
    /// <param name="IsDelete">Boolean.</param>
    procedure SendICPurchOrder(PurchHeader: Record "Purchase Header"; IsDelete: Boolean)
    var
        ICSetup: Record "BET FN Intercompany Setup";
        ICOutboxTransaction: Record "IC Outbox Transaction";
        ICOutboxExportFunctions: Codeunit "BET FN IC Outbx Expt Funcs";
        IsHandled: Boolean;
    begin
        if (PurchHeader."Document Type" <> PurchHeader."Document Type"::Order) or
           (PurchHeader."Buy-from IC Partner Code" = '')
        then
            exit;

        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        CheckPurchHeaderLocationCode(PurchHeader);
        CheckForInbTransBeforeCreatePu(PurchHeader);

        SendPurchDoc_FN(PurchHeader, false, IsDelete, ICOutboxTransaction);

        ICOutboxTransaction."Line Action" := ICOutboxTransaction."Line Action"::"Send to IC Partner";

        if IsDelete then
            ICOutboxTransaction."BET FN Delete Sales Order No" := PurchHeader."BET FN Intercompany Dest No";

        Clear(IsHandled);
        OnSendICPurchOrderBeforeModifyICOutboxTransaction(PurchHeader, IsDelete, ICOutboxTransaction, IsHandled);
        if IsHandled then
            exit;

        ICOutboxTransaction.Modify();

        ICOutboxTransaction.SetRecFilter();
        ICOutboxExportFunctions.CallSendToInternalPartner_FN(ICOutboxTransaction);
    end;

    /// <summary>
    /// SendPurchDoc_FN.
    /// </summary>
    /// <param name="PurchHeader">VAR Record "Purchase Header".</param>
    /// <param name="Post">Boolean.</param>
    /// <param name="IsDelete">Boolean.</param>
    /// <param name="ICOutboxTransaction">VAR Record "IC Outbox Transaction".</param>
    procedure SendPurchDoc_FN(var PurchHeader: Record "Purchase Header"; Post: Boolean; IsDelete: Boolean; var ICOutboxTransaction: Record "IC Outbox Transaction")
    var
        ICPartner: Record "IC Partner";
        YouCannotSendICDocumentErr: Label 'You cannot send IC document because %1 %2 has %3 %4.', Comment = '%1 %2 %3 %4';
        IsHandled: Boolean;
    begin
        // Ersetzt die Verwendung von COD427 ICInboxOutboxMgt SendPurchDoc(), da FN-Funktionalität "IsDelete" dort nicht beachtet werden kann.
        PurchHeader.TestField("Send IC Document");
        ICPartner.Get(PurchHeader."Buy-from IC Partner Code");

        Clear(IsHandled);
        OnSendPurchDocBeforeCheckICPartner(PurchHeader, Post, IsHandled);
        if IsHandled then
            exit;

        if ICPartner."Inbox Type" = ICPartner."Inbox Type"::"No IC Transfer" then
            if Post then
                exit
            else
                Error(YouCannotSendICDocumentErr, ICPartner.TableCaption(), ICPartner.Code, ICPartner.FieldCaption("Inbox Type"), ICPartner."Inbox Type");
        ICPartner.TestField(Blocked, false);
        if not Post and not IsDelete then
            Codeunit.Run(Codeunit::"Release Purchase Document", PurchHeader);
        CreateOutboxPurchDocTrans_FN(PurchHeader, false, Post, IsDelete, ICOutboxTransaction);
    end;

    /// <summary>
    /// CreateOutboxPurchDocTrans_FN.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    /// <param name="Rejection">Boolean.</param>
    /// <param name="Post">Boolean.</param>
    /// <param name="IsDelete">Boolean.</param>
    /// <param name="ICOutboxTransaction">VAR Record "IC Outbox Transaction".</param>
    procedure CreateOutboxPurchDocTrans_FN(PurchaseHeader: Record "Purchase Header"; Rejection: Boolean; Post: Boolean; IsDelete: Boolean; var ICOutboxTransaction: Record "IC Outbox Transaction")
    var
        Vendor: Record Vendor;
        GeneralLedgerSetup: Record "General Ledger Setup";
        TransactionNo: Integer;
    begin
        // Ersetzt die Verwendung von COD427 ICInboxOutboxMgt CreateOutboxPurchDocTrans()
        GeneralLedgerSetup.ReadIsolation := GeneralLedgerSetup.ReadIsolation::UpdLock;
        GeneralLedgerSetup.Get();
        TransactionNo := GeneralLedgerSetup."Last IC Transaction No." + 1;
        GeneralLedgerSetup."Last IC Transaction No." := TransactionNo;
        GeneralLedgerSetup.Modify();
        Vendor.Get(PurchaseHeader."Buy-from Vendor No.");
        Vendor.CheckBlockedVendOnDocs(Vendor, false);
        ICOutboxTransaction.Init();
        ICOutboxTransaction."Transaction No." := TransactionNo;
        ICOutboxTransaction."IC Partner Code" := Vendor."IC Partner Code";
#pragma warning disable AL0432
        ICOutboxTransaction."Source Type" := ICOutboxTransaction."Source Type"::"Purchase Document";
#pragma warning restore AL0432
        ICOutboxTransaction."IC Source Type" := ICOutboxTransaction."IC Source Type"::"Purchase Document";
        case PurchaseHeader."Document Type" of
            PurchaseHeader."Document Type"::Order:
                ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::Order;
            PurchaseHeader."Document Type"::Invoice:
                ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::Invoice;
            PurchaseHeader."Document Type"::"Credit Memo":
                ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::"Credit Memo";
            PurchaseHeader."Document Type"::"Return Order":
                ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::"Return Order";
        end;
        ICOutboxTransaction."Document No." := PurchaseHeader."No.";
        ICOutboxTransaction."Posting Date" := PurchaseHeader."Posting Date";
        ICOutboxTransaction."Document Date" := PurchaseHeader."Document Date";
        if Rejection then
            ICOutboxTransaction."Transaction Source" := ICOutboxTransaction."Transaction Source"::"Rejected by Current Company"
        else
            ICOutboxTransaction."Transaction Source" := ICOutboxTransaction."Transaction Source"::"Created by Current Company";

        ICOutboxTransaction."BET FN ReOpen Sales Document" := PurchaseHeader."BET FN Reopen Sales Document";
        PurchaseHeader."BET FN Reopen Sales Document" := false;
        ICOutboxTransaction.Insert();


        if not Post and not IsDelete then begin
            PurchaseHeader."IC Status" := PurchaseHeader."IC Status"::Pending;
            PurchaseHeader.Modify();
        end;
    end;

    /// <summary>
    /// CheckForInbTransBeforeCreatePu.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    procedure CheckForInbTransBeforeCreatePu(PurchaseHeader: Record "Purchase Header")
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICSetup: Record "IC Setup";
        WaitWhileProcessingFinishesErr: Label '%1 found in company %2. Please wait while the processing finishes.', Comment = '%1 %2';
    begin
        ICInboxTransaction.Reset();
        ICInboxTransaction.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");
        ICInboxTransaction.ReadIsolation := ICInboxTransaction.ReadIsolation::ReadCommitted;

        GetICPartner(PurchaseHeader."Buy-from IC Partner Code", ICPartner);

        ICSetup.Get();
        ICInboxTransaction.SetRange("IC Partner Code", ICSetup."IC Partner Code");

        case PurchaseHeader."Document Type" of
            PurchaseHeader."Document Type"::Order:
                ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::Order);
            PurchaseHeader."Document Type"::"Return Order":
                ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::"Return Order");
        end;

        ICInboxTransaction.SetFilter("Line Action", '<>%1', ICInboxTransaction."Line Action"::Cancel);

        ICInboxTransaction.SetRange("Document No.", PurchaseHeader."No.");

        if not ICInboxTransaction.IsEmpty() then
            Error(WaitWhileProcessingFinishesErr, ICInboxTransaction.TableCaption(), ICPartner."Inbox Details");
    end;

    /// <summary>
    /// GetNextInboxTransaction.
    /// </summary>
    /// <param name="ICInboxTransaction_PT">VAR Record "IC Inbox Transaction".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetNextInboxTransaction(var ICInboxTransaction_PT: Record "IC Inbox Transaction"): Boolean
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
    begin
        ICInboxTransaction_PT.Reset();
        ICInboxTransaction_PT.SetRange("Transaction Source", ICInboxTransaction."Transaction Source"::"Created by Partner");
        ICInboxTransaction_PT.SetFilter("Line Action", '<>%1', ICInboxTransaction."Line Action"::Cancel);
        ICInboxTransaction_PT.SetRange("BET FN Has Error", false);
        ICInboxTransaction_PT.SetRange("BET FN Park", false);
        if ICInboxTransaction_PT.FindFirst() then
            exit(true)
        else
            exit(false);
    end;

    /// <summary>
    /// CallCompleteICInboxAction.
    /// </summary>
    /// <param name="ICInboxTransaction_PT">Record "IC Inbox Transaction".</param>
    procedure CallCompleteICInboxAction(ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
        CompleteICInboxAction: Report "Complete IC Inbox Action";
    begin
        ICInboxTransaction_PT.TestField("BET FN Park", false);

        ICInboxTransaction.Reset();
        ICInboxTransaction.SetRange("Transaction No.", ICInboxTransaction_PT."Transaction No.");
        ICInboxTransaction.SetRange("IC Partner Code", ICInboxTransaction_PT."IC Partner Code");
        ICInboxTransaction.SetRange("Transaction Source", ICInboxTransaction_PT."Transaction Source");
        ICInboxTransaction.SetRange("Document Type", ICInboxTransaction_PT."Document Type");

        if ICInboxTransaction.FindSet(true) then begin
            if ICInboxTransaction."Line Action" = ICInboxTransaction."Line Action"::"No Action" then begin
                ICInboxTransaction."Line Action" := ICInboxTransaction."Line Action"::Accept;
                ICInboxTransaction.Modify();
            end;

            CompleteICInboxAction.SetTableView(ICInboxTransaction);
            CompleteICInboxAction.UseRequestPage(false);
            CompleteICInboxAction.RunModal();
        end;
    end;

    /// <summary>
    /// PurchLineCheckChange.
    /// </summary>
    /// <param name="NewPurchaseLine">Record "Purchase Line".</param>
    /// <param name="ChangedFieldNo">Integer.</param>
    procedure PurchLineCheckChange(NewPurchaseLine: Record "Purchase Line"; ChangedFieldNo: Integer)
    var
        ICSetup: Record "BET FN Intercompany Setup";
        SalesLine: Record "Sales Line";
        PurchaseLine: Record "Purchase Line";
        Field: Record "Field";
        CannotChangeWasAlreadyAdvisedOrPostedErr: Label 'You cannot change %1, because the %2 was already advised or posted in company %3.', Comment = '%1 %2 %3';
        CannotChangeWasAlreadyAllocatedOrPostedErr: Label 'You cannot change %1, because the %2 was already allocated or posted in company %3.', Comment = '%1 %2 %3';
        CannotDeleteWasAlreadyAdvisedOrPostedErr: Label 'You cannot delete the %1 because it was already advised or posted in company %2.', Comment = '%1 %2';
        CannotDeleteWasAlreadyAllocatedOrPostedErr: Label 'You cannot delete the %1 because it was already allocated or posted in company %2.', Comment = '%1 %2';
        MustNotBeLessThanErr: Label 'must not be less than %1 + %2 in company %3', Comment = '%1 %2 %3';
    begin
        if (NewPurchaseLine."Document Type" <> NewPurchaseLine."Document Type"::Order) or
           (NewPurchaseLine."BET FN Intercompany Dest Co" = '')
        then
            exit;

        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        SalesLine.ChangeCompany(NewPurchaseLine."BET FN Intercompany Dest Co");
        if not SalesLine.Get(Enum::"Sales Document Type".FromInteger(NewPurchaseLine."BET FN Intercompany Dest Subt"), NewPurchaseLine."BET FN Intercompany Dest No",
           NewPurchaseLine."BET FN Intercompany Dest Ln No")
        then
            exit;

        PurchaseLine.ChangeCompany(NewPurchaseLine."BET FN Intercompany Dest Co");
        if PurchaseLine.Get(PurchaseLine."Document Type"::Order, SalesLine."Purchase Order No.",
           SalesLine."Purch. Order Line No.")
        then begin
            PurchaseLine.CalcFields("BET FN Advertised Quantity");

            case ChangedFieldNo of
                NewPurchaseLine.FieldNo(Quantity):
                    if (NewPurchaseLine.Quantity * (PurchaseLine."Quantity Received" + PurchaseLine."BET FN Advertised Quantity") < 0) or
                        (Abs(NewPurchaseLine.Quantity) < Abs(PurchaseLine."Quantity Received" + PurchaseLine."BET FN Advertised Quantity"))
                    then
                        NewPurchaseLine.FieldError(NewPurchaseLine.Quantity, StrSubstNo(MustNotBeLessThanErr, NewPurchaseLine.FieldCaption("Quantity Received"),
                            NewPurchaseLine.FieldCaption("BET FN Advertised Quantity"), NewPurchaseLine."BET FN Intercompany Dest Co"));
                0: // delete
                    if (PurchaseLine."Quantity Received" <> 0) or (PurchaseLine."BET FN Advertised Quantity" <> 0) then
                        Error(CannotDeleteWasAlreadyAdvisedOrPostedErr, NewPurchaseLine.TableCaption(), NewPurchaseLine."BET FN Intercompany Dest Co");
                else
                    if (PurchaseLine."Quantity Received" <> 0) or (PurchaseLine."BET FN Advertised Quantity" <> 0) then begin
                        Field.Get(Database::"Purchase Line", ChangedFieldNo);
                        Error(CannotChangeWasAlreadyAdvisedOrPostedErr, Field."Field Caption", NewPurchaseLine.TableCaption(), NewPurchaseLine."BET FN Intercompany Dest Co");
                    end;
            end;
        end else begin
            SalesLine.CalcFields("Whse. Outstanding Qty.");

            case ChangedFieldNo of
                NewPurchaseLine.FieldNo(Quantity):
                    if (NewPurchaseLine.Quantity * (SalesLine."Quantity Shipped" + SalesLine."Whse. Outstanding Qty.") < 0) or
                        (Abs(NewPurchaseLine.Quantity) < Abs(SalesLine."Quantity Shipped" + SalesLine."Whse. Outstanding Qty."))
                    then
                        NewPurchaseLine.FieldError(NewPurchaseLine.Quantity, StrSubstNo(MustNotBeLessThanErr, SalesLine.FieldCaption("Quantity Shipped"),
                            SalesLine.FieldCaption("Whse. Outstanding Qty."), NewPurchaseLine."BET FN Intercompany Dest Co"));
                0: // delete
                    // statt: if (SalesLine."Quantity Shipped" <> 0) OR (SalesLine."Outst. Qty. in Warehouse" <> 0) then
                    if (SalesLine."Quantity Shipped" <> SalesLine."Quantity Invoiced") or
                        (SalesLine."Whse. Outstanding Qty." <> 0)
                    then
                        Error(CannotDeleteWasAlreadyAllocatedOrPostedErr, NewPurchaseLine.TableCaption(), NewPurchaseLine."BET FN Intercompany Dest Co");
                else
                    // statt: if (SalesLine."Quantity Shipped" <> 0) OR (SalesLine."Outst. Qty. in Warehouse" <> 0) then
                    if (SalesLine."Quantity Shipped" <> SalesLine."Quantity Invoiced") or
                        (SalesLine."Whse. Outstanding Qty." <> 0)
                    then begin
                        Field.Get(Database::"Purchase Line", ChangedFieldNo);
                        Error(CannotChangeWasAlreadyAllocatedOrPostedErr, Field."Field Caption", NewPurchaseLine.TableCaption(), NewPurchaseLine."BET FN Intercompany Dest Co");
                    end;
            end;
        end;
    end;

    /// <summary>
    /// ClearErrors.
    /// </summary>
    procedure ClearErrors()
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
        ConfirmManagement: Codeunit "Confirm Management";
        ResetErrorsQst: Label 'Reset all errors?';
    begin
        if not ConfirmManagement.GetResponse(ResetErrorsQst, false) then
            exit;

        ICInboxTransaction.Reset();
        ICInboxTransaction.SetRange("BET FN Has Error", true);
        ICInboxTransaction.ModifyAll("BET FN Error Date", 0D);
        ICInboxTransaction.ModifyAll("BET FN Error Time", 0T);
        ICInboxTransaction.ModifyAll("BET FN Has Error", false);
    end;

    /// <summary>
    /// CreateSalesShpmtTrans.
    /// </summary>
    /// <param name="SalesShipmentHeader">Record "Sales Shipment Header".</param>
    procedure CreateSalesShpmtTrans(SalesShipmentHeader: Record "Sales Shipment Header")
    var
        ICOutboxTransaction: Record "IC Outbox Transaction";
        Customer: Record Customer;
        GeneralLedgerSetup: Record "General Ledger Setup";
        ICOutboxExportFunctions: Codeunit "BET FN IC Outbx Expt Funcs";
        TransactionNo: Integer;
    begin
        if SalesShipmentHeader."BET FN Intercompany Source Co" = '' then
            exit;

        GeneralLedgerSetup.ReadIsolation := GeneralLedgerSetup.ReadIsolation::UpdLock;
        GeneralLedgerSetup.Get();

        TransactionNo := GeneralLedgerSetup."Last IC Transaction No." + 1;
        GeneralLedgerSetup."Last IC Transaction No." := TransactionNo;
        GeneralLedgerSetup.Modify();

        Customer.Get(SalesShipmentHeader."Sell-to Customer No.");

        ICOutboxTransaction.Init();
        ICOutboxTransaction."Transaction No." := TransactionNo;
        ICOutboxTransaction."IC Partner Code" := Customer."IC Partner Code";
#pragma warning disable AL0432
        ICOutboxTransaction."Source Type" := ICOutboxTransaction."Source Type"::"Sales Document";
#pragma warning restore AL0432
        ICOutboxTransaction."IC Source Type" := ICOutboxTransaction."IC Source Type"::"Sales Document";
        ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::"BET FN Posted Shipment/Receipt"; // statt "Document Type"
        ICOutboxTransaction."Document No." := SalesShipmentHeader."No.";
        ICOutboxTransaction."Posting Date" := SalesShipmentHeader."Posting Date";
        ICOutboxTransaction."Document Date" := SalesShipmentHeader."Document Date";
        ICOutboxTransaction."Transaction Source" := ICOutboxTransaction."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction."Line Action" := ICOutboxTransaction."Line Action"::"Send to IC Partner";
        ICOutboxTransaction.Insert();

        ICOutboxExportFunctions.CallSendToInternalPartner_FN(ICOutboxTransaction);
    end;

    /// <summary>
    /// CreateWhseRcptFromInboxTrans.
    /// </summary>
    /// <param name="HandledICInboxTrans">VAR Record "Handled IC Inbox Trans.".</param>
    /// <param name="ICInboxTransaction_PT">Record "IC Inbox Transaction".</param>
    procedure CreateWhseRcptFromInboxTrans(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        ICPartner: Record "IC Partner";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
        BETFNICDSFNICMgt: Codeunit "BET FN ICDS FN IC Mgt.";
    begin
        if BETFNICDSFNICMgt.IsICDropShippingPurchaseReceipt(ICInboxTransaction_PT) then
            exit;

        if (ICInboxTransaction_PT."BET FN Warehouse Receipt No" <> '') and WarehouseReceiptHeader.Get(ICInboxTransaction_PT."BET FN Warehouse Receipt No") then
            WarehouseReceiptHeader.Delete(true);

        GetICPartner(ICInboxTransaction_PT."IC Partner Code", ICPartner);

        SalesShipmentHeader.ChangeCompany(ICPartner."Inbox Details");
        SalesShipmentHeader.Get(ICInboxTransaction_PT."Document No.");

        if SalesShipmentHeader."Order No." = '' then
            exit;

        SalesShipmentLine.Reset();
        SalesShipmentLine.ChangeCompany(ICPartner."Inbox Details");
        SalesShipmentLine.SetRange("Document No.", ICInboxTransaction_PT."Document No.");
        SalesShipmentLine.SetRange(Type, SalesShipmentLine.Type::Item);
        SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
        if SalesShipmentLine.Find('-') then begin
            UpdateICDocsFromDestinationDoc(ICInboxTransaction_PT, SalesShipmentHeader);
            OnBeforeCreateWarehouseReceipt(ICInboxTransaction_PT, SalesShipmentHeader);

            //CreateWhseRcptHeader(SalesShipmentHeader, WarehouseReceiptHeader);
            CreateWhseRcptHeaderEx(ICInboxTransaction_PT, SalesShipmentHeader, WarehouseReceiptHeader);
            HandledICInboxTrans."BET FN Warehouse Receipt No" := WarehouseReceiptHeader."No.";
            UpdateICInboxTransAfterCreateWarehouseReceipt(WarehouseReceiptHeader, ICInboxTransaction_PT);
            repeat
                CreateWhseRcptLine(SalesShipmentLine, WarehouseReceiptHeader);
            until SalesShipmentLine.Next() = 0;
        end;

        GetFashionICSetup();
        if BETFNIntercompanySetup."Post Whse. Receipts" then begin
            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
            if WarehouseReceiptLine.FindFirst() then begin
                this.OnBeforeRunBETFNWarehousePostRcptEx(HandledICInboxTrans, WarehouseReceiptLine, WarehouseReceiptHeader, SalesShipmentHeader, ICInboxTransaction_PT, ICPartner);
                Clear(BETFNWarehousePostRcptEx);
                BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);
            end;
        end;
    end;

    /// <summary>
    /// Updates the IC inbox transaction after a warehouse receipt has been created.
    /// Sets the "BET FN Warehouse Receipt No" on the IC inbox transaction to the created warehouse receipt number.
    /// </summary>
    /// <param name="WarehouseReceiptHeader">Record "Warehouse Receipt Header" used to retrieve the warehouse receipt number.</param>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction" to update with the warehouse receipt number.</param>
    procedure UpdateICInboxTransAfterCreateWarehouseReceipt(WarehouseReceiptHeader: Record "Warehouse Receipt Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    var
        ICInboxTransactionTOModify: Record "IC Inbox Transaction";
    begin
        ICInboxTransactionTOModify := ICInboxTransaction;
        ICInboxTransactionTOModify."BET FN Warehouse Receipt No" := WarehouseReceiptHeader."No.";
        ICInboxTransactionTOModify.Modify();
    end;

    /// <summary>
    /// CreateWhseRcptHeaderEx.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    /// <param name="SalesShipmentHeader">Record "Sales Shipment Header".</param>
    /// <param name="WarehouseReceiptHeader">VAR Record "Warehouse Receipt Header".</param>
    procedure CreateWhseRcptHeaderEx(ICInboxTransaction: Record "IC Inbox Transaction"; SalesShipmentHeader: Record "Sales Shipment Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        WarehouseReceiptHeader.Init();
        WarehouseReceiptHeader."No." := '';
        WarehouseReceiptHeader.Insert(true);

        PurchaseHeader.Get(Enum::"Purchase Document Type".FromInteger(SalesShipmentHeader."BET FN Intercompany Src Subt"), SalesShipmentHeader."BET FN Intercompany Source No");
        WarehouseReceiptHeader.Validate("BET FN Vendor No", PurchaseHeader."Buy-from Vendor No.");
        WarehouseReceiptHeader.Validate("Location Code", PurchaseHeader."Location Code");
        WarehouseReceiptHeader."BET FN Currency Code" := PurchaseHeader."Currency Code";
        WarehouseReceiptHeader."BET FN Crtd Frm ICInbx Transac" := true;
        WarehouseReceiptHeader."BET FN Source IC Partner" := ICInboxTransaction."IC Partner Code";
        WarehouseReceiptHeader."Vendor Shipment No." := SalesShipmentHeader."No.";
        WarehouseReceiptHeader."BET FN Shipment No" := SalesShipmentHeader."No.";
        WarehouseReceiptHeader."Posting Date" := SalesShipmentHeader."Posting Date";

        OnBeforeModifyWarehouseReceiptHeaderEx(ICInboxTransaction, SalesShipmentHeader, WarehouseReceiptHeader);
        WarehouseReceiptHeader.Modify();
        OnAfterModifyWarehouseReceiptHeaderEx(ICInboxTransaction, SalesShipmentHeader, WarehouseReceiptHeader);
    end;

    /// <summary>
    /// CreateWhseRcptLine.
    /// </summary>
    /// <param name="SalesShipmentLine">Record "Sales Shipment Line".</param>
    /// <param name="WarehouseReceiptHeader">VAR Record "Warehouse Receipt Header".</param>
    procedure CreateWhseRcptLine(SalesShipmentLine: Record "Sales Shipment Line"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        PurchaseLine: Record "Purchase Line";
        WarehouseReceiptline: Record "Warehouse Receipt Line";
        PurchasesWarehouseMgt: Codeunit "Purchases Warehouse Mgt.";
        IsHandled: Boolean;
    begin
        PurchaseLine.Get(Enum::"Purchase Document Type".FromInteger(SalesShipmentLine."BET FN Intercompany Src Subt"), SalesShipmentLine."BET FN Intercompany Source No", SalesShipmentLine."BET FN Intercompany Src Ln No");
        PurchasesWarehouseMgt.PurchLine2ReceiptLine(WarehouseReceiptHeader, PurchaseLine);

        WarehouseReceiptline.Reset();
        WarehouseReceiptline.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptline.SetRange("Source Type", Database::"Purchase Line");
        WarehouseReceiptline.SetRange("Source Subtype", PurchaseLine."Document Type");
        WarehouseReceiptline.SetRange("Source No.", PurchaseLine."Document No.");
        WarehouseReceiptline.SetRange("Source Line No.", PurchaseLine."Line No.");
        WarehouseReceiptline.FindSet(true);

        IsHandled := false;
        OnBeforeSetAllowanceOvership(SalesShipmentLine, WarehouseReceiptHeader, IsHandled);

        if not IsHandled then begin
            // Not allow overshippment for IC Transfer Order
            if SalesShipmentLine."BET FN Source Type" = Database::"Transfer Shipment Line" then
                WarehouseReceiptHeader."BET FN Allowance Overship" := true
            else
                WarehouseReceiptHeader."BET FN Allowance Overship" := true;
            WarehouseReceiptHeader.Modify();
        end;

        WarehouseReceiptline.Validate(Quantity, WarehouseReceiptline."Qty. Received" + SalesShipmentLine.Quantity);
        WarehouseReceiptline.Validate("Qty. to Receive", SalesShipmentLine.Quantity);
        WarehouseReceiptline."BET FN Shipment No" := SalesShipmentLine."Document No.";
        WarehouseReceiptline."BET FN Shipment Line No" := SalesShipmentLine."Line No.";

        OnBeforeModifyWarehouseReceiptLine(SalesShipmentLine, WarehouseReceiptline);
        WarehouseReceiptline.Modify();
        OnAfterModifyWarehouseReceiptLine(SalesShipmentLine, WarehouseReceiptline);
    end;

    /// <summary>
    /// ReopenOrTestPurchHeader.
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase Header".</param>
    /// <param name="PurchHeaderWasReopened">VAR Boolean.</param>
    /// <param name="PurchOrderNo">Code[20].</param>
    procedure ReopenOrTestPurchHeader(var PurchaseHeader: Record "Purchase Header"; var PurchHeaderWasReopened: Boolean; PurchOrderNo: Code[20])
    var
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
    begin
        if not PurchHeaderWasReopened then begin
            PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, PurchOrderNo);
            if PurchaseHeader.Status = PurchaseHeader.Status::Released then
                ReleasePurchaseDocument.Reopen(PurchaseHeader);
            PurchHeaderWasReopened := true;
        end else
            PurchaseHeader.TestField("No.", PurchOrderNo);
    end;

    /// <summary>
    /// UpdateICSalesLine.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="SourcePurchaseLine">Record "Purchase Line".</param>
    procedure UpdateICSalesLine(var SalesLine: Record "Sales Line"; SourcePurchaseLine: Record "Purchase Line")
    var
        BETFNSalesCancelEntry: Record "BET FN Sales Cancel Entry";
        SourceBETFNPurchaseCancelEntry: Record "BET FN Purchase Cancel Entry";
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
        ModifySalesLine: Boolean;
    begin
        if SalesLine."No." <> SourcePurchaseLine."No." then begin
            SalesLine.Validate("No.", SourcePurchaseLine."No.");

            if SalesLine."Variant Code" = SourcePurchaseLine."Variant Code" then
                SalesLine.Validate("Variant Code", SourcePurchaseLine."Variant Code");

            ModifySalesLine := true;
        end;

        if SalesLine."Variant Code" <> SourcePurchaseLine."Variant Code" then begin
            SalesLine.Validate("Variant Code", SourcePurchaseLine."Variant Code");
            ModifySalesLine := true;
        end;

        if SalesLine.Quantity <> SourcePurchaseLine.Quantity then begin
            SalesLine.Validate(Quantity, SourcePurchaseLine.Quantity);

            if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then begin
                SalesLine."BET FN Canceled" := SourcePurchaseLine."BET FN Canceled";
                SalesLine."BET FN Cancel Date" := SourcePurchaseLine."BET FN Cancel Date";
                SalesLine."BET FN Canceled Quantity" := SourcePurchaseLine."BET FN Canceled Quantity";
                SalesLine."BET FN Cancel Reason Code" := SourcePurchaseLine."BET FN Cancel Reason Code";
            end else begin
                SalesLine."BET FN Quantity Canceled" := SourcePurchaseLine."BET FN Quantity Canceled";

                SourceBETFNPurchaseCancelEntry.Reset();
                SourceBETFNPurchaseCancelEntry.SetCurrentKey("Document Type", "Document No.", "Document Line No.");
                SourceBETFNPurchaseCancelEntry.SetRange("Document Type", SourcePurchaseLine."Document Type");
                SourceBETFNPurchaseCancelEntry.SetRange("Document No.", SourcePurchaseLine."Document No.");
                SourceBETFNPurchaseCancelEntry.SetRange("Document Line No.", SourcePurchaseLine."Line No.");
                if SourceBETFNPurchaseCancelEntry.Find('-') then begin
                    BETFNSalesCancelEntry.Reset();
                    BETFNSalesCancelEntry.SetRange("Document Type", SalesLine."Document Type");
                    BETFNSalesCancelEntry.SetRange("Document No.", SalesLine."Document No.");
                    BETFNSalesCancelEntry.SetRange("Document Line No.", SalesLine."Line No.");
                    if not BETFNSalesCancelEntry.IsEmpty() then
                        BETFNSalesCancelEntry.DeleteAll();

                    repeat
                        Clear(BETFNSalesCancelEntry);
                        BETFNSalesCancelEntry.Init();
#pragma warning disable PC0020
                        BETFNSalesCancelEntry.TransferFields(SourceBETFNPurchaseCancelEntry);
#pragma warning restore PC0020
                        BETFNSalesCancelEntry."Entry No." := 0;
                        BETFNSalesCancelEntry."Document Type" := SalesLine."Document Type";
                        BETFNSalesCancelEntry."Document No." := SalesLine."Document No.";
                        BETFNSalesCancelEntry."Document Line No." := SalesLine."Line No.";
                        BETFNSalesCancelEntry.Insert();
                    until SourceBETFNPurchaseCancelEntry.Next() = 0;

                    BETFNSalesLineFunctions.UpdateCanceledAmounts(SalesLine);
                end;
            end;

            ModifySalesLine := true;
        end;

        if SalesLine."Unit Price" <> SourcePurchaseLine."Direct Unit Cost" then begin
            SalesLine.Validate("Unit Price", SourcePurchaseLine."Direct Unit Cost");
            ModifySalesLine := true;
        end;

        if SalesLine."Line Discount %" <> SourcePurchaseLine."Line Discount %" then begin
            SalesLine.Validate("Line Discount %", SourcePurchaseLine."Line Discount %");
            ModifySalesLine := true;
        end;

        if SalesLine."Inv. Discount Amount" <> SourcePurchaseLine."Inv. Discount Amount" then begin
            SalesLine.Validate("Inv. Discount Amount", SourcePurchaseLine."Inv. Discount Amount");
            ModifySalesLine := true;
        end;

        if SalesLine."Shipment Date" <> SourcePurchaseLine."Expected Receipt Date" then begin
            SalesLine.Validate("Shipment Date", SourcePurchaseLine."Expected Receipt Date");
            ModifySalesLine := true;
        end;

        BETFNICDSSalesMgt.UpdateSetSalesLineFieldsFromSourceSalesLine(SalesLine, SourcePurchaseLine, ModifySalesLine);

        if ModifySalesLine then
            SalesLine.Modify();
    end;

    /// <summary>
    /// CreateSalesInvoiceTrans.
    /// </summary>
    /// <param name="SalesInvoiceHeader">Record "Sales Invoice Header".</param>
    procedure CreateSalesInvoiceTrans(SalesInvoiceHeader: Record "Sales Invoice Header")
    var
        ICOutboxTransaction: Record "IC Outbox Transaction";
        Customer: Record Customer;
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNICOutboxExportFunctions: Codeunit "BET FN IC Outbx Expt Funcs";
        TransactionNo: Integer;
        IsHandled: Boolean;
    begin
        if SalesInvoiceHeader."BET FN Intercompany Source Co" = '' then
            exit;

        GeneralLedgerSetup.ReadIsolation := GeneralLedgerSetup.ReadIsolation::UpdLock;
        GeneralLedgerSetup.Get();

        TransactionNo := GeneralLedgerSetup."Last IC Transaction No." + 1;
        GeneralLedgerSetup."Last IC Transaction No." := TransactionNo;
        GeneralLedgerSetup.Modify();

        Customer.Get(SalesInvoiceHeader."Sell-to Customer No.");

        ICOutboxTransaction.Init();
        ICOutboxTransaction."Transaction No." := TransactionNo;
        ICOutboxTransaction."IC Partner Code" := Customer."IC Partner Code";
#pragma warning disable AL0432
        ICOutboxTransaction."Source Type" := ICOutboxTransaction."Source Type"::"Sales Document";
#pragma warning restore AL0432
        ICOutboxTransaction."IC Source Type" := ICOutboxTransaction."IC Source Type"::"Sales Document";
        ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::Invoice;
        ICOutboxTransaction."Document No." := SalesInvoiceHeader."No.";
        ICOutboxTransaction."Posting Date" := SalesInvoiceHeader."Posting Date";
        ICOutboxTransaction."Document Date" := SalesInvoiceHeader."Document Date";
        ICOutboxTransaction."Transaction Source" := ICOutboxTransaction."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction."Line Action" := ICOutboxTransaction."Line Action"::"Send to IC Partner";

        IsHandled := false;
        OnBeforeCreateSalesInvoiceTransSetICTransactionPark(SalesInvoiceHeader, ICOutboxTransaction, IsHandled);

        if not IsHandled then
            ICOutboxTransaction."BET FN Park" := not CheckIfAllICShpmtsPosted(SalesInvoiceHeader, '', '');

        ICOutboxTransaction.Insert();

        SetICTransactionNoInItemCharge(1, 2, SalesInvoiceHeader."Pre-Assigned No.", ICOutboxTransaction."Transaction No.");
        BETFNICOutboxExportFunctions.CallSendToInternalPartner_FN(ICOutboxTransaction);
    end;

    /// <summary>
    /// Reschedule all Job Queues for Inbox Outbox IC Transaction for everyexisting Inbox Transaction in the current company.
    /// </summary>
    /// <param name="PostedWarehouseReceiptHeader"></param>
    procedure RescheduleInboxTransactionJobQueues(PostedWarehouseReceiptHeader: Record "Posted Whse. Receipt Header")
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
        JobQueueEntry: Record "Job Queue Entry";
    begin
        if not PostedWarehouseReceiptHeader."BET FN Crtd Frm ICInbx Transac" then
            exit;

        GetFashionICSetup();
        if not BETFNIntercompanySetup."Use Fashion IC" then
            exit;

        if (not BETFNIntercompanySetup."Post Purchase Invoice") or (not BETFNIntercompanySetup."Use IC Transfer Order") then
            exit;

        JobQueueEntry.Reset();
        JobQueueEntry.SetRange("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
        JobQueueEntry.SetRange("Object ID to Run", Codeunit::"IC Inbox Outbox Subs. Runner");
        JobQueueEntry.SetRange(Status, JobQueueEntry.Status::Error);

        if JobQueueEntry.FindSet() then
            repeat
                ICInboxTransaction.Reset();
                if ICInboxTransaction.Get(JobQueueEntry."Record ID to Process") then begin
                    JobQueueEntry.Validate(Status, JobQueueEntry.Status::Ready);
                    JobQueueEntry.Modify(true);
                    JobQueueEntry.Restart();
                end;
            until JobQueueEntry.Next() = 0;
    end;

    /// <summary>
    /// CreatePurchInvFromInboxTrans.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    procedure CreatePurchInvFromInboxTrans(ICInboxTransaction: Record "IC Inbox Transaction")
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        ICPartner: Record "IC Partner";
        SalesInvoiceLine: Record "Sales Invoice Line";
        PurchaseHeader: Record "Purchase Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseLine: Record "Purchase Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        DestGeneralLedgerSetup: Record "General Ledger Setup";
        GLEntry: Record "G/L Entry";
        TempSalesInvoiceLineT: Record "Sales Invoice Line" temporary;
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        PurchGetReceipt: Codeunit "Purch.-Get Receipt";
        ICInboxOutboxMgt: Codeunit ICInboxOutboxMgt;
        AtLeastOneLineCreated: Boolean;
        NextLineNo: Integer;
    begin
        GetICPartner(ICInboxTransaction."IC Partner Code", ICPartner);
        SalesInvoiceHeader.ChangeCompany(ICPartner."Inbox Details");
        SalesInvoiceHeader.Get(ICInboxTransaction."Document No.");

        DestGeneralLedgerSetup.ChangeCompany(ICPartner."Inbox Details");
        DestGeneralLedgerSetup.Get();

        GeneralLedgerSetup.Get();

        SalesInvoiceLine.Reset();
        SalesInvoiceLine.ChangeCompany(ICPartner."Inbox Details");
        SalesInvoiceLine.SetRange("Document No.", SalesInvoiceHeader."No.");
        if not SalesInvoiceLine.IsEmpty() then begin
            PurchaseHeader.Init();
            PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Invoice;
            PurchaseHeader."No." := '';
            PurchaseHeader.Insert(true);

            if PurchaseHeader."Posting Date" <> SalesInvoiceHeader."Posting Date" then
                PurchaseHeader.Validate("Posting Date", SalesInvoiceHeader."Posting Date");

            if PurchaseHeader."Document Date" <> SalesInvoiceHeader."Document Date" then
                PurchaseHeader.Validate("Document Date", SalesInvoiceHeader."Document Date");

            PurchaseHeader.Validate("Buy-from Vendor No.", ICPartner."Vendor No.");

            if (SalesInvoiceHeader."Currency Code" = '') then begin
                if (DestGeneralLedgerSetup."LCY Code" <> GeneralLedgerSetup."LCY Code") then
                    PurchaseHeader.Validate("Currency Code", DestGeneralLedgerSetup."LCY Code")
                else
                    PurchaseHeader.Validate("Currency Code", '');
            end else
                if SalesInvoiceHeader."Currency Code" <> GeneralLedgerSetup."LCY Code" then
                    PurchaseHeader.Validate("Currency Code", SalesInvoiceHeader."Currency Code")
                else
                    PurchaseHeader.Validate("Currency Code", '');

            PurchaseHeader."BET FN Order Season" := SalesInvoiceHeader."BET FN Order Season";

            PurchaseHeader."Vendor Invoice No." := SalesInvoiceHeader."No.";
            PurchaseHeader."BET FN Crtd Frm ICInbx Transac" := true;

            GLEntry.Reset();
            GLEntry.SetCurrentKey("Document No.", "Posting Date");
            GLEntry.ChangeCompany(ICPartner."Inbox Details");
            GLEntry.SetRange("Posting Date", SalesInvoiceHeader."Posting Date");
            GLEntry.SetRange("Document Type", GLEntry."Document Type"::Invoice);
            GLEntry.SetRange("Document No.", SalesInvoiceHeader."No.");
            GLEntry.FindFirst();

            PurchaseHeader."BET FN Intercompany Transac No" := GLEntry."Transaction No.";
            PurchaseHeader.Modify();
        end;

        SalesInvoiceLine.SetFilter("Shipment No.", '<>%1', '');
        SalesInvoiceLine.SetFilter("Shipment Line No.", '<>%1', 0);
        if SalesInvoiceLine.Find('-') then begin
            AtLeastOneLineCreated := true;

            repeat
                SalesShipmentLine.ChangeCompany(ICPartner."Inbox Details");

                SalesShipmentLine.Get(SalesInvoiceLine."Shipment No.", SalesInvoiceLine."Shipment Line No.");

                PurchRcptLine.Reset();
                PurchRcptLine.SetRange("BET FN Shipment No", SalesShipmentLine."Document No.");
                PurchRcptLine.SetRange("BET FN Shipment Line No", SalesShipmentLine."Line No.");

                Clear(PurchGetReceipt);
                PurchGetReceipt.SetPurchHeader(PurchaseHeader);

                // PurchGetReceipt.SetIsCalledBySingleLine_FN(true);

                PurchGetReceipt.CreateInvLines(PurchRcptLine);
                // PurchGetReceipt.GetSinglePurchLine_FN(PurchaseLine);
                PurchaseLine.Reset();
                PurchaseLine.SetCurrentKey("Receipt No.", "Receipt Line No.", "Document No.", "Document Type", "Line No.");
                PurchaseLine.SetRange("Receipt No.", PurchRcptLine."Document No.");
                PurchaseLine.SetRange("Receipt Line No.", PurchRcptLine."Line No.");
                PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
                PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
                PurchaseLine.FindLast();

                if PurchaseLine."Document No." <> '' then begin
                    if PurchaseLine.Quantity <> SalesInvoiceLine.Quantity then
                        PurchaseLine.Validate(Quantity, SalesInvoiceLine.Quantity);

                    if PurchaseLine."Direct Unit Cost" <> SalesInvoiceLine."Unit Price" then
                        PurchaseLine.Validate("Direct Unit Cost", SalesInvoiceLine."Unit Price");

                    if PurchaseLine."Line Discount %" <> SalesInvoiceLine."Line Discount %" then
                        PurchaseLine.Validate("Line Discount %", SalesInvoiceLine."Line Discount %");

                    if PurchaseLine."Inv. Discount Amount" <> SalesInvoiceLine."Inv. Discount Amount" then
                        PurchaseLine.Validate("Inv. Discount Amount", SalesInvoiceLine."Inv. Discount Amount");

                    PurchaseLine."BET FN Posted Sales Doc No" := SalesInvoiceLine."Document No.";
                    PurchaseLine."BET FN Posted Sales Doc Ln No" := SalesInvoiceLine."Line No.";
                    PurchaseLine.Modify();
                    // PurchaseLine.TestField("VAT %",SalesInvoiceLine."VAT %");
                    PurchaseLine.TestField("VAT Calculation Type", SalesInvoiceLine."VAT Calculation Type");
                    if PurchaseLine."VAT Calculation Type" <> PurchaseLine."VAT Calculation Type"::"Reverse Charge VAT" then
                        PurchaseLine.TestField("VAT %", SalesInvoiceLine."VAT %");
                end else begin
                    TempSalesInvoiceLineT.Init();
                    TempSalesInvoiceLineT.TransferFields(SalesInvoiceLine);
                    TempSalesInvoiceLineT.Insert();
                end;
            until SalesInvoiceLine.Next() = 0;
        end;

        SalesInvoiceLine.SetRange("Shipment No.", '');
        SalesInvoiceLine.SetRange("Shipment Line No.", 0);
        SalesInvoiceLine.SetFilter(Type, '%1|%2|%3', SalesInvoiceLine.Type::"G/L Account", SalesInvoiceLine.Type::Item, SalesInvoiceLine.Type::"Charge (Item)");
        //statt:
        //SalesInvoiceLine.SetFilter(Type,'%1|%2',SalesInvoiceLine.Type::"G/L Account",SalesInvoiceLine.Type::Item);
        SalesInvoiceLine.SetFilter("No.", '<>%1', '');
        if SalesInvoiceLine.Find('-') then
            repeat
                TempSalesInvoiceLineT.Init();
                TempSalesInvoiceLineT.TransferFields(SalesInvoiceLine);
                TempSalesInvoiceLineT.Insert();
            until SalesInvoiceLine.Next() = 0;

        TempSalesInvoiceLineT.Reset();
        if TempSalesInvoiceLineT.Find('-') then begin
            AtLeastOneLineCreated := true;

            BETFNIntercompanySetup.Get('');

            PurchaseLine.Reset();
            PurchaseLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            if PurchaseLine.FindLast() then
                NextLineNo := PurchaseLine."Line No." + 10000
            else
                NextLineNo := 10000;

            repeat
                PurchaseLine.Init();
                PurchaseLine."Document Type" := PurchaseHeader."Document Type";
                PurchaseLine."Document No." := PurchaseHeader."No.";
                PurchaseLine."Line No." := NextLineNo;

                NextLineNo := NextLineNo + 10000;

                PurchaseLine.Insert(true);
                PurchaseLine.Validate(Type, TempSalesInvoiceLineT.Type);

                case PurchaseLine.Type of
                    PurchaseLine.Type::"G/L Account":
                        // statt: PurchaseLine.Validate("No.", ICInboxOutboxMgt.TranslateICGLAccount(TempSalesInvoiceLineT."No."));
                        if (TempSalesInvoiceLineT."IC Partner Ref. Type" = TempSalesInvoiceLineT."IC Partner Ref. Type"::"G/L Account") and
                            (TempSalesInvoiceLineT."IC Partner Reference" <> '')
                        then
                            PurchaseLine.Validate("No.", ICInboxOutboxMgt.TranslateICGLAccount(TempSalesInvoiceLineT."IC Partner Reference"))
                        else
                            PurchaseLine.Validate("No.", ICInboxOutboxMgt.TranslateICGLAccount(TempSalesInvoiceLineT."No."));
                    PurchaseLine.Type::Item,
                  PurchaseLine.Type::"Charge (Item)":
                        PurchaseLine.Validate("No.", TempSalesInvoiceLineT."No.");
                end;

                if TempSalesInvoiceLineT."Variant Code" <> '' then
                    PurchaseLine.Validate("Variant Code", TempSalesInvoiceLineT."Variant Code");

                PurchaseLine.Validate(Quantity, TempSalesInvoiceLineT.Quantity);
                PurchaseLine.Validate("Direct Unit Cost", TempSalesInvoiceLineT."Unit Price");
                PurchaseLine.Validate("Line Discount %", TempSalesInvoiceLineT."Line Discount %");
                PurchaseLine.Validate("Inv. Discount Amount", TempSalesInvoiceLineT."Inv. Discount Amount");

                PurchaseLine."BET FN Posted Sales Doc No" := TempSalesInvoiceLineT."Document No.";
                PurchaseLine."BET FN Posted Sales Doc Ln No" := TempSalesInvoiceLineT."Line No.";

                if not BETFNIntercompanySetup."Do not override Dim1" then
                    if TempSalesInvoiceLineT."Shortcut Dimension 1 Code" <> '' then
                        PurchaseLine.Validate("Shortcut Dimension 1 Code", TempSalesInvoiceLineT."Shortcut Dimension 1 Code");

                PurchaseLine.Modify();
                // PurchaseLine.TestField("VAT %",TempSalesInvoiceLineT."VAT %");
                PurchaseLine.TestField("VAT Calculation Type", TempSalesInvoiceLineT."VAT Calculation Type");
                if PurchaseLine."VAT Calculation Type" <> PurchaseLine."VAT Calculation Type"::"Reverse Charge VAT" then
                    PurchaseLine.TestField("VAT %", TempSalesInvoiceLineT."VAT %");
            until TempSalesInvoiceLineT.Next() = 0;
        end;

        SalesInvoiceLine.SetRange(Type, SalesInvoiceLine.Type::" ");
        SalesInvoiceLine.SetRange("No.");
        if SalesInvoiceLine.Find('-') then begin
            PurchaseLine.Reset();
            PurchaseLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            if PurchaseLine.FindLast() then
                NextLineNo := PurchaseLine."Line No." + 10000
            else
                NextLineNo := 10000;

            repeat
                PurchaseLine.Init();
                PurchaseLine."Document Type" := PurchaseHeader."Document Type";
                PurchaseLine."Document No." := PurchaseHeader."No.";
                PurchaseLine."Line No." := NextLineNo;

                NextLineNo := NextLineNo + 10000;

                PurchaseLine.Insert(true);
                PurchaseLine.Validate(Type, PurchaseLine.Type::" ");
                PurchaseLine.Validate("No.", SalesInvoiceLine."No.");
                PurchaseLine.Description := SalesInvoiceLine.Description;
                PurchaseLine.Modify();
            until SalesInvoiceLine.Next() = 0;
        end;
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::"Charge (Item)");
        if PurchaseLine.FindSet() then
            repeat
                CreateItemChargeAssPurch(ICInboxTransaction, PurchaseLine);
            until PurchaseLine.Next() = 0;

        if AtLeastOneLineCreated then begin
            GetFashionICSetup();
            if BETFNIntercompanySetup."Post Purchase Invoice" then begin
                Clear(BETFNPurchasePostingFuncs);
                BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
            end;
        end;
    end;

    /// <summary>
    /// UpdateICSalesHeader.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="SourcePurchaseHeader">Record "Purchase Header".</param>
    /// <param name="InboxDetails">Text[250].</param>
    procedure UpdateICSalesHeader(var SalesHeader: Record "Sales Header"; SourcePurchaseHeader: Record "Purchase Header"; InboxDetails: Text[250])
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
        ModifySalesHeader: Boolean;
    begin
        if SalesHeader."Shipment Date" <> SourcePurchaseHeader."Expected Receipt Date" then begin
            SalesHeader.Validate("Shipment Date", SourcePurchaseHeader."Expected Receipt Date");

            ModifySalesHeader := true;
        end;
        BETFNICDSSalesMgt.SetSalesHeaderFieldsFromSourceSalesHeader(SalesHeader, SourcePurchaseHeader, ModifySalesHeader);
#pragma warning disable AL0432
        UpdateICSalesHeader_OnBeforeModifySalesHeader(SalesHeader, SourcePurchaseHeader, InboxDetails, ModifySalesHeader);
#pragma warning restore AL0432
        UpdateICSalesHeaderOnBeforeModifySalesHeader(SalesHeader, SourcePurchaseHeader, InboxDetails, ModifySalesHeader);

        if ModifySalesHeader then
            SalesHeader.Modify();
    end;

    /// <summary>
    /// CreateReturnShpmtTrans.
    /// </summary>
    /// <param name="ReturnShipmentHeader">Record "Return Shipment Header".</param>
    procedure CreateReturnShpmtTrans(ReturnShipmentHeader: Record "Return Shipment Header")
    var
        ICOutboxTransaction: Record "IC Outbox Transaction";
        Vendor: Record Vendor;
        GeneralLedgerSetup: Record "General Ledger Setup";
        ICOutboxExportFunctions: Codeunit "BET FN IC Outbx Expt Funcs";
        TransactionNo: Integer;
    begin
        if (ReturnShipmentHeader."BET FN Buying Frm IC Ptnr Code" = '') or ReturnShipmentHeader."BET FN IC Drop Shipping" then
            exit;

        CheckRetShpHeaderLocationCode(ReturnShipmentHeader);

        GeneralLedgerSetup.ReadIsolation := GeneralLedgerSetup.ReadIsolation::UpdLock;
        GeneralLedgerSetup.Get();

        TransactionNo := GeneralLedgerSetup."Last IC Transaction No." + 1;
        GeneralLedgerSetup."Last IC Transaction No." := TransactionNo;
        GeneralLedgerSetup.Modify();

        Vendor.Get(ReturnShipmentHeader."Buy-from Vendor No.");

        ICOutboxTransaction.Init();
        ICOutboxTransaction."Transaction No." := TransactionNo;
        ICOutboxTransaction."IC Partner Code" := Vendor."IC Partner Code";
#pragma warning disable AL0432
        ICOutboxTransaction."Source Type" := ICOutboxTransaction."Source Type"::"Purchase Document";
#pragma warning restore AL0432
        ICOutboxTransaction."IC Source Type" := ICOutboxTransaction."IC Source Type"::"Purchase Document";
        ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::"BET FN Posted Return Shpt/Rcpt"; // statt "Document Type"
        ICOutboxTransaction."Document No." := ReturnShipmentHeader."No.";
        ICOutboxTransaction."Posting Date" := ReturnShipmentHeader."Posting Date";
        ICOutboxTransaction."Document Date" := ReturnShipmentHeader."Document Date";
        ICOutboxTransaction."Transaction Source" := ICOutboxTransaction."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction."Line Action" := ICOutboxTransaction."Line Action"::"Send to IC Partner";
        ICOutboxTransaction.Insert();

        ICOutboxExportFunctions.CallSendToInternalPartner_FN(ICOutboxTransaction);
    end;

    /// <summary>
    /// CreateRetOrderFromInboxTrans.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    procedure CreateRetOrderFromInboxTrans(ICInboxTransaction: Record "IC Inbox Transaction")
    var
        ReturnShipmentHeader: Record "Return Shipment Header";
        ICPartner: Record "IC Partner";
        ReturnShipmentLine: Record "Return Shipment Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        PurchaseLine: Record "Purchase Line";
        SourceGeneralLedgerSetup: Record "General Ledger Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
        FnIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        NextLineNo: Integer;
    begin
        GetICPartner(ICInboxTransaction."IC Partner Code", ICPartner);
        ReturnShipmentHeader.ChangeCompany(ICPartner."Inbox Details");
        ReturnShipmentHeader.Get(ICInboxTransaction."Document No.");

        SourceGeneralLedgerSetup.ChangeCompany(ICPartner."Inbox Details");
        SourceGeneralLedgerSetup.Get();

        GeneralLedgerSetup.Get();

        ReturnShipmentLine.Reset();
        ReturnShipmentLine.ChangeCompany(ICPartner."Inbox Details");
        ReturnShipmentLine.SetRange("Document No.", ReturnShipmentHeader."No.");
        ReturnShipmentLine.SetFilter(Quantity, '<>%1', 0);
        if ReturnShipmentLine.Find('-') then begin
            SalesHeader.Init();
            SalesHeader."Document Type" := SalesHeader."Document Type"::"Return Order";
            SalesHeader."No." := '';
            SalesHeader.Insert(true);

            if SalesHeader."Posting Date" <> ReturnShipmentHeader."Posting Date" then
                SalesHeader.Validate("Posting Date", ReturnShipmentHeader."Posting Date");

            if SalesHeader."Document Date" <> ReturnShipmentHeader."Document Date" then
                SalesHeader.Validate("Document Date", ReturnShipmentHeader."Document Date");

            SalesHeader.Validate("Shipment Date", ReturnShipmentHeader."Posting Date");
            SalesHeader.Validate("Sell-to Customer No.", ICPartner."Customer No.");
            SalesHeader.Validate("Bill-to Customer No.", ICPartner."Customer No.");

            if (ReturnShipmentHeader."Currency Code" = '') then begin
                if (SourceGeneralLedgerSetup."LCY Code" <> GeneralLedgerSetup."LCY Code") then
                    SalesHeader.Validate("Currency Code", SourceGeneralLedgerSetup."LCY Code")
                else
                    SalesHeader.Validate("Currency Code", '');
            end else
                if ReturnShipmentHeader."Currency Code" <> GeneralLedgerSetup."LCY Code" then
                    SalesHeader.Validate("Currency Code", ReturnShipmentHeader."Currency Code")
                else
                    SalesHeader.Validate("Currency Code", '');

            SalesHeader."BET FN Intercompany Source Co" := CopyStr(ICPartner."Inbox Details", 1, MaxStrLen(SalesHeader."BET FN Intercompany Source Co"));
            SalesHeader."BET FN Intercompany Src Subt" := 0;
            SalesHeader."BET FN Intercompany Source No" := ReturnShipmentHeader."No.";
#pragma warning disable AL0432
            OnBeforeModifyCreatedSalesHeader_CreateRetOrderFromInboxTrans(SalesHeader, ReturnShipmentHeader, ICInboxTransaction);
#pragma warning restore AL0432
            OnBeforeModifyCreatedSalesHeaderCreateRetOrderFromInboxTrans(SalesHeader, ReturnShipmentHeader, ICInboxTransaction);
            SalesHeader.Modify();

            NextLineNo := 10000;
            repeat
                SalesLine.Init();
                SalesLine."Document Type" := SalesHeader."Document Type";
                SalesLine."Document No." := SalesHeader."No.";
                SalesLine."Line No." := NextLineNo;
                SalesLine.Insert(true);

                NextLineNo := NextLineNo + 10000;

                SalesLine.Validate(Type, ReturnShipmentLine.Type);
                SalesLine.Validate("No.", ReturnShipmentLine."No.");
                SalesLine.Validate("Variant Code", ReturnShipmentLine."Variant Code");
                SalesLine.Validate(Quantity, ReturnShipmentLine.Quantity);

                SalesLine.Validate("Unit Price", ReturnShipmentLine."Direct Unit Cost");
                SalesLine.Validate("Line Discount %", ReturnShipmentLine."Line Discount %");

                PurchaseLine.ChangeCompany(ICPartner."Inbox Details");
                PurchaseLine.Get(PurchaseLine."Document Type"::"Return Order", ReturnShipmentLine."Return Order No.",
                  ReturnShipmentLine."Return Order Line No.");

                SalesLine.Validate("Return Qty. to Receive", ReturnShipmentLine.Quantity);
                SalesLine."Return Reason Code" := ReturnShipmentLine."Return Reason Code";
                SalesLine."BET FN Intercompany Source Co" := CopyStr(ICPartner."Inbox Details", 1, MaxStrLen(SalesLine."BET FN Intercompany Source Co"));
                SalesLine."BET FN Intercompany Src Subt" := 0;
                SalesLine."BET FN Intercompany Source No" := ReturnShipmentLine."Document No.";
                SalesLine."BET FN Intercompany Src Ln No" := ReturnShipmentLine."Line No.";
#pragma warning disable AL0432
                OnBeforeModifyCreatedSalesLine_CreateRetOrderFromInboxTrans(SalesLine, ReturnShipmentLine, ICInboxTransaction);
#pragma warning restore AL0432
                OnBeforeModifyCreatedSalesLineCreateRetOrderFromInboxTrans(SalesLine, ReturnShipmentLine, ICInboxTransaction);

                SalesLine.Modify(true);
            until ReturnShipmentLine.Next() = 0;

            SalesHeader.Receive := true;
            SalesHeader.Invoice := false;
            Clear(BETFNSalesPostingFunctions);
            if FnIntercompanySetup.Get('') and FnIntercompanySetup."Post Whse-Rcpt Return-Shipment" then
                BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader);

            OnAfterPostSalesReturnOrder(SalesHeader);
        end;
    end;

    /// <summary>
    /// CreateCanceledReturnRcptTrans.
    /// </summary>
    /// <param name="ReturnReceiptHeader">Record "Return Receipt Header".</param>
    procedure CreateCanceledReturnRcptTrans(ReturnReceiptHeader: Record "Return Receipt Header")
    var
        ICOutboxTransaction: Record "IC Outbox Transaction";
        Customer: Record Customer;
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNICOutboxExportFunctions: Codeunit "BET FN IC Outbx Expt Funcs";
        TransactionNo: Integer;
    begin
        if ReturnReceiptHeader."BET FN Intercompany Source Co" = '' then
            exit;

        GeneralLedgerSetup.ReadIsolation := GeneralLedgerSetup.ReadIsolation::UpdLock;
        GeneralLedgerSetup.Get();

        TransactionNo := GeneralLedgerSetup."Last IC Transaction No." + 1;
        GeneralLedgerSetup."Last IC Transaction No." := TransactionNo;
        GeneralLedgerSetup.Modify();

        Customer.Get(ReturnReceiptHeader."Sell-to Customer No.");

        ICOutboxTransaction.Init();
        ICOutboxTransaction."Transaction No." := TransactionNo;
        ICOutboxTransaction."IC Partner Code" := Customer."IC Partner Code";
#pragma warning disable AL0432
        ICOutboxTransaction."Source Type" := ICOutboxTransaction."Source Type"::"Sales Document";
#pragma warning restore AL0432
        ICOutboxTransaction."IC Source Type" := ICOutboxTransaction."IC Source Type"::"Sales Document";
        ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::"BET FN Posted Return Shpt/Rcpt"; // statt "Document Type" - eigene FN-Typen
        ICOutboxTransaction."Document No." := ReturnReceiptHeader."No.";
        ICOutboxTransaction."Posting Date" := ReturnReceiptHeader."Posting Date";
        ICOutboxTransaction."Document Date" := ReturnReceiptHeader."Document Date";
        ICOutboxTransaction."Transaction Source" := ICOutboxTransaction."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction."Line Action" := ICOutboxTransaction."Line Action"::"Send to IC Partner";
        ICOutboxTransaction."BET FN Undo Return Shipment No" := ReturnReceiptHeader."BET FN Intercompany Source No";
        ICOutboxTransaction.Insert();

        BETFNICOutboxExportFunctions.CallSendToInternalPartner_FN(ICOutboxTransaction);
    end;

    /// <summary>
    /// UndoRetShpmtFromInboxTrans.
    /// </summary>
    /// <param name="ICInboxTransaction_PT">Record "IC Inbox Transaction".</param>
    procedure UndoRetShpmtFromInboxTrans(ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        ReturnShipmentLine: Record "Return Shipment Line";
        UndoReturnShipmentLine: Codeunit "Undo Return Shipment Line";
    begin
        ReturnShipmentLine.Reset();
        ReturnShipmentLine.SetRange("Document No.", ICInboxTransaction_PT."BET FN Undo Return Shipment No");
        UndoReturnShipmentLine.SetHideDialog(true);
        UndoReturnShipmentLine.Run(ReturnShipmentLine);
    end;

    /// <summary>
    /// CreateSalesCrMemoTrans.
    /// </summary>
    /// <param name="SalesCrMemoHeader">Record "Sales Cr.Memo Header".</param>
    procedure CreateSalesCrMemoTrans(SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    var
        ICOutboxTransaction: Record "IC Outbox Transaction";
        Customer: Record Customer;
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNICOutboxExportFunctions: Codeunit "BET FN IC Outbx Expt Funcs";
        TransactionNo: Integer;
    begin
        if SalesCrMemoHeader."BET FN Intercompany Source Co" = '' then
            exit;

        GeneralLedgerSetup.ReadIsolation := GeneralLedgerSetup.ReadIsolation::UpdLock;
        GeneralLedgerSetup.Get();

        TransactionNo := GeneralLedgerSetup."Last IC Transaction No." + 1;
        GeneralLedgerSetup."Last IC Transaction No." := TransactionNo;
        GeneralLedgerSetup.Modify();

        Customer.Get(SalesCrMemoHeader."Sell-to Customer No.");

        ICOutboxTransaction.Init();
        ICOutboxTransaction."Transaction No." := TransactionNo;
        ICOutboxTransaction."IC Partner Code" := Customer."IC Partner Code";
#pragma warning disable AL0432
        ICOutboxTransaction."Source Type" := ICOutboxTransaction."Source Type"::"Sales Document";
#pragma warning restore AL0432
        ICOutboxTransaction."IC Source Type" := ICOutboxTransaction."IC Source Type"::"Sales Document";
        ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::"Credit Memo";
        ICOutboxTransaction."Document No." := SalesCrMemoHeader."No.";
        ICOutboxTransaction."Posting Date" := SalesCrMemoHeader."Posting Date";
        ICOutboxTransaction."Document Date" := SalesCrMemoHeader."Document Date";
        ICOutboxTransaction."Transaction Source" := ICOutboxTransaction."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction."Line Action" := ICOutboxTransaction."Line Action"::"Send to IC Partner";
        ICOutboxTransaction.Insert();

        SetICTransactionNoInItemCharge(1, 3, SalesCrMemoHeader."Pre-Assigned No.", ICOutboxTransaction."Transaction No.");
        BETFNICOutboxExportFunctions.CallSendToInternalPartner_FN(ICOutboxTransaction);
    end;

    /// <summary>
    /// CreatePurchCrMemFromInboxTrans.
    /// </summary>
    /// <param name="ICInboxTransaction_PT">Record "IC Inbox Transaction".</param>
    procedure CreatePurchCrMemFromInboxTrans(ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        ICPartner: Record "IC Partner";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        PurchaseHeader: Record "Purchase Header";
        ReturnReceiptLine: Record "Return Receipt Line";
        ReturnShipmentLine: Record "Return Shipment Line";
        DestGeneralLedgerSetup: Record "General Ledger Setup";
        GLEntry: Record "G/L Entry";
        TempSalesCrMemoLineT: Record "Sales Cr.Memo Line" temporary;
        PurchaseLine: Record "Purchase Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        PurchGetReturnShipments: Codeunit "Purch.-Get Return Shipments";
        ICInboxOutboxMgt: Codeunit ICInboxOutboxMgt;
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        AtLeastOneLineCreated: Boolean;
        NextLineNo: Integer;
    begin
        GetICPartner(ICInboxTransaction_PT."IC Partner Code", ICPartner);
        SalesCrMemoHeader.ChangeCompany(ICPartner."Inbox Details");
        SalesCrMemoHeader.Get(ICInboxTransaction_PT."Document No.");

        DestGeneralLedgerSetup.ChangeCompany(ICPartner."Inbox Details");
        DestGeneralLedgerSetup.Get();

        GeneralLedgerSetup.Get();

        SalesCrMemoLine.Reset();
        SalesCrMemoLine.ChangeCompany(ICPartner."Inbox Details");
        SalesCrMemoLine.SetRange("Document No.", SalesCrMemoHeader."No.");
        if not SalesCrMemoLine.IsEmpty() then begin
            PurchaseHeader.Init();
            PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::"Credit Memo";
            PurchaseHeader."No." := '';
            PurchaseHeader.Insert(true);

            if PurchaseHeader."Posting Date" <> SalesCrMemoHeader."Posting Date" then
                PurchaseHeader.Validate("Posting Date", SalesCrMemoHeader."Posting Date");

            if PurchaseHeader."Document Date" <> SalesCrMemoHeader."Document Date" then
                PurchaseHeader.Validate("Document Date", SalesCrMemoHeader."Document Date");

            PurchaseHeader.Validate("Buy-from Vendor No.", ICPartner."Vendor No.");

            if (SalesCrMemoHeader."Currency Code" = '') then begin
                if (DestGeneralLedgerSetup."LCY Code" <> GeneralLedgerSetup."LCY Code") then
                    PurchaseHeader.Validate("Currency Code", DestGeneralLedgerSetup."LCY Code")
                else
                    PurchaseHeader.Validate("Currency Code", '');
            end else
                if SalesCrMemoHeader."Currency Code" <> GeneralLedgerSetup."LCY Code" then
                    PurchaseHeader.Validate("Currency Code", SalesCrMemoHeader."Currency Code")
                else
                    PurchaseHeader.Validate("Currency Code", '');

            PurchaseHeader."BET FN Order Season" := SalesCrMemoHeader."BET FN Order Season";

            PurchaseHeader."Vendor Cr. Memo No." := SalesCrMemoHeader."No.";
            PurchaseHeader."BET FN Crtd Frm ICInbx Transac" := true;

            GLEntry.Reset();
            GLEntry.SetCurrentKey("Document No.", "Posting Date");
            GLEntry.ChangeCompany(ICPartner."Inbox Details");
            GLEntry.SetRange("Posting Date", SalesCrMemoHeader."Posting Date");
            GLEntry.SetRange("Document Type", GLEntry."Document Type"::"Credit Memo");
            GLEntry.SetRange("Document No.", SalesCrMemoHeader."No.");
            GLEntry.FindFirst();

            PurchaseHeader."BET FN Intercompany Transac No" := GLEntry."Transaction No.";

            OnBeforeModifyCreatedPurchaseHeader_CreatePurchCrMemoFromInboxTrans(PurchaseHeader, SalesCrMemoHeader, ICInboxTransaction_PT);

            PurchaseHeader.Modify();
        end;

        SalesCrMemoLine.SetFilter("Return Receipt No.", '<>%1', '');
        SalesCrMemoLine.SetFilter("Return Receipt Line No.", '<>%1', 0);
        if SalesCrMemoLine.Find('-') then begin
            AtLeastOneLineCreated := true;

            repeat
                ReturnReceiptLine.ChangeCompany(ICPartner."Inbox Details");
                ReturnReceiptLine.Get(SalesCrMemoLine."Return Receipt No.", SalesCrMemoLine."Return Receipt Line No.");

                ReturnShipmentLine.Reset();
                ReturnShipmentLine.Get(ReturnReceiptLine."BET FN Intercompany Source No", ReturnReceiptLine."BET FN Intercompany Src Ln No");
                ReturnShipmentLine.SetRecFilter();

                Clear(PurchGetReturnShipments);
                PurchGetReturnShipments.SetPurchHeader(PurchaseHeader);
                PurchGetReturnShipments.CreateInvLines(ReturnShipmentLine);
                // Erstellte Purchase Line finden
                // PurchGetReturnShipments.GetSinglePurchLine(PurchaseLine);
                PurchaseLine.Reset();
                PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
                PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
                PurchaseLine.SetRange("Return Shipment No.", ReturnShipmentLine."Document No.");
                PurchaseLine.SetRange("Return Shipment Line No.", ReturnShipmentLine."Line No.");
                PurchaseLine.SetRange(Type, ReturnShipmentLine.Type);
                PurchaseLine.SetRange("No.", ReturnShipmentLine."No.");
                PurchaseLine.FindLast();

                if PurchaseLine."Document No." <> '' then begin
                    if PurchaseLine.Quantity <> SalesCrMemoLine.Quantity then
                        PurchaseLine.Validate(Quantity, SalesCrMemoLine.Quantity);

                    if PurchaseLine."Direct Unit Cost" <> SalesCrMemoLine."Unit Price" then
                        PurchaseLine.Validate("Direct Unit Cost", SalesCrMemoLine."Unit Price");

                    if PurchaseLine."Line Discount %" <> SalesCrMemoLine."Line Discount %" then
                        PurchaseLine.Validate("Line Discount %", SalesCrMemoLine."Line Discount %");

                    if PurchaseLine."Inv. Discount Amount" <> SalesCrMemoLine."Inv. Discount Amount" then
                        PurchaseLine.Validate("Inv. Discount Amount", SalesCrMemoLine."Inv. Discount Amount");

                    PurchaseLine."BET FN Posted Sales Doc No" := SalesCrMemoLine."Document No.";
                    PurchaseLine."BET FN Posted Sales Doc Ln No" := SalesCrMemoLine."Line No.";
                    PurchaseLine.Modify();
                    // PurchaseLine.TestField("VAT %",SalesCrMemoLine."VAT %");
                    PurchaseLine.TestField("VAT Calculation Type", SalesCrMemoLine."VAT Calculation Type");
                    if PurchaseLine."VAT Calculation Type" <> PurchaseLine."VAT Calculation Type"::"Reverse Charge VAT" then
                        PurchaseLine.TestField("VAT %", SalesCrMemoLine."VAT %");
                end else begin
                    TempSalesCrMemoLineT.Init();
                    TempSalesCrMemoLineT.TransferFields(SalesCrMemoLine);
                    TempSalesCrMemoLineT.Insert();
                end;
            until SalesCrMemoLine.Next() = 0;
        end;

        SalesCrMemoLine.SetRange("Return Receipt No.", '');
        SalesCrMemoLine.SetRange("Return Receipt Line No.", 0);
        SalesCrMemoLine.SetFilter(Type, '%1|%2|%3', SalesCrMemoLine.Type::"G/L Account", SalesCrMemoLine.Type::Item, SalesCrMemoLine.Type::"Charge (Item)");
        //statt:
        //SalesCrMemoLine.SetFilter(Type,'%1|%2',SalesCrMemoLine.Type::"G/L Account",SalesCrMemoLine.Type::Item);
        SalesCrMemoLine.SetFilter("No.", '<>%1', '');

        if SalesCrMemoLine.Find('-') then
            repeat
                TempSalesCrMemoLineT.Init();
                TempSalesCrMemoLineT.TransferFields(SalesCrMemoLine);
                TempSalesCrMemoLineT.Insert();
            until SalesCrMemoLine.Next() = 0;

        TempSalesCrMemoLineT.Reset();
        if TempSalesCrMemoLineT.Find('-') then begin
            AtLeastOneLineCreated := true;

            GeneralLedgerSetup.Get('');
            BETFNIntercompanySetup.Get('');

            PurchaseLine.Reset();
            PurchaseLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            if PurchaseLine.FindLast() then
                NextLineNo := PurchaseLine."Line No." + 10000
            else
                NextLineNo := 10000;

            repeat
                PurchaseLine.Init();
                PurchaseLine."Document Type" := PurchaseHeader."Document Type";
                PurchaseLine."Document No." := PurchaseHeader."No.";
                PurchaseLine."Line No." := NextLineNo;

                NextLineNo := NextLineNo + 10000;

                PurchaseLine.Insert(true);
                PurchaseLine.Validate(Type, TempSalesCrMemoLineT.Type);
                case PurchaseLine.Type of
                    PurchaseLine.Type::"G/L Account":
                        // statt:  PurchaseLine.Validate("No.",ICInboxOutboxMgt.TranslateICGLAccount(SalesCrMemoLineT."No."));
                        if (TempSalesCrMemoLineT."IC Partner Ref. Type" = TempSalesCrMemoLineT."IC Partner Ref. Type"::"G/L Account") and
                            (TempSalesCrMemoLineT."IC Partner Reference" <> '')
                        then
                            PurchaseLine.Validate("No.", ICInboxOutboxMgt.TranslateICGLAccount(TempSalesCrMemoLineT."IC Partner Reference"))
                        else
                            PurchaseLine.Validate("No.", ICInboxOutboxMgt.TranslateICGLAccount(TempSalesCrMemoLineT."No."));
                    PurchaseLine.Type::Item,
                  PurchaseLine.Type::"Charge (Item)":
                        PurchaseLine.Validate("No.", TempSalesCrMemoLineT."No.");
                end;

                if TempSalesCrMemoLineT."Variant Code" <> '' then
                    PurchaseLine.Validate("Variant Code", TempSalesCrMemoLineT."Variant Code");

                PurchaseLine.Validate(Quantity, TempSalesCrMemoLineT.Quantity);
                PurchaseLine.Validate("Direct Unit Cost", TempSalesCrMemoLineT."Unit Price");
                PurchaseLine.Validate("Line Discount %", TempSalesCrMemoLineT."Line Discount %");
                PurchaseLine.Validate("Inv. Discount Amount", TempSalesCrMemoLineT."Inv. Discount Amount");
                PurchaseLine."Return Reason Code" := TempSalesCrMemoLineT."Return Reason Code";

                PurchaseLine."BET FN Posted Sales Doc No" := TempSalesCrMemoLineT."Document No.";
                PurchaseLine."BET FN Posted Sales Doc Ln No" := TempSalesCrMemoLineT."Line No.";

                if not BETFNIntercompanySetup."Do not override Dim1" then
                    if TempSalesCrMemoLineT."Shortcut Dimension 1 Code" <> '' then
                        PurchaseLine.Validate("Shortcut Dimension 1 Code", TempSalesCrMemoLineT."Shortcut Dimension 1 Code");

                PurchaseLine.Modify();
                // PurchaseLine.TestField("VAT %",SalesCrMemoLineT."VAT %");
                PurchaseLine.TestField("VAT Calculation Type", TempSalesCrMemoLineT."VAT Calculation Type");
                if PurchaseLine."VAT Calculation Type" <> PurchaseLine."VAT Calculation Type"::"Reverse Charge VAT" then
                    PurchaseLine.TestField("VAT %", TempSalesCrMemoLineT."VAT %");
            until TempSalesCrMemoLineT.Next() = 0;
        end;

        SalesCrMemoLine.SetRange(Type, SalesCrMemoLine.Type::" ");
        SalesCrMemoLine.SetRange("No.");
        if SalesCrMemoLine.Find('-') then begin
            PurchaseLine.Reset();
            PurchaseLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            if PurchaseLine.FindLast() then
                NextLineNo := PurchaseLine."Line No." + 10000
            else
                NextLineNo := 10000;

            repeat
                PurchaseLine.Init();
                PurchaseLine."Document Type" := PurchaseHeader."Document Type";
                PurchaseLine."Document No." := PurchaseHeader."No.";
                PurchaseLine."Line No." := NextLineNo;

                NextLineNo := NextLineNo + 10000;

                PurchaseLine.Insert(true);
                PurchaseLine.Validate(Type, PurchaseLine.Type::" ");
                PurchaseLine.Validate("No.", SalesCrMemoLine."No.");
                PurchaseLine.Description := SalesCrMemoLine.Description;
                PurchaseLine.Modify();
            until SalesCrMemoLine.Next() = 0;
        end;
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::"Charge (Item)");
        if PurchaseLine.FindSet() then
            repeat
                CreateItemChargeAssPurch(ICInboxTransaction_PT, PurchaseLine);
            until PurchaseLine.Next() = 0;

        if AtLeastOneLineCreated then begin
            GetFashionICSetup();
            if BETFNIntercompanySetup."Post Purchase Credit Memo" then begin
                Clear(BETFNPurchasePostingFuncs);
                BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
            end;
        end;

        // statt:
        // if AtLeastOneLineCreated_L then begin
        //  PurchPost.Run(PurchaseHeader);
    end;

    /// <summary>
    /// CallCreateSalesShpmtTrans.
    /// </summary>
    /// <param name="PostedWhseDocNo">Code[20].</param>
    /// <param name="IsCalledByReceipt">Boolean.</param>
    procedure CallCreateSalesShpmtTrans(PostedWhseDocNo: Code[20]; IsCalledByReceipt: Boolean)
    var
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        TempPurchRcptHeaderT: Record "Purch. Rcpt. Header" temporary;
        TempSalesShipmentHeaderT: Record "Sales Shipment Header" temporary;
        SalesShipmentHeader: Record "Sales Shipment Header";
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
    begin
        if IsCalledByReceipt then begin
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("No.", PostedWhseDocNo);
            if PostedWhseReceiptLine.Find('-') then
                repeat
                    if not TempPurchRcptHeaderT.Get(PostedWhseReceiptLine."Posted Source No.") then begin
                        PurchRcptLine.Reset();
                        PurchRcptLine.SetRange("Document No.", PostedWhseReceiptLine."Posted Source No.");
                        PurchRcptLine.SetFilter("BET FN Shipment No", '<>%1', '');
                        if PurchRcptLine.FindFirst() and not TempSalesShipmentHeaderT.Get(PurchRcptLine."BET FN Shipment No") then begin
                            TempSalesShipmentHeaderT.Init();
                            TempSalesShipmentHeaderT."No." := PurchRcptLine."BET FN Shipment No";
                            TempSalesShipmentHeaderT.Insert();
                        end;

                        TempPurchRcptHeaderT.Init();
                        TempPurchRcptHeaderT."No." := PostedWhseReceiptLine."Posted Source No.";
                        TempPurchRcptHeaderT.Insert();
                    end;
                until PostedWhseReceiptLine.Next() = 0;
        end else begin
            PostedWhseShipmentLine.Reset();

            PostedWhseShipmentLine.SetCurrentKey("Posted Source No.", "Posting Date");

            PostedWhseShipmentLine.SetRange("No.", PostedWhseDocNo);
            PostedWhseShipmentLine.SetFilter("Posted Source No.", '<>%1', '');
            if PostedWhseShipmentLine.Find('-') then
                repeat
                    if not TempSalesShipmentHeaderT.Get(PostedWhseShipmentLine."Posted Source No.") then begin
                        TempSalesShipmentHeaderT.Init();
                        TempSalesShipmentHeaderT."No." := PostedWhseShipmentLine."Posted Source No.";
                        TempSalesShipmentHeaderT.Insert();
                    end;
                until PostedWhseShipmentLine.Next() = 0;
        end;

        TempSalesShipmentHeaderT.Reset();
        if TempSalesShipmentHeaderT.Find('-') then
            repeat
                SalesShipmentHeader.Get(TempSalesShipmentHeaderT."No.");
                CreateSalesShpmtTrans(SalesShipmentHeader);
            until TempSalesShipmentHeaderT.Next() = 0;
    end;

    /// <summary>
    /// CheckIfAllICShpmtsPosted.
    /// </summary>
    /// <param name="SalesInvoiceHeader">Record "Sales Invoice Header".</param>
    /// <param name="CompanyName">Text[30].</param>
    /// <param name="CurrentWhseRcptNo">Code[20].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfAllICShpmtsPosted(SalesInvoiceHeader: Record "Sales Invoice Header"; CompanyName: Text[30]; CurrentWhseRcptNo: Code[20]): Boolean
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
        TempSalesShipmentHeaderT: Record "Sales Shipment Header" temporary;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        Customer: Record Customer;
        ICPartner: Record "IC Partner";
        ICInboxTransaction: Record "IC Inbox Transaction";
        SalesShipmentHeader: Record "Sales Shipment Header";
        ICSetup: Record "IC Setup";
    begin
        SalesInvoiceLine.Reset();

        if CompanyName <> '' then
            SalesInvoiceLine.ChangeCompany(CompanyName);

        SalesInvoiceLine.SetRange("Document No.", SalesInvoiceHeader."No.");
        SalesInvoiceLine.SetFilter("Shipment No.", '<>%1', '');

        if SalesInvoiceLine.FindSet(true) then
            repeat
                if not TempSalesShipmentHeaderT.Get(SalesInvoiceLine."Shipment No.") then begin

                    Clear(SalesShipmentHeader);
                    if CompanyName <> '' then
                        SalesShipmentHeader.ChangeCompany(CompanyName);
                    SalesShipmentHeader.Get(SalesInvoiceLine."Shipment No.");
                    if SalesShipmentHeader."Order No." <> '' then begin
                        TempSalesShipmentHeaderT.Init();
                        TempSalesShipmentHeaderT."No." := SalesInvoiceLine."Shipment No.";
                        TempSalesShipmentHeaderT.Insert();
                    end;
                end;
            until SalesInvoiceLine.Next() = 0;

        if CompanyName = '' then begin
            Customer.Get(SalesInvoiceHeader."Sell-to Customer No.");
            GetICPartner(Customer."IC Partner Code", ICPartner);
        end;

        if CompanyName <> '' then
            ICSetup.ChangeCompany(CompanyName);

        ICSetup.Get();

        TempSalesShipmentHeaderT.Reset();
        if TempSalesShipmentHeaderT.Find('-') then
            repeat
                WarehouseReceiptHeader.Reset();

                if CompanyName = '' then
                    WarehouseReceiptHeader.ChangeCompany(ICPartner."Inbox Details");

                WarehouseReceiptHeader.SetCurrentKey("BET FN Shipment No");
                WarehouseReceiptHeader.SetRange("BET FN Shipment No", TempSalesShipmentHeaderT."No.");
                if not WarehouseReceiptHeader.IsEmpty() then
                    exit(false);

                ICInboxTransaction.Reset();
                ICInboxTransaction.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");

                if CompanyName = '' then
                    ICInboxTransaction.ChangeCompany(ICPartner."Inbox Details");

                ICInboxTransaction.SetRange("IC Partner Code", ICSetup."IC Partner Code");
                ICInboxTransaction.SetRange("Transaction Source", ICInboxTransaction."Transaction Source"::"Created by Partner");
                ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::"BET FN Posted Shipment/Receipt"); // statt "Document Type"
                ICInboxTransaction.SetRange("IC Source Type", ICInboxTransaction."IC Source Type"::"Purchase Document");
                ICInboxTransaction.SetRange("Document No.", TempSalesShipmentHeaderT."No.");

                if CurrentWhseRcptNo <> '' then
                    ICInboxTransaction.SetFilter("BET FN Warehouse Receipt No", '<>%1', CurrentWhseRcptNo);

                if not ICInboxTransaction.IsEmpty() then
                    exit(false);

            until TempSalesShipmentHeaderT.Next() = 0;
        exit(true);
    end;

    /// <summary>
    /// CheckIfInvoicesToUnpark.
    /// </summary>
    /// <param name="PostedWarehouseReceiptHeader">Record "Posted Whse. Receipt Header".</param>
    procedure CheckIfInvoicesToUnpark(PostedWarehouseReceiptHeader: Record "Posted Whse. Receipt Header")
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
        ICPartner: Record "IC Partner";
        TempSalesInvoiceHeaderT: Record "Sales Invoice Header" temporary;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICInboxTransaction2: Record "IC Inbox Transaction";
    begin
        GetFashionICSetup();

        if not BETFNIntercompanySetup."Use Fashion IC" then
            exit;

        if not PostedWarehouseReceiptHeader."BET FN Crtd Frm ICInbx Transac" then
            exit;

        GetICPartner(PostedWarehouseReceiptHeader."BET FN Source IC Partner", ICPartner);

        SalesInvoiceLine.Reset();
        SalesInvoiceLine.ChangeCompany(ICPartner."Inbox Details");
        SalesInvoiceLine.SetCurrentKey("Shipment No.", "Shipment Line No.");
        SalesInvoiceLine.SetRange("Shipment No.", PostedWarehouseReceiptHeader."BET FN Shipment No");
        if SalesInvoiceLine.Find('-') then
            repeat
                if not TempSalesInvoiceHeaderT.Get(SalesInvoiceLine."Document No.") then begin
                    SalesInvoiceHeader.ChangeCompany(ICPartner."Inbox Details");
                    SalesInvoiceHeader.Get(SalesInvoiceLine."Document No.");

                    TempSalesInvoiceHeaderT.Init();
                    TempSalesInvoiceHeaderT.TransferFields(SalesInvoiceHeader);
                    TempSalesInvoiceHeaderT.Insert();
                end;
            until SalesInvoiceLine.Next() = 0;

        TempSalesInvoiceHeaderT.Reset();
        if TempSalesInvoiceHeaderT.Find('-') then
            repeat
                if CheckIfAllICShpmtsPosted(TempSalesInvoiceHeaderT, CopyStr(ICPartner."Inbox Details", 1, 30),
                   PostedWarehouseReceiptHeader."Whse. Receipt No.")
                then begin
                    ICInboxTransaction.Reset();
                    ICInboxTransaction.SetRange("IC Partner Code", ICPartner.Code);
                    ICInboxTransaction.SetRange("Transaction Source", ICInboxTransaction."Transaction Source"::"Created by Partner");
                    ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::Invoice);
                    ICInboxTransaction.SetRange("IC Source Type", ICInboxTransaction."IC Source Type"::"Purchase Document");
                    ICInboxTransaction.SetRange("Document No.", TempSalesInvoiceHeaderT."No.");
                    ICInboxTransaction.SetRange("BET FN Park", true);

                    if ICInboxTransaction.FindSet(true) then
                        repeat
                            ICInboxTransaction2 := ICInboxTransaction;

                            ICInboxTransaction2."BET FN Park" := false;
                            ICInboxTransaction2.Modify();

                            OnAfterUnparkICInboxTransaction(ICInboxTransaction2);
                        until ICInboxTransaction.Next() = 0;
                end;
            until TempSalesInvoiceHeaderT.Next() = 0;
    end;

    /// <summary>
    /// SendICSalesOrder.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    /// <param name="IsDelete">Boolean.</param>
    procedure SendICSalesOrder(SalesHeader: Record "Sales Header"; IsDelete: Boolean)
    var
        ICOutboxTransaction: Record "IC Outbox Transaction";
        BETFNICOutboxExportFunctions: Codeunit "BET FN IC Outbx Expt Funcs";
        IsHandled: Boolean;
    begin
        OnBeforeSendICSlsOrder(SalesHeader, IsDelete, IsHandled);
        if IsHandled then
            exit;

        if (SalesHeader."Document Type" <> SalesHeader."Document Type"::Order) or
           (SalesHeader."Sell-to IC Partner Code" = '')
        then
            exit;

        CheckForInbTransBeforeCreateSa(SalesHeader);

        SendSalesDoc_FN(SalesHeader, false, IsDelete, ICOutboxTransaction);

        ICOutboxTransaction."Line Action" := ICOutboxTransaction."Line Action"::"Send to IC Partner";

        if IsDelete then
            ICOutboxTransaction."BET FN Delete Purchase Ord No" := SalesHeader."BET FN Intercompany Source No";

        ICOutboxTransaction.Modify();

        BETFNICOutboxExportFunctions.CallSendToInternalPartner_FN(ICOutboxTransaction);
    end;

    /// <summary>
    /// SendSalesDoc_FN.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="Post">Boolean.</param>
    /// <param name="IsDelete">Boolean.</param>
    /// <param name="ICOutboxTransaction">VAR Record "IC Outbox Transaction".</param>
    procedure SendSalesDoc_FN(var SalesHeader: Record "Sales Header"; Post: Boolean; IsDelete: Boolean; var ICOutboxTransaction: Record "IC Outbox Transaction")
    var
        ICPartner: Record "IC Partner";
        YouCannotSendICDocumentErr: Label 'You cannot send IC document because %1 %2 has %3 %4.', Comment = '%1 %2 %3 %4';
    begin
        // Ersetzt die Verwendung von COD427 ICInboxOutboxMgt SendSalesDoc(), da FN-Funktionalität "IsDelete" dort nicht beachtet werden kann.
        SalesHeader.TestField("Send IC Document");
        if SalesHeader."Sell-to IC Partner Code" <> '' then
            ICPartner.Get(SalesHeader."Sell-to IC Partner Code")
        else
            ICPartner.Get(SalesHeader."Bill-to IC Partner Code");
        if ICPartner."Inbox Type" = ICPartner."Inbox Type"::"No IC Transfer" then
            if Post then
                exit
            else
                Error(YouCannotSendICDocumentErr, ICPartner.TableCaption(), ICPartner.Code, ICPartner.FieldCaption("Inbox Type"), ICPartner."Inbox Type");
        ICPartner.TestField(Blocked, false);
        if not Post and not IsDelete then
            Codeunit.Run(Codeunit::"Release Sales Document", SalesHeader);
        if SalesHeader."Sell-to IC Partner Code" <> '' then
            CreateOutboxSalesDocTrans_FN(SalesHeader, false, Post, IsDelete, ICOutboxTransaction);
    end;

    /// <summary>
    /// CreateOutboxSalesDocTrans_FN.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    /// <param name="Rejection">Boolean.</param>
    /// <param name="Post">Boolean.</param>
    /// <param name="IsDelete">Boolean.</param>
    /// <param name="ICOutboxTransaction">VAR Record "IC Outbox Transaction".</param>
    procedure CreateOutboxSalesDocTrans_FN(SalesHeader: Record "Sales Header"; Rejection: Boolean; Post: Boolean; IsDelete: Boolean; var ICOutboxTransaction: Record "IC Outbox Transaction")
    var
        Customer: Record Customer;
        GeneralLedgerSetup: Record "General Ledger Setup";
        TransactionNo: Integer;
    begin
        // Ersetzt die Verwendung von COD427 ICInboxOutboxMgt CreateOutboxSalesDocTrans(),
        GeneralLedgerSetup.ReadIsolation := GeneralLedgerSetup.ReadIsolation::UpdLock;
        GeneralLedgerSetup.Get();
        TransactionNo := GeneralLedgerSetup."Last IC Transaction No." + 1;
        GeneralLedgerSetup."Last IC Transaction No." := TransactionNo;
        GeneralLedgerSetup.Modify();
        Customer.Get(SalesHeader."Sell-to Customer No.");
        ICOutboxTransaction.Init();
        ICOutboxTransaction."Transaction No." := TransactionNo;
        ICOutboxTransaction."IC Partner Code" := Customer."IC Partner Code";
#pragma warning disable AL0432
        ICOutboxTransaction."Source Type" := ICOutboxTransaction."Source Type"::"Sales Document";
#pragma warning restore AL0432
        ICOutboxTransaction."IC Source Type" := ICOutboxTransaction."IC Source Type"::"Sales Document";
        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::Order;
            SalesHeader."Document Type"::Invoice:
                ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::Invoice;
            SalesHeader."Document Type"::"Credit Memo":
                ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::"Credit Memo";
            SalesHeader."Document Type"::"Return Order":
                ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::"Return Order";
        end;
        ICOutboxTransaction."Document No." := SalesHeader."No.";
        ICOutboxTransaction."Posting Date" := SalesHeader."Posting Date";
        ICOutboxTransaction."Document Date" := SalesHeader."Document Date";
        if Rejection then
            ICOutboxTransaction."Transaction Source" := ICOutboxTransaction."Transaction Source"::"Rejected by Current Company"
        else
            ICOutboxTransaction."Transaction Source" := ICOutboxTransaction."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction.Insert();


        if not Post and not IsDelete then begin
            SalesHeader."IC Status" := SalesHeader."IC Status"::Pending;
            SalesHeader.Modify();
        end;

        CreateICInboxOutboxItemChargeAss(1, SalesHeader."Document Type".AsInteger(), SalesHeader."No.", ICOutboxTransaction."Transaction No.");
    end;

    /// <summary>
    /// CheckForInbTransBeforeCreateSa.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure CheckForInbTransBeforeCreateSa(SalesHeader: Record "Sales Header")
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICSetup: Record "IC Setup";
        WaitWhileProcessingFinishesErr: Label '%1 found in company %2. Please wait while the processing finishes.', Comment = '%1 %2';
    begin
        ICInboxTransaction.Reset();
        ICInboxTransaction.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");

        GetICPartner(SalesHeader."Sell-to IC Partner Code", ICPartner);
        ICInboxTransaction.ChangeCompany(ICPartner."Inbox Details");

        ICSetup.Get();
        ICInboxTransaction.SetRange("IC Partner Code", ICSetup."IC Partner Code");

        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::Order);
            SalesHeader."Document Type"::"Return Order":
                ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::"Return Order");
        end;

        ICInboxTransaction.SetFilter("Line Action", '<>%1', ICInboxTransaction."Line Action"::Cancel);

        ICInboxTransaction.SetRange("Document No.", SalesHeader."No.");

        if not ICInboxTransaction.IsEmpty() then
            Error(WaitWhileProcessingFinishesErr, ICInboxTransaction.TableCaption(), ICPartner."Inbox Details");
    end;

    /// <summary>
    /// UpdateICDocsFromDestinationDoc.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    procedure UpdateICDocsFromDestinationDoc(ICInboxTransaction: Record "IC Inbox Transaction")
    var
        PurchaseHeader: Record "Purchase Header";
        DestSalesHeader: Record "Sales Header";
        ICPartner: Record "IC Partner";
        PurchaseLine: Record "Purchase Line";
        DestSalesLine: Record "Sales Line";
        PurchaseLineForDelete: Record "Purchase Line";
        FashionSetup: Record "BET FN Fashion Setup";
        DestFashionSetup: Record "BET FN Fashion Setup";
        DestGeneralLedgerSetup: Record "General Ledger Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        IsHandled: Boolean;
    begin
        // ACHTUNG! Diese Funktion ist nicht für Direktlieferungen VK angepaßt (bei Bedarf siehe NB)
        IsHandled := false;
        OnBeforeUpdateICDocsFromDestinationDoc(ICInboxTransaction, IsHandled);
        if IsHandled then
            exit;

        GetFashionICSetup();
        GetICPartner(ICInboxTransaction."IC Partner Code", ICPartner);

        if ICInboxTransaction."BET FN Delete Purchase Ord No" <> '' then begin
            PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, ICInboxTransaction."BET FN Delete Purchase Ord No");
            PurchaseHeader.Delete(true);
            exit;
        end;

        FashionSetup.Get();
        FashionSetup.TestField("Sales Preorder Order Type");
        FashionSetup.TestField("Sales Reorder Order Type");
        FashionSetup.TestField("Purch. Preorder Order Type");
        FashionSetup.TestField("Purch. Reorder Order Type");

        DestFashionSetup.ChangeCompany(ICPartner."Inbox Details");
        DestFashionSetup.Get();

        DestGeneralLedgerSetup.ChangeCompany(ICPartner."Inbox Details");
        DestGeneralLedgerSetup.Get();

        GeneralLedgerSetup.Get();

        DestSalesHeader.ChangeCompany(ICPartner."Inbox Details");
        DestSalesHeader.Get(DestSalesHeader."Document Type"::Order, ICInboxTransaction."Document No.");
        if DestSalesHeader."BET FN Intercompany Source Co" <> '' then begin
            PurchaseHeader.Get(Enum::"Purchase Document Type".FromInteger(DestSalesHeader."BET FN Intercompany Src Subt"), DestSalesHeader."BET FN Intercompany Source No");

            PurchaseHeader.TestField("Buy-from Vendor No.", ICPartner."Vendor No.");
            PurchaseHeader.TestField("BET FN Intercompany Dest No", DestSalesHeader."No.");

            ReleasePurchaseDocument.Reopen(PurchaseHeader);
            UpdateICPurchHeaderDest(PurchaseHeader, DestSalesHeader, ICPartner."Inbox Details");

        end else begin
            PurchaseHeader.SetHideValidationDialog(true);
            PurchaseHeader.Init();
            PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
            PurchaseHeader."No." := '';
            PurchaseHeader.Insert(true);

            if PurchaseHeader."Order Date" <> DestSalesHeader."Order Date" then
                PurchaseHeader.Validate("Order Date", DestSalesHeader."Order Date");

            if PurchaseHeader."Posting Date" <> DestSalesHeader."Posting Date" then
                PurchaseHeader.Validate("Posting Date", DestSalesHeader."Posting Date");

            if PurchaseHeader."Document Date" <> DestSalesHeader."Document Date" then
                PurchaseHeader.Validate("Document Date", DestSalesHeader."Document Date");

            PurchaseHeader.Validate("IC Direction", PurchaseHeader."IC Direction"::Outgoing);
            ICPartner.TestField("Vendor No.");
            PurchaseHeader.Validate("Buy-from Vendor No.", ICPartner."Vendor No.");
            PurchaseHeader.TestField("Location Code");

            if (DestSalesHeader."Currency Code" = '') then begin
                if (DestGeneralLedgerSetup."LCY Code" <> GeneralLedgerSetup."LCY Code") then
                    PurchaseHeader.Validate("Currency Code", DestGeneralLedgerSetup."LCY Code")
                else
                    PurchaseHeader.Validate("Currency Code", '');
            end else
                if DestSalesHeader."Currency Code" <> GeneralLedgerSetup."LCY Code" then
                    PurchaseHeader.Validate("Currency Code", DestSalesHeader."Currency Code")
                else
                    PurchaseHeader.Validate("Currency Code", '');

            PurchaseHeader.Validate("Expected Receipt Date", DestSalesHeader."Shipment Date");

            PurchaseHeader."BET FN Order Season" := DestSalesHeader."BET FN Order Season";

            PurchaseHeader."BET FN Intercompany Dest Co" := CopyStr(ICPartner."Inbox Details", 1, MaxStrLen(PurchaseHeader."BET FN Intercompany Dest Co"));
            PurchaseHeader."BET FN Intercompany Dest Subt" := DestSalesHeader."Document Type".AsInteger();
            PurchaseHeader."BET FN Intercompany Dest No" := DestSalesHeader."No.";

            case DestSalesHeader."BET FN Order Type Variable" of
                DestFashionSetup."Sales Preorder Order Type":
                    PurchaseHeader."BET FN Order Type Variable" := FashionSetup."Purch. Preorder Order Type";
                DestFashionSetup."Sales Reorder Order Type":
                    PurchaseHeader."BET FN Order Type Variable" := FashionSetup."Purch. Reorder Order Type";
                else
                    PurchaseHeader."BET FN Order Type Variable" := FashionSetup."Purch. Reorder Order Type";
            end;

#pragma warning disable AL0432
            OnBeforeModifyCreatedPurchaseHeader_UpdateICDocsFromDestinationDoc(PurchaseHeader, DestSalesHeader, ICInboxTransaction);
#pragma warning restore AL0432
            OnBeforeModifyCreatedPurchaseHeaderUpdateICDocsFromDestinationDoc(PurchaseHeader, DestSalesHeader, ICInboxTransaction);

            PurchaseHeader.Modify();

            DestSalesHeader."BET FN Intercompany Source Co" := CopyStr(CompanyName(), 1, MaxStrLen(DestSalesHeader."BET FN Intercompany Source Co"));
            DestSalesHeader."BET FN Intercompany Src Subt" := PurchaseHeader."Document Type".AsInteger();
            DestSalesHeader."BET FN Intercompany Source No" := PurchaseHeader."No.";
            DestSalesHeader.Modify();
        end;

        // Bestellzeilen löschen, wenn ursprüngliche VK-Auftragszeile nicht mehr existiert.
        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.FindSet(true) then
            repeat
                DestSalesLine.ChangeCompany(ICPartner."Inbox Details");
                if not DestSalesLine.Get(Enum::"Sales Document Type".FromInteger(PurchaseLine."BET FN Intercompany Dest Subt"), PurchaseLine."BET FN Intercompany Dest No", PurchaseLine."BET FN Intercompany Dest Ln No") then begin
                    PurchaseLineForDelete.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No.");
                    PurchaseLineForDelete.Delete(true);
                end;
            until PurchaseLine.Next() = 0;

        DestSalesLine.Reset();
        DestSalesLine.ChangeCompany(ICPartner."Inbox Details");
        DestSalesLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        DestSalesLine.SetRange("Document Type", DestSalesHeader."Document Type");
        DestSalesLine.SetRange("Document No.", DestSalesHeader."No.");
        if DestSalesLine.FindSet(true) then
            repeat
                if DestSalesLine."BET FN Intercompany Source Co" <> '' then begin
                    PurchaseLine.Get(Enum::"Purchase Document Type".FromInteger(DestSalesLine."BET FN Intercompany Src Subt"), DestSalesLine."BET FN Intercompany Source No",
                      DestSalesLine."BET FN Intercompany Src Ln No");

                    UpdateICPurchLineDest(PurchaseLine, DestSalesLine);
                end else begin
                    if PurchaseLine.Get(PurchaseHeader."Document Type", PurchaseHeader."No.", DestSalesLine."Line No.") then begin
                        PurchaseLineForDelete.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No.");
                        PurchaseLineForDelete.Delete(true);
                    end;

                    PurchaseLine.Init();
                    PurchaseLine."Document Type" := PurchaseHeader."Document Type";
                    PurchaseLine."Document No." := PurchaseHeader."No.";
                    PurchaseLine."Line No." := DestSalesLine."Line No.";
                    PurchaseLine.Insert(true);

                    PurchaseLine.Validate(Type, DestSalesLine.Type);
                    PurchaseLine.Validate("No.", DestSalesLine."No.");
                    PurchaseLine.Validate("Variant Code", DestSalesLine."Variant Code");

                    /*MIGRATION
                    PurchaseLine."Quantity Received" := DestSalesLine."Quantity Shipped";
                    PurchaseLine."Quantity Invoiced" := DestSalesLine."Quantity Invoiced";

                    PurchaseLine."Qty. Received (Base)" := DestSalesLine."Qty. Shipped (Base)";
                    PurchaseLine."Qty. Invoiced (Base)" := DestSalesLine."Qty. Invoiced (Base)";
                    */

                    PurchaseLine.Validate(Quantity, DestSalesLine.Quantity);
                    PurchaseLine.Validate("Direct Unit Cost", DestSalesLine."Unit Price");
                    PurchaseLine.Validate("Line Discount %", DestSalesLine."Line Discount %");

                    if PurchaseLine.Quantity <> 0 then
                        PurchaseLine.Validate("Inv. Discount Amount", DestSalesLine."Inv. Discount Amount");

                    PurchaseLine.Validate("Expected Receipt Date", DestSalesLine."Shipment Date");

                    PurchaseLine."BET FN Intercompany Dest Co" := CopyStr(ICPartner."Inbox Details", 1, MaxStrLen(PurchaseLine."BET FN Intercompany Dest Co"));
                    PurchaseLine."BET FN Intercompany Dest Subt" := DestSalesLine."Document Type".AsInteger();
                    PurchaseLine."BET FN Intercompany Dest No" := DestSalesLine."Document No.";
                    PurchaseLine."BET FN Intercompany Dest Ln No" := DestSalesLine."Line No.";
                    PurchaseLine."Return Reason Code" := DestSalesLine."Return Reason Code";

                    PurchaseLine.Modify();

                    DestSalesLine."BET FN Intercompany Source Co" := CopyStr(CompanyName(), 1, MaxStrLen(DestSalesLine."BET FN Intercompany Source Co"));
                    DestSalesLine."BET FN Intercompany Src Subt" := PurchaseLine."Document Type".AsInteger();
                    DestSalesLine."BET FN Intercompany Source No" := PurchaseLine."Document No.";
                    DestSalesLine."BET FN Intercompany Src Ln No" := PurchaseLine."Line No.";
                    DestSalesLine.Modify();
                end;
                // PurchaseLine.TestField("VAT %",DestSalesLine."VAT %");
                PurchaseLine.TestField("VAT Calculation Type", DestSalesLine."VAT Calculation Type");
                if PurchaseLine."VAT Calculation Type" <> PurchaseLine."VAT Calculation Type"::"Reverse Charge VAT" then
                    PurchaseLine.TestField("VAT %", DestSalesLine."VAT %");
            until DestSalesLine.Next() = 0;
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::"Charge (Item)");
        // if PurchaseLine.FindSet() then
        //     repeat

        //     until PurchaseLine.Next() = 0;

        ReleasePurchaseDocument.Run(PurchaseHeader);
    end;

    /// <summary>
    /// UpdateICPurchLineDest.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="DestSalesLine_PT">Record "Sales Line".</param>
    procedure UpdateICPurchLineDest(var PurchaseLine: Record "Purchase Line"; DestSalesLine_PT: Record "Sales Line")
    var
        BETFNPurchaseCancelEntry: Record "BET FN Purchase Cancel Entry";
        DestBETFNSalesCancelEntry: Record "BET FN Sales Cancel Entry";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        ModifyPurchLine: Boolean;
    begin
        if PurchaseLine."No." <> DestSalesLine_PT."No." then begin
            PurchaseLine.Validate("No.", DestSalesLine_PT."No.");

            if PurchaseLine."Variant Code" = DestSalesLine_PT."Variant Code" then
                PurchaseLine.Validate("Variant Code", DestSalesLine_PT."Variant Code");

            ModifyPurchLine := true;
        end;

        if PurchaseLine."Variant Code" <> DestSalesLine_PT."Variant Code" then begin
            PurchaseLine.Validate("Variant Code", DestSalesLine_PT."Variant Code");
            ModifyPurchLine := true;
        end;

        if PurchaseLine.Quantity <> DestSalesLine_PT.Quantity then begin
            PurchaseLine.Validate(Quantity, DestSalesLine_PT.Quantity);

            if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then begin
                PurchaseLine."BET FN Canceled" := DestSalesLine_PT."BET FN Canceled";
                PurchaseLine."BET FN Cancel Date" := DestSalesLine_PT."BET FN Cancel Date";
                PurchaseLine."BET FN Canceled Quantity" := DestSalesLine_PT."BET FN Canceled Quantity";
                PurchaseLine."BET FN Cancel Reason Code" := DestSalesLine_PT."BET FN Cancel Reason Code";
            end else begin
                PurchaseLine."BET FN Quantity Canceled" := DestSalesLine_PT."BET FN Quantity Canceled";

                DestBETFNSalesCancelEntry.Reset();
                DestBETFNSalesCancelEntry.SetCurrentKey("Document No.", "Document Type", "Document Line No.");
                DestBETFNSalesCancelEntry.SetRange("Document Type", DestSalesLine_PT."Document Type");
                DestBETFNSalesCancelEntry.SetRange("Document No.", DestSalesLine_PT."Document No.");
                DestBETFNSalesCancelEntry.SetRange("Document Line No.", DestSalesLine_PT."Line No.");
                if DestBETFNSalesCancelEntry.Find('-') then begin
                    BETFNPurchaseCancelEntry.Reset();
                    BETFNPurchaseCancelEntry.SetRange("Document Type", PurchaseLine."Document Type");
                    BETFNPurchaseCancelEntry.SetRange("Document No.", PurchaseLine."Document No.");
                    BETFNPurchaseCancelEntry.SetRange("Document Line No.", PurchaseLine."Line No.");
                    if not BETFNPurchaseCancelEntry.IsEmpty() then
                        BETFNPurchaseCancelEntry.DeleteAll();

                    repeat
                        Clear(BETFNPurchaseCancelEntry);
                        BETFNPurchaseCancelEntry.Init();
#pragma warning disable PC0020
                        BETFNPurchaseCancelEntry.TransferFields(DestBETFNSalesCancelEntry);
#pragma warning restore PC0020
                        BETFNPurchaseCancelEntry."Entry No." := 0;
                        BETFNPurchaseCancelEntry."Document Type" := PurchaseLine."Document Type";
                        BETFNPurchaseCancelEntry."Document No." := PurchaseLine."Document No.";
                        BETFNPurchaseCancelEntry."Document Line No." := PurchaseLine."Line No.";
                        BETFNPurchaseCancelEntry.Insert();
                    until DestBETFNSalesCancelEntry.Next() = 0;

                    BETFNPurchaseLineFunctions.UpdateCanceledAmounts(PurchaseLine);
                end;
            end;

            ModifyPurchLine := true;
        end;

        if PurchaseLine."Direct Unit Cost" <> DestSalesLine_PT."Unit Price" then begin
            PurchaseLine.Validate("Direct Unit Cost", DestSalesLine_PT."Unit Price");
            ModifyPurchLine := true;
        end;

        if PurchaseLine."Line Discount %" <> DestSalesLine_PT."Line Discount %" then begin
            PurchaseLine.Validate("Line Discount %", DestSalesLine_PT."Line Discount %");
            ModifyPurchLine := true;
        end;

        if PurchaseLine."Inv. Discount Amount" <> DestSalesLine_PT."Inv. Discount Amount" then begin
            PurchaseLine.Validate("Inv. Discount Amount", DestSalesLine_PT."Inv. Discount Amount");
            ModifyPurchLine := true;
        end;

        if PurchaseLine."Expected Receipt Date" <> DestSalesLine_PT."Shipment Date" then begin
            PurchaseLine.Validate("Expected Receipt Date", DestSalesLine_PT."Shipment Date");
            ModifyPurchLine := true;
        end;

        if ModifyPurchLine then
            PurchaseLine.Modify();
    end;

    /// <summary>
    /// UpdateICPurchHeaderDest.
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase Header".</param>
    /// <param name="DestSalesHeader">Record "Sales Header".</param>
    /// <param name="InboxDetails">Text[250].</param>
    procedure UpdateICPurchHeaderDest(var PurchaseHeader: Record "Purchase Header"; DestSalesHeader: Record "Sales Header"; InboxDetails: Text[250])
    var
        ModifyPurchHeader: Boolean;
    begin
        if PurchaseHeader."Expected Receipt Date" <> DestSalesHeader."Shipment Date" then begin
            PurchaseHeader.Validate("Expected Receipt Date", DestSalesHeader."Shipment Date");

            ModifyPurchHeader := true;
        end;

        if ModifyPurchHeader then
            PurchaseHeader.Modify();
    end;

    /// <summary>
    /// CheckBeforePurchHeaderReopen.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    procedure CheckBeforePurchHeaderReopen(PurchaseHeader: Record "Purchase Header")
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        SalesHeader: Record "Sales Header";
        WaitWhileProcessingFinishesErr: Label '%1 found. Please wait while the processing finishes.', Comment = '%1';
    begin
        if (PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Order) or
           (PurchaseHeader."Buy-from IC Partner Code" = '')
        then
            exit;

        GetICPartner(PurchaseHeader."Buy-from IC Partner Code", ICPartner);
        SalesHeader.ChangeCompany(ICPartner."Inbox Details");
        if SalesHeader.Get(SalesHeader."Document Type"::Order, PurchaseHeader."BET FN Intercompany Dest No") then
            SalesHeader.TestField(Status, SalesHeader.Status::Released);

        ICInboxTransaction.Reset();
        ICInboxTransaction.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");
        ICInboxTransaction.SetRange("IC Partner Code", PurchaseHeader."Buy-from IC Partner Code");
        ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::Order);
        ICInboxTransaction.SetRange("Document No.", PurchaseHeader."BET FN Intercompany Dest No");

        if not ICInboxTransaction.IsEmpty() then
            Error(WaitWhileProcessingFinishesErr, ICInboxTransaction.TableCaption());
    end;

    /// <summary>
    /// CheckIfInboxIsProcessedBeforeReopen.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure CheckIfInboxIsProcessedBeforeReopen(SalesHeader: Record "Sales Header")
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICSetup: Record "BET FN Intercompany Setup";
        WaitWhileProcessingFinishesErr: Label '%1 found. Please wait while the processing finishes.', Comment = '%1';
    begin
        if (SalesHeader."Document Type" <> SalesHeader."Document Type"::Order) or
           (SalesHeader."Sell-to IC Partner Code" = '')
        then
            exit;

        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        ICInboxTransaction.Reset();
        ICInboxTransaction.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");
        ICInboxTransaction.SetRange("IC Partner Code", SalesHeader."Sell-to IC Partner Code");
        ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::Order);
        ICInboxTransaction.SetRange("Document No.", SalesHeader."BET FN Intercompany Source No");

        if not ICInboxTransaction.IsEmpty() then
            Error(WaitWhileProcessingFinishesErr, ICInboxTransaction.TableCaption());
    end;

    /// <summary>
    /// CheckPurchHeaderOrderType.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    procedure CheckPurchHeaderOrderType(PurchaseHeader: Record "Purchase Header")
    var
        ICPartner: Record "IC Partner";
        ICSetup: Record "BET FN Intercompany Setup";
        BETFNIntercomapnySetup: Record "BET FN Intercompany Setup";
    begin
        if (PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Order) or
           (PurchaseHeader."Buy-from IC Partner Code" = '')
        then
            exit;

        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        GetICPartner(PurchaseHeader."Buy-from IC Partner Code", ICPartner);
        BETFNIntercomapnySetup.ChangeCompany(ICPartner."Inbox Details");

        if BETFNIntercomapnySetup.Get() and BETFNIntercomapnySetup."Use Fashion IC" then
            PurchaseHeader.TestField("BET FN Order Type Variable");
    end;

    /// <summary>
    /// KillICDocsFromSourceDoc.
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase Header".</param>
    procedure KillICDocsFromSourceDoc(var PurchaseHeader: Record "Purchase Header")
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseHeader.TestField("BET FN Intercompany Dest Co");

        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.FindSet(true) then
            repeat
                PurchLineCheckChange(PurchaseLine, 0);

                PurchaseLine."BET FN Intercompany Dest Co" := '';
                PurchaseLine."BET FN Intercompany Dest Subt" := 0;
                PurchaseLine."BET FN Intercompany Dest No" := '';
                PurchaseLine."BET FN Intercompany Dest Ln No" := 0;
                PurchaseLine.Modify();
            until PurchaseLine.Next() = 0;

        SendICPurchOrder(PurchaseHeader, true);

        PurchaseHeader."BET FN Intercompany Dest Co" := '';
        PurchaseHeader."BET FN Intercompany Dest Subt" := 0;
        PurchaseHeader."BET FN Intercompany Dest No" := '';
        PurchaseHeader.Modify();
    end;

    /// <summary>
    /// KillICDocsFromDestinationDoc.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    procedure KillICDocsFromDestinationDoc(var SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        QuantityInWHSShipmentFoundErr: Label 'Quantity in Whse. Shipment found for %1 %2.', Comment = '%1 %2';
    begin
        SalesHeader.TestField("BET FN Intercompany Source Co");

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetCurrentKey("Source No.", "Source Line No.", "Source Subtype", "Source Type");
        WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
        WarehouseShipmentLine.SetRange("Source Subtype", SalesHeader."Document Type");
        WarehouseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        if not WarehouseShipmentLine.IsEmpty() then
            Error(QuantityInWHSShipmentFoundErr, SalesHeader."Document Type", SalesHeader."No.");

        SalesLine.Reset();
        SalesLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");

        SalesLine.SetFilter("Quantity Shipped", '<>%1', 0);
        if SalesLine.FindFirst() then
            SalesLine.TestField("Quantity Shipped", 0);

        SalesLine.SetRange("Quantity Shipped");

        SalesLine.ModifyAll("BET FN Intercompany Source Co", '');
        SalesLine.ModifyAll("BET FN Intercompany Src Subt", 0);
        SalesLine.ModifyAll("BET FN Intercompany Source No", '');
        SalesLine.ModifyAll("BET FN Intercompany Src Ln No", 0);

        SendICSalesOrder(SalesHeader, true);

        SalesHeader."BET FN Intercompany Source Co" := '';
        SalesHeader."BET FN Intercompany Src Subt" := 0;
        SalesHeader."BET FN Intercompany Source No" := '';
        SalesHeader.Modify();
    end;

    /// <summary>
    /// CheckPurchHeaderLocationCode.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    procedure CheckPurchHeaderLocationCode(PurchaseHeader: Record "Purchase Header")
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseHeader.TestField("Location Code");

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetFilter("Location Code", '<>%1', PurchaseHeader."Location Code");
        if PurchaseLine.FindFirst() then
            PurchaseLine.TestField("Location Code", PurchaseHeader."Location Code");
    end;

    /// <summary>
    /// CheckRetShpHeaderLocationCode.
    /// </summary>
    /// <param name="ReturnShpmtHeader_PT">Record "Return Shipment Header".</param>
    procedure CheckRetShpHeaderLocationCode(ReturnShpmtHeader_PT: Record "Return Shipment Header")
    var
        ReturnShpmtLine: Record "Return Shipment Line";
    begin
        ReturnShpmtHeader_PT.TestField("Location Code");

        ReturnShpmtLine.Reset();
        ReturnShpmtLine.SetRange("Document No.", ReturnShpmtHeader_PT."No.");
        ReturnShpmtLine.SetRange(Type, ReturnShpmtLine.Type::Item);
        ReturnShpmtLine.SetFilter("Location Code", '<>%1', ReturnShpmtHeader_PT."Location Code");
        if ReturnShpmtLine.FindFirst() then
            ReturnShpmtLine.TestField("Location Code", ReturnShpmtHeader_PT."Location Code");
    end;

    /// <summary>
    /// SalesLineCheckChange.
    /// </summary>
    /// <param name="NewSalesLine_PT">Record "Sales Line".</param>
    /// <param name="ChangedFieldNo_P">Integer.</param>
    procedure SalesLineCheckChange(NewSalesLine_PT: Record "Sales Line"; ChangedFieldNo_P: Integer)
    var
        ICSetup: Record "BET FN Intercompany Setup";
        SalesLine: Record "Sales Line";
        PurchaseLine: Record "Purchase Line";
        Field: Record "Field";
        IsHandled: Boolean;
        MustNotBeLessThanErr: Label 'must not be less than %1 + %2 in company %3', Comment = '%1 %2 %3';
        YouCannotChangeAlreadyAdvisedOrPostedErr: Label 'You cannot change %1, because the %2 was already advised or posted in company %3.', Comment = '%1 %2 %3';
        YouCannotChangeAlreadyAllocatedOrPostedErr: Label 'You cannot change %1, because the %2 was already allocated or posted in company %3.', Comment = '%1 %2 %3';
        YouCannotDeleteAlreadyAdvisedOrPostedErr: Label 'You cannot delete the %1 because it was already advised or posted in company %2.', Comment = '%1 %2';
        YouCannotDeleteAlreadyAllocatedOrPostedErr: Label 'You cannot delete the %1 because it was already allocated or posted in company %2.', Comment = '%1 %2';
    begin
        if (NewSalesLine_PT."Document Type" <> NewSalesLine_PT."Document Type"::Order) or
           (NewSalesLine_PT."BET FN Intercompany Source No" = '')
        then
            exit;

        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        OnBeforeSalesLineCheckChange(NewSalesLine_PT, ChangedFieldNo_P, IsHandled);
        if IsHandled then
            exit;
        SalesLine.Get(NewSalesLine_PT."Document Type", NewSalesLine_PT."Document No.", NewSalesLine_PT."Line No.");

        if PurchaseLine.Get(PurchaseLine."Document Type"::Order, SalesLine."Purchase Order No.",
           SalesLine."Purch. Order Line No.")
        then begin
            PurchaseLine.CalcFields("BET FN Advertised Quantity");

            case ChangedFieldNo_P of
                NewSalesLine_PT.FieldNo(Quantity):
                    if (NewSalesLine_PT.Quantity * (PurchaseLine."Quantity Received" + PurchaseLine."BET FN Advertised Quantity") < 0) or
                        (Abs(NewSalesLine_PT.Quantity) < Abs(PurchaseLine."Quantity Received" + PurchaseLine."BET FN Advertised Quantity"))
                    then
                        NewSalesLine_PT.FieldError(NewSalesLine_PT.Quantity, StrSubstNo(MustNotBeLessThanErr, PurchaseLine.FieldCaption("Quantity Received"),
                            PurchaseLine.FieldCaption("BET FN Advertised Quantity"), CompanyName()));
                0: // delete
                    if (PurchaseLine."Quantity Received" <> 0) or (PurchaseLine."BET FN Advertised Quantity" <> 0) then
                        Error(YouCannotDeleteAlreadyAdvisedOrPostedErr, NewSalesLine_PT.TableCaption(), CompanyName());
                else
                    if (PurchaseLine."Quantity Received" <> 0) or (PurchaseLine."BET FN Advertised Quantity" <> 0) then begin
                        Field.Get(Database::"Purchase Line", ChangedFieldNo_P);
                        Error(YouCannotChangeAlreadyAdvisedOrPostedErr, Field."Field Caption", NewSalesLine_PT.TableCaption(), CompanyName());
                    end;
            end;
        end else begin
            SalesLine.CalcFields("Whse. Outstanding Qty.");

            case ChangedFieldNo_P of
                NewSalesLine_PT.FieldNo(Quantity):
                    if (NewSalesLine_PT.Quantity * (SalesLine."Quantity Shipped" + SalesLine."Whse. Outstanding Qty.") < 0) or
                        (Abs(NewSalesLine_PT.Quantity) < Abs(SalesLine."Quantity Shipped" + SalesLine."Whse. Outstanding Qty."))
                    then
                        NewSalesLine_PT.FieldError(NewSalesLine_PT.Quantity, StrSubstNo(MustNotBeLessThanErr, SalesLine.FieldCaption("Quantity Shipped"),
                            SalesLine.FieldCaption("Whse. Outstanding Qty."), CompanyName()));
                0:// delete
                    //if (SalesLine."Quantity Shipped" <> 0) OR (SalesLine."Outst. Qty. in Warehouse" <> 0) then
                    if (SalesLine."Qty. Shipped Not Invoiced" <> 0) or (SalesLine."Whse. Outstanding Qty." <> 0) then
                        Error(YouCannotDeleteAlreadyAllocatedOrPostedErr, NewSalesLine_PT.TableCaption(), CompanyName());
                else
                    //if (SalesLine."Quantity Shipped" <> 0) OR (SalesLine."Outst. Qty. in Warehouse" <> 0) then begin
                    if (SalesLine."Qty. Shipped Not Invoiced" <> 0) or (SalesLine."Whse. Outstanding Qty." <> 0) then begin
                        Field.Get(Database::"Purchase Line", ChangedFieldNo_P);
                        Error(YouCannotChangeAlreadyAllocatedOrPostedErr, Field."Field Caption", NewSalesLine_PT.TableCaption(), CompanyName());
                    end;
            end;
        end;
    end;

    /// <summary>
    /// CreateItemChargeAssPurch.
    /// </summary>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    procedure CreateItemChargeAssPurch(ICInboxTransaction: Record "IC Inbox Transaction"; PurchaseLine_PT: Record "Purchase Line")
    var
        BETFNICInboxItemChargeAs: Record "BET FN IC Inbox Item Chrg";
        BETFNICInboxItemChargeAs2: Record "BET FN IC Inbox Item Chrg";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        ItemChargeAssignmentPurch: Record "Item Charge Assignment (Purch)";
        ItemChargeAssignmentPurch2: Record "Item Charge Assignment (Purch)";
        ICPartner: Record "IC Partner";
        DestSalesCrMemoHeader: Record "Sales Cr.Memo Header";
        DestSalesCrMemoLine: Record "Sales Cr.Memo Line";
        DestSalesInvoiceHeader: Record "Sales Invoice Header";
        DestSalesInvoiceLine: Record "Sales Invoice Line";
        PurchaseLine: Record "Purchase Line";
        ItemChargeAssgntPurch: Codeunit "Item Charge Assgnt. (Purch.)";
        TotalQty: Decimal;
    begin
        BETFNICInboxItemChargeAs.Reset();
        BETFNICInboxItemChargeAs.SetCurrentKey("IC Transaction No.", Type, Handled);
        BETFNICInboxItemChargeAs.SetRange("IC Transaction No.", ICInboxTransaction."Transaction No.");
        BETFNICInboxItemChargeAs.SetRange(Type, BETFNICInboxItemChargeAs.Type::Purchase);
        BETFNICInboxItemChargeAs.SetRange(Handled, false);
        BETFNICInboxItemChargeAs.SetRange("Document Line No.", PurchaseLine_PT."BET FN Posted Sales Doc Ln No");
        if BETFNICInboxItemChargeAs.FindSet(true) then begin
            repeat
                BETFNICInboxItemChargeAs2.Get(BETFNICInboxItemChargeAs.Type, BETFNICInboxItemChargeAs."Document Type", BETFNICInboxItemChargeAs."Document No.", BETFNICInboxItemChargeAs."Document Line No.", BETFNICInboxItemChargeAs."Line No.");
                ItemChargeAssignmentPurch.Reset();
                ItemChargeAssignmentPurch.SetRange("Document Type", PurchaseLine_PT."Document Type");
                ItemChargeAssignmentPurch.SetRange("Document No.", PurchaseLine_PT."Document No.");
                ItemChargeAssignmentPurch.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
                if not ItemChargeAssignmentPurch.FindLast() then begin
                    ItemChargeAssignmentPurch.Init();
                    ItemChargeAssignmentPurch."Document Type" := PurchaseLine_PT."Document Type";
                    ItemChargeAssignmentPurch."Document No." := PurchaseLine_PT."Document No.";
                    ItemChargeAssignmentPurch."Document Line No." := PurchaseLine_PT."Line No.";
                    ItemChargeAssignmentPurch."Item Charge No." := PurchaseLine_PT."No.";
                end;
                ItemChargeAssignmentPurch."Unit Cost" := PurchaseLine_PT."Unit Cost";

                Clear(ItemChargeAssgntPurch);
                case BETFNICInboxItemChargeAs2."Applies-to Sales Doc. Type" of
                    BETFNICInboxItemChargeAs2."Applies-to Sales Doc. Type"::Shipment:
                        begin
                            PurchRcptLine.Reset();
                            PurchRcptLine.SetCurrentKey("BET FN Shipment No", "BET FN Shipment Line No");
                            PurchRcptLine.SetRange("BET FN Shipment No", BETFNICInboxItemChargeAs2."Applies-to Doc. No.");
                            PurchRcptLine.SetRange("BET FN Shipment Line No", BETFNICInboxItemChargeAs2."Applies-to Doc. Line No.");
                            PurchRcptLine.CalcSums(Quantity);
                            TotalQty := PurchRcptLine.Quantity;
                            if PurchRcptLine.FindSet() and (TotalQty > 0) then begin
                                ItemChargeAssgntPurch.CreateRcptChargeAssgnt(PurchRcptLine, ItemChargeAssignmentPurch);

                                PurchRcptLine.FindSet();
                                repeat
                                    CreateAssignmentPurch(PurchaseLine_PT, ItemChargeAssignmentPurch2."Applies-to Doc. Type"::Receipt, PurchRcptLine."Document No.", PurchRcptLine."Line No.", BETFNICInboxItemChargeAs2."Qty. to Assign");
                                until PurchRcptLine.Next() = 0;
                            end;
                        end;

                    BETFNICInboxItemChargeAs2."Applies-to Sales Doc. Type"::Invoice:
                        begin
                            ItemChargeAssgntPurch.CreateDocChargeAssgnt(ItemChargeAssignmentPurch, '');
                            ICPartner.Get(ICInboxTransaction."IC Partner Code");
                            DestSalesInvoiceHeader.Reset();
                            DestSalesInvoiceHeader.ChangeCompany(ICPartner."Inbox Details");
                            DestSalesInvoiceHeader.SetRange("Pre-Assigned No.", BETFNICInboxItemChargeAs2."Document No.");
                            if DestSalesInvoiceHeader.FindFirst() then begin
                                DestSalesInvoiceLine.Reset();
                                DestSalesInvoiceLine.ChangeCompany(ICPartner."Inbox Details");
                                if DestSalesInvoiceLine.Get(DestSalesInvoiceHeader."No.", BETFNICInboxItemChargeAs2."Applies-to Doc. Line No.") then
                                    PurchaseLine.Reset();
                                PurchaseLine.SetRange("Document Type", PurchaseLine_PT."Document Type");
                                PurchaseLine.SetRange("Document No.", PurchaseLine_PT."Document No.");
                                PurchaseLine.SetRange("BET FN Posted Sales Doc No", DestSalesInvoiceLine."Document No.");
                                PurchaseLine.SetRange("BET FN Posted Sales Doc Ln No", DestSalesInvoiceLine."Line No.");
                                if PurchaseLine.FindSet() then
                                    repeat
                                        CreateAssignmentPurch(PurchaseLine_PT, ItemChargeAssignmentPurch2."Applies-to Doc. Type"::Invoice, PurchaseLine."Document No.", PurchaseLine."Line No.", BETFNICInboxItemChargeAs2."Qty. to Assign");
                                    until PurchaseLine.Next() = 0;
                            end;
                        end;

                    BETFNICInboxItemChargeAs2."Applies-to Sales Doc. Type"::"Credit Memo":
                        begin
                            ItemChargeAssgntPurch.CreateDocChargeAssgnt(ItemChargeAssignmentPurch, '');
                            ICPartner.Get(ICInboxTransaction."IC Partner Code");
                            DestSalesCrMemoHeader.Reset();
                            DestSalesCrMemoHeader.ChangeCompany(ICPartner."Inbox Details");
                            DestSalesCrMemoHeader.SetRange("Pre-Assigned No.", BETFNICInboxItemChargeAs2."Document No.");
                            if DestSalesCrMemoHeader.FindFirst() then begin
                                DestSalesCrMemoLine.Reset();
                                DestSalesCrMemoLine.ChangeCompany(ICPartner."Inbox Details");
                                if DestSalesCrMemoLine.Get(DestSalesCrMemoHeader."No.", BETFNICInboxItemChargeAs2."Applies-to Doc. Line No.") then
                                    PurchaseLine.Reset();
                                PurchaseLine.SetRange("Document Type", PurchaseLine_PT."Document Type");
                                PurchaseLine.SetRange("Document No.", PurchaseLine_PT."Document No.");
                                PurchaseLine.SetRange("BET FN Posted Sales Doc No", DestSalesCrMemoLine."Document No.");
                                PurchaseLine.SetRange("BET FN Posted Sales Doc Ln No", DestSalesCrMemoLine."Line No.");
                                if PurchaseLine.FindSet() then
                                    repeat
                                        CreateAssignmentPurch(PurchaseLine_PT, ItemChargeAssignmentPurch2."Applies-to Doc. Type"::"Credit Memo", PurchaseLine."Document No.", PurchaseLine."Line No.", BETFNICInboxItemChargeAs2."Qty. to Assign");
                                    until PurchaseLine.Next() = 0;
                            end;
                        end;
                end;

                BETFNICInboxItemChargeAs2.Handled := true;
                BETFNICInboxItemChargeAs2.Modify();
            until BETFNICInboxItemChargeAs.Next() = 0;

            ItemChargeAssignmentPurch.Reset();
            ItemChargeAssignmentPurch.SetRange("Document Type", PurchaseLine_PT."Document Type");
            ItemChargeAssignmentPurch.SetRange("Document No.", PurchaseLine_PT."Document No.");
            ItemChargeAssignmentPurch.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
            ItemChargeAssignmentPurch.SetRange("Amount to Assign", 0);
            if not ItemChargeAssignmentPurch.IsEmpty() then
                ItemChargeAssignmentPurch.DeleteAll();
        end;
    end;

    /// <summary>
    /// CreateAssignmentPurch.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    /// <param name="AppliesToDocType_P">Enum "Purchase Applies-to Document Type".</param>
    /// <param name="AppliesToDocNo_P">Code[20].</param>
    /// <param name="AppliesToDocLineNo_P">Integer.</param>
    /// <param name="QtyToAssign_P">Decimal.</param>
    procedure CreateAssignmentPurch(PurchaseLine_PT: Record "Purchase Line"; AppliesToDocType_P: Enum "Purchase Applies-to Document Type"; AppliesToDocNo_P: Code[20]; AppliesToDocLineNo_P: Integer; QtyToAssign_P: Decimal)
    var


        ItemChargeAssignmentPurch: Record "Item Charge Assignment (Purch)";
    begin
        ItemChargeAssignmentPurch.Reset();
        ItemChargeAssignmentPurch.SetRange("Document Type", PurchaseLine_PT."Document Type");
        ItemChargeAssignmentPurch.SetRange("Document No.", PurchaseLine_PT."Document No.");
        ItemChargeAssignmentPurch.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
        ItemChargeAssignmentPurch.SetRange("Applies-to Doc. Type", AppliesToDocType_P);
        ItemChargeAssignmentPurch.SetRange("Applies-to Doc. No.", AppliesToDocNo_P);
        ItemChargeAssignmentPurch.SetRange("Applies-to Doc. Line No.", AppliesToDocLineNo_P);
        if ItemChargeAssignmentPurch.FindSet(true) then begin
            ItemChargeAssignmentPurch.Validate("Qty. to Assign", QtyToAssign_P);
            ItemChargeAssignmentPurch.Modify();
        end;
    end;

    /// <summary>
    /// CreateICInboxOutboxItemChargeAss.
    /// </summary>
    /// <param name="Type">Integer.</param>
    /// <param name="DocType">Integer.</param>
    /// <param name="DocNo">Code[20].</param>
    /// <param name="ICTransactionNo">Integer.</param>
    procedure CreateICInboxOutboxItemChargeAss(Type: Integer; DocType: Integer; DocNo: Code[20]; ICTransactionNo: Integer)
    var
        ItemChargeAssignmentSales: Record "Item Charge Assignment (Sales)";
        BETFNICOutboxItemChargeAs: Record "BET FN IC Outbx Item Chrg";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        case Type of
            0:
                ;
            1:
                begin
                    ItemChargeAssignmentSales.Reset();
                    ItemChargeAssignmentSales.SetRange("Document Type", DocType);
                    ItemChargeAssignmentSales.SetRange("Document No.", DocNo);
                    ItemChargeAssignmentSales.SetFilter("Qty. to Assign", '<>%1', 0);
                    ItemChargeAssignmentSales.SetFilter("Amount to Assign", '<>%1', 0);
                    if ItemChargeAssignmentSales.FindSet() then
                        repeat
                            BETFNICOutboxItemChargeAs.Init();
#pragma warning disable PC0020
                            BETFNICOutboxItemChargeAs.TransferFields(ItemChargeAssignmentSales);
#pragma warning restore PC0020

                            case ItemChargeAssignmentSales."Applies-to Doc. Type" of
                                ItemChargeAssignmentSales."Applies-to Doc. Type"::Invoice,
                                ItemChargeAssignmentSales."Applies-to Doc. Type"::"Credit Memo":
                                    if SalesLine.Get(Enum::"Sales Document Type".FromInteger(ItemChargeAssignmentSales."Applies-to Doc. Type".AsInteger()),
                                        ItemChargeAssignmentSales."Applies-to Doc. No.",
                                        ItemChargeAssignmentSales."Applies-to Doc. Line No."
                                    ) then
                                        BETFNICOutboxItemChargeAs."Variant Code" := SalesLine."Variant Code";
                                ItemChargeAssignmentSales."Applies-to Doc. Type"::Shipment:
                                    if SalesShipmentLine.Get(ItemChargeAssignmentSales."Applies-to Doc. No.", ItemChargeAssignmentSales."Applies-to Doc. Line No.") then
                                        BETFNICOutboxItemChargeAs."Variant Code" := SalesShipmentLine."Variant Code";
                            end;

                            CreateICItemChargeAssignment(BETFNICOutboxItemChargeAs, ICTransactionNo, Type);
                        until ItemChargeAssignmentSales.Next() = 0;
                end;
        end;
    end;

    /// <summary>
    /// CreateICItemChargeAssignment.
    /// </summary>
    /// <param name="ICOutboxItemChargeAs_PT">Record "BET FN IC Outbx Item Chrg".</param>
    /// <param name="ICTransactionNo">Integer.</param>
    /// <param name="Type">Integer.</param>
    procedure CreateICItemChargeAssignment(ICOutboxItemChargeAs_PT: Record "BET FN IC Outbx Item Chrg"; ICTransactionNo: Integer; Type: Integer)
    var
        ICOutboxItemChargeAs: Record "BET FN IC Outbx Item Chrg";
    begin
        if ItemChargeAssBelongsToICLine(Type,
                                        ICOutboxItemChargeAs_PT."Applies-to Doc. Type",
                                        ICOutboxItemChargeAs_PT."Applies-to Doc. No.",
                                        ICOutboxItemChargeAs_PT."Applies-to Doc. Line No.")
        then begin
            if not ICOutboxItemChargeAs.Get(ICOutboxItemChargeAs_PT.Type, ICOutboxItemChargeAs_PT."Document Type", ICOutboxItemChargeAs_PT."Document No.",
                                               ICOutboxItemChargeAs_PT."Document Line No.", ICOutboxItemChargeAs_PT."Line No.")
            then begin
                ICOutboxItemChargeAs.Init();
                ICOutboxItemChargeAs := ICOutboxItemChargeAs_PT;
                ICOutboxItemChargeAs.Type := Type;
                case Type of
                    0:
                        begin
                            ICOutboxItemChargeAs."Applies-to Purch. Doc. Type" := Enum::"Purchase Applies-to Document Type".FromInteger(ICOutboxItemChargeAs_PT."Applies-to Doc. Type");
                            Clear(ICOutboxItemChargeAs."Applies-to Sales Doc. Type");
                        end;
                    1:
                        begin
                            ICOutboxItemChargeAs."Applies-to Sales Doc. Type" := Enum::"Sales Applies-to Document Type".FromInteger(ICOutboxItemChargeAs_PT."Applies-to Doc. Type");
                            Clear(ICOutboxItemChargeAs."Applies-to Purch. Doc. Type");
                        end;
                end;
                ICOutboxItemChargeAs.Insert();
            end;

            ICOutboxItemChargeAs.TestField(Handled, false);
            ICOutboxItemChargeAs."IC Transaction No." := ICTransactionNo;
            ICOutboxItemChargeAs.Modify();
        end;
    end;

    /// <summary>
    /// ItemChargeAssBelongsToICLine.
    /// </summary>
    /// <param name="Type">Integer.</param>
    /// <param name="AppliesToDocType">Integer.</param>
    /// <param name="AppliesToDocNo">Code[20].</param>
    /// <param name="AppliesToDocLineNo">Integer.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure ItemChargeAssBelongsToICLine(Type: Integer; AppliesToDocType: Integer; AppliesToDocNo: Code[20]; AppliesToDocLineNo: Integer): Boolean
    var
        SalesLine: Record "Sales Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        Customer: Record Customer;
    begin
        case Type of
            0:
                ;
            1:
                case AppliesToDocType of
                    2, 3:
                        if SalesLine.Get(Enum::"Sales Document Type".FromInteger(AppliesToDocType), AppliesToDocNo, AppliesToDocLineNo) then begin
                            Customer.Get(SalesLine."Sell-to Customer No.");
                            exit(Customer."IC Partner Code" <> '');
                        end;
                    6:
                        if SalesShipmentHeader.Get(AppliesToDocNo) then
                            exit(SalesShipmentHeader."BET FN Intercompany Source No" <> '');
                    else
                        exit(false);
                end;
        end;
    end;

    /// <summary>
    /// DeleteICItemChargeAssignment.
    /// </summary>
    /// <param name="Type">Integer.</param>
    /// <param name="DocType">Integer.</param>
    /// <param name="DocNo">Code[20].</param>
    /// <param name="ICTransactionNo">Integer.</param>
    procedure DeleteICItemChargeAssignment(Type: Integer; DocType: Integer; DocNo: Code[20]; ICTransactionNo: Integer)
    var
        BETFNICOutboxItemChargeAs: Record "BET FN IC Outbx Item Chrg";
    begin
        BETFNICOutboxItemChargeAs.Reset();
        BETFNICOutboxItemChargeAs.SetRange(Type, Type);
        BETFNICOutboxItemChargeAs.SetRange("Document Type", DocType);
        BETFNICOutboxItemChargeAs.SetRange("Document No.", DocNo);
        BETFNICOutboxItemChargeAs.SetRange(Handled, false);
        if not BETFNICOutboxItemChargeAs.IsEmpty() then
            BETFNICOutboxItemChargeAs.DeleteAll();
    end;

    /// <summary>
    /// SetICTransactionNoInItemCharge.
    /// </summary>
    /// <param name="Type">Integer.</param>
    /// <param name="DocType">Integer.</param>
    /// <param name="DocNo">Code[20].</param>
    /// <param name="ICTransactionNo">Integer.</param>
    procedure SetICTransactionNoInItemCharge(Type: Integer; DocType: Integer; DocNo: Code[20]; ICTransactionNo: Integer)
    var
        BETFNICOutboxItemChargeAs: Record "BET FN IC Outbx Item Chrg";
    begin
        BETFNICOutboxItemChargeAs.Reset();
        BETFNICOutboxItemChargeAs.SetRange(Type, Type);
        BETFNICOutboxItemChargeAs.SetRange("Document Type", DocType);
        BETFNICOutboxItemChargeAs.SetRange("Document No.", DocNo);
        if not BETFNICOutboxItemChargeAs.IsEmpty() then
            BETFNICOutboxItemChargeAs.ModifyAll("IC Transaction No.", ICTransactionNo);
    end;

    /// <summary>
    /// SendICSalesOrderOnSalesHeaderDelete.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure SendICSalesOrderOnSalesHeaderDelete(SalesHeader: Record "Sales Header")
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        // Verknüpfte Einkaufsbestellung löschen, wenn Verkaufsauftrag gelöscht wird
        if (SalesHeader."Document Type" <> SalesHeader."Document Type"::Order) or
            (SalesHeader."Sell-to IC Partner Code" = '')
        then
            exit;

        if (SalesHeader."BET FN Intercompany Source Co" <> '') then begin
            // Wenn Löschvorgang aus IC Update stammt, dann darf die Sales Order nicht erneut gesendet werden.
            ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::Order);
            ICInboxTransaction.SetRange("BET FN Delete Sales Order No", SalesHeader."No.");

            if ICInboxTransaction.IsEmpty() then
                SendICSalesOrder(SalesHeader, true);
        end;

    end;

    /// <summary>
    /// SendICPurchOrderOnPurchHeaderDelete.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    procedure SendICPurchOrderOnPurchHeaderDelete(PurchaseHeader: Record "Purchase Header")
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        // Verknüpfter Verkaufsauftrag löschen, wenn Einkaufsbestellung gelöscht wird
        if (PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Order) or
            (PurchaseHeader."Buy-from IC Partner Code" = '')
        then
            exit;

        if (PurchaseHeader."BET FN Intercompany Dest Co" <> '') then begin
            // Wenn Löschvorgang aus IC Update stammt, dann darf die Purchase Order nicht erneut gesendet werden.
            ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::Order);
            ICInboxTransaction.SetRange("BET FN Delete Purchase Ord No", PurchaseHeader."No.");

            if ICInboxTransaction.IsEmpty() then
                SendICPurchOrder(PurchaseHeader, true);
        end;

    end;

    /// <summary>
    /// SetICInboxDocumentTypeFN.
    /// </summary>
    /// <param name="ICInboxTransaction_">VAR Record "IC Inbox Transaction".</param>
    procedure SetICInboxDocumentTypeFN(var ICInboxTransaction_: Record "IC Inbox Transaction")
    begin
        if ICInboxTransaction_."Document Type" = ICInboxTransaction_."Document Type"::" " then
            ICInboxTransaction_."Document Type" := ICInboxTransaction_."Document Type"
    end;

    /// <summary>
    /// SetICOutboxDocumentTypeFN.
    /// </summary>
    /// <param name="ICOutboxTransaction">VAR Record "IC Outbox Transaction".</param>
    procedure SetICOutboxDocumentTypeFN(var ICOutboxTransaction: Record "IC Outbox Transaction")
    var
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            exit;
        if not ICSetup."Use Fashion IC" then
            exit;

        if ICOutboxTransaction."Document Type" = ICOutboxTransaction."Document Type"::" " then
            ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"
    end;

    /// <summary>
    /// ResetICSourceCompanyInSalesDoc.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    procedure ResetICSourceCompanyInSalesDoc(var SalesHeader: Record "Sales Header")
    var
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        // IC Source Company zurücksetzen
        if (SalesHeader."Document Type" in [SalesHeader."Document Type"::Invoice, SalesHeader."Document Type"::"Credit Memo"]) and
    (SalesHeader."Sell-to IC Partner Code" <> '') then
            SalesHeader."BET FN Intercompany Source Co" := '';
        SalesHeader.Modify();

    end;

    /// <summary>
    /// SendICSalesOrderOnRelease.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    procedure SendICSalesOrderOnRelease(var SalesHeader: Record "Sales Header")
    var
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        // Verkaufsauftrag per IC senden bei Freigabe
        SendICSalesOrder(SalesHeader, false);
        CheckItemChargeForIC(SalesHeader, true);
    end;

    /// <summary>
    /// CheckItemChargeForIC.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    /// <param name="Release">Boolean.</param>
    procedure CheckItemChargeForIC(SalesHeader: Record "Sales Header"; Release: Boolean)
    var
        ICPostingMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // IC Artikel Zu-/Abschl.-Zuweisung
        if not (SalesHeader."Document Type" in [SalesHeader."Document Type"::Invoice, SalesHeader."Document Type"::"Credit Memo"]) then
            exit;

        if SalesHeader."Sell-to IC Partner Code" = '' then
            exit;

        Clear(ICPostingMgt);
        if Release then
            ICPostingMgt.CreateICInboxOutboxItemChargeAss(1, SalesHeader."Document Type".AsInteger(), SalesHeader."No.", 0)
        else
            ICPostingMgt.DeleteICItemChargeAssignment(1, SalesHeader."Document Type".AsInteger(), SalesHeader."No.", 0);
    end;

    /// <summary>
    /// CopyICFieldsToGLEntry.
    /// </summary>
    /// <param name="GLEntry">VAR Record "G/L Entry".</param>
    /// <param name="GenJournalLine">VAR Record "Gen. Journal Line".</param>
    procedure CopyICFieldsToGLEntry(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    var
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        GLEntry."BET FN Intercompany Transac No" := GenJournalLine."BET FN Intercompany Transac No";
    end;

    local procedure UpdateICDocsFromDestinationDoc(var ICInboxTransaction: Record "IC Inbox Transaction"; SalesShipmentHeader: Record "Sales Shipment Header")
    var
        PurchaseHeader: Record "Purchase Header";
        DestSalesShipmentHeader: Record "Sales Shipment Header";
        ICPartner: Record "IC Partner";
        PurchaseLine: Record "Purchase Line";
        DestSalesShipmentLine: Record "Sales Shipment Line";
        PurchaseLineForDelete: Record "Purchase Line";
        DestGeneralLedgerSetup: Record "General Ledger Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
    begin
        // ACHTUNG! Diese Funktion ist nicht für Direktlieferungen VK angepaßt (bei Bedarf siehe NB)
        GetFashionICSetup();
        if not BETFNIntercompanySetup."Use IC Transfer Order" then
            exit;

        if SalesShipmentHeader."BET FN Source Type" <> Database::"Transfer Shipment Header" then
            exit;

        BETFNIntercompanyPostMgt.GetICPartner(ICInboxTransaction."IC Partner Code", ICPartner);

        if ICInboxTransaction."BET FN Delete Purchase Ord No" <> '' then begin
            PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, ICInboxTransaction."BET FN Delete Purchase Ord No");
            PurchaseHeader.Delete(true);
            exit;
        end;

        BETFNFashionSetup.Get();
        if BETFNFashionSetup."IC Order Type (Purchase)" = '' then
            BETFNICTransferOrder.TestICFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("IC Order Type (Purchase)"));

        DestGeneralLedgerSetup.ChangeCompany(ICPartner."Inbox Details");
        DestGeneralLedgerSetup.Get();

        GeneralLedgerSetup.Get();

        DestSalesShipmentHeader.ChangeCompany(ICPartner."Inbox Details");
        DestSalesShipmentHeader.Get(ICInboxTransaction."Document No.");  // has to exist

        DestSalesShipmentHeader.TestField("BET FN Source Type", Database::"Transfer Shipment Header");
        DestSalesShipmentHeader.TestField("BET FN Source No");

        TransferShipmentHeader.ChangeCompany(ICPartner."Inbox Details");
        TransferShipmentHeader.Get(DestSalesShipmentHeader."BET FN Source No"); // has to exist
        TransferShipmentHeader.TestField("Transfer-to Code");
        TransferShipmentHeader.TestField("BET FN Transfer-to Company", CompanyName());

        Clear(PurchaseHeader);
        PurchaseHeader.SetHideValidationDialog(true);
        PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
        PurchaseHeader."No." := DestSalesShipmentHeader."BET FN Intercompany Source No";
        PurchaseHeader.Insert(true);

        if PurchaseHeader."Order Date" <> DestSalesShipmentHeader."Order Date" then
            PurchaseHeader.Validate("Order Date", DestSalesShipmentHeader."Order Date");

        if PurchaseHeader."Posting Date" <> DestSalesShipmentHeader."Posting Date" then
            PurchaseHeader.Validate("Posting Date", DestSalesShipmentHeader."Posting Date");

        if PurchaseHeader."Document Date" <> DestSalesShipmentHeader."Document Date" then
            PurchaseHeader.Validate("Document Date", DestSalesShipmentHeader."Document Date");

        PurchaseHeader.Validate("IC Direction", PurchaseHeader."IC Direction"::Outgoing);

        ICPartner.TestField("Vendor No.");

        PurchaseHeader.Validate("Buy-from Vendor No.", ICPartner."Vendor No.");
        PurchaseHeader.TestField("Prices Including VAT", false);

        PurchaseHeader.Validate("Location Code", TransferShipmentHeader."Transfer-to Code");

        if (DestSalesShipmentHeader."Currency Code" = '') then begin
            if (DestGeneralLedgerSetup."LCY Code" <> GeneralLedgerSetup."LCY Code") then
                PurchaseHeader.Validate("Currency Code", DestGeneralLedgerSetup."LCY Code")
            else
                PurchaseHeader.Validate("Currency Code", '');
        end else
            if DestSalesShipmentHeader."Currency Code" <> GeneralLedgerSetup."LCY Code" then
                PurchaseHeader.Validate("Currency Code", DestSalesShipmentHeader."Currency Code")
            else
                PurchaseHeader.Validate("Currency Code", '');

        PurchaseHeader.Validate("Expected Receipt Date", DestSalesShipmentHeader."Shipment Date");

        PurchaseHeader."BET FN Order Season" := DestSalesShipmentHeader."BET FN Order Season";

        PurchaseHeader."BET FN Intercompany Dest Co" := CopyStr(ICPartner."Inbox Details", 1, 30);
        PurchaseHeader."BET FN Intercompany Dest Subt" := Enum::"Sales Document Type"::Order.AsInteger();
        PurchaseHeader."BET FN Intercompany Dest No" := DestSalesShipmentHeader."Order No.";

        PurchaseHeader."BET FN Order Type Variable" := BETFNFashionSetup."IC Order Type (Purchase)";

        PurchaseHeader."BET FN Source Type" := DestSalesShipmentHeader."BET FN Source Type";
        PurchaseHeader."BET FN Source Subtype" := DestSalesShipmentHeader."BET FN Source Subtype";
        PurchaseHeader."BET FN Source No" := DestSalesShipmentHeader."BET FN Source No";
        PurchaseHeader.Modify();

        DestSalesShipmentLine.Reset();
        DestSalesShipmentLine.ChangeCompany(ICPartner."Inbox Details");
        DestSalesShipmentLine.SetRange("Document No.", DestSalesShipmentHeader."No.");

        if DestSalesShipmentLine.FindSet(true) then
            repeat
                if PurchaseLine.Get(PurchaseHeader."Document Type", PurchaseHeader."No.", DestSalesShipmentLine."Line No.") then begin
                    PurchaseLineForDelete.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No.");
                    PurchaseLineForDelete.Delete(true);
                end;

                Clear(PurchaseLine);
                PurchaseLine."Document Type" := PurchaseHeader."Document Type";
                PurchaseLine."Document No." := PurchaseHeader."No.";
                PurchaseLine."Line No." := DestSalesShipmentLine."Line No.";
                PurchaseLine.Insert(true);

                PurchaseLine.Validate(Type, DestSalesShipmentLine.Type);
                PurchaseLine.Validate("No.", DestSalesShipmentLine."No.");
                PurchaseLine.Validate("Variant Code", DestSalesShipmentLine."Variant Code");
                PurchaseLine.Validate(Quantity, DestSalesShipmentLine.Quantity);
                PurchaseLine.Validate("Direct Unit Cost", DestSalesShipmentLine."Unit Price");
                PurchaseLine.Validate("Line Discount %", DestSalesShipmentLine."Line Discount %");

                PurchaseLine.Validate("Expected Receipt Date", DestSalesShipmentLine."Shipment Date");

                PurchaseLine."BET FN Intercompany Dest Co" := CopyStr(ICPartner."Inbox Details", 1, 30);
                PurchaseLine."BET FN Intercompany Dest Subt" := Enum::"Sales Document Type"::Order.AsInteger();
                PurchaseLine."BET FN Intercompany Dest No" := DestSalesShipmentLine."Document No.";
                PurchaseLine."BET FN Intercompany Dest Ln No" := DestSalesShipmentLine."Line No.";
                PurchaseLine."Return Reason Code" := DestSalesShipmentLine."Return Reason Code";

                PurchaseLine."BET FN Source Type" := DestSalesShipmentLine."BET FN Source Type";
                PurchaseLine."BET FN Source Subtype" := DestSalesShipmentLine."BET FN Source Subtype";
                PurchaseLine."BET FN Source No" := DestSalesShipmentLine."BET FN Source No";
                PurchaseLine."BET FN Source Line No" := DestSalesShipmentLine."BET FN Source Line No";
                PurchaseLine.Modify();

                PurchaseLine.TestField("VAT Calculation Type", DestSalesShipmentLine."VAT Calculation Type");

                if PurchaseLine."VAT Calculation Type" <> PurchaseLine."VAT Calculation Type"::"Reverse Charge VAT" then
                    PurchaseLine.TestField("VAT %", DestSalesShipmentLine."VAT %");
            until DestSalesShipmentLine.Next() = 0;

        ReleasePurchaseDocument.Run(PurchaseHeader);
    end;

    local procedure GetFashionICSetup()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not GotFashionICSetup then begin
            BETFNHelpersSetup.GetFashionICSetup(BETFNIntercompanySetup);
            GotFashionICSetup := true;
        end;
    end;

    local procedure SetPriceAndDiscountToSalesLine(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var SourcePurchLine: Record "Purchase Line")
    var
        IsHandled: Boolean;
    begin
        OnBeforeSetPriceAndDiscountToSalesLine(SalesHeader, SalesLine, SourcePurchLine, IsHandled);
        if IsHandled then
            exit;

        SalesLine.Validate("Unit Price", SourcePurchLine."Direct Unit Cost");
        SalesLine.Validate("Line Discount %", SourcePurchLine."Line Discount %");

        if SalesLine.Quantity <> 0 then
            SalesLine.Validate("Inv. Discount Amount", SourcePurchLine."Inv. Discount Amount");
    end;

    /// <summary>
    /// UseFNIntercompany.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure UseFNIntercompany(): Boolean
    begin
        GetFashionICSetup();
        exit(BETFNIntercompanySetup."Use Fashion IC");
    end;

    #region EventPublisher
    [IntegrationEvent(false, false)]
    local procedure OnBeforeSendICSlsOrder(SalesHeader: Record "Sales Header"; IsDelete: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// OnBeforeModifyCreatedSalesHeader_UpdateICDocsFromSourceDoc.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="SourcePurchaseHeader">Record "Purchase Header".</param>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyCreatedSalesHeader_UpdateICDocsFromSourceDoc(var SalesHeader: Record "Sales Header"; SourcePurchaseHeader: Record "Purchase Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyCreatedSalesHeaderUpdateICDocsFromSourceDoc(var SalesHeader: Record "Sales Header"; SourcePurchaseHeader: Record "Purchase Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    /// <summary>
    /// OnBeforeModifyCreatedSalesLine_UpdateICDocsFromSourceDoc.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="PurchaseLine">Record "Purchase Line".</param>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyCreatedSalesLine_UpdateICDocsFromSourceDoc(var SalesLine: Record "Sales Line"; PurchaseLine: Record "Purchase Line"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyCreatedSalesLineUpdateICDocsFromSourceDoc(var SalesLine: Record "Sales Line"; PurchaseLine: Record "Purchase Line"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    /// <summary>
    /// OnBeforeModifyCreatedSalesHeader_CreateRetOrderFromInboxTrans.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="ReturnShipmentHeader">Record "Return Shipment Header".</param>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyCreatedSalesHeader_CreateRetOrderFromInboxTrans(var SalesHeader: Record "Sales Header"; ReturnShipmentHeader: Record "Return Shipment Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyCreatedSalesHeaderCreateRetOrderFromInboxTrans(var SalesHeader: Record "Sales Header"; ReturnShipmentHeader: Record "Return Shipment Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    /// <summary>
    /// OnBeforeModifyCreatedSalesLine_CreateRetOrderFromInboxTrans.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="ReturnShipmentLine">Record "Return Shipment Line".</param>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyCreatedSalesLine_CreateRetOrderFromInboxTrans(var SalesLine: Record "Sales Line"; ReturnShipmentLine: Record "Return Shipment Line"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyCreatedSalesLineCreateRetOrderFromInboxTrans(var SalesLine: Record "Sales Line"; ReturnShipmentLine: Record "Return Shipment Line"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    /// <summary>
    /// UpdateICSalesHeader_OnBeforeModifySalesHeader.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="SourcePurchaseHeader">Record "Purchase Header".</param>
    /// <param name="InBoxDetails">Text[250].</param>
    /// <param name="ModifySalesHeader">Boolean.</param>
    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure UpdateICSalesHeader_OnBeforeModifySalesHeader(var SalesHeader: Record "Sales Header"; SourcePurchaseHeader: Record "Purchase Header"; InBoxDetails: Text[250]; ModifySalesHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure UpdateICSalesHeaderOnBeforeModifySalesHeader(var SalesHeader: Record "Sales Header"; SourcePurchaseHeader: Record "Purchase Header"; InBoxDetails: Text[250]; ModifySalesHeader: Boolean)
    begin
    end;

    /// <summary>
    /// OnBeforeModifyCreatedPurchaseHeader_UpdateICDocsFromDestinationDoc.
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase Header".</param>
    /// <param name="DestinationSalesHeader">Record "Sales Header".</param>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyCreatedPurchaseHeader_UpdateICDocsFromDestinationDoc(var PurchaseHeader: Record "Purchase Header"; DestinationSalesHeader: Record "Sales Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyCreatedPurchaseHeaderUpdateICDocsFromDestinationDoc(var PurchaseHeader: Record "Purchase Header"; DestinationSalesHeader: Record "Sales Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateICDocsFromDestinationDoc(ICInboxTransaction: Record "IC Inbox Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyWarehouseReceiptHeaderEx(ICInboxTransaction: Record "IC Inbox Transaction"; SalesShipmentHeader: Record "Sales Shipment Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyWarehouseReceiptHeaderEx(ICInboxTransaction: Record "IC Inbox Transaction"; SalesShipmentHeader: Record "Sales Shipment Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetAllowanceOvership(SalesShipmentLine: Record "Sales Shipment Line"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyWarehouseReceiptLine(SalesShipmentLine: Record "Sales Shipment Line"; var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyWarehouseReceiptLine(SalesShipmentLine: Record "Sales Shipment Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateWarehouseReceipt(ICInboxTransaction: Record "IC Inbox Transaction"; SalesShipmentHeader: Record "Sales Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUnparkICInboxTransaction(ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostSalesReturnOrder(var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesInvoiceTransSetICTransactionPark(SalesInvoiceHeader: Record "Sales Invoice Header"; var ICOutboxTransaction: Record "IC Outbox Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTestInboxFieldsAfterGetICPartner(var ICPartner: Record "IC Partner"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSendPurchDocBeforeCheckICPartner(var PurchaseHeader: Record "Purchase Header"; Post: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSendICPurchOrderBeforeModifyICOutboxTransaction(PurchaseHeader: Record "Purchase Header"; IsDelete: Boolean; var ICOutboxTransaction: Record "IC Outbox Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDeleteSalesHeaderUpdateICDocsFromSourceDoc(var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSalesLineCheckChange(var NewSalesLine_PT: Record "Sales Line"; var ChangedFieldNo_P: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetPriceAndDiscountToSalesLine(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var SourcePurchLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyCreatedPurchaseHeader_CreatePurchCrMemoFromInboxTrans(var PurchaseHeader: Record "Purchase Header"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; ICInboxTransaction_PT: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRunBETFNWarehousePostRcptEx(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; var WarehouseReceiptLine: Record "Warehouse Receipt Line"; WarehouseReceiptHeader: Record "Warehouse Receipt Header"; SalesShipmentHeader: Record "Sales Shipment Header"; ICInboxTransaction: Record "IC Inbox Transaction"; ICPartner: Record "IC Partner")
    begin
    end;


    #endregion
}