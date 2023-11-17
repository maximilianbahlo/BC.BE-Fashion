/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
codeunit 5232605 "BET FN Intercompany Post Mgt"
{
    // Migration --> Verwendung innerhalb der Migration um gelieferte & fakturierte Mengen initial zu übertragen
    // 
    // BEDAV USC 17.10.14 Prüfung, ob die MwSt % auf beiden Seiten gleich sind, darf nicht durchgeführt werden, wenn die Berechnungsart Erwerbsbesteuerung ist
    // BEDAV USC 06.07.15 Korrektur in Fkt. PurchLineCheckChange (aus Huber)
    // BEDAV FL 17.09.15 PRüfung ob offene Transaktionen --> stornierte herauslassen
    // BEDAV THK 28.02.17 Ticket 866: Zu-/Abschläge per IC
    // beterna IC TB 04.09.17 #1000 in Fkt. SalesLineCheckChange die Prüfungen angepasst
    // beterna CLI 13.05.19 Code-Isolierung: Funktionsaufrufe angepasst
    // beterna KWE 26.07.2019 - UpdateICDocsFromSourceDoc() SalesHeaderFunctions_LC verwendet
    // beterna CLI 07.08.19 Code-Isolierung: Funktionsaufruf SetIsCalledByICUpdate_FN wegen Nichtverwendung gelöscht
    // beterna CLI 09.08.19 Code-Isolierung: Kennzeichen "Allow Overship" in TAB7316 setzen (Fkt. CreateWhseRcptLine)

    TableNo = "IC Inbox Transaction";

    trigger OnRun()
    begin
        CallCompleteICInboxAction(Rec);
    end;

    procedure CheckIfInboxTransIsSalesOrder(ICInboxTransaction_PT: Record "IC Inbox Transaction"): Boolean
    begin
        exit((ICInboxTransaction_PT."Document Type" = ICInboxTransaction_PT."Document Type"::Order) and
          (ICInboxTransaction_PT."Source Type" = ICInboxTransaction_PT."Source Type"::"Sales Document") and
          (ICInboxTransaction_PT."Line Action" = ICInboxTransaction_PT."Line Action"::Accept));
    end;

    procedure CheckIfInboxTransIsPurchRcpt(ICInboxTransaction_PT: Record "IC Inbox Transaction"): Boolean
    begin
        // statt "Document Type" - eigene FN-Typen
        exit((ICInboxTransaction_PT."Document Type" = ICInboxTransaction_PT."Document Type"::"BET FN Posted Shipment/Receipt") and
          (ICInboxTransaction_PT."Source Type" = ICInboxTransaction_PT."Source Type"::"Purchase Document") and
          (ICInboxTransaction_PT."Line Action" = ICInboxTransaction_PT."Line Action"::Accept));
    end;

    procedure CheckIfInboxTransIsInvoice(ICInboxTransaction_PT: Record "IC Inbox Transaction"): Boolean
    begin
        exit((ICInboxTransaction_PT."Document Type" = ICInboxTransaction_PT."Document Type"::Invoice) and
          (ICInboxTransaction_PT."Source Type" = ICInboxTransaction_PT."Source Type"::"Purchase Document") and
          (ICInboxTransaction_PT."Line Action" = ICInboxTransaction_PT."Line Action"::Accept));
    end;

    procedure CheckIfInboxTransIsRetRcpt(ICInboxTransaction_PT: Record "IC Inbox Transaction"): Boolean
    begin
        // statt "Document Type" - eigene FN-Typen
        exit((ICInboxTransaction_PT."Document Type" = ICInboxTransaction_PT."Document Type"::"BET FN Posted Return Shpt/Rcpt") and
          (ICInboxTransaction_PT."Source Type" = ICInboxTransaction_PT."Source Type"::"Sales Document") and
          (ICInboxTransaction_PT."Line Action" = ICInboxTransaction_PT."Line Action"::Accept));
    end;

    procedure CheckIfInboxTransIsRetShpmt(ICInboxTransaction_PT: Record "IC Inbox Transaction"): Boolean
    begin
        // statt "Document Type" - eigene FN-Typen
        exit((ICInboxTransaction_PT."Document Type" = ICInboxTransaction_PT."Document Type"::"BET FN Posted Return Shpt/Rcpt") and
          (ICInboxTransaction_PT."Source Type" = ICInboxTransaction_PT."Source Type"::"Purchase Document") and
          (ICInboxTransaction_PT."Line Action" = ICInboxTransaction_PT."Line Action"::Accept));
    end;

    procedure CheckIfInboxTransIsCrMemo(ICInboxTransaction_PT: Record "IC Inbox Transaction"): Boolean
    begin
        exit((ICInboxTransaction_PT."Document Type" = ICInboxTransaction_PT."Document Type"::"Credit Memo") and
          (ICInboxTransaction_PT."Source Type" = ICInboxTransaction_PT."Source Type"::"Purchase Document") and
          (ICInboxTransaction_PT."Line Action" = ICInboxTransaction_PT."Line Action"::Accept));
    end;

    procedure CheckIfInboxTransIsPurchOrder(ICInboxTransaction_PT: Record "IC Inbox Transaction"): Boolean
    begin
        exit((ICInboxTransaction_PT."Document Type" = ICInboxTransaction_PT."Document Type"::Order) and
          (ICInboxTransaction_PT."Source Type" = ICInboxTransaction_PT."Source Type"::"Purchase Document") and
          (ICInboxTransaction_PT."Line Action" = ICInboxTransaction_PT."Line Action"::Accept));
    end;

    procedure GetICPartner(ICPartnerCode_P: Code[20]; var ICPartner_PT: Record "IC Partner")
    begin
        ICPartner_PT.Get(ICPartnerCode_P);
        ICPartner_PT.TestField("Inbox Type", ICPartner_PT."Inbox Type"::Database);
        ICPartner_PT.TestField("Inbox Details");
    end;

    procedure UpdateICDocsFromSourceDoc(ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SourceFashionSetup_LT: Record "BET FN Fashion Setup";
        GLSetup_LT: Record "General Ledger Setup";
        SourceGLSetup_LT: Record "General Ledger Setup";
        ICPartner_LT: Record "IC Partner";
        PurchHeader_LT: Record "Purchase Header";
        SourcePurchHeader_LT: Record "Purchase Header";
        SourcePurchLine_LT: Record "Purchase Line";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLineForDelete_LT: Record "Sales Line";
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
        ReleaseSalesDocument_LC: Codeunit "Release Sales Document";
        AtLeastOneLineCreated_L: Boolean;
    begin
        GetICPartner(ICInboxTransaction_PT."IC Partner Code", ICPartner_LT);

        if ICInboxTransaction_PT."BET FN Delete Sales Order No" <> '' then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
            SalesLine_LT.SetRange("Document No.", ICInboxTransaction_PT."BET FN Delete Sales Order No");
            SalesLine_LT.SetFilter("Purchase Order No.", '<>%1', '');

            if SalesLine_LT.FindFirst() and PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order,
                SalesLine_LT."Purchase Order No.")
            then
                PurchHeader_LT.Delete(true);

            SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, ICInboxTransaction_PT."BET FN Delete Sales Order No");
            SalesHeaderFunctions_LC.UpdatePmtDiscDate_FN(SalesHeader_LT);
            SalesHeader_LT.Delete(true);

            exit;
        end;

        FashionSetup_LT.Get();

        SourceFashionSetup_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SourceFashionSetup_LT.Get();

        SourceGLSetup_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SourceGLSetup_LT.Get();

        GLSetup_LT.Get();

        SourcePurchHeader_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SourcePurchHeader_LT.Get(SourcePurchHeader_LT."Document Type"::Order, ICInboxTransaction_PT."Document No.");
        if SourcePurchHeader_LT."BET FN Intercompany Dest Co" <> '' then begin
            SalesHeader_LT.Get(SourcePurchHeader_LT."BET FN Intercompany Dest Subt", SourcePurchHeader_LT."BET FN Intercompany Dest No");

            SalesHeader_LT.TestField("BET FN Intercompany Source No", SourcePurchHeader_LT."No.");

            ReleaseSalesDocument_LC.Reopen(SalesHeader_LT);
            if BETFNICDSSalesMgt.IsOnlyReOpenForICDropShipping(SalesHeader_LT, ICInboxTransaction_PT) then
                exit;
            UpdateICSalesHeader(SalesHeader_LT, SourcePurchHeader_LT, ICPartner_LT."Inbox Details");
        end else begin
            SalesHeader_LT.SetHideValidationDialog(true);
            SalesHeader_LT.Init();
            SalesHeader_LT."Document Type" := SalesHeader_LT."Document Type"::Order;
            SalesHeader_LT."No." := '';
            SalesHeader_LT.Insert(true);

            if SalesHeader_LT."Posting Date" <> SourcePurchHeader_LT."Posting Date" then
                SalesHeader_LT.Validate("Posting Date", SourcePurchHeader_LT."Posting Date");

            if SalesHeader_LT."Document Date" <> SourcePurchHeader_LT."Document Date" then
                SalesHeader_LT.Validate("Document Date", SourcePurchHeader_LT."Document Date");

            SalesHeader_LT.Validate("IC Direction", SalesHeader_LT."IC Direction"::Outgoing);
            SalesHeader_LT.Validate("Sell-to Customer No.", ICPartner_LT."Customer No.");
            SalesHeader_LT.TestField("Location Code");

            if (SourcePurchHeader_LT."Currency Code" = '') then begin
                if (SourceGLSetup_LT."LCY Code" <> GLSetup_LT."LCY Code") then
                    SalesHeader_LT.Validate("Currency Code", SourceGLSetup_LT."LCY Code")
                else
                    SalesHeader_LT.Validate("Currency Code", '');
            end else
                if SourcePurchHeader_LT."Currency Code" <> GLSetup_LT."LCY Code" then
                    SalesHeader_LT.Validate("Currency Code", SourcePurchHeader_LT."Currency Code")
                else
                    SalesHeader_LT.Validate("Currency Code", '');

            SalesHeader_LT.Validate("Shipment Date", SourcePurchHeader_LT."Expected Receipt Date");

            SalesHeader_LT."BET FN Order Season" := SourcePurchHeader_LT."BET FN Order Season";

            SalesHeader_LT."BET FN Intercompany Source Co" := ICPartner_LT."Inbox Details";
            SalesHeader_LT."BET FN Intercompany Src Subt" := SourcePurchHeader_LT."Document Type".AsInteger();
            SalesHeader_LT."BET FN Intercompany Source No" := SourcePurchHeader_LT."No.";

            case SourcePurchHeader_LT."BET FN Order Type Variable" of
                SourceFashionSetup_LT."Purch. Preorder Order Type":
                    SalesHeader_LT."BET FN Order Type Variable" := FashionSetup_LT."Sales Preorder Order Type";
                SourceFashionSetup_LT."Purch. Reorder Order Type":
                    SalesHeader_LT."BET FN Order Type Variable" := FashionSetup_LT."Sales Reorder Order Type";
            end;
            BETFNICDSSalesMgt.CallSetSalesHeaderFieldsFromSourceSalesHeader(SalesHeader_LT, SourcePurchHeader_LT);
            OnBeforeModifyCreatedSalesHeader_UpdateICDocsFromSourceDoc(SalesHeader_LT, SourcePurchHeader_LT, ICInboxTransaction_PT);
            SalesHeader_LT.Modify();

            SourcePurchHeader_LT."BET FN Intercompany Dest Co" := CompanyName();
            SourcePurchHeader_LT."BET FN Intercompany Dest Subt" := SalesHeader_LT."Document Type".AsInteger();
            SourcePurchHeader_LT."BET FN Intercompany Dest No" := SalesHeader_LT."No.";
            SourcePurchHeader_LT.Modify();
        end;

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        if SalesLine_LT.FindSet(true) then
            repeat
                SourcePurchLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
                if not SourcePurchLine_LT.Get(Enum::"Purchase Document Type".FromInteger(SalesLine_LT."BET FN Intercompany Src Subt"), SalesLine_LT."BET FN Intercompany Source No", SalesLine_LT."BET FN Intercompany Src Ln No") then begin
                    SalesLineForDelete_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.", SalesLine_LT."Line No.");
                    SalesLineForDelete_LT.Delete(true);
                end;
            until SalesLine_LT.Next() = 0;

        SourcePurchLine_LT.Reset();
        SourcePurchLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SourcePurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SourcePurchLine_LT.SetRange("Document Type", SourcePurchHeader_LT."Document Type");
        SourcePurchLine_LT.SetRange("Document No.", SourcePurchHeader_LT."No.");
        if SourcePurchLine_LT.FindSet(true) then
            repeat
                if SourcePurchLine_LT."BET FN Intercompany Dest Co" <> '' then begin
                    SalesLine_LT.Get(SourcePurchLine_LT."BET FN Intercompany Dest Subt", SourcePurchLine_LT."BET FN Intercompany Dest No", SourcePurchLine_LT."BET FN Intercompany Dest Ln No");
                    UpdateICSalesLine(SalesLine_LT, SourcePurchLine_LT);
                end else begin
                    if SalesLine_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.", SourcePurchLine_LT."Line No.") then begin
                        SalesLineForDelete_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.", SalesLine_LT."Line No.");
                        SalesLineForDelete_LT.Delete(true);
                    end;

                    SalesLine_LT.SetHideValidationDialog(true);
                    SalesLine_LT.Init();
                    SalesLine_LT."Document Type" := SalesHeader_LT."Document Type";
                    SalesLine_LT."Document No." := SalesHeader_LT."No.";
                    SalesLine_LT."Line No." := SourcePurchLine_LT."Line No.";
                    SalesLine_LT.Insert(true);

                    SalesLine_LT.Validate(Type, SourcePurchLine_LT.Type);
                    SalesLine_LT.Validate("No.", SourcePurchLine_LT."No.");
                    SalesLine_LT.Validate("Variant Code", SourcePurchLine_LT."Variant Code");

                    // MIGRATION
                    // SalesLine_LT."Quantity Shipped" := SourcePurchLine_LT."Quantity Received";
                    // SalesLine_LT."Quantity Invoiced" := SourcePurchLine_LT."Quantity Invoiced";

                    // SalesLine_LT."Qty. Shipped (Base)" := SourcePurchLine_LT."Qty. Received (Base)";
                    // SalesLine_LT."Qty. Invoiced (Base)" := SourcePurchLine_LT."Qty. Invoiced (Base)";


                    SalesLine_LT.Validate(Quantity, SourcePurchLine_LT.Quantity);
                    SalesLine_LT.Validate("Unit Price", SourcePurchLine_LT."Direct Unit Cost");
                    SalesLine_LT.Validate("Line Discount %", SourcePurchLine_LT."Line Discount %");

                    if SalesLine_LT.Quantity <> 0 then
                        SalesLine_LT.Validate("Inv. Discount Amount", SourcePurchLine_LT."Inv. Discount Amount");

                    SalesLine_LT.Validate("Shipment Date", SourcePurchLine_LT."Expected Receipt Date");

                    SalesLine_LT."BET FN Intercompany Source Co" := ICPartner_LT."Inbox Details";
                    SalesLine_LT."BET FN Intercompany Src Subt" := SourcePurchLine_LT."Document Type".AsInteger();
                    SalesLine_LT."BET FN Intercompany Source No" := SourcePurchLine_LT."Document No.";
                    SalesLine_LT."BET FN Intercompany Src Ln No" := SourcePurchLine_LT."Line No.";
                    BETFNICDSSalesMgt.CallSetSalesLineFieldsFromSourceSalesLine(SalesHeader_LT, SalesLine_LT, SourcePurchLine_LT);
                    OnBeforeModifyCreatedSalesLine_UpdateICDocsFromSourceDoc(SalesLine_LT, SourcePurchLine_LT, ICInboxTransaction_PT);
                    SalesLine_LT.Modify();

                    SourcePurchLine_LT."BET FN Intercompany Dest Co" := CompanyName();
                    SourcePurchLine_LT."BET FN Intercompany Dest Subt" := SalesLine_LT."Document Type".AsInteger();
                    SourcePurchLine_LT."BET FN Intercompany Dest No" := SalesLine_LT."Document No.";
                    SourcePurchLine_LT."BET FN Intercompany Dest Ln No" := SalesLine_LT."Line No.";
                    SourcePurchLine_LT.Modify();

                    AtLeastOneLineCreated_L := true;
                end;

                // BEDAV USC 17.10.14...
                // SalesLine_LT.TestField("VAT %",SourcePurchLine_LT."VAT %");
                SalesLine_LT.TestField("VAT Calculation Type", SourcePurchLine_LT."VAT Calculation Type");
                if SalesLine_LT."VAT Calculation Type" <> SalesLine_LT."VAT Calculation Type"::"Reverse Charge VAT" then
                    SalesLine_LT.TestField("VAT %", SourcePurchLine_LT."VAT %");
            // ..BEDAV USC 17.10.14
            until SourcePurchLine_LT.Next() = 0;

        ReleaseSalesDocument_LC.Run(SalesHeader_LT);
    end;

    procedure SendICPurchOrder(PurchHeader_PT: Record "Purchase Header"; IsDelete_P: Boolean)
    var
        ICOutboxTransaction_LT: Record "IC Outbox Transaction";
        ICOutboxExportFunctions_LC: Codeunit "BET FN IC Outbx Expt Funcs";
    begin
        if (PurchHeader_PT."Document Type" <> PurchHeader_PT."Document Type"::Order) or
           (PurchHeader_PT."Buy-from IC Partner Code" = '')
        then
            exit;

        CheckPurchHeaderLocationCode(PurchHeader_PT);
        CheckForInbTransBeforeCreatePu(PurchHeader_PT);

        SendPurchDoc_FN(PurchHeader_PT, false, IsDelete_P, ICOutboxTransaction_LT);

        ICOutboxTransaction_LT."Line Action" := ICOutboxTransaction_LT."Line Action"::"Send to IC Partner";

        if IsDelete_P then
            ICOutboxTransaction_LT."BET FN Delete Sales Order No" := PurchHeader_PT."BET FN Intercompany Dest No";

        ICOutboxTransaction_LT.Modify();

        ICOutboxTransaction_LT.SetRecFilter();
        ICOutboxExportFunctions_LC.CallSendToInternalPartner_FN(ICOutboxTransaction_LT);  // beterna CLI 13.05.19
    end;

    procedure SendPurchDoc_FN(var PurchHeader_PT: Record "Purchase Header"; Post_P: Boolean; IsDelete_P: Boolean; var ICOutboxTransaction_PT: Record "IC Outbox Transaction")
    var
        ICPartner_LT: Record "IC Partner";
        YouCannotSendICDocumentErr: Label 'You cannot send IC document because %1 %2 has %3 %4.', Comment = '%1 %2 %3 %4';
    begin
        // beterna SKe 02.07.2019
        // Ersetzt die Verwendung von COD427 ICInboxOutboxMgt SendPurchDoc(), da FN-Funktionalität "IsDelete_P" dort nicht beachtet werden kann.
        PurchHeader_PT.TestField("Send IC Document");
        ICPartner_LT.Get(PurchHeader_PT."Buy-from IC Partner Code");
        if ICPartner_LT."Inbox Type" = ICPartner_LT."Inbox Type"::"No IC Transfer" then
            if Post_P then
                exit
            else
                Error(YouCannotSendICDocumentErr, ICPartner_LT.TableCaption(), ICPartner_LT.Code, ICPartner_LT.FieldCaption("Inbox Type"), ICPartner_LT."Inbox Type");
        ICPartner_LT.TestField(Blocked, false);
        if not Post_P and not IsDelete_P then
            Codeunit.Run(Codeunit::"Release Purchase Document", PurchHeader_PT);
        CreateOutboxPurchDocTrans_FN(PurchHeader_PT, false, Post_P, IsDelete_P, ICOutboxTransaction_PT);
    end;

    procedure CreateOutboxPurchDocTrans_FN(PurchHeader_PT: Record "Purchase Header"; Rejection_P: Boolean; Post_P: Boolean; IsDelete_P: Boolean; var ICOutboxTransaction_PT: Record "IC Outbox Transaction")
    var
        GLSetup_LT: Record "General Ledger Setup";
        Vendor_LT: Record Vendor;
        TransactionNo_L: Integer;
    begin
        // beterna SKe 02.07.2019
        // Ersetzt die Verwendung von COD427 ICInboxOutboxMgt CreateOutboxPurchDocTrans()
        GLSetup_LT.Get();
        GLSetup_LT.LockTable();
        TransactionNo_L := GLSetup_LT."Last IC Transaction No." + 1;
        GLSetup_LT."Last IC Transaction No." := TransactionNo_L;
        GLSetup_LT.Modify();
        Vendor_LT.Get(PurchHeader_PT."Buy-from Vendor No.");
        Vendor_LT.CheckBlockedVendOnDocs(Vendor_LT, false);
        ICOutboxTransaction_PT.Init();
        ICOutboxTransaction_PT."Transaction No." := TransactionNo_L;
        ICOutboxTransaction_PT."IC Partner Code" := Vendor_LT."IC Partner Code";
        ICOutboxTransaction_PT."Source Type" := ICOutboxTransaction_PT."Source Type"::"Purchase Document";
        case PurchHeader_PT."Document Type" of
            PurchHeader_PT."Document Type"::Order:
                ICOutboxTransaction_PT."Document Type" := ICOutboxTransaction_PT."Document Type"::Order;
            PurchHeader_PT."Document Type"::Invoice:
                ICOutboxTransaction_PT."Document Type" := ICOutboxTransaction_PT."Document Type"::Invoice;
            PurchHeader_PT."Document Type"::"Credit Memo":
                ICOutboxTransaction_PT."Document Type" := ICOutboxTransaction_PT."Document Type"::"Credit Memo";
            PurchHeader_PT."Document Type"::"Return Order":
                ICOutboxTransaction_PT."Document Type" := ICOutboxTransaction_PT."Document Type"::"Return Order";
        end;
        ICOutboxTransaction_PT."Document No." := PurchHeader_PT."No.";
        ICOutboxTransaction_PT."Posting Date" := PurchHeader_PT."Posting Date";
        ICOutboxTransaction_PT."Document Date" := PurchHeader_PT."Document Date";
        if Rejection_P then
            ICOutboxTransaction_PT."Transaction Source" := ICOutboxTransaction_PT."Transaction Source"::"Rejected by Current Company"
        else
            ICOutboxTransaction_PT."Transaction Source" := ICOutboxTransaction_PT."Transaction Source"::"Created by Current Company";

        ICOutboxTransaction_PT."BET FN ReOpen Sales Document" := PurchHeader_PT."BET FN Reopen Sales Document";
        PurchHeader_PT."BET FN Reopen Sales Document" := false;
        ICOutboxTransaction_PT.Insert();


        if not Post_P and not IsDelete_P then begin
            PurchHeader_PT."IC Status" := PurchHeader_PT."IC Status"::Pending;
            PurchHeader_PT.Modify();
        end;
    end;

    procedure CheckForInbTransBeforeCreatePu(PurchHeader_PT: Record "Purchase Header")
    var
        InboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICSetup: Record "IC Setup";
        WaitWhileProcessingFinishesErr: Label '%1 found in company %2. Please wait while the processing finishes.', Comment = '%1 %2';
    begin
        InboxTransaction_LT.Reset();
        InboxTransaction_LT.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");
        InboxTransaction_LT.LockTable();

        GetICPartner(PurchHeader_PT."Buy-from IC Partner Code", ICPartner_LT);
        InboxTransaction_LT.ChangeCompany(ICPartner_LT."Inbox Details");

        ICSetup.Get();
        InboxTransaction_LT.SetRange("IC Partner Code", ICSetup."IC Partner Code");

        case PurchHeader_PT."Document Type" of
            PurchHeader_PT."Document Type"::Order:
                InboxTransaction_LT.SetRange("Document Type", InboxTransaction_LT."Document Type"::Order);
            PurchHeader_PT."Document Type"::"Return Order":
                InboxTransaction_LT.SetRange("Document Type", InboxTransaction_LT."Document Type"::"Return Order");
        end;

        InboxTransaction_LT.SetFilter("Line Action", '<>%1', InboxTransaction_LT."Line Action"::Cancel);   // BEDAV FL 17.09.15

        InboxTransaction_LT.SetRange("Document No.", PurchHeader_PT."No.");
        if not InboxTransaction_LT.IsEmpty() then
            Error(WaitWhileProcessingFinishesErr, InboxTransaction_LT.TableCaption(), ICPartner_LT."Inbox Details");
    end;

    procedure GetNextInboxTransaction(var ICInboxTransaction_PT: Record "IC Inbox Transaction"): Boolean
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
    begin
        ICInboxTransaction_PT.Reset();
        ICInboxTransaction_PT.SetRange("Transaction Source", ICInboxTransaction_LT."Transaction Source"::"Created by Partner");
        ICInboxTransaction_PT.SetFilter("Line Action", '<>%1', ICInboxTransaction_LT."Line Action"::Cancel);
        ICInboxTransaction_PT.SetRange("BET FN Has Error", false);
        ICInboxTransaction_PT.SetRange("BET FN Park", false);
        if ICInboxTransaction_PT.FindFirst() then
            exit(true)
        else
            exit(false);
    end;

    procedure CallCompleteICInboxAction(ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        CompleteICInboxAction_LR: Report "Complete IC Inbox Action";
    begin
        ICInboxTransaction_PT.TestField("BET FN Park", false);
        ICInboxTransaction_LT.Reset();

        // LockSemaphore; aktuell nicht notwendig (wenn notwendig ggf. siehe NB)
        ICInboxTransaction_LT.LockTable();
        if ICInboxTransaction_LT.Find('+') then;

        ICInboxTransaction_LT.SetRange("Transaction No.", ICInboxTransaction_PT."Transaction No.");
        ICInboxTransaction_LT.SetRange("IC Partner Code", ICInboxTransaction_PT."IC Partner Code");
        ICInboxTransaction_LT.SetRange("Transaction Source", ICInboxTransaction_PT."Transaction Source");
        ICInboxTransaction_LT.SetRange("Document Type", ICInboxTransaction_PT."Document Type");
        ICInboxTransaction_LT.LockTable();
        if ICInboxTransaction_LT.Find('-') then begin
            if ICInboxTransaction_LT."Line Action" = ICInboxTransaction_LT."Line Action"::"No Action" then begin
                ICInboxTransaction_LT."Line Action" := ICInboxTransaction_LT."Line Action"::Accept;
                ICInboxTransaction_LT.Modify();
            end;

            CompleteICInboxAction_LR.SetTableView(ICInboxTransaction_LT);
            CompleteICInboxAction_LR.UseRequestPage(false);
            CompleteICInboxAction_LR.RunModal();
        end;
    end;

    procedure PurchLineCheckChange(NewPurchLine_PT: Record "Purchase Line"; ChangedFieldNo_P: Integer)
    var
        Field_LT: Record "Field";
        PurchLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        CannotChangeWasAlreadyAdvisedOrPostedErr: Label 'You cannot change %1, because the %2 was already advised or posted in company %3.', Comment = '%1 %2 %3';
        CannotChangeWasAlreadyAllocatedOrPostedErr: Label 'You cannot change %1, because the %2 was already allocated or posted in company %3.', Comment = '%1 %2 %3';
        CannotDeleteWasAlreadyAdvisedOrPostedErr: Label 'You cannot delete the %1 because it was already advised or posted in company %2.', Comment = '%1 %2';
        CannotDeleteWasAlreadyAllocatedOrPostedErr: Label 'You cannot delete the %1 because it was already allocated or posted in company %2.', Comment = '%1 %2';
        MustNotBeLessThanErr: Label 'must not be less than %1 + %2 in company %3', Comment = '%1 %2 %3';
    begin
        if (NewPurchLine_PT."Document Type" <> NewPurchLine_PT."Document Type"::Order) or
           (NewPurchLine_PT."BET FN Intercompany Dest Co" = '')
        then
            exit;

        SalesLine_LT.ChangeCompany(NewPurchLine_PT."BET FN Intercompany Dest Co");
        if not SalesLine_LT.Get(NewPurchLine_PT."BET FN Intercompany Dest Subt", NewPurchLine_PT."BET FN Intercompany Dest No",
           NewPurchLine_PT."BET FN Intercompany Dest Ln No")
        then
            exit;

        PurchLine_LT.ChangeCompany(NewPurchLine_PT."BET FN Intercompany Dest Co");
        if PurchLine_LT.Get(PurchLine_LT."Document Type"::Order, SalesLine_LT."Purchase Order No.",
           SalesLine_LT."Purch. Order Line No.")
        then begin
            PurchLine_LT.CalcFields("BET FN Advertised Quantity");

            case ChangedFieldNo_P of
                NewPurchLine_PT.FieldNo(Quantity):
                    if (NewPurchLine_PT.Quantity * (PurchLine_LT."Quantity Received" + PurchLine_LT."BET FN Advertised Quantity") < 0) or
                        (Abs(NewPurchLine_PT.Quantity) < Abs(PurchLine_LT."Quantity Received" + PurchLine_LT."BET FN Advertised Quantity"))
                    then
                        NewPurchLine_PT.FieldError(NewPurchLine_PT.Quantity, StrSubstNo(MustNotBeLessThanErr, NewPurchLine_PT.FieldCaption("Quantity Received"),
                            NewPurchLine_PT.FieldCaption("BET FN Advertised Quantity"), NewPurchLine_PT."BET FN Intercompany Dest Co"));
                0: // delete
                    if (PurchLine_LT."Quantity Received" <> 0) or (PurchLine_LT."BET FN Advertised Quantity" <> 0) then
                        Error(CannotDeleteWasAlreadyAdvisedOrPostedErr, NewPurchLine_PT.TableCaption(), NewPurchLine_PT."BET FN Intercompany Dest Co");
                else
                    if (PurchLine_LT."Quantity Received" <> 0) or (PurchLine_LT."BET FN Advertised Quantity" <> 0) then begin
                        Field_LT.Get(Database::"Purchase Line", ChangedFieldNo_P);
                        Error(CannotChangeWasAlreadyAdvisedOrPostedErr, Field_LT."Field Caption", NewPurchLine_PT.TableCaption(), NewPurchLine_PT."BET FN Intercompany Dest Co");
                    end;
            end;
        end else begin
            SalesLine_LT.CalcFields("Whse. Outstanding Qty.");

            case ChangedFieldNo_P of
                NewPurchLine_PT.FieldNo(Quantity):
                    if (NewPurchLine_PT.Quantity * (SalesLine_LT."Quantity Shipped" + SalesLine_LT."Whse. Outstanding Qty.") < 0) or
                        (Abs(NewPurchLine_PT.Quantity) < Abs(SalesLine_LT."Quantity Shipped" + SalesLine_LT."Whse. Outstanding Qty."))
                    then
                        NewPurchLine_PT.FieldError(NewPurchLine_PT.Quantity, StrSubstNo(MustNotBeLessThanErr, SalesLine_LT.FieldCaption("Quantity Shipped"),
                            SalesLine_LT.FieldCaption("Whse. Outstanding Qty."), NewPurchLine_PT."BET FN Intercompany Dest Co"));
                0: // delete
                    // BEDAV USC 06.07.15...
                    // statt: if (SalesLine_LT."Quantity Shipped" <> 0) OR (SalesLine_LT."Outst. Qty. in Warehouse" <> 0) then
                    if (SalesLine_LT."Quantity Shipped" <> SalesLine_LT."Quantity Invoiced") or
                        (SalesLine_LT."Whse. Outstanding Qty." <> 0)
                    then
                        // ...BEDAV USC 06.07.15
                        Error(CannotDeleteWasAlreadyAllocatedOrPostedErr, NewPurchLine_PT.TableCaption(), NewPurchLine_PT."BET FN Intercompany Dest Co");
                else
                    // BEDAV USC 06.07.15...
                    // statt: if (SalesLine_LT."Quantity Shipped" <> 0) OR (SalesLine_LT."Outst. Qty. in Warehouse" <> 0) then
                    if (SalesLine_LT."Quantity Shipped" <> SalesLine_LT."Quantity Invoiced") or
                        (SalesLine_LT."Whse. Outstanding Qty." <> 0)
                    then begin
                        // ...BEDAV USC 06.07.15
                        Field_LT.Get(Database::"Purchase Line", ChangedFieldNo_P);
                        Error(CannotChangeWasAlreadyAllocatedOrPostedErr, Field_LT."Field Caption", NewPurchLine_PT.TableCaption(), NewPurchLine_PT."BET FN Intercompany Dest Co");
                    end;
            end;
        end;
    end;

    procedure ClearErrors()
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ResetErrorsQst: Label 'Reset all errors?';
    begin
        if not Confirm(ResetErrorsQst) then
            exit;

        ICInboxTransaction_LT.Reset();
        ICInboxTransaction_LT.SetRange("BET FN Has Error", true);
        ICInboxTransaction_LT.ModifyAll("BET FN Error Date", 0D);
        ICInboxTransaction_LT.ModifyAll("BET FN Error Time", 0T);
        ICInboxTransaction_LT.ModifyAll("BET FN Has Error", false);
    end;

    procedure CreateSalesShpmtTrans(SalesShpmtHeader_PT: Record "Sales Shipment Header")
    var
        Customer_LT: Record Customer;
        GLSetup_LT: Record "General Ledger Setup";
        ICOutboxTransaction_LT: Record "IC Outbox Transaction";
        ICOutboxExportFunctions_LC: Codeunit "BET FN IC Outbx Expt Funcs";
        TransactionNo_L: Integer;
    begin
        if SalesShpmtHeader_PT."BET FN Intercompany Source Co" = '' then
            exit;

        GLSetup_LT.LockTable();
        GLSetup_LT.Get();

        TransactionNo_L := GLSetup_LT."Last IC Transaction No." + 1;
        GLSetup_LT."Last IC Transaction No." := TransactionNo_L;
        GLSetup_LT.Modify();

        Customer_LT.Get(SalesShpmtHeader_PT."Sell-to Customer No.");

        ICOutboxTransaction_LT.Init();
        ICOutboxTransaction_LT."Transaction No." := TransactionNo_L;
        ICOutboxTransaction_LT."IC Partner Code" := Customer_LT."IC Partner Code";
        ICOutboxTransaction_LT."Source Type" := ICOutboxTransaction_LT."Source Type"::"Sales Document";
        ICOutboxTransaction_LT."Document Type" := ICOutboxTransaction_LT."Document Type"::"BET FN Posted Shipment/Receipt"; // statt "Document Type"
        ICOutboxTransaction_LT."Document No." := SalesShpmtHeader_PT."No.";
        ICOutboxTransaction_LT."Posting Date" := SalesShpmtHeader_PT."Posting Date";
        ICOutboxTransaction_LT."Document Date" := SalesShpmtHeader_PT."Document Date";
        ICOutboxTransaction_LT."Transaction Source" := ICOutboxTransaction_LT."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction_LT."Line Action" := ICOutboxTransaction_LT."Line Action"::"Send to IC Partner";
        ICOutboxTransaction_LT.Insert();

        ICOutboxExportFunctions_LC.CallSendToInternalPartner_FN(ICOutboxTransaction_LT);  // beterna CLI 13.05.19
    end;

    procedure CreateWhseRcptFromInboxTrans(var ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        SalesShpmtHeader_LT: Record "Sales Shipment Header";
        SalesShpmtLine_LT: Record "Sales Shipment Line";
        WhseRcptHeader_LT: Record "Warehouse Receipt Header";
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
        BETFNICDSFNICMgt: Codeunit "BET FN ICDS FN IC Mgt.";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
    begin
        if BETFNICDSFNICMgt.IsICDropShippingPurchaseReceipt(ICInboxTransaction_PT) then
            exit;

        if (ICInboxTransaction_PT."BET FN Warehouse Receipt No" <> '') and WhseRcptHeader_LT.Get(ICInboxTransaction_PT."BET FN Warehouse Receipt No") then
            WhseRcptHeader_LT.Delete(true);

        GetICPartner(ICInboxTransaction_PT."IC Partner Code", ICPartner_LT);

        SalesShpmtHeader_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SalesShpmtHeader_LT.Get(ICInboxTransaction_PT."Document No.");

        if SalesShpmtHeader_LT."Order No." = '' then
            exit;

        SalesShpmtLine_LT.Reset();
        SalesShpmtLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SalesShpmtLine_LT.SetRange("Document No.", ICInboxTransaction_PT."Document No.");
        SalesShpmtLine_LT.SetRange(Type, SalesShpmtLine_LT.Type::Item);
        SalesShpmtLine_LT.SetFilter(Quantity, '<>%1', 0);
        if SalesShpmtLine_LT.Find('-') then begin
            OnBeforeCreateWarehouseReceipt(ICInboxTransaction_PT, SalesShpmtHeader_LT);

            //CreateWhseRcptHeader(SalesShpmtHeader_LT, WhseRcptHeader_LT);
            CreateWhseRcptHeaderEx(ICInboxTransaction_PT, SalesShpmtHeader_LT, WhseRcptHeader_LT);
            ICInboxTransaction_LT.Get(ICInboxTransaction_PT."Transaction No.", ICInboxTransaction_PT."IC Partner Code",
              ICInboxTransaction_PT."Transaction Source", ICInboxTransaction_PT."Document Type");
            ICInboxTransaction_LT."BET FN Warehouse Receipt No" := WhseRcptHeader_LT."No.";
            ICInboxTransaction_LT.Modify();
            repeat
                CreateWhseRcptLine(SalesShpmtLine_LT, WhseRcptHeader_LT);
            until SalesShpmtLine_LT.Next() = 0;
        end;

        ICSetup_LT.Get();
        if ICSetup_LT."Post Whse. Receipts" then begin
            WhseRcptLine_LT.Reset();
            WhseRcptLine_LT.SetRange("No.", WhseRcptHeader_LT."No.");
            if WhseRcptLine_LT.FindFirst() then begin
                Clear(BETFNWarehousePostRcptEx);
                BETFNWarehousePostRcptEx.Run(WhseRcptLine_LT);
            end;
        end;
    end;

    [Obsolete('Obsolete, use CreateWhseRcptHeaderEx instead', '22.4')]
    procedure CreateWhseRcptHeader(SalesShpmtHeader_PT: Record "Sales Shipment Header"; var WhseRcptHeader_PT: Record "Warehouse Receipt Header")
    var
        PurchHeader_LT: Record "Purchase Header";
    begin
        WhseRcptHeader_PT.Init();
        WhseRcptHeader_PT."No." := '';
        WhseRcptHeader_PT.Insert(true);

        PurchHeader_LT.Get(Enum::"Purchase Document Type".FromInteger(SalesShpmtHeader_PT."BET FN Intercompany Src Subt"), SalesShpmtHeader_PT."BET FN Intercompany Source No");
        WhseRcptHeader_PT.Validate("BET FN Vendor No", PurchHeader_LT."Buy-from Vendor No.");
        WhseRcptHeader_PT.Validate("Location Code", PurchHeader_LT."Location Code");
        WhseRcptHeader_PT."BET FN Currency Code" := PurchHeader_LT."Currency Code";
        WhseRcptHeader_PT."BET FN Crtd Frm ICInbx Transac" := true;
        WhseRcptHeader_PT."Vendor Shipment No." := SalesShpmtHeader_PT."No.";
        WhseRcptHeader_PT."BET FN Shipment No" := SalesShpmtHeader_PT."No.";
        WhseRcptHeader_PT."Posting Date" := SalesShpmtHeader_PT."Posting Date";

        OnBeforeModifyWarehouseReceiptHeader(SalesShpmtHeader_PT, WhseRcptHeader_PT);
        WhseRcptHeader_PT.Modify();
        OnAfterModifyWarehouseReceiptHeader(SalesShpmtHeader_PT, WhseRcptHeader_PT);
    end;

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
        WarehouseReceiptHeader."Vendor Shipment No." := SalesShipmentHeader."No.";
        WarehouseReceiptHeader."BET FN Shipment No" := SalesShipmentHeader."No.";
        WarehouseReceiptHeader."Posting Date" := SalesShipmentHeader."Posting Date";

        OnBeforeModifyWarehouseReceiptHeader(SalesShipmentHeader, WarehouseReceiptHeader);
        OnBeforeModifyWarehouseReceiptHeaderEx(ICInboxTransaction, SalesShipmentHeader, WarehouseReceiptHeader);
        WarehouseReceiptHeader.Modify();
        OnAfterModifyWarehouseReceiptHeader(SalesShipmentHeader, WarehouseReceiptHeader);
        OnAfterModifyWarehouseReceiptHeaderEx(ICInboxTransaction, SalesShipmentHeader, WarehouseReceiptHeader);
    end;

    procedure CreateWhseRcptLine(SalesShpmtLine_PT: Record "Sales Shipment Line"; var WhseRcptHeader_PT: Record "Warehouse Receipt Header")
    var
        PurchaseLine_LT: Record "Purchase Line";
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
        PurchasesWarehouseMgt: Codeunit "Purchases Warehouse Mgt.";
        IsHandled: Boolean;
    begin
        PurchaseLine_LT.Get(Enum::"Purchase Document Type".FromInteger(SalesShpmtLine_PT."BET FN Intercompany Src Subt"), SalesShpmtLine_PT."BET FN Intercompany Source No", SalesShpmtLine_PT."BET FN Intercompany Src Ln No");
        PurchasesWarehouseMgt.PurchLine2ReceiptLine(WhseRcptHeader_PT, PurchaseLine_LT);

        WhseRcptLine_LT.Reset();
        WhseRcptLine_LT.SetRange("No.", WhseRcptHeader_PT."No.");
        WhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
        WhseRcptLine_LT.SetRange("Source Subtype", PurchaseLine_LT."Document Type");
        WhseRcptLine_LT.SetRange("Source No.", PurchaseLine_LT."Document No.");
        WhseRcptLine_LT.SetRange("Source Line No.", PurchaseLine_LT."Line No.");
        WhseRcptLine_LT.FindSet(true);

        IsHandled := false;
        OnBeforeSetAllowanceOvership(SalesShpmtLine_PT, WhseRcptHeader_PT, IsHandled);

        if not IsHandled then begin
            // beterna CLI 09.08.19...
            // WhseRcptLine_LT.AllowingOverShip_FN(true);
            WhseRcptHeader_PT."BET FN Allowance Overship" := true;
            WhseRcptHeader_PT.Modify();
            // ...beterna CLI 09.08.19
        end;

        WhseRcptLine_LT.Validate(Quantity, WhseRcptLine_LT."Qty. Received" + SalesShpmtLine_PT.Quantity);
        WhseRcptLine_LT.Validate("Qty. to Receive", SalesShpmtLine_PT.Quantity);
        WhseRcptLine_LT."BET FN Shipment No" := SalesShpmtLine_PT."Document No.";
        WhseRcptLine_LT."BET FN Shipment Line No" := SalesShpmtLine_PT."Line No.";

        OnBeforeModifyWarehouseReceiptLine(SalesShpmtLine_PT, WhseRcptLine_LT);
        WhseRcptLine_LT.Modify();
        OnAfterModifyWarehouseReceiptLine(SalesShpmtLine_PT, WhseRcptLine_LT);
    end;

    procedure ReopenOrTestPurchHeader(var PurchHeader_PT: Record "Purchase Header"; var PurchHeaderWasReopened_P: Boolean; PurchOrderNo_P: Code[20])
    var
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
    begin
        if not PurchHeaderWasReopened_P then begin
            PurchHeader_PT.Get(PurchHeader_PT."Document Type"::Order, PurchOrderNo_P);
            if PurchHeader_PT.Status = PurchHeader_PT.Status::Released then
                ReleasePurchaseDocument_LC.Reopen(PurchHeader_PT);
            PurchHeaderWasReopened_P := true;
        end else
            PurchHeader_PT.TestField("No.", PurchOrderNo_P);
    end;

    procedure UpdateICSalesLine(var SalesLine_PT: Record "Sales Line"; SourcePurchLine_PT: Record "Purchase Line")
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
        ModifySalesLine_L: Boolean;
    begin
        if SalesLine_PT."No." <> SourcePurchLine_PT."No." then begin
            SalesLine_PT.Validate("No.", SourcePurchLine_PT."No.");

            if SalesLine_PT."Variant Code" = SourcePurchLine_PT."Variant Code" then
                SalesLine_PT.Validate("Variant Code", SourcePurchLine_PT."Variant Code");

            ModifySalesLine_L := true;
        end;

        if SalesLine_PT."Variant Code" <> SourcePurchLine_PT."Variant Code" then begin
            SalesLine_PT.Validate("Variant Code", SourcePurchLine_PT."Variant Code");
            ModifySalesLine_L := true;
        end;

        if SalesLine_PT.Quantity <> SourcePurchLine_PT.Quantity then begin
            SalesLine_PT.Validate(Quantity, SourcePurchLine_PT.Quantity);

            SalesLine_PT."BET FN Canceled" := SourcePurchLine_PT."BET FN Canceled";
            SalesLine_PT."BET FN Cancel Date" := SourcePurchLine_PT."BET FN Cancel Date";
            SalesLine_PT."BET FN Canceled Quantity" := SourcePurchLine_PT."BET FN Canceled Quantity";
            SalesLine_PT."BET FN Cancel Reason Code" := SourcePurchLine_PT."BET FN Cancel Reason Code";

            ModifySalesLine_L := true;
        end;

        if SalesLine_PT."Unit Price" <> SourcePurchLine_PT."Direct Unit Cost" then begin
            SalesLine_PT.Validate("Unit Price", SourcePurchLine_PT."Direct Unit Cost");
            ModifySalesLine_L := true;
        end;

        if SalesLine_PT."Line Discount %" <> SourcePurchLine_PT."Line Discount %" then begin
            SalesLine_PT.Validate("Line Discount %", SourcePurchLine_PT."Line Discount %");
            ModifySalesLine_L := true;
        end;

        if SalesLine_PT."Inv. Discount Amount" <> SourcePurchLine_PT."Inv. Discount Amount" then begin
            SalesLine_PT.Validate("Inv. Discount Amount", SourcePurchLine_PT."Inv. Discount Amount");
            ModifySalesLine_L := true;
        end;

        if SalesLine_PT."Shipment Date" <> SourcePurchLine_PT."Expected Receipt Date" then begin
            SalesLine_PT.Validate("Shipment Date", SourcePurchLine_PT."Expected Receipt Date");
            ModifySalesLine_L := true;
        end;

        BETFNICDSSalesMgt.UpdateSetSalesLineFieldsFromSourceSalesLine(SalesLine_PT, SourcePurchLine_PT, ModifySalesLine_L);

        if ModifySalesLine_L then
            SalesLine_PT.Modify();
    end;

    procedure CreateSalesInvoiceTrans(SalesInvoiceHeader_PT: Record "Sales Invoice Header")
    var
        Customer_LT: Record Customer;
        GLSetup_LT: Record "General Ledger Setup";
        ICOutboxTransaction_LT: Record "IC Outbox Transaction";
        ICOutboxExportFunctions_LC: Codeunit "BET FN IC Outbx Expt Funcs";
        TransactionNo_L: Integer;
    begin
        if SalesInvoiceHeader_PT."BET FN Intercompany Source Co" = '' then
            exit;

        GLSetup_LT.LockTable();
        GLSetup_LT.Get();

        TransactionNo_L := GLSetup_LT."Last IC Transaction No." + 1;
        GLSetup_LT."Last IC Transaction No." := TransactionNo_L;
        GLSetup_LT.Modify();

        Customer_LT.Get(SalesInvoiceHeader_PT."Sell-to Customer No.");

        ICOutboxTransaction_LT.Init();
        ICOutboxTransaction_LT."Transaction No." := TransactionNo_L;
        ICOutboxTransaction_LT."IC Partner Code" := Customer_LT."IC Partner Code";
        ICOutboxTransaction_LT."Source Type" := ICOutboxTransaction_LT."Source Type"::"Sales Document";
        ICOutboxTransaction_LT."Document Type" := ICOutboxTransaction_LT."Document Type"::Invoice;
        ICOutboxTransaction_LT."Document No." := SalesInvoiceHeader_PT."No.";
        ICOutboxTransaction_LT."Posting Date" := SalesInvoiceHeader_PT."Posting Date";
        ICOutboxTransaction_LT."Document Date" := SalesInvoiceHeader_PT."Document Date";
        ICOutboxTransaction_LT."Transaction Source" := ICOutboxTransaction_LT."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction_LT."Line Action" := ICOutboxTransaction_LT."Line Action"::"Send to IC Partner";

        ICOutboxTransaction_LT."BET FN Park" := not CheckIfAllICShpmtsPosted(SalesInvoiceHeader_PT, '', '');
        ICOutboxTransaction_LT.Insert();

        SetICTransactionNoInItemCharge(1, 2, SalesInvoiceHeader_PT."Pre-Assigned No.", ICOutboxTransaction_LT."Transaction No."); // BEDAV THK 28.02.17
        ICOutboxExportFunctions_LC.CallSendToInternalPartner_FN(ICOutboxTransaction_LT);  // beterna CLI 13.05.19
    end;

    procedure CreatePurchInvFromInboxTrans(ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
        GLEntry_LT: Record "G/L Entry";
        DestGLSetup_LT: Record "General Ledger Setup";
        GLSetup_LT: Record "General Ledger Setup";
        ICPartner_LT: Record "IC Partner";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        TempSalesInvoiceLine_LTT: Record "Sales Invoice Line" temporary;
        SalesShpmtLine_LT: Record "Sales Shipment Line";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        ICInboxOutboxMgt_LC: Codeunit ICInboxOutboxMgt;
        PurchGetReceipt_LC: Codeunit "Purch.-Get Receipt";
        AtLeastOneLineCreated_L: Boolean;
        NextLineNo_L: Integer;
    begin
        GetICPartner(ICInboxTransaction_PT."IC Partner Code", ICPartner_LT);
        SalesInvoiceHeader_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SalesInvoiceHeader_LT.Get(ICInboxTransaction_PT."Document No.");

        DestGLSetup_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        DestGLSetup_LT.Get();

        GLSetup_LT.Get();

        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SalesInvoiceLine_LT.SetRange("Document No.", SalesInvoiceHeader_LT."No.");
        if not SalesInvoiceLine_LT.IsEmpty() then begin
            PurchHeader_LT.Init();
            PurchHeader_LT."Document Type" := PurchHeader_LT."Document Type"::Invoice;
            PurchHeader_LT."No." := '';
            PurchHeader_LT.Insert(true);

            if PurchHeader_LT."Posting Date" <> SalesInvoiceHeader_LT."Posting Date" then
                PurchHeader_LT.Validate("Posting Date", SalesInvoiceHeader_LT."Posting Date");

            if PurchHeader_LT."Document Date" <> SalesInvoiceHeader_LT."Document Date" then
                PurchHeader_LT.Validate("Document Date", SalesInvoiceHeader_LT."Document Date");

            PurchHeader_LT.Validate("Buy-from Vendor No.", ICPartner_LT."Vendor No.");

            if (SalesInvoiceHeader_LT."Currency Code" = '') then begin
                if (DestGLSetup_LT."LCY Code" <> GLSetup_LT."LCY Code") then
                    PurchHeader_LT.Validate("Currency Code", DestGLSetup_LT."LCY Code")
                else
                    PurchHeader_LT.Validate("Currency Code", '');
            end else
                if SalesInvoiceHeader_LT."Currency Code" <> GLSetup_LT."LCY Code" then
                    PurchHeader_LT.Validate("Currency Code", SalesInvoiceHeader_LT."Currency Code")
                else
                    PurchHeader_LT.Validate("Currency Code", '');

            PurchHeader_LT."BET FN Order Season" := SalesInvoiceHeader_LT."BET FN Order Season";

            PurchHeader_LT."Vendor Invoice No." := SalesInvoiceHeader_LT."No.";
            PurchHeader_LT."BET FN Crtd Frm ICInbx Transac" := true;

            GLEntry_LT.Reset();
            GLEntry_LT.SetCurrentKey("Document No.", "Posting Date");
            GLEntry_LT.ChangeCompany(ICPartner_LT."Inbox Details");
            GLEntry_LT.SetRange("Posting Date", SalesInvoiceHeader_LT."Posting Date");
            GLEntry_LT.SetRange("Document Type", GLEntry_LT."Document Type"::Invoice);
            GLEntry_LT.SetRange("Document No.", SalesInvoiceHeader_LT."No.");
            GLEntry_LT.FindFirst();

            PurchHeader_LT."BET FN Intercompany Transac No" := GLEntry_LT."Transaction No.";
            PurchHeader_LT.Modify();
        end;

        SalesInvoiceLine_LT.SetFilter("Shipment No.", '<>%1', '');
        SalesInvoiceLine_LT.SetFilter("Shipment Line No.", '<>%1', 0);
        if SalesInvoiceLine_LT.Find('-') then begin
            AtLeastOneLineCreated_L := true;

            repeat
                SalesShpmtLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
                ;
                SalesShpmtLine_LT.Get(SalesInvoiceLine_LT."Shipment No.", SalesInvoiceLine_LT."Shipment Line No.");

                PurchRcptLine_LT.Reset();
                PurchRcptLine_LT.SetRange("BET FN Shipment No", SalesShpmtLine_LT."Document No.");
                PurchRcptLine_LT.SetRange("BET FN Shipment Line No", SalesShpmtLine_LT."Line No.");

                Clear(PurchGetReceipt_LC);
                PurchGetReceipt_LC.SetPurchHeader(PurchHeader_LT);

                // PurchGetReceipt_LC.SetIsCalledBySingleLine_FN(true);

                PurchGetReceipt_LC.CreateInvLines(PurchRcptLine_LT);
                // PurchGetReceipt_LC.GetSinglePurchLine_FN(PurchLine_LT);
                PurchLine_LT.Reset();
                PurchLine_LT.SetCurrentKey("Receipt No.", "Receipt Line No.", "Document Type");
                PurchLine_LT.SetRange("Receipt No.", PurchRcptLine_LT."Document No.");
                PurchLine_LT.SetRange("Receipt Line No.", PurchRcptLine_LT."Line No.");
                PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
                PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
                PurchLine_LT.FindLast();

                if PurchLine_LT."Document No." <> '' then begin
                    if PurchLine_LT.Quantity <> SalesInvoiceLine_LT.Quantity then
                        PurchLine_LT.Validate(Quantity, SalesInvoiceLine_LT.Quantity);

                    if PurchLine_LT."Direct Unit Cost" <> SalesInvoiceLine_LT."Unit Price" then
                        PurchLine_LT.Validate("Direct Unit Cost", SalesInvoiceLine_LT."Unit Price");

                    if PurchLine_LT."Line Discount %" <> SalesInvoiceLine_LT."Line Discount %" then
                        PurchLine_LT.Validate("Line Discount %", SalesInvoiceLine_LT."Line Discount %");

                    if PurchLine_LT."Inv. Discount Amount" <> SalesInvoiceLine_LT."Inv. Discount Amount" then
                        PurchLine_LT.Validate("Inv. Discount Amount", SalesInvoiceLine_LT."Inv. Discount Amount");

                    PurchLine_LT."BET FN Posted Sales Doc No" := SalesInvoiceLine_LT."Document No.";
                    PurchLine_LT."BET FN Posted Sales Doc Ln No" := SalesInvoiceLine_LT."Line No.";
                    PurchLine_LT.Modify();

                    // BEDAV USC 17.10.14...
                    // PurchLine_LT.TestField("VAT %",SalesInvoiceLine_LT."VAT %");
                    PurchLine_LT.TestField("VAT Calculation Type", SalesInvoiceLine_LT."VAT Calculation Type");
                    if PurchLine_LT."VAT Calculation Type" <> PurchLine_LT."VAT Calculation Type"::"Reverse Charge VAT" then
                        PurchLine_LT.TestField("VAT %", SalesInvoiceLine_LT."VAT %");
                    // ...BEDAV USC 17.10.14
                end else begin
                    TempSalesInvoiceLine_LTT.Init();
                    TempSalesInvoiceLine_LTT.TransferFields(SalesInvoiceLine_LT);
                    TempSalesInvoiceLine_LTT.Insert();
                end;
            until SalesInvoiceLine_LT.Next() = 0;
        end;

        SalesInvoiceLine_LT.SetRange("Shipment No.", '');
        SalesInvoiceLine_LT.SetRange("Shipment Line No.", 0);
        // BEDAV THK 28.02.17...
        SalesInvoiceLine_LT.SetFilter(Type, '%1|%2|%3', SalesInvoiceLine_LT.Type::"G/L Account", SalesInvoiceLine_LT.Type::Item, SalesInvoiceLine_LT.Type::"Charge (Item)");
        //statt:
        //SalesInvoiceLine_LT.SetFilter(Type,'%1|%2',SalesInvoiceLine_LT.Type::"G/L Account",SalesInvoiceLine_LT.Type::Item);
        // ...BEDAV THK 28.02.17
        SalesInvoiceLine_LT.SetFilter("No.", '<>%1', '');
        if SalesInvoiceLine_LT.Find('-') then
            repeat
                TempSalesInvoiceLine_LTT.Init();
                TempSalesInvoiceLine_LTT.TransferFields(SalesInvoiceLine_LT);
                TempSalesInvoiceLine_LTT.Insert();
            until SalesInvoiceLine_LT.Next() = 0;

        TempSalesInvoiceLine_LTT.Reset();
        if TempSalesInvoiceLine_LTT.Find('-') then begin
            AtLeastOneLineCreated_L := true;

            PurchLine_LT.Reset();
            PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
            PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
            if PurchLine_LT.FindLast() then
                NextLineNo_L := PurchLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            repeat
                PurchLine_LT.Init();
                PurchLine_LT."Document Type" := PurchHeader_LT."Document Type";
                PurchLine_LT."Document No." := PurchHeader_LT."No.";
                PurchLine_LT."Line No." := NextLineNo_L;

                NextLineNo_L := NextLineNo_L + 10000;

                PurchLine_LT.Insert(true);
                PurchLine_LT.Validate(Type, TempSalesInvoiceLine_LTT.Type);

                case PurchLine_LT.Type of
                    PurchLine_LT.Type::"G/L Account":
                        // beterna CLI 08.07.2019...#1322
                        // statt: PurchLine_LT.Validate("No.", ICInboxOutboxMgt_LC.TranslateICGLAccount(TempSalesInvoiceLine_LTT."No."));
                        if (TempSalesInvoiceLine_LTT."IC Partner Ref. Type" = TempSalesInvoiceLine_LTT."IC Partner Ref. Type"::"G/L Account") and
                            (TempSalesInvoiceLine_LTT."IC Partner Reference" <> '')
                        then
                            PurchLine_LT.Validate("No.", ICInboxOutboxMgt_LC.TranslateICGLAccount(TempSalesInvoiceLine_LTT."IC Partner Reference"))
                        else
                            PurchLine_LT.Validate("No.", ICInboxOutboxMgt_LC.TranslateICGLAccount(TempSalesInvoiceLine_LTT."No."));
                    // ...beterna CLI 08.07.2019
                    PurchLine_LT.Type::Item,
                  PurchLine_LT.Type::"Charge (Item)": // BEDAV THK 28.02.17
                        PurchLine_LT.Validate("No.", TempSalesInvoiceLine_LTT."No.");
                end;

                if TempSalesInvoiceLine_LTT."Variant Code" <> '' then
                    PurchLine_LT.Validate("Variant Code", TempSalesInvoiceLine_LTT."Variant Code");

                PurchLine_LT.Validate(Quantity, TempSalesInvoiceLine_LTT.Quantity);
                PurchLine_LT.Validate("Direct Unit Cost", TempSalesInvoiceLine_LTT."Unit Price");
                PurchLine_LT.Validate("Line Discount %", TempSalesInvoiceLine_LTT."Line Discount %");
                PurchLine_LT.Validate("Inv. Discount Amount", TempSalesInvoiceLine_LTT."Inv. Discount Amount");

                PurchLine_LT."BET FN Posted Sales Doc No" := TempSalesInvoiceLine_LTT."Document No.";
                PurchLine_LT."BET FN Posted Sales Doc Ln No" := TempSalesInvoiceLine_LTT."Line No.";
                if TempSalesInvoiceLine_LTT."Shortcut Dimension 1 Code" <> '' then
                    PurchLine_LT.Validate("Shortcut Dimension 1 Code", TempSalesInvoiceLine_LTT."Shortcut Dimension 1 Code");

                PurchLine_LT.Modify();

                // BEDAV USC 17.10.14...
                // PurchLine_LT.TestField("VAT %",TempSalesInvoiceLine_LTT."VAT %");
                PurchLine_LT.TestField("VAT Calculation Type", TempSalesInvoiceLine_LTT."VAT Calculation Type");
                if PurchLine_LT."VAT Calculation Type" <> PurchLine_LT."VAT Calculation Type"::"Reverse Charge VAT" then
                    PurchLine_LT.TestField("VAT %", TempSalesInvoiceLine_LTT."VAT %");
            // ...BEDAV USC 17.10.14
            until TempSalesInvoiceLine_LTT.Next() = 0;
        end;

        SalesInvoiceLine_LT.SetRange(Type, SalesInvoiceLine_LT.Type::" ");
        SalesInvoiceLine_LT.SetRange("No.");
        if SalesInvoiceLine_LT.Find('-') then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
            PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
            if PurchLine_LT.FindLast() then
                NextLineNo_L := PurchLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            repeat
                PurchLine_LT.Init();
                PurchLine_LT."Document Type" := PurchHeader_LT."Document Type";
                PurchLine_LT."Document No." := PurchHeader_LT."No.";
                PurchLine_LT."Line No." := NextLineNo_L;

                NextLineNo_L := NextLineNo_L + 10000;

                PurchLine_LT.Insert(true);
                PurchLine_LT.Validate(Type, PurchLine_LT.Type::" ");
                PurchLine_LT.Validate("No.", SalesInvoiceLine_LT."No.");
                PurchLine_LT.Description := SalesInvoiceLine_LT.Description;
                PurchLine_LT.Modify();
            until SalesInvoiceLine_LT.Next() = 0;
        end;

        // BEDAV THK 28.02.17...
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::"Charge (Item)");
        if PurchLine_LT.FindSet() then
            repeat
                CreateItemChargeAssPurch(ICInboxTransaction_PT, PurchLine_LT);
            until PurchLine_LT.Next() = 0;
        // ...BEDAV THK 28.02.17

        if AtLeastOneLineCreated_L then begin
            ICSetup_LT.Get();
            if ICSetup_LT."Post Purchase Invoice" then begin
                Clear(BETFNPurchasePostingFuncs);
                BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchHeader_LT);
            end;
        end;
    end;

    procedure UpdateICSalesHeader(var SalesHeader_PT: Record "Sales Header"; SourcePurchHeader_PT: Record "Purchase Header"; InboxDetails_P: Text[250])
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
        ModifySalesHeader_L: Boolean;
    begin
        if SalesHeader_PT."Shipment Date" <> SourcePurchHeader_PT."Expected Receipt Date" then begin
            SalesHeader_PT.Validate("Shipment Date", SourcePurchHeader_PT."Expected Receipt Date");

            ModifySalesHeader_L := true;
        end;
        BETFNICDSSalesMgt.SetSalesHeaderFieldsFromSourceSalesHeader(SalesHeader_PT, SourcePurchHeader_PT, ModifySalesHeader_L);
        UpdateICSalesHeader_OnBeforeModifySalesHeader(SalesHeader_PT, SourcePurchHeader_PT, InboxDetails_P, ModifySalesHeader_L);

        if ModifySalesHeader_L then
            SalesHeader_PT.Modify();
    end;

    procedure CreateReturnShpmtTrans(ReturnShpmtHeader_PT: Record "Return Shipment Header")
    var
        GLSetup_LT: Record "General Ledger Setup";
        ICOutboxTransaction_LT: Record "IC Outbox Transaction";
        Vendor_LT: Record Vendor;
        ICOutboxExportFunctions_LC: Codeunit "BET FN IC Outbx Expt Funcs";
        TransactionNo_L: Integer;
    begin
        if (ReturnShpmtHeader_PT."BET FN Buying Frm IC Ptnr Code" = '') or ReturnShpmtHeader_PT."BET FN IC Drop Shipping" then
            exit;

        CheckRetShpHeaderLocationCode(ReturnShpmtHeader_PT);

        GLSetup_LT.LockTable();
        GLSetup_LT.Get();

        TransactionNo_L := GLSetup_LT."Last IC Transaction No." + 1;
        GLSetup_LT."Last IC Transaction No." := TransactionNo_L;
        GLSetup_LT.Modify();

        Vendor_LT.Get(ReturnShpmtHeader_PT."Buy-from Vendor No.");

        ICOutboxTransaction_LT.Init();
        ICOutboxTransaction_LT."Transaction No." := TransactionNo_L;
        ICOutboxTransaction_LT."IC Partner Code" := Vendor_LT."IC Partner Code";
        ICOutboxTransaction_LT."Source Type" := ICOutboxTransaction_LT."Source Type"::"Purchase Document";
        ICOutboxTransaction_LT."Document Type" := ICOutboxTransaction_LT."Document Type"::"BET FN Posted Return Shpt/Rcpt"; // statt "Document Type"
        ICOutboxTransaction_LT."Document No." := ReturnShpmtHeader_PT."No.";
        ICOutboxTransaction_LT."Posting Date" := ReturnShpmtHeader_PT."Posting Date";
        ICOutboxTransaction_LT."Document Date" := ReturnShpmtHeader_PT."Document Date";
        ICOutboxTransaction_LT."Transaction Source" := ICOutboxTransaction_LT."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction_LT."Line Action" := ICOutboxTransaction_LT."Line Action"::"Send to IC Partner";
        ICOutboxTransaction_LT.Insert();

        ICOutboxExportFunctions_LC.CallSendToInternalPartner_FN(ICOutboxTransaction_LT);  // beterna CLI 13.05.19
    end;

    procedure CreateRetOrderFromInboxTrans(ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        GLSetup_LT: Record "General Ledger Setup";
        SourceGLSetup_LT: Record "General Ledger Setup";
        ICPartner_LT: Record "IC Partner";
        PurchLine_LT: Record "Purchase Line";
        ReturnShpmtHeader_LT: Record "Return Shipment Header";
        ReturnShpmtLine_LT: Record "Return Shipment Line";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        NextLineNo_L: Integer;
    begin
        GetICPartner(ICInboxTransaction_PT."IC Partner Code", ICPartner_LT);
        ReturnShpmtHeader_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        ReturnShpmtHeader_LT.Get(ICInboxTransaction_PT."Document No.");

        SourceGLSetup_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SourceGLSetup_LT.Get();

        GLSetup_LT.Get();

        ReturnShpmtLine_LT.Reset();
        ReturnShpmtLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        ReturnShpmtLine_LT.SetRange("Document No.", ReturnShpmtHeader_LT."No.");
        ReturnShpmtLine_LT.SetFilter(Quantity, '<>%1', 0);
        if ReturnShpmtLine_LT.Find('-') then begin
            SalesHeader_LT.Init();
            SalesHeader_LT."Document Type" := SalesHeader_LT."Document Type"::"Return Order";
            SalesHeader_LT."No." := '';
            SalesHeader_LT.Insert(true);

            if SalesHeader_LT."Posting Date" <> ReturnShpmtHeader_LT."Posting Date" then
                SalesHeader_LT.Validate("Posting Date", ReturnShpmtHeader_LT."Posting Date");

            if SalesHeader_LT."Document Date" <> ReturnShpmtHeader_LT."Document Date" then
                SalesHeader_LT.Validate("Document Date", ReturnShpmtHeader_LT."Document Date");

            SalesHeader_LT.Validate("Shipment Date", ReturnShpmtHeader_LT."Posting Date");
            SalesHeader_LT.Validate("Sell-to Customer No.", ICPartner_LT."Customer No.");
            SalesHeader_LT.Validate("Bill-to Customer No.", ICPartner_LT."Customer No.");

            if (ReturnShpmtHeader_LT."Currency Code" = '') then begin
                if (SourceGLSetup_LT."LCY Code" <> GLSetup_LT."LCY Code") then
                    SalesHeader_LT.Validate("Currency Code", SourceGLSetup_LT."LCY Code")
                else
                    SalesHeader_LT.Validate("Currency Code", '');
            end else
                if ReturnShpmtHeader_LT."Currency Code" <> GLSetup_LT."LCY Code" then
                    SalesHeader_LT.Validate("Currency Code", ReturnShpmtHeader_LT."Currency Code")
                else
                    SalesHeader_LT.Validate("Currency Code", '');

            SalesHeader_LT."BET FN Intercompany Source Co" := ICPartner_LT."Inbox Details";
            SalesHeader_LT."BET FN Intercompany Src Subt" := 0;
            SalesHeader_LT."BET FN Intercompany Source No" := ReturnShpmtHeader_LT."No.";
            OnBeforeModifyCreatedSalesHeader_CreateRetOrderFromInboxTrans(SalesHeader_LT, ReturnShpmtHeader_LT, ICInboxTransaction_PT);
            SalesHeader_LT.Modify();

            NextLineNo_L := 10000;
            repeat
                SalesLine_LT.Init();
                SalesLine_LT."Document Type" := SalesHeader_LT."Document Type";
                SalesLine_LT."Document No." := SalesHeader_LT."No.";
                SalesLine_LT."Line No." := NextLineNo_L;
                SalesLine_LT.Insert(true);

                NextLineNo_L := NextLineNo_L + 10000;

                SalesLine_LT.Validate(Type, ReturnShpmtLine_LT.Type);
                SalesLine_LT.Validate("No.", ReturnShpmtLine_LT."No.");
                SalesLine_LT.Validate("Variant Code", ReturnShpmtLine_LT."Variant Code");
                SalesLine_LT.Validate(Quantity, ReturnShpmtLine_LT.Quantity);

                SalesLine_LT.Validate("Unit Price", ReturnShpmtLine_LT."Direct Unit Cost");
                SalesLine_LT.Validate("Line Discount %", ReturnShpmtLine_LT."Line Discount %");

                PurchLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
                PurchLine_LT.Get(PurchLine_LT."Document Type"::"Return Order", ReturnShpmtLine_LT."Return Order No.",
                  ReturnShpmtLine_LT."Return Order Line No.");

                SalesLine_LT.Validate("Return Qty. to Receive", ReturnShpmtLine_LT.Quantity);
                SalesLine_LT."Return Reason Code" := ReturnShpmtLine_LT."Return Reason Code";
                SalesLine_LT."BET FN Intercompany Source Co" := ICPartner_LT."Inbox Details";
                SalesLine_LT."BET FN Intercompany Src Subt" := 0;
                SalesLine_LT."BET FN Intercompany Source No" := ReturnShpmtLine_LT."Document No.";
                SalesLine_LT."BET FN Intercompany Src Ln No" := ReturnShpmtLine_LT."Line No.";

                OnBeforeModifyCreatedSalesLine_CreateRetOrderFromInboxTrans(SalesLine_LT, ReturnShpmtLine_LT, ICInboxTransaction_PT);

                SalesLine_LT.Modify();
            until ReturnShpmtLine_LT.Next() = 0;

            SalesHeader_LT.Receive := true;
            SalesHeader_LT.Invoice := false;
            Clear(BETFNSalesPostingFunctions);
            BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader_LT);

            OnAfterPostSalesReturnOrder(SalesHeader_LT);
        end;
    end;

    procedure CreateCanceledReturnRcptTrans(ReturnRcptHeader_PT: Record "Return Receipt Header")
    var
        Customer_LT: Record Customer;
        GLSetup_LT: Record "General Ledger Setup";
        ICOutboxTransaction_LT: Record "IC Outbox Transaction";
        ICOutboxExportFunctions_LC: Codeunit "BET FN IC Outbx Expt Funcs";
        TransactionNo_L: Integer;
    begin
        if ReturnRcptHeader_PT."BET FN Intercompany Source Co" = '' then
            exit;

        GLSetup_LT.LockTable();
        GLSetup_LT.Get();

        TransactionNo_L := GLSetup_LT."Last IC Transaction No." + 1;
        GLSetup_LT."Last IC Transaction No." := TransactionNo_L;
        GLSetup_LT.Modify();

        Customer_LT.Get(ReturnRcptHeader_PT."Sell-to Customer No.");

        ICOutboxTransaction_LT.Init();
        ICOutboxTransaction_LT."Transaction No." := TransactionNo_L;
        ICOutboxTransaction_LT."IC Partner Code" := Customer_LT."IC Partner Code";
        ICOutboxTransaction_LT."Source Type" := ICOutboxTransaction_LT."Source Type"::"Sales Document";
        ICOutboxTransaction_LT."Document Type" := ICOutboxTransaction_LT."Document Type"::"BET FN Posted Return Shpt/Rcpt"; // statt "Document Type" - eigene FN-Typen
        ICOutboxTransaction_LT."Document No." := ReturnRcptHeader_PT."No.";
        ICOutboxTransaction_LT."Posting Date" := ReturnRcptHeader_PT."Posting Date";
        ICOutboxTransaction_LT."Document Date" := ReturnRcptHeader_PT."Document Date";
        ICOutboxTransaction_LT."Transaction Source" := ICOutboxTransaction_LT."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction_LT."Line Action" := ICOutboxTransaction_LT."Line Action"::"Send to IC Partner";
        ICOutboxTransaction_LT."BET FN Undo Return Shipment No" := ReturnRcptHeader_PT."BET FN Intercompany Source No";
        ICOutboxTransaction_LT.Insert();

        ICOutboxExportFunctions_LC.CallSendToInternalPartner_FN(ICOutboxTransaction_LT);  // beterna CLI 13.05.19
    end;

    procedure UndoRetShpmtFromInboxTrans(ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        ReturnShpmtLine_LT: Record "Return Shipment Line";
        UndoReturnShpmtLine_LC: Codeunit "Undo Return Shipment Line";
    begin
        ReturnShpmtLine_LT.Reset();
        ReturnShpmtLine_LT.SetRange("Document No.", ICInboxTransaction_PT."BET FN Undo Return Shipment No");
        UndoReturnShpmtLine_LC.SetHideDialog(true);
        UndoReturnShpmtLine_LC.Run(ReturnShpmtLine_LT);
    end;

    procedure CreateSalesCrMemoTrans(SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header")
    var
        Customer_LT: Record Customer;
        GLSetup_LT: Record "General Ledger Setup";
        ICOutboxTransaction_LT: Record "IC Outbox Transaction";
        ICOutboxExportFunctions_LC: Codeunit "BET FN IC Outbx Expt Funcs";
        TransactionNo_L: Integer;
    begin
        if SalesCrMemoHeader_PT."BET FN Intercompany Source Co" = '' then
            exit;

        GLSetup_LT.LockTable();
        GLSetup_LT.Get();

        TransactionNo_L := GLSetup_LT."Last IC Transaction No." + 1;
        GLSetup_LT."Last IC Transaction No." := TransactionNo_L;
        GLSetup_LT.Modify();

        Customer_LT.Get(SalesCrMemoHeader_PT."Sell-to Customer No.");

        ICOutboxTransaction_LT.Init();
        ICOutboxTransaction_LT."Transaction No." := TransactionNo_L;
        ICOutboxTransaction_LT."IC Partner Code" := Customer_LT."IC Partner Code";
        ICOutboxTransaction_LT."Source Type" := ICOutboxTransaction_LT."Source Type"::"Sales Document";
        ICOutboxTransaction_LT."Document Type" := ICOutboxTransaction_LT."Document Type"::"Credit Memo";
        ICOutboxTransaction_LT."Document No." := SalesCrMemoHeader_PT."No.";
        ICOutboxTransaction_LT."Posting Date" := SalesCrMemoHeader_PT."Posting Date";
        ICOutboxTransaction_LT."Document Date" := SalesCrMemoHeader_PT."Document Date";
        ICOutboxTransaction_LT."Transaction Source" := ICOutboxTransaction_LT."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction_LT."Line Action" := ICOutboxTransaction_LT."Line Action"::"Send to IC Partner";
        ICOutboxTransaction_LT.Insert();

        SetICTransactionNoInItemCharge(1, 3, SalesCrMemoHeader_PT."Pre-Assigned No.", ICOutboxTransaction_LT."Transaction No."); // BEDAV THK 28.02.17
        ICOutboxExportFunctions_LC.CallSendToInternalPartner_FN(ICOutboxTransaction_LT);  // beterna CLI 13.05.19
    end;

    procedure CreatePurchCrMemFromInboxTrans(ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
        GLEntry_LT: Record "G/L Entry";
        DestGLSetup_LT: Record "General Ledger Setup";
        GLSetup_LT: Record "General Ledger Setup";
        ICPartner_LT: Record "IC Partner";
        PurchHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        TempSalesCrMemoLine_LTT: Record "Sales Cr.Memo Line" temporary;
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        ICInboxOutboxMgt_LC: Codeunit ICInboxOutboxMgt;
        PurchGetReturnShipments_LC: Codeunit "Purch.-Get Return Shipments";
        AtLeastOneLineCreated_L: Boolean;
        NextLineNo_L: Integer;
    begin
        GetICPartner(ICInboxTransaction_PT."IC Partner Code", ICPartner_LT);
        SalesCrMemoHeader_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SalesCrMemoHeader_LT.Get(ICInboxTransaction_PT."Document No.");

        DestGLSetup_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        DestGLSetup_LT.Get();

        GLSetup_LT.Get();

        SalesCrMemoLine_LT.Reset();
        SalesCrMemoLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SalesCrMemoLine_LT.SetRange("Document No.", SalesCrMemoHeader_LT."No.");
        if not SalesCrMemoLine_LT.IsEmpty() then begin
            PurchHeader_LT.Init();
            PurchHeader_LT."Document Type" := PurchHeader_LT."Document Type"::"Credit Memo";
            PurchHeader_LT."No." := '';
            PurchHeader_LT.Insert(true);

            if PurchHeader_LT."Posting Date" <> SalesCrMemoHeader_LT."Posting Date" then
                PurchHeader_LT.Validate("Posting Date", SalesCrMemoHeader_LT."Posting Date");

            if PurchHeader_LT."Document Date" <> SalesCrMemoHeader_LT."Document Date" then
                PurchHeader_LT.Validate("Document Date", SalesCrMemoHeader_LT."Document Date");

            PurchHeader_LT.Validate("Buy-from Vendor No.", ICPartner_LT."Vendor No.");

            if (SalesCrMemoHeader_LT."Currency Code" = '') then begin
                if (DestGLSetup_LT."LCY Code" <> GLSetup_LT."LCY Code") then
                    PurchHeader_LT.Validate("Currency Code", DestGLSetup_LT."LCY Code")
                else
                    PurchHeader_LT.Validate("Currency Code", '');
            end else
                if SalesCrMemoHeader_LT."Currency Code" <> GLSetup_LT."LCY Code" then
                    PurchHeader_LT.Validate("Currency Code", SalesCrMemoHeader_LT."Currency Code")
                else
                    PurchHeader_LT.Validate("Currency Code", '');

            PurchHeader_LT."BET FN Order Season" := SalesCrMemoHeader_LT."BET FN Order Season";

            PurchHeader_LT."Vendor Cr. Memo No." := SalesCrMemoHeader_LT."No.";
            PurchHeader_LT."BET FN Crtd Frm ICInbx Transac" := true;

            GLEntry_LT.Reset();
            GLEntry_LT.SetCurrentKey("Document No.", "Posting Date");
            GLEntry_LT.ChangeCompany(ICPartner_LT."Inbox Details");
            GLEntry_LT.SetRange("Posting Date", SalesCrMemoHeader_LT."Posting Date");
            GLEntry_LT.SetRange("Document Type", GLEntry_LT."Document Type"::"Credit Memo");
            GLEntry_LT.SetRange("Document No.", SalesCrMemoHeader_LT."No.");
            GLEntry_LT.FindFirst();

            PurchHeader_LT."BET FN Intercompany Transac No" := GLEntry_LT."Transaction No.";
            PurchHeader_LT.Modify();
        end;

        SalesCrMemoLine_LT.SetFilter("Return Receipt No.", '<>%1', '');
        SalesCrMemoLine_LT.SetFilter("Return Receipt Line No.", '<>%1', 0);
        if SalesCrMemoLine_LT.Find('-') then begin
            AtLeastOneLineCreated_L := true;

            repeat
                ReturnReceiptLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
                ReturnReceiptLine_LT.Get(SalesCrMemoLine_LT."Return Receipt No.", SalesCrMemoLine_LT."Return Receipt Line No.");

                ReturnShipmentLine_LT.Reset();
                ReturnShipmentLine_LT.Get(ReturnReceiptLine_LT."BET FN Intercompany Source No", ReturnReceiptLine_LT."BET FN Intercompany Src Ln No");
                ReturnShipmentLine_LT.SetRecFilter();

                Clear(PurchGetReturnShipments_LC);
                PurchGetReturnShipments_LC.SetPurchHeader(PurchHeader_LT);
                PurchGetReturnShipments_LC.CreateInvLines(ReturnShipmentLine_LT);
                // Erstellte Purchase Line finden
                // PurchGetReturnShipments_LC.GetSinglePurchLine(PurchLine_LT);
                PurchLine_LT.Reset();
                PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
                PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
                PurchLine_LT.SetRange("Return Shipment No.", ReturnShipmentLine_LT."Document No.");
                PurchLine_LT.SetRange("Return Shipment Line No.", ReturnShipmentLine_LT."Line No.");
                PurchLine_LT.SetRange(Type, ReturnShipmentLine_LT.Type);
                PurchLine_LT.SetRange("No.", ReturnShipmentLine_LT."No.");
                PurchLine_LT.FindLast();

                if PurchLine_LT."Document No." <> '' then begin
                    if PurchLine_LT.Quantity <> SalesCrMemoLine_LT.Quantity then
                        PurchLine_LT.Validate(Quantity, SalesCrMemoLine_LT.Quantity);

                    if PurchLine_LT."Direct Unit Cost" <> SalesCrMemoLine_LT."Unit Price" then
                        PurchLine_LT.Validate("Direct Unit Cost", SalesCrMemoLine_LT."Unit Price");

                    if PurchLine_LT."Line Discount %" <> SalesCrMemoLine_LT."Line Discount %" then
                        PurchLine_LT.Validate("Line Discount %", SalesCrMemoLine_LT."Line Discount %");

                    if PurchLine_LT."Inv. Discount Amount" <> SalesCrMemoLine_LT."Inv. Discount Amount" then
                        PurchLine_LT.Validate("Inv. Discount Amount", SalesCrMemoLine_LT."Inv. Discount Amount");

                    PurchLine_LT."BET FN Posted Sales Doc No" := SalesCrMemoLine_LT."Document No.";
                    PurchLine_LT."BET FN Posted Sales Doc Ln No" := SalesCrMemoLine_LT."Line No.";
                    PurchLine_LT.Modify();

                    // BEDAV USC 17.10.14...
                    // PurchLine_LT.TestField("VAT %",SalesCrMemoLine_LT."VAT %");
                    PurchLine_LT.TestField("VAT Calculation Type", SalesCrMemoLine_LT."VAT Calculation Type");
                    if PurchLine_LT."VAT Calculation Type" <> PurchLine_LT."VAT Calculation Type"::"Reverse Charge VAT" then
                        PurchLine_LT.TestField("VAT %", SalesCrMemoLine_LT."VAT %");
                    // ...BEDAV USC 17.10.14
                end else begin
                    TempSalesCrMemoLine_LTT.Init();
                    TempSalesCrMemoLine_LTT.TransferFields(SalesCrMemoLine_LT);
                    TempSalesCrMemoLine_LTT.Insert();
                end;
            until SalesCrMemoLine_LT.Next() = 0;
        end;

        SalesCrMemoLine_LT.SetRange("Return Receipt No.", '');
        SalesCrMemoLine_LT.SetRange("Return Receipt Line No.", 0);
        // BEDAV THK 28.02.17...
        SalesCrMemoLine_LT.SetFilter(Type, '%1|%2|%3', SalesCrMemoLine_LT.Type::"G/L Account", SalesCrMemoLine_LT.Type::Item, SalesCrMemoLine_LT.Type::"Charge (Item)");
        //statt:
        //SalesCrMemoLine_LT.SetFilter(Type,'%1|%2',SalesCrMemoLine_LT.Type::"G/L Account",SalesCrMemoLine_LT.Type::Item);
        // ...BEDAV THK 28.02.17
        SalesCrMemoLine_LT.SetFilter("No.", '<>%1', '');

        if SalesCrMemoLine_LT.Find('-') then
            repeat
                TempSalesCrMemoLine_LTT.Init();
                TempSalesCrMemoLine_LTT.TransferFields(SalesCrMemoLine_LT);
                TempSalesCrMemoLine_LTT.Insert();
            until SalesCrMemoLine_LT.Next() = 0;

        TempSalesCrMemoLine_LTT.Reset();
        if TempSalesCrMemoLine_LTT.Find('-') then begin
            AtLeastOneLineCreated_L := true;

            GLSetup_LT.Get();

            PurchLine_LT.Reset();
            PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
            PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
            if PurchLine_LT.FindLast() then
                NextLineNo_L := PurchLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            repeat
                PurchLine_LT.Init();
                PurchLine_LT."Document Type" := PurchHeader_LT."Document Type";
                PurchLine_LT."Document No." := PurchHeader_LT."No.";
                PurchLine_LT."Line No." := NextLineNo_L;

                NextLineNo_L := NextLineNo_L + 10000;

                PurchLine_LT.Insert(true);
                PurchLine_LT.Validate(Type, TempSalesCrMemoLine_LTT.Type);
                case PurchLine_LT.Type of
                    PurchLine_LT.Type::"G/L Account":
                        // beterna CLI 10.07.2019...#1322
                        // statt:  PurchLine_LT.Validate("No.",ICInboxOutboxMgt_LC.TranslateICGLAccount(SalesCrMemoLine_LTT."No."));
                        if (TempSalesCrMemoLine_LTT."IC Partner Ref. Type" = TempSalesCrMemoLine_LTT."IC Partner Ref. Type"::"G/L Account") and
                            (TempSalesCrMemoLine_LTT."IC Partner Reference" <> '')
                        then
                            PurchLine_LT.Validate("No.", ICInboxOutboxMgt_LC.TranslateICGLAccount(TempSalesCrMemoLine_LTT."IC Partner Reference"))
                        else
                            PurchLine_LT.Validate("No.", ICInboxOutboxMgt_LC.TranslateICGLAccount(TempSalesCrMemoLine_LTT."No."));
                    // ...beterna CLI 10.07.2019
                    PurchLine_LT.Type::Item,
                  PurchLine_LT.Type::"Charge (Item)": // BEDAV THK 28.02.17
                        PurchLine_LT.Validate("No.", TempSalesCrMemoLine_LTT."No.");
                end;

                if TempSalesCrMemoLine_LTT."Variant Code" <> '' then
                    PurchLine_LT.Validate("Variant Code", TempSalesCrMemoLine_LTT."Variant Code");

                PurchLine_LT.Validate(Quantity, TempSalesCrMemoLine_LTT.Quantity);
                PurchLine_LT.Validate("Direct Unit Cost", TempSalesCrMemoLine_LTT."Unit Price");
                PurchLine_LT.Validate("Line Discount %", TempSalesCrMemoLine_LTT."Line Discount %");
                PurchLine_LT.Validate("Inv. Discount Amount", TempSalesCrMemoLine_LTT."Inv. Discount Amount");
                PurchLine_LT."Return Reason Code" := TempSalesCrMemoLine_LTT."Return Reason Code";

                PurchLine_LT."BET FN Posted Sales Doc No" := TempSalesCrMemoLine_LTT."Document No.";
                PurchLine_LT."BET FN Posted Sales Doc Ln No" := TempSalesCrMemoLine_LTT."Line No.";

                PurchLine_LT."Shortcut Dimension 1 Code" := TempSalesCrMemoLine_LTT."Shortcut Dimension 1 Code";

                if TempSalesCrMemoLine_LTT."Shortcut Dimension 1 Code" <> '' then
                    PurchLine_LT.Validate("Shortcut Dimension 1 Code", TempSalesCrMemoLine_LTT."Shortcut Dimension 1 Code");
                PurchLine_LT.Modify();

                // BEDAV USC 17.10.14...
                // PurchLine_LT.TestField("VAT %",SalesCrMemoLine_LTT."VAT %");
                PurchLine_LT.TestField("VAT Calculation Type", TempSalesCrMemoLine_LTT."VAT Calculation Type");
                if PurchLine_LT."VAT Calculation Type" <> PurchLine_LT."VAT Calculation Type"::"Reverse Charge VAT" then
                    PurchLine_LT.TestField("VAT %", TempSalesCrMemoLine_LTT."VAT %");
            // ...BEDAV USC 17.10.14
            until TempSalesCrMemoLine_LTT.Next() = 0;
        end;

        SalesCrMemoLine_LT.SetRange(Type, SalesCrMemoLine_LT.Type::" ");
        SalesCrMemoLine_LT.SetRange("No.");
        if SalesCrMemoLine_LT.Find('-') then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
            PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
            if PurchLine_LT.FindLast() then
                NextLineNo_L := PurchLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            repeat
                PurchLine_LT.Init();
                PurchLine_LT."Document Type" := PurchHeader_LT."Document Type";
                PurchLine_LT."Document No." := PurchHeader_LT."No.";
                PurchLine_LT."Line No." := NextLineNo_L;

                NextLineNo_L := NextLineNo_L + 10000;

                PurchLine_LT.Insert(true);
                PurchLine_LT.Validate(Type, PurchLine_LT.Type::" ");
                PurchLine_LT.Validate("No.", SalesCrMemoLine_LT."No.");
                PurchLine_LT.Description := SalesCrMemoLine_LT.Description;
                PurchLine_LT.Modify();
            until SalesCrMemoLine_LT.Next() = 0;
        end;

        // BEDAV THK 28.02.17...
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::"Charge (Item)");
        if PurchLine_LT.FindSet() then
            repeat
                CreateItemChargeAssPurch(ICInboxTransaction_PT, PurchLine_LT);
            until PurchLine_LT.Next() = 0;

        if AtLeastOneLineCreated_L then begin
            ICSetup_LT.Get();
            if ICSetup_LT."Post Purchase Credit Memo" then begin
                Clear(BETFNPurchasePostingFuncs);
                BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchHeader_LT);
            end;
        end;

        // statt:
        // if AtLeastOneLineCreated_L then begin
        //  PurchPost_LC.Run(PurchHeader_LT);
        // ...BEDAV THK 28.02.17
    end;

    procedure CallCreateSalesShpmtTrans(PostedWhseDocNo_P: Code[20]; IsCalledByReceipt_P: Boolean)
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        TempPurchRcptHeader_LTT: Record "Purch. Rcpt. Header" temporary;
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        SalesShpmtHeader_LT: Record "Sales Shipment Header";
        TempSalesShpmtHeader_LTT: Record "Sales Shipment Header" temporary;
    begin
        if IsCalledByReceipt_P then begin
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseDocNo_P);
            if PostedWhseReceiptLine_LT.Find('-') then
                repeat
                    if not TempPurchRcptHeader_LTT.Get(PostedWhseReceiptLine_LT."Posted Source No.") then begin
                        PurchRcptLine_LT.Reset();
                        PurchRcptLine_LT.SetRange("Document No.", PostedWhseReceiptLine_LT."Posted Source No.");
                        PurchRcptLine_LT.SetFilter("BET FN Shipment No", '<>%1', '');
                        if PurchRcptLine_LT.FindFirst() and not TempSalesShpmtHeader_LTT.Get(PurchRcptLine_LT."BET FN Shipment No") then begin
                            TempSalesShpmtHeader_LTT.Init();
                            TempSalesShpmtHeader_LTT."No." := PurchRcptLine_LT."BET FN Shipment No";
                            TempSalesShpmtHeader_LTT.Insert();
                        end;

                        TempPurchRcptHeader_LTT.Init();
                        TempPurchRcptHeader_LTT."No." := PostedWhseReceiptLine_LT."Posted Source No.";
                        TempPurchRcptHeader_LTT.Insert();
                    end;
                until PostedWhseReceiptLine_LT.Next() = 0;
        end else begin
            PostedWhseShipmentLine_LT.Reset();

            PostedWhseShipmentLine_LT.SetCurrentKey("Posted Source No.", "Posting Date");

            PostedWhseShipmentLine_LT.SetRange("No.", PostedWhseDocNo_P);
            PostedWhseShipmentLine_LT.SetFilter("Posted Source No.", '<>%1', '');
            if PostedWhseShipmentLine_LT.Find('-') then
                repeat
                    if not TempSalesShpmtHeader_LTT.Get(PostedWhseShipmentLine_LT."Posted Source No.") then begin
                        TempSalesShpmtHeader_LTT.Init();
                        TempSalesShpmtHeader_LTT."No." := PostedWhseShipmentLine_LT."Posted Source No.";
                        TempSalesShpmtHeader_LTT.Insert();
                    end;
                until PostedWhseShipmentLine_LT.Next() = 0;
        end;

        TempSalesShpmtHeader_LTT.Reset();
        if TempSalesShpmtHeader_LTT.Find('-') then
            repeat
                SalesShpmtHeader_LT.Get(TempSalesShpmtHeader_LTT."No.");
                CreateSalesShpmtTrans(SalesShpmtHeader_LT);
            until TempSalesShpmtHeader_LTT.Next() = 0;
    end;

    procedure CheckIfAllICShpmtsPosted(SalesInvoiceHeader_PT: Record "Sales Invoice Header"; CompanyName_P: Text[30]; CurrentWhseRcptNo_P: Code[20]): Boolean
    var
        Customer_LT: Record Customer;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICSetup: Record "IC Setup";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        TempSalesShipmentHeader_LTT: Record "Sales Shipment Header" temporary;
        WhseRcptHeader_LT: Record "Warehouse Receipt Header";
    begin
        SalesInvoiceLine_LT.Reset();

        if CompanyName_P <> '' then
            SalesInvoiceLine_LT.ChangeCompany(CompanyName_P);

        SalesInvoiceLine_LT.SetRange("Document No.", SalesInvoiceHeader_PT."No.");
        SalesInvoiceLine_LT.SetFilter("Shipment No.", '<>%1', '');
        SalesInvoiceLine_LT.LockTable();
        if SalesInvoiceLine_LT.Find('-') then
            repeat
                if not TempSalesShipmentHeader_LTT.Get(SalesInvoiceLine_LT."Shipment No.") then begin

                    Clear(SalesShipmentHeader_LT);
                    if CompanyName_P <> '' then
                        SalesShipmentHeader_LT.ChangeCompany(CompanyName_P);
                    SalesShipmentHeader_LT.Get(SalesInvoiceLine_LT."Shipment No.");
                    if SalesShipmentHeader_LT."Order No." <> '' then begin
                        TempSalesShipmentHeader_LTT.Init();
                        TempSalesShipmentHeader_LTT."No." := SalesInvoiceLine_LT."Shipment No.";
                        TempSalesShipmentHeader_LTT.Insert();
                    end;
                end;
            until SalesInvoiceLine_LT.Next() = 0;

        if CompanyName_P = '' then begin
            Customer_LT.Get(SalesInvoiceHeader_PT."Sell-to Customer No.");
            GetICPartner(Customer_LT."IC Partner Code", ICPartner_LT);
        end;

        if CompanyName_P <> '' then
            ICSetup.ChangeCompany(CompanyName_P);

        ICSetup.Get();

        TempSalesShipmentHeader_LTT.Reset();
        if TempSalesShipmentHeader_LTT.Find('-') then
            repeat
                WhseRcptHeader_LT.Reset();

                if CompanyName_P = '' then
                    WhseRcptHeader_LT.ChangeCompany(ICPartner_LT."Inbox Details");

                WhseRcptHeader_LT.SetCurrentKey("BET FN Shipment No");
                WhseRcptHeader_LT.SetRange("BET FN Shipment No", TempSalesShipmentHeader_LTT."No.");
                if not WhseRcptHeader_LT.IsEmpty() then
                    exit(false);

                ICInboxTransaction_LT.Reset();
                ICInboxTransaction_LT.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");

                if CompanyName_P = '' then
                    ICInboxTransaction_LT.ChangeCompany(ICPartner_LT."Inbox Details");

                ICInboxTransaction_LT.SetRange("IC Partner Code", ICSetup."IC Partner Code");
                ICInboxTransaction_LT.SetRange("Transaction Source", ICInboxTransaction_LT."Transaction Source"::"Created by Partner");
                ICInboxTransaction_LT.SetRange("Document Type", ICInboxTransaction_LT."Document Type"::"BET FN Posted Shipment/Receipt"); // statt "Document Type"
                ICInboxTransaction_LT.SetRange("Source Type", ICInboxTransaction_LT."Source Type"::"Purchase Document");
                ICInboxTransaction_LT.SetRange("Document No.", TempSalesShipmentHeader_LTT."No.");

                if CurrentWhseRcptNo_P <> '' then
                    ICInboxTransaction_LT.SetFilter("BET FN Warehouse Receipt No", '<>%1', CurrentWhseRcptNo_P);

                ICInboxTransaction_LT.LockTable();
                if not ICInboxTransaction_LT.IsEmpty() then
                    exit(false);

            until TempSalesShipmentHeader_LTT.Next() = 0;
        exit(true);
    end;

    procedure CheckIfInvoicesToUnpark(PostedWhseRcptHeader_PT: Record "Posted Whse. Receipt Header")
    var
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        ICInboxTransaction2: Record "IC Inbox Transaction";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        TempSalesInvoiceHeader_LTT: Record "Sales Invoice Header" temporary;
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        ICPartnerCode_L: Code[20];
    begin
        if not PostedWhseRcptHeader_PT."BET FN Crtd Frm ICInbx Transac" then
            exit;

        HandledICInboxTrans_LT.Reset();
        HandledICInboxTrans_LT.SetCurrentKey("BET FN Warehouse Receipt No");
        HandledICInboxTrans_LT.SetRange("BET FN Warehouse Receipt No", PostedWhseRcptHeader_PT."Whse. Receipt No.");
        if not HandledICInboxTrans_LT.FindFirst() then begin
            ICInboxTransaction_LT.Reset();
            ICInboxTransaction_LT.SetCurrentKey("BET FN Warehouse Receipt No");
            ICInboxTransaction_LT.SetRange("BET FN Warehouse Receipt No", PostedWhseRcptHeader_PT."Whse. Receipt No.");
            ICInboxTransaction_LT.FindFirst();
            ICPartnerCode_L := ICInboxTransaction_LT."IC Partner Code";
        end else
            ICPartnerCode_L := HandledICInboxTrans_LT."IC Partner Code";

        GetICPartner(ICPartnerCode_L, ICPartner_LT);

        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        SalesInvoiceLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
        SalesInvoiceLine_LT.SetRange("Shipment No.", PostedWhseRcptHeader_PT."BET FN Shipment No");
        if SalesInvoiceLine_LT.Find('-') then
            repeat
                if not TempSalesInvoiceHeader_LTT.Get(SalesInvoiceLine_LT."Document No.") then begin
                    SalesInvoiceHeader_LT.ChangeCompany(ICPartner_LT."Inbox Details");
                    SalesInvoiceHeader_LT.Get(SalesInvoiceLine_LT."Document No.");

                    TempSalesInvoiceHeader_LTT.Init();
                    TempSalesInvoiceHeader_LTT.TransferFields(SalesInvoiceHeader_LT);
                    TempSalesInvoiceHeader_LTT.Insert();
                end;
            until SalesInvoiceLine_LT.Next() = 0;

        TempSalesInvoiceHeader_LTT.Reset();
        if TempSalesInvoiceHeader_LTT.Find('-') then
            repeat
                if CheckIfAllICShpmtsPosted(TempSalesInvoiceHeader_LTT, ICPartner_LT."Inbox Details",
                   PostedWhseRcptHeader_PT."Whse. Receipt No.")
                then begin
                    ICInboxTransaction_LT.Reset();
                    ICInboxTransaction_LT.SetRange("IC Partner Code", ICPartner_LT.Code);
                    ICInboxTransaction_LT.SetRange("Transaction Source", ICInboxTransaction_LT."Transaction Source"::"Created by Partner");
                    ICInboxTransaction_LT.SetRange("Document Type", ICInboxTransaction_LT."Document Type"::Invoice);
                    ICInboxTransaction_LT.SetRange("Source Type", ICInboxTransaction_LT."Source Type"::"Purchase Document");
                    ICInboxTransaction_LT.SetRange("Document No.", TempSalesInvoiceHeader_LTT."No.");
                    ICInboxTransaction_LT.SetRange("BET FN Park", true);
                    //ICInboxTransaction_LT.LockTable();
                    //ICInboxTransaction_LT.ModifyAll("BET FN Park", false);
                    if ICInboxTransaction_LT.FindSet(true) then
                        repeat
                            ICInboxTransaction2 := ICInboxTransaction_LT;

                            ICInboxTransaction2."BET FN Park" := false;
                            ICInboxTransaction2.Modify();

                            OnAfterUnparkICInboxTransaction(ICInboxTransaction2);
                        until ICInboxTransaction_LT.Next() = 0;
                end;
            until TempSalesInvoiceHeader_LTT.Next() = 0;
    end;

    procedure SendICSalesOrder(SalesHeader_PT: Record "Sales Header"; IsDelete_P: Boolean)
    var
        ICOutboxTransaction_LT: Record "IC Outbox Transaction";
        ICOutboxExportFunctions_LC: Codeunit "BET FN IC Outbx Expt Funcs";
        IsHandled: Boolean;
    begin
        OnBeforeSendICSalesOrder(SalesHeader_PT, IsDelete_P, IsHandled);
        if IsHandled then
            exit;

        if (SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Order) or
           (SalesHeader_PT."Sell-to IC Partner Code" = '')
        then
            exit;

        CheckForInbTransBeforeCreateSa(SalesHeader_PT);

        SendSalesDoc_FN(SalesHeader_PT, false, IsDelete_P, ICOutboxTransaction_LT);

        ICOutboxTransaction_LT."Line Action" := ICOutboxTransaction_LT."Line Action"::"Send to IC Partner";

        if IsDelete_P then
            ICOutboxTransaction_LT."BET FN Delete Purchase Ord No" := SalesHeader_PT."BET FN Intercompany Source No";

        ICOutboxTransaction_LT.Modify();

        ICOutboxExportFunctions_LC.CallSendToInternalPartner_FN(ICOutboxTransaction_LT);  // beterna CLI 13.05.19
    end;

    procedure SendSalesDoc_FN(var SalesHeader_PT: Record "Sales Header"; Post_P: Boolean; IsDelete_P: Boolean; var ICOutboxTransaction_PT: Record "IC Outbox Transaction")
    var
        ICPartner_LT: Record "IC Partner";
        YouCannotSendICDocumentErr: Label 'You cannot send IC document because %1 %2 has %3 %4.', Comment = '%1 %2 %3 %4';
    begin
        // beterna SKe 27.06.2019
        // Ersetzt die Verwendung von COD427 ICInboxOutboxMgt SendSalesDoc(), da FN-Funktionalität "IsDelete_P" dort nicht beachtet werden kann.
        SalesHeader_PT.TestField("Send IC Document");
        if SalesHeader_PT."Sell-to IC Partner Code" <> '' then
            ICPartner_LT.Get(SalesHeader_PT."Sell-to IC Partner Code")
        else
            ICPartner_LT.Get(SalesHeader_PT."Bill-to IC Partner Code");
        if ICPartner_LT."Inbox Type" = ICPartner_LT."Inbox Type"::"No IC Transfer" then
            if Post_P then
                exit
            else
                Error(YouCannotSendICDocumentErr, ICPartner_LT.TableCaption(), ICPartner_LT.Code, ICPartner_LT.FieldCaption("Inbox Type"), ICPartner_LT."Inbox Type");
        ICPartner_LT.TestField(Blocked, false);
        if not Post_P and not IsDelete_P then
            Codeunit.Run(Codeunit::"Release Sales Document", SalesHeader_PT);
        if SalesHeader_PT."Sell-to IC Partner Code" <> '' then
            CreateOutboxSalesDocTrans_FN(SalesHeader_PT, false, Post_P, IsDelete_P, ICOutboxTransaction_PT);
    end;

    procedure CreateOutboxSalesDocTrans_FN(SalesHeader_PT: Record "Sales Header"; Rejection_P: Boolean; Post_P: Boolean; IsDelete_P: Boolean; var ICOutboxTransaction_PT: Record "IC Outbox Transaction")
    var
        Customer_LT: Record Customer;
        GLSetup_LT: Record "General Ledger Setup";
        TransactionNo_L: Integer;
    begin
        // beterna SKe 28.06.2019
        // Ersetzt die Verwendung von COD427 ICInboxOutboxMgt CreateOutboxSalesDocTrans(),
        GLSetup_LT.LockTable();
        GLSetup_LT.Get();
        TransactionNo_L := GLSetup_LT."Last IC Transaction No." + 1;
        GLSetup_LT."Last IC Transaction No." := TransactionNo_L;
        GLSetup_LT.Modify();
        Customer_LT.Get(SalesHeader_PT."Sell-to Customer No.");
        ICOutboxTransaction_PT.Init();
        ICOutboxTransaction_PT."Transaction No." := TransactionNo_L;
        ICOutboxTransaction_PT."IC Partner Code" := Customer_LT."IC Partner Code";
        ICOutboxTransaction_PT."Source Type" := ICOutboxTransaction_PT."Source Type"::"Sales Document";
        case SalesHeader_PT."Document Type" of
            SalesHeader_PT."Document Type"::Order:
                ICOutboxTransaction_PT."Document Type" := ICOutboxTransaction_PT."Document Type"::Order;
            SalesHeader_PT."Document Type"::Invoice:
                ICOutboxTransaction_PT."Document Type" := ICOutboxTransaction_PT."Document Type"::Invoice;
            SalesHeader_PT."Document Type"::"Credit Memo":
                ICOutboxTransaction_PT."Document Type" := ICOutboxTransaction_PT."Document Type"::"Credit Memo";
            SalesHeader_PT."Document Type"::"Return Order":
                ICOutboxTransaction_PT."Document Type" := ICOutboxTransaction_PT."Document Type"::"Return Order";
        end;
        ICOutboxTransaction_PT."Document No." := SalesHeader_PT."No.";
        ICOutboxTransaction_PT."Posting Date" := SalesHeader_PT."Posting Date";
        ICOutboxTransaction_PT."Document Date" := SalesHeader_PT."Document Date";
        if Rejection_P then
            ICOutboxTransaction_PT."Transaction Source" := ICOutboxTransaction_PT."Transaction Source"::"Rejected by Current Company"
        else
            ICOutboxTransaction_PT."Transaction Source" := ICOutboxTransaction_PT."Transaction Source"::"Created by Current Company";
        ICOutboxTransaction_PT.Insert();


        if not Post_P and not IsDelete_P then begin
            SalesHeader_PT."IC Status" := SalesHeader_PT."IC Status"::Pending;
            SalesHeader_PT.Modify();
        end;

        CreateICInboxOutboxItemChargeAss(1, SalesHeader_PT."Document Type".AsInteger(), SalesHeader_PT."No.", ICOutboxTransaction_PT."Transaction No."); // BEDAV THK 17.02.17
    end;

    procedure CheckForInbTransBeforeCreateSa(SalesHeader_PT: Record "Sales Header")
    var
        InboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICSetup: Record "IC Setup";
        WaitWhileProcessingFinishesErr: Label '%1 found in company %2. Please wait while the processing finishes.', Comment = '%1 %2';
    begin
        InboxTransaction_LT.Reset();
        InboxTransaction_LT.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");
        InboxTransaction_LT.LockTable();

        GetICPartner(SalesHeader_PT."Sell-to IC Partner Code", ICPartner_LT);
        InboxTransaction_LT.ChangeCompany(ICPartner_LT."Inbox Details");

        ICSetup.Get();
        InboxTransaction_LT.SetRange("IC Partner Code", ICSetup."IC Partner Code");

        case SalesHeader_PT."Document Type" of
            SalesHeader_PT."Document Type"::Order:
                InboxTransaction_LT.SetRange("Document Type", InboxTransaction_LT."Document Type"::Order);
            SalesHeader_PT."Document Type"::"Return Order":
                InboxTransaction_LT.SetRange("Document Type", InboxTransaction_LT."Document Type"::"Return Order");
        end;

        InboxTransaction_LT.SetFilter("Line Action", '<>%1', InboxTransaction_LT."Line Action"::Cancel);   // BEDAV OL FL 17.09.15

        InboxTransaction_LT.SetRange("Document No.", SalesHeader_PT."No.");
        if not InboxTransaction_LT.IsEmpty() then
            Error(WaitWhileProcessingFinishesErr, InboxTransaction_LT.TableCaption(), ICPartner_LT."Inbox Details");
    end;

    procedure UpdateICDocsFromDestinationDoc(ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        DestFashionSetup_LT: Record "BET FN Fashion Setup";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ICSetup_LT: Record "BET FN Intercompany Setup";
        DestGLSetup_LT: Record "General Ledger Setup";
        GLSetup_LT: Record "General Ledger Setup";
        ICPartner_LT: Record "IC Partner";
        PurchHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        PurchLineForDelete_LT: Record "Purchase Line";
        DestSalesHeader_LT: Record "Sales Header";
        DestSalesLine_LT: Record "Sales Line";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        AtLeastOneLineCreated_L: Boolean;
        IsHandled: Boolean;
    begin
        // ACHTUNG! Diese Funktion ist nicht für Direktlieferungen VK angepaßt (bei Bedarf siehe NB)
        IsHandled := false;
        OnBeforeUpdateICDocsFromDestinationDoc(ICInboxTransaction_PT, IsHandled);

        if IsHandled then
            exit;

        ICSetup_LT.Get();

        GetICPartner(ICInboxTransaction_PT."IC Partner Code", ICPartner_LT);

        if ICInboxTransaction_PT."BET FN Delete Purchase Ord No" <> '' then begin
            PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, ICInboxTransaction_PT."BET FN Delete Purchase Ord No");
            PurchHeader_LT.Delete(true);

            exit;
        end;

        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Sales Preorder Order Type");
        FashionSetup_LT.TestField("Sales Reorder Order Type");
        FashionSetup_LT.TestField("Purch. Preorder Order Type");
        FashionSetup_LT.TestField("Purch. Reorder Order Type");

        DestFashionSetup_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        DestFashionSetup_LT.Get();

        DestGLSetup_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        DestGLSetup_LT.Get();

        GLSetup_LT.Get();

        DestSalesHeader_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        DestSalesHeader_LT.Get(DestSalesHeader_LT."Document Type"::Order, ICInboxTransaction_PT."Document No.");
        if DestSalesHeader_LT."BET FN Intercompany Source Co" <> '' then begin
            PurchHeader_LT.Get(Enum::"Purchase Document Type".FromInteger(DestSalesHeader_LT."BET FN Intercompany Src Subt"), DestSalesHeader_LT."BET FN Intercompany Source No");

            PurchHeader_LT.TestField("Buy-from Vendor No.", ICPartner_LT."Vendor No.");
            PurchHeader_LT.TestField("BET FN Intercompany Dest No", DestSalesHeader_LT."No.");

            ReleasePurchaseDocument_LC.Reopen(PurchHeader_LT);
            UpdateICPurchHeaderDest(PurchHeader_LT, DestSalesHeader_LT, ICPartner_LT."Inbox Details");

        end else begin
            PurchHeader_LT.SetHideValidationDialog(true);
            PurchHeader_LT.Init();
            PurchHeader_LT."Document Type" := PurchHeader_LT."Document Type"::Order;
            PurchHeader_LT."No." := '';
            PurchHeader_LT.Insert(true);

            if PurchHeader_LT."Order Date" <> DestSalesHeader_LT."Order Date" then
                PurchHeader_LT.Validate("Order Date", DestSalesHeader_LT."Order Date");

            if PurchHeader_LT."Posting Date" <> DestSalesHeader_LT."Posting Date" then
                PurchHeader_LT.Validate("Posting Date", DestSalesHeader_LT."Posting Date");

            if PurchHeader_LT."Document Date" <> DestSalesHeader_LT."Document Date" then
                PurchHeader_LT.Validate("Document Date", DestSalesHeader_LT."Document Date");

            PurchHeader_LT.Validate("IC Direction", PurchHeader_LT."IC Direction"::Outgoing);
            ICPartner_LT.TestField("Vendor No.");
            PurchHeader_LT.Validate("Buy-from Vendor No.", ICPartner_LT."Vendor No.");
            PurchHeader_LT.TestField("Location Code");

            if (DestSalesHeader_LT."Currency Code" = '') then begin
                if (DestGLSetup_LT."LCY Code" <> GLSetup_LT."LCY Code") then
                    PurchHeader_LT.Validate("Currency Code", DestGLSetup_LT."LCY Code")
                else
                    PurchHeader_LT.Validate("Currency Code", '');
            end else
                if DestSalesHeader_LT."Currency Code" <> GLSetup_LT."LCY Code" then
                    PurchHeader_LT.Validate("Currency Code", DestSalesHeader_LT."Currency Code")
                else
                    PurchHeader_LT.Validate("Currency Code", '');

            PurchHeader_LT.Validate("Expected Receipt Date", DestSalesHeader_LT."Shipment Date");

            PurchHeader_LT."BET FN Order Season" := DestSalesHeader_LT."BET FN Order Season";

            PurchHeader_LT."BET FN Intercompany Dest Co" := ICPartner_LT."Inbox Details";
            PurchHeader_LT."BET FN Intercompany Dest Subt" := DestSalesHeader_LT."Document Type".AsInteger();
            PurchHeader_LT."BET FN Intercompany Dest No" := DestSalesHeader_LT."No.";

            case DestSalesHeader_LT."BET FN Order Type Variable" of
                DestFashionSetup_LT."Sales Preorder Order Type":
                    PurchHeader_LT."BET FN Order Type Variable" := FashionSetup_LT."Purch. Preorder Order Type";
                DestFashionSetup_LT."Sales Reorder Order Type":
                    PurchHeader_LT."BET FN Order Type Variable" := FashionSetup_LT."Purch. Reorder Order Type";
                else
                    PurchHeader_LT."BET FN Order Type Variable" := FashionSetup_LT."Purch. Reorder Order Type";
            end;

            OnBeforeModifyCreatedPurchaseHeader_UpdateICDocsFromDestinationDoc(PurchHeader_LT, DestSalesHeader_LT, ICInboxTransaction_PT);

            PurchHeader_LT.Modify();

            DestSalesHeader_LT."BET FN Intercompany Source Co" := CompanyName();
            DestSalesHeader_LT."BET FN Intercompany Src Subt" := PurchHeader_LT."Document Type".AsInteger();
            DestSalesHeader_LT."BET FN Intercompany Source No" := PurchHeader_LT."No.";
            DestSalesHeader_LT.Modify();
        end;

        // Bestellzeilen löschen, wenn ursprüngliche VK-Auftragszeile nicht mehr existiert.
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
        if PurchLine_LT.FindSet(true) then
            repeat
                DestSalesLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
                if not DestSalesLine_LT.Get(PurchLine_LT."BET FN Intercompany Dest Subt", PurchLine_LT."BET FN Intercompany Dest No", PurchLine_LT."BET FN Intercompany Dest Ln No") then begin
                    PurchLineForDelete_LT.Get(PurchLine_LT."Document Type", PurchLine_LT."Document No.", PurchLine_LT."Line No.");
                    PurchLineForDelete_LT.Delete(true);
                end;
            until PurchLine_LT.Next() = 0;

        DestSalesLine_LT.Reset();
        DestSalesLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        DestSalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        DestSalesLine_LT.SetRange("Document Type", DestSalesHeader_LT."Document Type");
        DestSalesLine_LT.SetRange("Document No.", DestSalesHeader_LT."No.");
        if DestSalesLine_LT.FindSet(true) then
            repeat
                if DestSalesLine_LT."BET FN Intercompany Source Co" <> '' then begin
                    PurchLine_LT.Get(Enum::"Purchase Document Type".FromInteger(DestSalesLine_LT."BET FN Intercompany Src Subt"), DestSalesLine_LT."BET FN Intercompany Source No",
                      DestSalesLine_LT."BET FN Intercompany Src Ln No");

                    UpdateICPurchLineDest(PurchLine_LT, DestSalesLine_LT);
                end else begin
                    if PurchLine_LT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.", DestSalesLine_LT."Line No.") then begin
                        PurchLineForDelete_LT.Get(PurchLine_LT."Document Type", PurchLine_LT."Document No.", PurchLine_LT."Line No.");
                        PurchLineForDelete_LT.Delete(true);
                    end;

                    PurchLine_LT.Init();
                    PurchLine_LT."Document Type" := PurchHeader_LT."Document Type";
                    PurchLine_LT."Document No." := PurchHeader_LT."No.";
                    PurchLine_LT."Line No." := DestSalesLine_LT."Line No.";
                    PurchLine_LT.Insert(true);

                    PurchLine_LT.Validate(Type, DestSalesLine_LT.Type);
                    PurchLine_LT.Validate("No.", DestSalesLine_LT."No.");
                    PurchLine_LT.Validate("Variant Code", DestSalesLine_LT."Variant Code");

                    /*MIGRATION
                    PurchLine_LT."Quantity Received" := DestSalesLine_LT."Quantity Shipped";
                    PurchLine_LT."Quantity Invoiced" := DestSalesLine_LT."Quantity Invoiced";

                    PurchLine_LT."Qty. Received (Base)" := DestSalesLine_LT."Qty. Shipped (Base)";
                    PurchLine_LT."Qty. Invoiced (Base)" := DestSalesLine_LT."Qty. Invoiced (Base)";
                    */

                    PurchLine_LT.Validate(Quantity, DestSalesLine_LT.Quantity);
                    PurchLine_LT.Validate("Direct Unit Cost", DestSalesLine_LT."Unit Price");
                    PurchLine_LT.Validate("Line Discount %", DestSalesLine_LT."Line Discount %");

                    if PurchLine_LT.Quantity <> 0 then
                        PurchLine_LT.Validate("Inv. Discount Amount", DestSalesLine_LT."Inv. Discount Amount");

                    PurchLine_LT.Validate("Expected Receipt Date", DestSalesLine_LT."Shipment Date");

                    PurchLine_LT."BET FN Intercompany Dest Co" := ICPartner_LT."Inbox Details";
                    PurchLine_LT."BET FN Intercompany Dest Subt" := DestSalesLine_LT."Document Type".AsInteger();
                    PurchLine_LT."BET FN Intercompany Dest No" := DestSalesLine_LT."Document No.";
                    PurchLine_LT."BET FN Intercompany Dest Ln No" := DestSalesLine_LT."Line No.";
                    PurchLine_LT."Return Reason Code" := DestSalesLine_LT."Return Reason Code";

                    PurchLine_LT.Modify();

                    DestSalesLine_LT."BET FN Intercompany Source Co" := CompanyName();
                    DestSalesLine_LT."BET FN Intercompany Src Subt" := PurchLine_LT."Document Type".AsInteger();
                    DestSalesLine_LT."BET FN Intercompany Source No" := PurchLine_LT."Document No.";
                    DestSalesLine_LT."BET FN Intercompany Src Ln No" := PurchLine_LT."Line No.";
                    DestSalesLine_LT.Modify();

                    AtLeastOneLineCreated_L := true;
                end;

                // BEDAV USC 17.10.14...
                // PurchLine_LT.TestField("VAT %",DestSalesLine_LT."VAT %");
                PurchLine_LT.TestField("VAT Calculation Type", DestSalesLine_LT."VAT Calculation Type");
                if PurchLine_LT."VAT Calculation Type" <> PurchLine_LT."VAT Calculation Type"::"Reverse Charge VAT" then
                    PurchLine_LT.TestField("VAT %", DestSalesLine_LT."VAT %");
            // ...BEDAV USC 17.10.14
            until DestSalesLine_LT.Next() = 0;

        // BEDAV THK 28.02.17...
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::"Charge (Item)");
        // if PurchLine_LT.FindSet() then
        //     repeat

        //     until PurchLine_LT.Next() = 0;
        // ...BEDAV THK 28.02.17

        ReleasePurchaseDocument_LC.Run(PurchHeader_LT);

    end;

    procedure UpdateICPurchLineDest(var PurchLine_PT: Record "Purchase Line"; DestSalesLine_PT: Record "Sales Line")
    var
        ModifyPurchLine_L: Boolean;
    begin
        if PurchLine_PT."No." <> DestSalesLine_PT."No." then begin
            PurchLine_PT.Validate("No.", DestSalesLine_PT."No.");

            if PurchLine_PT."Variant Code" = DestSalesLine_PT."Variant Code" then
                PurchLine_PT.Validate("Variant Code", DestSalesLine_PT."Variant Code");

            ModifyPurchLine_L := true;
        end;

        if PurchLine_PT."Variant Code" <> DestSalesLine_PT."Variant Code" then begin
            PurchLine_PT.Validate("Variant Code", DestSalesLine_PT."Variant Code");
            ModifyPurchLine_L := true;
        end;

        if PurchLine_PT.Quantity <> DestSalesLine_PT.Quantity then begin
            PurchLine_PT.Validate(Quantity, DestSalesLine_PT.Quantity);

            PurchLine_PT."BET FN Canceled" := DestSalesLine_PT."BET FN Canceled";
            PurchLine_PT."BET FN Cancel Date" := DestSalesLine_PT."BET FN Cancel Date";
            PurchLine_PT."BET FN Canceled Quantity" := DestSalesLine_PT."BET FN Canceled Quantity";

            ModifyPurchLine_L := true;
        end;

        if PurchLine_PT."Direct Unit Cost" <> DestSalesLine_PT."Unit Price" then begin
            PurchLine_PT.Validate("Direct Unit Cost", DestSalesLine_PT."Unit Price");
            ModifyPurchLine_L := true;
        end;

        if PurchLine_PT."Line Discount %" <> DestSalesLine_PT."Line Discount %" then begin
            PurchLine_PT.Validate("Line Discount %", DestSalesLine_PT."Line Discount %");
            ModifyPurchLine_L := true;
        end;

        if PurchLine_PT."Inv. Discount Amount" <> DestSalesLine_PT."Inv. Discount Amount" then begin
            PurchLine_PT.Validate("Inv. Discount Amount", DestSalesLine_PT."Inv. Discount Amount");
            ModifyPurchLine_L := true;
        end;

        if PurchLine_PT."Expected Receipt Date" <> DestSalesLine_PT."Shipment Date" then begin
            PurchLine_PT.Validate("Expected Receipt Date", DestSalesLine_PT."Shipment Date");
            ModifyPurchLine_L := true;
        end;

        if ModifyPurchLine_L then
            PurchLine_PT.Modify();
    end;

    procedure UpdateICPurchHeaderDest(var PurchHeader_PT: Record "Purchase Header"; DestSalesHeader_PT: Record "Sales Header"; InboxDetails_P: Text[250])
    var
        ModifyPurchHeader_L: Boolean;
    begin
        if PurchHeader_PT."Expected Receipt Date" <> DestSalesHeader_PT."Shipment Date" then begin
            PurchHeader_PT.Validate("Expected Receipt Date", DestSalesHeader_PT."Shipment Date");

            ModifyPurchHeader_L := true;
        end;

        if ModifyPurchHeader_L then
            PurchHeader_PT.Modify();
    end;

    procedure CheckBeforePurchHeaderReopen(PurchHeader_PT: Record "Purchase Header")
    var
        InboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        SalesHeader_LT: Record "Sales Header";
        WaitWhileProcessingFinishesErr: Label '%1 found. Please wait while the processing finishes.', Comment = '%1';
    begin
        if (PurchHeader_PT."Document Type" <> PurchHeader_PT."Document Type"::Order) or
           (PurchHeader_PT."Buy-from IC Partner Code" = '')
        then
            exit;

        GetICPartner(PurchHeader_PT."Buy-from IC Partner Code", ICPartner_LT);
        SalesHeader_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, PurchHeader_PT."BET FN Intercompany Dest No") then
            SalesHeader_LT.TestField(Status, SalesHeader_LT.Status::Released);

        InboxTransaction_LT.Reset();
        InboxTransaction_LT.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");
        InboxTransaction_LT.LockTable();
        InboxTransaction_LT.SetRange("IC Partner Code", PurchHeader_PT."Buy-from IC Partner Code");
        InboxTransaction_LT.SetRange("Document Type", InboxTransaction_LT."Document Type"::Order);
        InboxTransaction_LT.SetRange("Document No.", PurchHeader_PT."BET FN Intercompany Dest No");
        if not InboxTransaction_LT.IsEmpty() then
            Error(WaitWhileProcessingFinishesErr, InboxTransaction_LT.TableCaption());
    end;

    procedure CheckIfInboxIsProcessedBeforeReopen(SalesHeader_PT: Record "Sales Header")
    var
        InboxTransaction_LT: Record "IC Inbox Transaction";
        WaitWhileProcessingFinishesErr: Label '%1 found. Please wait while the processing finishes.', Comment = '%1';
    begin
        if (SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Order) or
           (SalesHeader_PT."Sell-to IC Partner Code" = '')
        then
            exit;

        InboxTransaction_LT.Reset();
        InboxTransaction_LT.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");
        InboxTransaction_LT.LockTable();
        InboxTransaction_LT.SetRange("IC Partner Code", SalesHeader_PT."Sell-to IC Partner Code");
        InboxTransaction_LT.SetRange("Document Type", InboxTransaction_LT."Document Type"::Order);
        InboxTransaction_LT.SetRange("Document No.", SalesHeader_PT."BET FN Intercompany Source No");
        if not InboxTransaction_LT.IsEmpty() then
            Error(WaitWhileProcessingFinishesErr, InboxTransaction_LT.TableCaption());
    end;

    procedure CheckPurchHeaderOrderType(PurchHeader_PT: Record "Purchase Header")
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
        ICPartner_LT: Record "IC Partner";
    begin
        if (PurchHeader_PT."Document Type" <> PurchHeader_PT."Document Type"::Order) or
           (PurchHeader_PT."Buy-from IC Partner Code" = '')
        then
            exit;

        GetICPartner(PurchHeader_PT."Buy-from IC Partner Code", ICPartner_LT);
        ICSetup_LT.ChangeCompany(ICPartner_LT."Inbox Details");

        if ICSetup_LT.Get() and ICSetup_LT."Use Fashion IC" then
            PurchHeader_PT.TestField("BET FN Order Type Variable");
    end;

    procedure KillICDocsFromSourceDoc(var PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        PurchHeader_PT.TestField("BET FN Intercompany Dest Co");

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        if PurchLine_LT.FindSet(true) then
            repeat
                PurchLineCheckChange(PurchLine_LT, 0);

                PurchLine_LT."BET FN Intercompany Dest Co" := '';
                PurchLine_LT."BET FN Intercompany Dest Subt" := 0;
                PurchLine_LT."BET FN Intercompany Dest No" := '';
                PurchLine_LT."BET FN Intercompany Dest Ln No" := 0;
                PurchLine_LT.Modify();
            until PurchLine_LT.Next() = 0;

        SendICPurchOrder(PurchHeader_PT, true);

        PurchHeader_PT."BET FN Intercompany Dest Co" := '';
        PurchHeader_PT."BET FN Intercompany Dest Subt" := 0;
        PurchHeader_PT."BET FN Intercompany Dest No" := '';
        PurchHeader_PT.Modify();
    end;

    procedure KillICDocsFromDestinationDoc(var SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        WhseShpmtLine_LT: Record "Warehouse Shipment Line";
        QuantityInWHSShipmentFoundErr: Label 'Quantity in Whse. Shipment found for %1 %2.', Comment = '%1 %2';
    begin
        SalesHeader_PT.TestField("BET FN Intercompany Source Co");

        WhseShpmtLine_LT.Reset();
        WhseShpmtLine_LT.SetCurrentKey("Source No.", "Source Line No.", "Source Subtype", "Source Type");
        WhseShpmtLine_LT.SetRange("Source Type", Database::"Sales Line");
        WhseShpmtLine_LT.SetRange("Source Subtype", SalesHeader_PT."Document Type");
        WhseShpmtLine_LT.SetRange("Source No.", SalesHeader_PT."No.");
        if not WhseShpmtLine_LT.IsEmpty() then
            Error(QuantityInWHSShipmentFoundErr, SalesHeader_PT."Document Type", SalesHeader_PT."No.");

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");

        SalesLine_LT.SetFilter("Quantity Shipped", '<>%1', 0);
        if SalesLine_LT.FindFirst() then
            SalesLine_LT.TestField("Quantity Shipped", 0);

        SalesLine_LT.SetRange("Quantity Shipped");

        SalesLine_LT.ModifyAll("BET FN Intercompany Source Co", '');
        SalesLine_LT.ModifyAll("BET FN Intercompany Src Subt", 0);
        SalesLine_LT.ModifyAll("BET FN Intercompany Source No", '');
        SalesLine_LT.ModifyAll("BET FN Intercompany Src Ln No", 0);

        SendICSalesOrder(SalesHeader_PT, true);

        SalesHeader_PT."BET FN Intercompany Source Co" := '';
        SalesHeader_PT."BET FN Intercompany Src Subt" := 0;
        SalesHeader_PT."BET FN Intercompany Source No" := '';
        SalesHeader_PT.Modify();
    end;

    procedure CheckPurchHeaderLocationCode(PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        PurchHeader_PT.TestField("Location Code");

        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetFilter("Location Code", '<>%1', PurchHeader_PT."Location Code");
        if PurchLine_LT.FindFirst() then
            PurchLine_LT.TestField("Location Code", PurchHeader_PT."Location Code");
    end;

    procedure CheckRetShpHeaderLocationCode(ReturnShpmtHeader_PT: Record "Return Shipment Header")
    var
        ReturnShpmtLine_LT: Record "Return Shipment Line";
    begin
        ReturnShpmtHeader_PT.TestField("Location Code");

        ReturnShpmtLine_LT.Reset();
        ReturnShpmtLine_LT.SetRange("Document No.", ReturnShpmtHeader_PT."No.");
        ReturnShpmtLine_LT.SetRange(Type, ReturnShpmtLine_LT.Type::Item);
        ReturnShpmtLine_LT.SetFilter("Location Code", '<>%1', ReturnShpmtHeader_PT."Location Code");
        if ReturnShpmtLine_LT.FindFirst() then
            ReturnShpmtLine_LT.TestField("Location Code", ReturnShpmtHeader_PT."Location Code");
    end;

    procedure SalesLineCheckChange(NewSalesLine_PT: Record "Sales Line"; ChangedFieldNo_P: Integer)
    var
        Field_LT: Record "Field";
        PurchLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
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

        SalesLine_LT.Get(NewSalesLine_PT."Document Type", NewSalesLine_PT."Document No.", NewSalesLine_PT."Line No.");

        if PurchLine_LT.Get(PurchLine_LT."Document Type"::Order, SalesLine_LT."Purchase Order No.",
           SalesLine_LT."Purch. Order Line No.")
        then begin
            PurchLine_LT.CalcFields("BET FN Advertised Quantity");

            case ChangedFieldNo_P of
                NewSalesLine_PT.FieldNo(Quantity):
                    if (NewSalesLine_PT.Quantity * (PurchLine_LT."Quantity Received" + PurchLine_LT."BET FN Advertised Quantity") < 0) or
                        (Abs(NewSalesLine_PT.Quantity) < Abs(PurchLine_LT."Quantity Received" + PurchLine_LT."BET FN Advertised Quantity"))
                    then
                        NewSalesLine_PT.FieldError(NewSalesLine_PT.Quantity, StrSubstNo(MustNotBeLessThanErr, PurchLine_LT.FieldCaption("Quantity Received"),
                            PurchLine_LT.FieldCaption("BET FN Advertised Quantity"), CompanyName()));
                0: // delete
                    if (PurchLine_LT."Quantity Received" <> 0) or (PurchLine_LT."BET FN Advertised Quantity" <> 0) then
                        Error(YouCannotDeleteAlreadyAdvisedOrPostedErr, NewSalesLine_PT.TableCaption(), CompanyName());
                else
                    if (PurchLine_LT."Quantity Received" <> 0) or (PurchLine_LT."BET FN Advertised Quantity" <> 0) then begin
                        Field_LT.Get(Database::"Purchase Line", ChangedFieldNo_P);
                        Error(YouCannotChangeAlreadyAdvisedOrPostedErr, Field_LT."Field Caption", NewSalesLine_PT.TableCaption(), CompanyName());
                    end;
            end;
        end else begin
            SalesLine_LT.CalcFields("Whse. Outstanding Qty.");

            case ChangedFieldNo_P of
                NewSalesLine_PT.FieldNo(Quantity):
                    if (NewSalesLine_PT.Quantity * (SalesLine_LT."Quantity Shipped" + SalesLine_LT."Whse. Outstanding Qty.") < 0) or
                        (Abs(NewSalesLine_PT.Quantity) < Abs(SalesLine_LT."Quantity Shipped" + SalesLine_LT."Whse. Outstanding Qty."))
                    then
                        NewSalesLine_PT.FieldError(NewSalesLine_PT.Quantity, StrSubstNo(MustNotBeLessThanErr, SalesLine_LT.FieldCaption("Quantity Shipped"),
                            SalesLine_LT.FieldCaption("Whse. Outstanding Qty."), CompanyName()));
                0:// delete
                    // beterna IC TB 04.09.17 ...
                    //if (SalesLine_LT."Quantity Shipped" <> 0) OR (SalesLine_LT."Outst. Qty. in Warehouse" <> 0) then
                    if (SalesLine_LT."Qty. Shipped Not Invoiced" <> 0) or (SalesLine_LT."Whse. Outstanding Qty." <> 0) then
                        // ... beterna IC TB 04.09.17
                        Error(YouCannotDeleteAlreadyAllocatedOrPostedErr, NewSalesLine_PT.TableCaption(), CompanyName());
                else
                    // beterna IC TB 04.09.17 ...
                    //if (SalesLine_LT."Quantity Shipped" <> 0) OR (SalesLine_LT."Outst. Qty. in Warehouse" <> 0) then begin
                    if (SalesLine_LT."Qty. Shipped Not Invoiced" <> 0) or (SalesLine_LT."Whse. Outstanding Qty." <> 0) then begin
                        // ... beterna IC TB 04.09.17
                        Field_LT.Get(Database::"Purchase Line", ChangedFieldNo_P);
                        Error(YouCannotChangeAlreadyAllocatedOrPostedErr, Field_LT."Field Caption", NewSalesLine_PT.TableCaption(), CompanyName());
                    end;
            end;
        end;
    end;

    procedure CreateItemChargeAssPurch(ICInboxTransaction_PT: Record "IC Inbox Transaction"; PurchaseLine_PT: Record "Purchase Line")
    var
        ICInboxItemChargeAs2_LT: Record "BET FN IC Inbox Item Chrg";
        ICInboxItemChargeAs_LT: Record "BET FN IC Inbox Item Chrg";
        ICPartner_LT: Record "IC Partner";
        ItemChargeAssignmentPurch2_LT: Record "Item Charge Assignment (Purch)";
        ItemChargeAssignmentPurch_LT: Record "Item Charge Assignment (Purch)";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseLine_LT: Record "Purchase Line";
        DestSalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        DestSalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        DestSalesInvoiceHeader_LT: Record "Sales Invoice Header";
        DestSalesInvoiceLine_LT: Record "Sales Invoice Line";
        ItemChargeAssgntPurch_LC: Codeunit "Item Charge Assgnt. (Purch.)";
        TotalQty_L: Decimal;
    begin
        // BEDAV THK 28.02.17
        ICInboxItemChargeAs_LT.Reset();
        ICInboxItemChargeAs_LT.SetCurrentKey("IC Transaction No.", Type, Handled);
        ICInboxItemChargeAs_LT.SetRange("IC Transaction No.", ICInboxTransaction_PT."Transaction No.");
        ICInboxItemChargeAs_LT.SetRange(Type, ICInboxItemChargeAs_LT.Type::Purchase);
        ICInboxItemChargeAs_LT.SetRange(Handled, false);
        ICInboxItemChargeAs_LT.SetRange("Document Line No.", PurchaseLine_PT."BET FN Posted Sales Doc Ln No");
        if ICInboxItemChargeAs_LT.FindSet(true) then begin
            repeat
                ICInboxItemChargeAs2_LT.Get(ICInboxItemChargeAs_LT.Type, ICInboxItemChargeAs_LT."Document Type", ICInboxItemChargeAs_LT."Document No.", ICInboxItemChargeAs_LT."Document Line No.", ICInboxItemChargeAs_LT."Line No.");
                ItemChargeAssignmentPurch_LT.Reset();
                ItemChargeAssignmentPurch_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
                ItemChargeAssignmentPurch_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
                ItemChargeAssignmentPurch_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
                if not ItemChargeAssignmentPurch_LT.FindLast() then begin
                    ItemChargeAssignmentPurch_LT.Init();
                    ItemChargeAssignmentPurch_LT."Document Type" := PurchaseLine_PT."Document Type";
                    ItemChargeAssignmentPurch_LT."Document No." := PurchaseLine_PT."Document No.";
                    ItemChargeAssignmentPurch_LT."Document Line No." := PurchaseLine_PT."Line No.";
                    ItemChargeAssignmentPurch_LT."Item Charge No." := PurchaseLine_PT."No.";
                end;
                ItemChargeAssignmentPurch_LT."Unit Cost" := PurchaseLine_PT."Unit Cost";

                Clear(ItemChargeAssgntPurch_LC);
                case ICInboxItemChargeAs2_LT."Applies-to Sales Doc. Type" of
                    ICInboxItemChargeAs2_LT."Applies-to Sales Doc. Type"::Shipment:
                        begin
                            PurchRcptLine_LT.Reset();
                            PurchRcptLine_LT.SetCurrentKey("BET FN Shipment No", "BET FN Shipment Line No");
                            PurchRcptLine_LT.SetRange("BET FN Shipment No", ICInboxItemChargeAs2_LT."Applies-to Doc. No.");
                            PurchRcptLine_LT.SetRange("BET FN Shipment Line No", ICInboxItemChargeAs2_LT."Applies-to Doc. Line No.");
                            PurchRcptLine_LT.CalcSums(Quantity);
                            TotalQty_L := PurchRcptLine_LT.Quantity;
                            if PurchRcptLine_LT.FindSet() and (TotalQty_L > 0) then begin
                                ItemChargeAssgntPurch_LC.CreateRcptChargeAssgnt(PurchRcptLine_LT, ItemChargeAssignmentPurch_LT);

                                PurchRcptLine_LT.FindSet();
                                repeat
                                    CreateAssignmentPurch(PurchaseLine_PT, ItemChargeAssignmentPurch2_LT."Applies-to Doc. Type"::Receipt, PurchRcptLine_LT."Document No.", PurchRcptLine_LT."Line No.", ICInboxItemChargeAs2_LT."Qty. to Assign");
                                until PurchRcptLine_LT.Next() = 0;
                            end;
                        end;

                    ICInboxItemChargeAs2_LT."Applies-to Sales Doc. Type"::Invoice:
                        begin
                            ItemChargeAssgntPurch_LC.CreateDocChargeAssgnt(ItemChargeAssignmentPurch_LT, '');
                            ICPartner_LT.Get(ICInboxTransaction_PT."IC Partner Code");
                            DestSalesInvoiceHeader_LT.Reset();
                            DestSalesInvoiceHeader_LT.ChangeCompany(ICPartner_LT."Inbox Details");
                            DestSalesInvoiceHeader_LT.SetRange("Pre-Assigned No.", ICInboxItemChargeAs2_LT."Document No.");
                            if DestSalesInvoiceHeader_LT.FindFirst() then begin
                                DestSalesInvoiceLine_LT.Reset();
                                DestSalesInvoiceLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
                                if DestSalesInvoiceLine_LT.Get(DestSalesInvoiceHeader_LT."No.", ICInboxItemChargeAs2_LT."Applies-to Doc. Line No.") then
                                    PurchaseLine_LT.Reset();
                                PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
                                PurchaseLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
                                PurchaseLine_LT.SetRange("BET FN Posted Sales Doc No", DestSalesInvoiceLine_LT."Document No.");
                                PurchaseLine_LT.SetRange("BET FN Posted Sales Doc Ln No", DestSalesInvoiceLine_LT."Line No.");
                                if PurchaseLine_LT.FindSet() then
                                    repeat
                                        CreateAssignmentPurch(PurchaseLine_PT, ItemChargeAssignmentPurch2_LT."Applies-to Doc. Type"::Invoice, PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.", ICInboxItemChargeAs2_LT."Qty. to Assign");
                                    until PurchaseLine_LT.Next() = 0;
                            end;
                        end;

                    ICInboxItemChargeAs2_LT."Applies-to Sales Doc. Type"::"Credit Memo":
                        begin
                            ItemChargeAssgntPurch_LC.CreateDocChargeAssgnt(ItemChargeAssignmentPurch_LT, '');
                            ICPartner_LT.Get(ICInboxTransaction_PT."IC Partner Code");
                            DestSalesCrMemoHeader_LT.Reset();
                            DestSalesCrMemoHeader_LT.ChangeCompany(ICPartner_LT."Inbox Details");
                            DestSalesCrMemoHeader_LT.SetRange("Pre-Assigned No.", ICInboxItemChargeAs2_LT."Document No.");
                            if DestSalesCrMemoHeader_LT.FindFirst() then begin
                                DestSalesCrMemoLine_LT.Reset();
                                DestSalesCrMemoLine_LT.ChangeCompany(ICPartner_LT."Inbox Details");
                                if DestSalesCrMemoLine_LT.Get(DestSalesCrMemoHeader_LT."No.", ICInboxItemChargeAs2_LT."Applies-to Doc. Line No.") then
                                    PurchaseLine_LT.Reset();
                                PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
                                PurchaseLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
                                PurchaseLine_LT.SetRange("BET FN Posted Sales Doc No", DestSalesCrMemoLine_LT."Document No.");
                                PurchaseLine_LT.SetRange("BET FN Posted Sales Doc Ln No", DestSalesCrMemoLine_LT."Line No.");
                                if PurchaseLine_LT.FindSet() then
                                    repeat
                                        CreateAssignmentPurch(PurchaseLine_PT, ItemChargeAssignmentPurch2_LT."Applies-to Doc. Type"::"Credit Memo", PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.", ICInboxItemChargeAs2_LT."Qty. to Assign");
                                    until PurchaseLine_LT.Next() = 0;
                            end;
                        end;
                end;

                ICInboxItemChargeAs2_LT.Handled := true;
                ICInboxItemChargeAs2_LT.Modify();
            until ICInboxItemChargeAs_LT.Next() = 0;

            ItemChargeAssignmentPurch_LT.Reset();
            ItemChargeAssignmentPurch_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
            ItemChargeAssignmentPurch_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
            ItemChargeAssignmentPurch_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
            ItemChargeAssignmentPurch_LT.SetRange("Amount to Assign", 0);
            if not ItemChargeAssignmentPurch_LT.IsEmpty() then
                ItemChargeAssignmentPurch_LT.DeleteAll();
        end;
    end;

    procedure CreateAssignmentPurch(PurchaseLine_PT: Record "Purchase Line"; AppliesToDocType_P: Enum "Purchase Applies-to Document Type"; AppliesToDocNo_P: Code[20]; AppliesToDocLineNo_P: Integer; QtyToAssign_P: Decimal)
    var
        ItemChargeAssignmentPurch_LT: Record "Item Charge Assignment (Purch)";
    begin
        // BEDAV THK 28.02.17
        ItemChargeAssignmentPurch_LT.Reset();
        ItemChargeAssignmentPurch_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        ItemChargeAssignmentPurch_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        ItemChargeAssignmentPurch_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
        ItemChargeAssignmentPurch_LT.SetRange("Applies-to Doc. Type", AppliesToDocType_P);
        ItemChargeAssignmentPurch_LT.SetRange("Applies-to Doc. No.", AppliesToDocNo_P);
        ItemChargeAssignmentPurch_LT.SetRange("Applies-to Doc. Line No.", AppliesToDocLineNo_P);
        if ItemChargeAssignmentPurch_LT.FindSet(true) then begin
            ItemChargeAssignmentPurch_LT.Validate("Qty. to Assign", QtyToAssign_P);
            ItemChargeAssignmentPurch_LT.Modify();
        end;
    end;

    procedure CreateICInboxOutboxItemChargeAss(Type_P: Integer; DocType_P: Integer; DocNo_P: Code[20]; ICTransactionNo_P: Integer)
    var
        ICOutboxItemChargeAs_LT: Record "BET FN IC Outbx Item Chrg";
        ItemChargeAssignmentSales_LT: Record "Item Charge Assignment (Sales)";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        // BEDAV THK 17.02.17
        case Type_P of
            0:
                ;
            1:
                begin
                    ItemChargeAssignmentSales_LT.Reset();
                    ItemChargeAssignmentSales_LT.SetRange("Document Type", DocType_P);
                    ItemChargeAssignmentSales_LT.SetRange("Document No.", DocNo_P);
                    ItemChargeAssignmentSales_LT.SetFilter("Qty. to Assign", '<>%1', 0);
                    ItemChargeAssignmentSales_LT.SetFilter("Amount to Assign", '<>%1', 0);
                    if ItemChargeAssignmentSales_LT.FindSet() then
                        repeat
                            ICOutboxItemChargeAs_LT.Init();
                            ICOutboxItemChargeAs_LT.TransferFields(ItemChargeAssignmentSales_LT);

                            case ItemChargeAssignmentSales_LT."Applies-to Doc. Type" of
                                ItemChargeAssignmentSales_LT."Applies-to Doc. Type"::Invoice,
                                ItemChargeAssignmentSales_LT."Applies-to Doc. Type"::"Credit Memo":
                                    if SalesLine_LT.Get(ItemChargeAssignmentSales_LT."Applies-to Doc. Type",
                                        ItemChargeAssignmentSales_LT."Applies-to Doc. No.",
                                        ItemChargeAssignmentSales_LT."Applies-to Doc. Line No."
                                    ) then
                                        ICOutboxItemChargeAs_LT."Variant Code" := SalesLine_LT."Variant Code";
                                ItemChargeAssignmentSales_LT."Applies-to Doc. Type"::Shipment:
                                    if SalesShipmentLine_LT.Get(ItemChargeAssignmentSales_LT."Applies-to Doc. No.", ItemChargeAssignmentSales_LT."Applies-to Doc. Line No.") then
                                        ICOutboxItemChargeAs_LT."Variant Code" := SalesShipmentLine_LT."Variant Code";
                            end;

                            CreateICItemChargeAssignment(ICOutboxItemChargeAs_LT, ICTransactionNo_P, Type_P);
                        until ItemChargeAssignmentSales_LT.Next() = 0;
                end;
        end;
    end;

    procedure CreateICItemChargeAssignment(ICOutboxItemChargeAs_PT: Record "BET FN IC Outbx Item Chrg"; ICTransactionNo_P: Integer; Type_P: Integer)
    var
        ICOutboxItemChargeAs_LT: Record "BET FN IC Outbx Item Chrg";
    begin
        // BEDAV THK 17.02.17
        if ItemChargeAssBelongsToICLine(Type_P,
                                        ICOutboxItemChargeAs_PT."Applies-to Doc. Type",
                                        ICOutboxItemChargeAs_PT."Applies-to Doc. No.",
                                        ICOutboxItemChargeAs_PT."Applies-to Doc. Line No.")
        then begin
            if not ICOutboxItemChargeAs_LT.Get(ICOutboxItemChargeAs_PT.Type, ICOutboxItemChargeAs_PT."Document Type", ICOutboxItemChargeAs_PT."Document No.",
                                               ICOutboxItemChargeAs_PT."Document Line No.", ICOutboxItemChargeAs_PT."Line No.")
            then begin
                ICOutboxItemChargeAs_LT.Init();
                ICOutboxItemChargeAs_LT := ICOutboxItemChargeAs_PT;
                ICOutboxItemChargeAs_LT.Type := Type_P;
                case Type_P of
                    0:
                        begin
                            ICOutboxItemChargeAs_LT."Applies-to Purch. Doc. Type" := ICOutboxItemChargeAs_PT."Applies-to Doc. Type";
                            Clear(ICOutboxItemChargeAs_LT."Applies-to Sales Doc. Type");
                        end;
                    1:
                        begin
                            ICOutboxItemChargeAs_LT."Applies-to Sales Doc. Type" := ICOutboxItemChargeAs_PT."Applies-to Doc. Type";
                            Clear(ICOutboxItemChargeAs_LT."Applies-to Purch. Doc. Type");
                        end;
                end;
                ICOutboxItemChargeAs_LT.Insert();
            end;

            ICOutboxItemChargeAs_LT.TestField(Handled, false);
            ICOutboxItemChargeAs_LT."IC Transaction No." := ICTransactionNo_P;
            ICOutboxItemChargeAs_LT.Modify();
        end;
    end;

    procedure ItemChargeAssBelongsToICLine(Type_P: Integer; AppliesToDocType_P: Integer; AppliesToDocNo_P: Code[20]; AppliesToDocLineNo_P: Integer): Boolean
    var
        Customer_LT: Record Customer;
        SalesLine_LT: Record "Sales Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
    begin
        // BEDAV THK 17.02.17
        case Type_P of
            0:
                ;
            1:
                case AppliesToDocType_P of
                    2, 3:
                        if SalesLine_LT.Get(AppliesToDocType_P, AppliesToDocNo_P, AppliesToDocLineNo_P) then begin
                            Customer_LT.Get(SalesLine_LT."Sell-to Customer No.");
                            exit(Customer_LT."IC Partner Code" <> '');
                        end;
                    6:
                        if SalesShipmentHeader_LT.Get(AppliesToDocNo_P) then
                            exit(SalesShipmentHeader_LT."BET FN Intercompany Source No" <> '');
                    else
                        exit(false);
                end;
        end;
    end;

    procedure DeleteICItemChargeAssignment(Type_P: Integer; DocType_P: Integer; DocNo_P: Code[20]; ICTransactionNo_P: Integer)
    var
        ICOutboxItemChargeAs_LT: Record "BET FN IC Outbx Item Chrg";
    begin
        // BEDAV THK 17.02.17
        ICOutboxItemChargeAs_LT.Reset();
        ICOutboxItemChargeAs_LT.SetRange(Type, Type_P);
        ICOutboxItemChargeAs_LT.SetRange("Document Type", DocType_P);
        ICOutboxItemChargeAs_LT.SetRange("Document No.", DocNo_P);
        ICOutboxItemChargeAs_LT.SetRange(Handled, false);
        if not ICOutboxItemChargeAs_LT.IsEmpty() then
            ICOutboxItemChargeAs_LT.DeleteAll();
    end;

    procedure SetICTransactionNoInItemCharge(Type_P: Integer; DocType_P: Integer; DocNo_P: Code[20]; ICTransactionNo_P: Integer)
    var
        ICOutboxItemChargeAs_LT: Record "BET FN IC Outbx Item Chrg";
    begin
        // BEDAV THK 17.02.17
        ICOutboxItemChargeAs_LT.Reset();
        ICOutboxItemChargeAs_LT.SetRange(Type, Type_P);
        ICOutboxItemChargeAs_LT.SetRange("Document Type", DocType_P);
        ICOutboxItemChargeAs_LT.SetRange("Document No.", DocNo_P);
        if not ICOutboxItemChargeAs_LT.IsEmpty() then
            ICOutboxItemChargeAs_LT.ModifyAll("IC Transaction No.", ICTransactionNo_P);
    end;

    procedure SendICSalesOrderOnSalesHeaderDelete(SalesHeader_PT: Record "Sales Header")
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
    begin
        // beterna SKe 12.08.2019
        // Verknüpfte Einkaufsbestellung löschen, wenn Verkaufsauftrag gelöscht wird
        if (SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Order) or
            (SalesHeader_PT."Sell-to IC Partner Code" = '')
        then
            exit;

        if (SalesHeader_PT."BET FN Intercompany Source Co" <> '') then begin
            // Wenn Löschvorgang aus IC Update stammt, dann darf die Sales Order nicht erneut gesendet werden.
            ICInboxTransaction_LT.SetRange("Document Type", ICInboxTransaction_LT."Document Type"::Order);
            ICInboxTransaction_LT.SetRange("BET FN Delete Sales Order No", SalesHeader_PT."No.");
            ICInboxTransaction_LT.LockTable();
            if ICInboxTransaction_LT.IsEmpty() then
                SendICSalesOrder(SalesHeader_PT, true);
        end;

    end;

    procedure SendICPurchOrderOnPurchHeaderDelete(PurchaseHeader_PT: Record "Purchase Header")
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
    begin
        // beterna SKe 12.08.2019
        // Verknüpfter Verkaufsauftrag löschen, wenn Einkaufsbestellung gelöscht wird
        if (PurchaseHeader_PT."Document Type" <> PurchaseHeader_PT."Document Type"::Order) or
            (PurchaseHeader_PT."Buy-from IC Partner Code" = '')
        then
            exit;

        if (PurchaseHeader_PT."BET FN Intercompany Dest Co" <> '') then begin
            // Wenn Löschvorgang aus IC Update stammt, dann darf die Purchase Order nicht erneut gesendet werden.
            ICInboxTransaction_LT.SetRange("Document Type", ICInboxTransaction_LT."Document Type"::Order);
            ICInboxTransaction_LT.SetRange("BET FN Delete Purchase Ord No", PurchaseHeader_PT."No.");
            ICInboxTransaction_LT.LockTable();
            if ICInboxTransaction_LT.IsEmpty() then
                SendICPurchOrder(PurchaseHeader_PT, true);
        end;

    end;

    procedure SetICInboxDocumentTypeFN(var ICInboxTransaction_PT: Record "IC Inbox Transaction")
    begin
        // beterna SKe 10.02.2020
        if ICInboxTransaction_PT."Document Type" = ICInboxTransaction_PT."Document Type"::" " then
            ICInboxTransaction_PT."Document Type" := ICInboxTransaction_PT."Document Type"
    end;

    procedure SetICOutboxDocumentTypeFN(var ICOutboxTransaction_PT: Record "IC Outbox Transaction")
    begin
        // beterna SKe 10.02.2020
        if ICOutboxTransaction_PT."Document Type" = ICOutboxTransaction_PT."Document Type"::" " then
            ICOutboxTransaction_PT."Document Type" := ICOutboxTransaction_PT."Document Type"
    end;

    procedure ResetICSourceCompanyInSalesDoc(var SalesHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 25.06.2019
        // IC Source Company zurücksetzen
        if (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice, SalesHeader_PT."Document Type"::"Credit Memo"]) and
    (SalesHeader_PT."Sell-to IC Partner Code" <> '') then
            SalesHeader_PT."BET FN Intercompany Source Co" := '';
        SalesHeader_PT.Modify();

    end;

    procedure SendICSalesOrderOnRelease(var SalesHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 20.06.2019
        // Verkaufsauftrag per IC senden bei Freigabe
        SendICSalesOrder(SalesHeader_PT, false);
        CheckItemChargeForIC(SalesHeader_PT, true); // BEDAV THK 17.02.17
    end;

    procedure CheckItemChargeForIC(SalesHeader_PT: Record "Sales Header"; Release_P: Boolean)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // BEDAV THK 17.02.17
        // IC Artikel Zu-/Abschl.-Zuweisung
        if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice, SalesHeader_PT."Document Type"::"Credit Memo"]) then
            exit;

        if SalesHeader_PT."Sell-to IC Partner Code" = '' then
            exit;

        Clear(ICPostingMgt_LC);
        if Release_P then
            ICPostingMgt_LC.CreateICInboxOutboxItemChargeAss(1, SalesHeader_PT."Document Type".AsInteger(), SalesHeader_PT."No.", 0)
        else
            ICPostingMgt_LC.DeleteICItemChargeAssignment(1, SalesHeader_PT."Document Type".AsInteger(), SalesHeader_PT."No.", 0);
    end;

    procedure CopyICFieldsToGLEntry(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        GLEntry."BET FN Intercompany Transac No" := GenJournalLine."BET FN Intercompany Transac No";
    end;


    #region EventPublisher
    [IntegrationEvent(false, false)]
    local procedure OnBeforeSendICSalesOrder(SalesHeader: Record "Sales Header"; IsDelete: Boolean; IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyCreatedSalesHeader_UpdateICDocsFromSourceDoc(var SalesHeader: Record "Sales Header"; SourcePurchaseHeader: Record "Purchase Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyCreatedSalesLine_UpdateICDocsFromSourceDoc(var SalesLine: Record "Sales Line"; PurchaseLine: Record "Purchase Line"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyCreatedSalesHeader_CreateRetOrderFromInboxTrans(var SalesHeader: Record "Sales Header"; ReturnShipmentHeader: Record "Return Shipment Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyCreatedSalesLine_CreateRetOrderFromInboxTrans(var SalesLine: Record "Sales Line"; ReturnShipmentLine: Record "Return Shipment Line"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure UpdateICSalesHeader_OnBeforeModifySalesHeader(var SalesHeader: Record "Sales Header"; SourcePurchaseHeader: Record "Purchase Header"; InBoxDetails: Text[250]; ModifySalesHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyCreatedPurchaseHeader_UpdateICDocsFromDestinationDoc(var PurchaseHeader: Record "Purchase Header"; DestinationSalesHeader: Record "Sales Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateICDocsFromDestinationDoc(ICInboxTransaction: Record "IC Inbox Transaction"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('obsolete, use OnBeforeModifyWarehouseReceiptHeaderEx instead', '22.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyWarehouseReceiptHeader(SalesShipmentHeader: Record "Sales Shipment Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyWarehouseReceiptHeaderEx(ICInboxTransaction: Record "IC Inbox Transaction"; SalesShipmentHeader: Record "Sales Shipment Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;

    [Obsolete('obsolete, use OnAfterModifyWarehouseReceiptHeaderEx instead', '22.4')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyWarehouseReceiptHeader(SalesShipmentHeader: Record "Sales Shipment Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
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
    #endregion
}