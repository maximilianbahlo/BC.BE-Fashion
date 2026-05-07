/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
codeunit 5079399 "BET FN Currency Plan Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Advice Line" = r,
                              tabledata "BET FN Curr Plan Purch Withdr" = ri,
                              tabledata "BET FN Currency Plan Line" = rmid,
                              tabledata "BET FN Currency Plan Purchase" = rm,
                              tabledata "BET FN Currency Plan Header" = rm,
                              tabledata "BET FN CurrPlanPurchWithdr Ent" = rmid,
                              tabledata "Currency" = r,
                              tabledata "Currency Exchange Rate" = r,
                              tabledata "Purchase Header" = rm,
                              tabledata "Purchase Line" = rm,
                              tabledata "Warehouse Request" = rd;

    trigger OnRun()
    begin
    end;
    /// <summary>
    /// ---GetPurchaseOrders.
    /// </summary>
    /// <param name="BETFNCurrencyPlanHeader">VAR Record "BET FN Currency Plan Header".</param>
    internal procedure GetPurchaseOrders(var BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header")
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        DialogArray_L: array[2] of Text;
        NextLineNo: Integer;
        NoOrderLinesFoundForFilterErr: Label 'No order lines found with the following filter %1.', Comment = 'DEU = Keine Bestellzeilen mit folgenden Filter %1 gefunden.';
        GetOrderLinesLbl: Label 'Get order lines', Comment = 'DEU = Hole Bestellzeilen';
        StatusIsNotOpenErr: Label 'The status must be "Open" for record %1.', Comment = '%1 = Document No.';
    begin
        if BETFNCurrencyPlanHeader.Status <> BETFNCurrencyPlanHeader.Status::Open then
            Error(StatusIsNotOpenErr, BETFNCurrencyPlanHeader."Document No.");
        BETFNCurrencyPlanLine.Reset();
        BETFNCurrencyPlanLine.SetCurrentKey("Document No.", "Order No.");
        BETFNCurrencyPlanLine.SetRange("Document No.", BETFNCurrencyPlanHeader."Document No.");
        if BETFNCurrencyPlanLine.FindLast() then
            NextLineNo := BETFNCurrencyPlanLine."Line No."
        else
            NextLineNo := 0;

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        if BETFNCurrencyPlanHeader."Vendor No." <> '' then
            PurchaseLine.SetRange("Buy-from Vendor No.", BETFNCurrencyPlanHeader."Vendor No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("BET FN Currency Plan Document", '');
        if BETFNCurrencyPlanHeader.Season <> '' then
            PurchaseLine.SetRange("BET FN Order Season", BETFNCurrencyPlanHeader.Season);
        PurchaseLine.SetRange("Currency Code", BETFNCurrencyPlanHeader."Currency Code");

        OnAfterFilterPurchaseLine(PurchaseLine, BETFNCurrencyPlanHeader);

        if PurchaseLine.IsEmpty() then
            Error(NoOrderLinesFoundForFilterErr, PurchaseLine.GetFilters());

        Clear(DialogMgt);
        Clear(DialogArray_L);

        DialogArray_L[1] := PurchaseHeader.TableCaption();

        DialogMgt.OpenDialogMultiLine(1, DialogArray_L, GetOrderLinesLbl);
        DialogMgt.UpdateCountArray(1, PurchaseLine.Count(), false);

        if PurchaseLine.FindSet() then
            repeat
                DialogMgt.UpdateDialogMultiLine(1, 0);
                PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");

                if ((PurchaseLine."BET FN Currency Plan Document" = '') or (PurchaseLine."BET FN Currency Plan Document" = BETFNCurrencyPlanHeader."Document No."))
                    and (PurchaseHeader.Status = PurchaseHeader.Status::Released) then begin
                    BETFNCurrencyPlanLine.Reset();
                    BETFNCurrencyPlanLine.SetRange("Order No.", PurchaseLine."Document No.");
                    BETFNCurrencyPlanLine.SetRange("Expected Receipt Date", PurchaseLine."Expected Receipt Date");
                    OnAfterFilterCurrencyPlanLine(BETFNCurrencyPlanLine, PurchaseLine, BETFNCurrencyPlanHeader);
                    if not BETFNCurrencyPlanLine.FindFirst() then
                        CreateCurrencyPlanLine(BETFNCurrencyPlanLine, PurchaseLine, BETFNCurrencyPlanHeader, NextLineNo);
                end;
            until PurchaseLine.Next() = 0;
        DialogMgt.CloseDialog();
    end;

    /// <summary>
    /// CalculateConsumption.
    /// </summary>
    /// <param name="BETFNCurrencyPlanHeader">Record "BET FN Currency Plan Header".</param>
    internal procedure CalculateConsumption(BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header")
    var
        BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line";
        StatusIsNotOpenErr: Label 'The status must be "Open" for record %1.', Comment = '%1 = Document No.';
    begin
        if BETFNCurrencyPlanHeader.Status <> BETFNCurrencyPlanHeader.Status::Open then
            Error(StatusIsNotOpenErr, BETFNCurrencyPlanHeader."Document No.");

        BETFNCurrencyPlanLine.Reset();
        BETFNCurrencyPlanLine.SetRange("Document No.", BETFNCurrencyPlanHeader."Document No.");
        if BETFNCurrencyPlanLine.FindFirst() then
            repeat
                CalculateConsumptionLine(BETFNCurrencyPlanHeader, BETFNCurrencyPlanLine);
            until BETFNCurrencyPlanLine.Next() = 0;
    end;

    /// <summary>
    /// ---CalculateConsumption.
    /// </summary>
    /// <param name="BETFNCurrencyPlanHeader">Record "BET FN Currency Plan Header".</param>
    internal procedure "---CalculateConsumption"(BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header")
    var
        BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line";
        BETFNCurrencyPlanPurchase: Record "BET FN Currency Plan Purchase";
        BETFNCurrPlanPurchWithdr: Record "BET FN Curr Plan Purch Withdr";
        BETFNCurrPlanPurchWithdr2: Record "BET FN Curr Plan Purch Withdr";
        BETFNCurrPlanPurchWithdrEnt: Record "BET FN CurrPlanPurchWithdr Ent";
        NextLine: Integer;
        OutstandingAmount: Decimal;
        NextItem: Integer;
        AmountIsOk: Boolean;
        StatusIsNotOpenErr: Label 'The status must be "Open" for record %1.', Comment = '%1 = Document No.';
    begin
        if BETFNCurrencyPlanHeader.Status <> BETFNCurrencyPlanHeader.Status::Open then
            Error(StatusIsNotOpenErr, BETFNCurrencyPlanHeader."Document No.");

        AmountIsOk := false;
        BETFNCurrencyPlanPurchase.Reset();
        if BETFNCurrencyPlanHeader."Bank Account" <> '' then
            BETFNCurrencyPlanPurchase.SetRange("Bank Account", BETFNCurrencyPlanHeader."Bank Account");
        BETFNCurrencyPlanPurchase.SetRange(Currency, BETFNCurrencyPlanHeader."Currency Code");

        BETFNCurrencyPlanLine.Reset();
        BETFNCurrencyPlanLine.SetRange("Document No.", BETFNCurrencyPlanHeader."Document No.");
        if BETFNCurrencyPlanLine.FindFirst() then
            repeat
                BETFNCurrencyPlanLine.CalcFields("Planned Amount");
                if BETFNCurrencyPlanLine."Planned Amount" < BETFNCurrencyPlanLine.Amount then begin

                    BETFNCurrencyPlanPurchase.SetFilter("First Working Day", '<=%1', BETFNCurrencyPlanLine."Expected Due Date");
                    BETFNCurrencyPlanPurchase.SetFilter("Last Working Day", '>=%1', BETFNCurrencyPlanLine."Expected Due Date");
                    //CurrencyPurchase_LT.SetRange(Date,CALCDATE('-LM',
                    //BETFNCurrencyPlanLine."Expected Due Date"),CALCDATE('LM',BETFNCurrencyPlanLine."Expected Due Date"));

                    if BETFNCurrencyPlanPurchase.FindFirst() then
                        repeat
                            BETFNCurrencyPlanPurchase.CalcFields(BETFNCurrencyPlanPurchase."Amount (Planned)");
                            if BETFNCurrencyPlanPurchase.Amount - BETFNCurrencyPlanPurchase."Amount (Planned)" > 0 then begin
                                BETFNCurrPlanPurchWithdr.Reset();
                                BETFNCurrPlanPurchWithdr.SetCurrentKey("Bank Account", "Forward Contract", "Withdrawals No.");
                                BETFNCurrPlanPurchWithdr.SetRange("Bank Account", BETFNCurrencyPlanPurchase."Bank Account");
                                BETFNCurrPlanPurchWithdr.SetRange("Forward Contract", BETFNCurrencyPlanPurchase."Forward Contract");
                                if BETFNCurrPlanPurchWithdr.FindLast() then
                                    NextItem := BETFNCurrPlanPurchWithdr."Withdrawals No."
                                else
                                    NextItem := 0;

                                BETFNCurrPlanPurchWithdr2.Init();
                                BETFNCurrPlanPurchWithdr2."Bank Account" := BETFNCurrencyPlanPurchase."Bank Account";
                                BETFNCurrPlanPurchWithdr2."Forward Contract" := BETFNCurrencyPlanPurchase."Forward Contract";
                                NextItem := NextItem + 1;
                                BETFNCurrPlanPurchWithdr2."Withdrawals No." := NextItem;
                                BETFNCurrPlanPurchWithdr2.Currency := BETFNCurrencyPlanPurchase.Currency;
                                BETFNCurrPlanPurchWithdr2."Currency Factor" := BETFNCurrencyPlanPurchase."Currency Factor";
                                BETFNCurrPlanPurchWithdr2.Insert();

                                BETFNCurrPlanPurchWithdrEnt.Init();
                                BETFNCurrPlanPurchWithdrEnt."Currency Plan No." := BETFNCurrencyPlanHeader."Document No.";
                                BETFNCurrPlanPurchWithdrEnt."Currency Plan Line No." := BETFNCurrencyPlanLine."Line No.";
                                BETFNCurrPlanPurchWithdrEnt."Bank Account" := BETFNCurrPlanPurchWithdr2."Bank Account";
                                BETFNCurrPlanPurchWithdrEnt."Forward Contract" := BETFNCurrPlanPurchWithdr2."Forward Contract";
                                BETFNCurrPlanPurchWithdrEnt."Withdrawals No." := BETFNCurrPlanPurchWithdr2."Withdrawals No.";
                                NextLine := NextLine + 1;
                                BETFNCurrPlanPurchWithdrEnt."Line No." := NextLine;
                                BETFNCurrPlanPurchWithdrEnt.Currency := BETFNCurrencyPlanPurchase.Currency;
                                BETFNCurrPlanPurchWithdrEnt."Currency Factor" := BETFNCurrencyPlanPurchase."Currency Factor";
                                BETFNCurrencyPlanLine.CalcFields("Planned Amount");
                                OutstandingAmount := (BETFNCurrencyPlanLine.Amount - BETFNCurrencyPlanLine."Planned Amount");
                                if BETFNCurrencyPlanPurchase.Amount - BETFNCurrencyPlanPurchase."Amount (Planned)" >= OutstandingAmount then begin
                                    BETFNCurrPlanPurchWithdrEnt.Validate(Amount, OutstandingAmount);
                                    AmountIsOk := true;
                                end else begin
                                    BETFNCurrPlanPurchWithdrEnt.Validate(Amount, BETFNCurrencyPlanPurchase.Amount - BETFNCurrencyPlanPurchase."Amount (Planned)");
                                    AmountIsOk := false;
                                end;
                                BETFNCurrPlanPurchWithdrEnt.Insert();
                            end;
                        until (AmountIsOk) or (BETFNCurrencyPlanPurchase.Next() = 0);
                end;

                BETFNCurrencyPlanLine.CalcFields("Planned Amount");
                BETFNCurrencyPlanLine.Difference := BETFNCurrencyPlanLine.Amount <> BETFNCurrencyPlanLine."Planned Amount";
                BETFNCurrencyPlanLine.Modify();
            until BETFNCurrencyPlanLine.Next() = 0;
    end;

    /// <summary>
    /// CalculateConsumptionLine.
    /// </summary>
    /// <param name="BETFNCurrencyPlanHeader">Record "BET FN Currency Plan Header".</param>
    /// <param name="BETFNCurrencyPlanLine">VAR Record "BET FN Currency Plan Line".</param>
    internal procedure CalculateConsumptionLine(BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header"; var BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line")
    var
        BETFNCurrencyPlanPurchase: Record "BET FN Currency Plan Purchase";
        BETFNCurrPlanPurchWithdr: Record "BET FN Curr Plan Purch Withdr";
        BETFNCurrPlanPurchWithdr2: Record "BET FN Curr Plan Purch Withdr";
        BETFNCurrPlanPurchWithdrEnt: Record "BET FN CurrPlanPurchWithdr Ent";
        NextLine: Integer;
        OutstandingAmount: Decimal;
        NextItem: Integer;
        AmountIsOk: Boolean;
        StatusIsNotOpenErr: Label 'The status must be "Open" for record %1.', Comment = '%1 = Document No.';
    begin
        if BETFNCurrencyPlanHeader.Status <> BETFNCurrencyPlanHeader.Status::Open then
            Error(StatusIsNotOpenErr, BETFNCurrencyPlanHeader."Document No.");
        AmountIsOk := false;
        BETFNCurrencyPlanPurchase.Reset();
        if BETFNCurrencyPlanHeader."Bank Account" <> '' then
            BETFNCurrencyPlanPurchase.SetRange("Bank Account", BETFNCurrencyPlanHeader."Bank Account");
        BETFNCurrencyPlanPurchase.SetRange(Currency, BETFNCurrencyPlanHeader."Currency Code");

        BETFNCurrencyPlanLine.CalcFields("Planned Amount");
        if BETFNCurrencyPlanLine."Planned Amount" < BETFNCurrencyPlanLine.Amount then begin

            BETFNCurrencyPlanPurchase.SetFilter("First Working Day", '<=%1', BETFNCurrencyPlanLine."Expected Due Date");
            BETFNCurrencyPlanPurchase.SetFilter("Last Working Day", '>=%1', BETFNCurrencyPlanLine."Expected Due Date");
            //CurrencyPurchase_LT.SetRange(Date,CALCDATE('-LM',
            //BETFNCurrencyPlanLineLT."Expected Due Date"),CALCDATE('LM',BETFNCurrencyPlanLineLT."Expected Due Date"));

            if BETFNCurrencyPlanPurchase.FindFirst() then
                repeat
                    BETFNCurrencyPlanPurchase.CalcFields(BETFNCurrencyPlanPurchase."Amount (Planned)");
                    if BETFNCurrencyPlanPurchase.Amount - BETFNCurrencyPlanPurchase."Amount (Planned)" > 0 then begin
                        BETFNCurrPlanPurchWithdr.Reset();
                        BETFNCurrPlanPurchWithdr.SetCurrentKey("Bank Account", "Forward Contract", "Withdrawals No.");
                        BETFNCurrPlanPurchWithdr.SetRange("Bank Account", BETFNCurrencyPlanPurchase."Bank Account");
                        BETFNCurrPlanPurchWithdr.SetRange("Forward Contract", BETFNCurrencyPlanPurchase."Forward Contract");
                        if BETFNCurrPlanPurchWithdr.FindLast() then
                            NextItem := BETFNCurrPlanPurchWithdr."Withdrawals No."
                        else
                            NextItem := 0;

                        BETFNCurrPlanPurchWithdr2.Init();
                        BETFNCurrPlanPurchWithdr2."Bank Account" := BETFNCurrencyPlanPurchase."Bank Account";
                        BETFNCurrPlanPurchWithdr2."Forward Contract" := BETFNCurrencyPlanPurchase."Forward Contract";
                        NextItem := NextItem + 1;
                        BETFNCurrPlanPurchWithdr2."Withdrawals No." := NextItem;
                        BETFNCurrPlanPurchWithdr2.Currency := BETFNCurrencyPlanPurchase.Currency;
                        BETFNCurrPlanPurchWithdr2."Currency Factor" := BETFNCurrencyPlanPurchase."Currency Factor";
                        BETFNCurrPlanPurchWithdr2.Insert();

                        BETFNCurrPlanPurchWithdrEnt.Init();
                        BETFNCurrPlanPurchWithdrEnt."Currency Plan No." := BETFNCurrencyPlanHeader."Document No.";
                        BETFNCurrPlanPurchWithdrEnt."Currency Plan Line No." := BETFNCurrencyPlanLine."Line No.";
                        BETFNCurrPlanPurchWithdrEnt."Bank Account" := BETFNCurrPlanPurchWithdr2."Bank Account";
                        BETFNCurrPlanPurchWithdrEnt."Forward Contract" := BETFNCurrPlanPurchWithdr2."Forward Contract";
                        BETFNCurrPlanPurchWithdrEnt."Withdrawals No." := BETFNCurrPlanPurchWithdr2."Withdrawals No.";
                        NextLine := NextLine + 1;
                        BETFNCurrPlanPurchWithdrEnt."Line No." := NextLine;
                        BETFNCurrPlanPurchWithdrEnt.Currency := BETFNCurrencyPlanPurchase.Currency;
                        BETFNCurrPlanPurchWithdrEnt."Currency Factor" := BETFNCurrencyPlanPurchase."Currency Factor";
                        BETFNCurrencyPlanLine.CalcFields("Planned Amount");
                        OutstandingAmount := (BETFNCurrencyPlanLine.Amount - BETFNCurrencyPlanLine."Planned Amount");
                        if BETFNCurrencyPlanPurchase.Amount - BETFNCurrencyPlanPurchase."Amount (Planned)" >= OutstandingAmount then begin
                            BETFNCurrPlanPurchWithdrEnt.Validate(Amount, OutstandingAmount);
                            AmountIsOk := true;
                        end else begin
                            BETFNCurrPlanPurchWithdrEnt.Validate(Amount, BETFNCurrencyPlanPurchase.Amount - BETFNCurrencyPlanPurchase."Amount (Planned)");
                            AmountIsOk := false;
                        end;
                        BETFNCurrPlanPurchWithdrEnt.Insert();
                    end;
                until (AmountIsOk) or (BETFNCurrencyPlanPurchase.Next() = 0);
        end;

        BETFNCurrencyPlanLine.CalcFields("Planned Amount");
        BETFNCurrencyPlanLine.Difference := BETFNCurrencyPlanLine.Amount <> BETFNCurrencyPlanLine."Planned Amount";
        BETFNCurrencyPlanLine.Modify();

    end;

    /// <summary>
    /// ReleaseCurrencyPlan.
    /// </summary>
    /// <param name="BETFNCurrencyPlanHeader">VAR Record "BET FN Currency Plan Header".</param>
    internal procedure ReleaseCurrencyPlan(var BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header")
    var
        BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLine2_LT: Record "Purchase Line";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        ConfirmManagement: Codeunit "Confirm Management";
        WhsePurchRelease: Codeunit "Whse.-Purch. Release";
        AcceptOrderInLetterOfCreditQst: Label 'Accept order in letter of credit?', Comment = 'DEU = Bestellung in Akkreditiv übernehmen?';
        PurchaseHeaderStatusIsNotReleasedErr: Label 'The status must be "Released" for record %1 %2.', Comment = '%1 = Document Type, %2 = Document No.';
        StatusIsNotOpenErr: Label 'The status must be "Open" for record %1.', Comment = '%1 = Document No.';
        DocumentNoIsNotIdenticalErr: Label 'The Document No. is not identical for the records %1 %2 and %3 %4', Comment = '%1 = PurchaseLine_LT.TableCaption, %2 = PurchaseLine_LT."Document No.", %3 = BETFNCurrencyPlanLine.TableCaption, %4 = BETFNCurrencyPlanLine."Document No."';
        AmountIsNotIdenticalErr: Label 'The amount for record %1 %2 is not identical for the fields %3 and %4', Comment = '%1 = BETFNCurrencyPlanHeader.TableCaption, %2 = BETFNCurrencyPlanHeader."Document No.", %3 = BETFNCurrencyPlanHeader.FieldCaption("Planned Amount"), %4 = BETFNCurrencyPlanHeader.FieldCaption(Amount)';
    begin
        if BETFNCurrencyPlanHeader.Status <> BETFNCurrencyPlanHeader.Status::Open then
            Error(StatusIsNotOpenErr, BETFNCurrencyPlanHeader."Document No.");
        BETFNCurrencyPlanHeader.CalcFields(Amount, "Planned Amount");
        if BETFNCurrencyPlanHeader."Planned Amount" <> BETFNCurrencyPlanHeader.Amount then
            Error(AmountIsNotIdenticalErr, BETFNCurrencyPlanHeader.TableCaption(), BETFNCurrencyPlanHeader."Document No.", BETFNCurrencyPlanHeader.FieldCaption("Planned Amount"), BETFNCurrencyPlanHeader.FieldCaption(Amount));
        if not ConfirmManagement.GetResponse(AcceptOrderInLetterOfCreditQst, false) then
            exit;

        BETFNCurrencyPlanLine.Reset();
        BETFNCurrencyPlanLine.SetCurrentKey("Document No.", "Order No.");
        BETFNCurrencyPlanLine.SetRange("Document No.", BETFNCurrencyPlanHeader."Document No.");
        if BETFNCurrencyPlanLine.FindSet() then
            repeat
                PurchaseHeader.Get(PurchaseLine_LT."Document Type"::Order, BETFNCurrencyPlanLine."Order No.");
                if PurchaseHeader.Status <> PurchaseHeader.Status::Released then
                    Error(PurchaseHeaderStatusIsNotReleasedErr, PurchaseHeader."Document Type", PurchaseHeader."No.");
                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("Document Type", PurchaseHeader."Document Type");
                PurchaseLine_LT.SetRange("Document No.", BETFNCurrencyPlanLine."Order No.");
                PurchaseLine_LT.SetRange("Expected Receipt Date", BETFNCurrencyPlanLine."Expected Receipt Date");
                if PurchaseLine_LT.FindFirst() then begin
                    ReleasePurchaseDocument.Reopen(PurchaseHeader);
                    repeat
                        if PurchaseLine_LT."Document No." <> '' then
                            if PurchaseLine_LT."Document No." <> BETFNCurrencyPlanLine."Order No." then
                                Error(DocumentNoIsNotIdenticalErr, PurchaseLine_LT.TableCaption(), PurchaseLine_LT."Document No.", BETFNCurrencyPlanLine.TableCaption(), BETFNCurrencyPlanLine."Order No.");
                        PurchaseLine2_LT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.");
                        PurchaseLine2_LT."BET FN Currency Plan Document" := BETFNCurrencyPlanLine."Document No.";
                        PurchaseLine2_LT.Modify();
                    until PurchaseLine_LT.Next() = 0;
                    if BETFNCurrencyPlanHeader."Currency Code" <> '' then
                        PurchaseHeader.Validate("Currency Factor", CalculateCurrencyFactor(BETFNCurrencyPlanHeader));

                    PurchaseHeader."BET FN Currency Plan Document" := BETFNCurrencyPlanLine."Document No.";

                    PurchaseHeader.Modify();

                    DeleteWhseRequest(PurchaseHeader);

                    PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
                    WhsePurchRelease.Release(PurchaseHeader);
                    //ReleasePurchaseDocument.Run(PurchaseHeader);
                end;
            until BETFNCurrencyPlanLine.Next() = 0;
        BETFNCurrencyPlanHeader.Status := BETFNCurrencyPlanHeader.Status::Released;
        BETFNCurrencyPlanHeader.Modify();
    end;

    /// <summary>
    /// ReOpenCurrencyPlan.
    /// </summary>
    /// <param name="BETFNCurrencyPlanHeader">VAR Record "BET FN Currency Plan Header".</param>
    internal procedure ReOpenCurrencyPlan(var BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header")
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line";
        BETFNCurrPlanPurchWithdrEnt: Record "BET FN CurrPlanPurchWithdr Ent";
        ConfirmManagement: Codeunit "Confirm Management";
        ResetOrdersQst: Label 'Reset orders?', Comment = 'DEU = Bestellungen zurücksetzen?';
        StatusIsNotReleasedErr: Label 'The status must be "Released" for record %1.', Comment = '%1 = Document No.';
        PurchaseHeaderStatusIsNotReleasedErr: Label 'The status must be "released" for record %1 %2.', Comment = '%1 = Document Type, %2 = Document No.';
    begin
        if BETFNCurrencyPlanHeader.Status <> BETFNCurrencyPlanHeader.Status::Released then
            Error(StatusIsNotReleasedErr, BETFNCurrencyPlanHeader."Document No.");
        if not ConfirmManagement.GetResponse(ResetOrdersQst, false) then
            exit;
        BETFNCurrencyPlanLine.Reset();
        BETFNCurrencyPlanLine.SetCurrentKey("Document No.", "Order No.");
        BETFNCurrencyPlanLine.SetRange("Document No.", BETFNCurrencyPlanHeader."Document No.");
        if BETFNCurrencyPlanLine.FindSet() then
            repeat
                PurchaseHeader.Get(PurchaseLine_LT."Document Type"::Order, BETFNCurrencyPlanLine."Order No.");
                if PurchaseHeader.Status <> PurchaseHeader.Status::Released then
                    Error(PurchaseHeaderStatusIsNotReleasedErr, PurchaseHeader."Document Type", PurchaseHeader."No.");
                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("Document Type", PurchaseHeader."Document Type");
                PurchaseLine_LT.SetRange("Document No.", BETFNCurrencyPlanLine."Order No.");
                PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
                PurchaseLine_LT.SetRange("Expected Receipt Date", BETFNCurrencyPlanLine."Expected Receipt Date");
                if PurchaseLine_LT.FindFirst() then
                    repeat
                        PurchaseLine_LT."BET FN Currency Plan Document" := '';
                        PurchaseLine_LT.Modify();
                    until PurchaseLine_LT.Next() = 0;
                PurchaseHeader."BET FN Currency Plan Document" := '';
                PurchaseHeader.Modify();
            until BETFNCurrencyPlanLine.Next() = 0;
        BETFNCurrPlanPurchWithdrEnt.Reset();
        BETFNCurrPlanPurchWithdrEnt.SetRange("Currency Plan No.", BETFNCurrencyPlanLine."Document No.");
        if not BETFNCurrPlanPurchWithdrEnt.IsEmpty() then
            repeat
                BETFNCurrPlanPurchWithdrEnt.DeleteAll(true);
            until BETFNCurrPlanPurchWithdrEnt.Next() = 0;
        BETFNCurrencyPlanHeader.Status := BETFNCurrencyPlanHeader.Status::Open;
        BETFNCurrencyPlanHeader.Modify();
    end;

    /// <summary>
    /// CalculateCurrencyFactor(CurrencyPlanHeader_PT: Record BET FN Currency Plan Header) Währungsfaktor.
    /// </summary>
    /// <param name="BETFNCurrencyPlanHeader">Currency plan header used to derive the currency factor.</param>
    /// <returns>Calculated currency factor for the currency plan header.</returns>
    internal procedure CalculateCurrencyFactor(BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header") CalculatedCurrencyFactor: Decimal
    begin
        BETFNCurrencyPlanHeader.CalcFields("Planned Amount", "Planned Amount (LCY)");
        if BETFNCurrencyPlanHeader."Planned Amount (LCY)" = 0 then
            CalculatedCurrencyFactor := 0
        else
            CalculatedCurrencyFactor := BETFNCurrencyPlanHeader."Planned Amount" / BETFNCurrencyPlanHeader."Planned Amount (LCY)";
    end;

    /// <summary>
    /// Converts an amount from a foreign currency (FCY) to local currency (LCY).
    /// </summary>
    /// <param name="Date">Exchange rate date.</param>
    /// <param name="Currency">Currency code of the FCY amount.</param>
    /// <param name="Amount">Amount in foreign currency.</param>
    /// <param name="Currency Factor">Currency factor used for the conversion.</param>
    /// <returns>Converted amount in local currency.</returns>
    internal procedure CalcLCY(Date: Date; Currency: Code[10]; Amount: Decimal; "Currency Factor": Decimal): Decimal
    var
        Currency2: Record Currency;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
    begin
        Currency2.InitRoundingPrecision();
        exit(Round(CurrencyExchangeRate.ExchangeAmtFCYToLCY(Date, Currency, Amount, "Currency Factor"), Currency2."Amount Rounding Precision"));
    end;

    /// <summary>
    /// Deletes currency plan lines and their associated order lines.
    /// </summary>
    /// <param name="BETFNCurrencyPlanLine">Record "BET FN Currency Plan Line" determines which lines should be deleted</param>
    procedure DeleteCurrencyPlanLines(var BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line")
    var
        BETFNCurrencyPlanLine2: Record "BET FN Currency Plan Line";
        ConfirmManagement: Codeunit "Confirm Management";
        IncorrectProcedureCallErr: Label 'Incorrect internal procedure call', Comment = 'DEU = Falscher Funktionsaufruf.';
        DeleteLinesQst: Label 'Do you want to delete lines %1 (and their associated orders)?\Continue?', Comment = 'DEU = Wollen Sie die Zeilen %1 (und deren zugehörigen Bestellungen) löschen?\Fortfahren?';
    begin
        if BETFNCurrencyPlanLine.GetFilters() = '' then
            Error(IncorrectProcedureCallErr);

        if not ConfirmManagement.GetResponse(StrSubstNo(DeleteLinesQst, BETFNCurrencyPlanLine.Count()), true) then
            exit;

        BETFNCurrencyPlanLine.FindSet(true);
        repeat
            BETFNCurrencyPlanLine2.Reset();
            BETFNCurrencyPlanLine2.SetRange("Document No.", BETFNCurrencyPlanLine."Document No.");
            BETFNCurrencyPlanLine2.SetFilter("Line No.", '<>%1', BETFNCurrencyPlanLine."Line No.");
            BETFNCurrencyPlanLine2.SetRange("Order No.", BETFNCurrencyPlanLine."Order No.");
            if not BETFNCurrencyPlanLine2.IsEmpty() then
                BETFNCurrencyPlanLine2.DeleteAll(true);

            BETFNCurrencyPlanLine.Delete(true);
        until BETFNCurrencyPlanLine.Next() = 0;
    end;

    local procedure CreateCurrencyPlanLine(var BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line"; PurchaseLine: Record "Purchase Line"; BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header"; var NextLineNo: Integer)
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine2: Record "Purchase Line";
    begin
        BETFNCurrencyPlanLine.Init();
        BETFNCurrencyPlanLine."Document No." := BETFNCurrencyPlanHeader."Document No.";
        NextLineNo += 10000;
        BETFNCurrencyPlanLine."Line No." := NextLineNo;
        BETFNCurrencyPlanLine."Vendor No." := PurchaseLine."Buy-from Vendor No.";
        BETFNCurrencyPlanLine."Shipment Method Code" := BETFNCurrencyPlanHeader."Shipment Method Code";
        BETFNCurrencyPlanLine."Order No." := PurchaseLine."Document No.";
        BETFNCurrencyPlanLine."Order Quantity" := PurchaseLine.Quantity;
        BETFNCurrencyPlanLine.Price := PurchaseLine."Direct Unit Cost";
        BETFNCurrencyPlanLine."Expected Receipt Date" := PurchaseLine."Expected Receipt Date";
        BETFNCurrencyPlanLine."Expected Due Date" := PurchaseLine."BET FN Due Date";
        if BETFNCurrencyPlanLine."Expected Due Date" = 0D then
            BETFNCurrencyPlanLine."Expected Due Date" := BETFNCurrencyPlanLine."Expected Receipt Date";
        BETFNCurrencyPlanLine."Bank Account" := BETFNCurrencyPlanHeader."Bank Account";
        BETFNCurrencyPlanLine."Currency Code" := BETFNCurrencyPlanHeader."Currency Code";

        //Mengen und Beträge summieren
        PurchaseLine2.Reset();
        PurchaseLine2.SetRange(PurchaseLine2."Document Type", PurchaseLine."Document Type");
        PurchaseLine2.SetRange(PurchaseLine2."Document No.", PurchaseLine."Document No.");
        PurchaseLine2.SetRange(PurchaseLine2.Type, PurchaseLine2.Type::Item);
        PurchaseLine2.SetRange("Expected Receipt Date", PurchaseLine."Expected Receipt Date");
        if not PurchaseLine2.IsEmpty() then begin
            PurchaseLine2.CalcSums(Quantity, "Amount Including VAT");
            PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
            PurchaseHeader."BET FN Currency Plan Document" := BETFNCurrencyPlanHeader."Document No.";
            OnBeforeModfyPurchaseHeader(PurchaseHeader, PurchaseLine, BETFNCurrencyPlanLine, BETFNCurrencyPlanHeader);
            PurchaseHeader.Modify();
            OnBeforeModfyPurchaseLine(PurchaseLine, PurchaseHeader, BETFNCurrencyPlanLine, BETFNCurrencyPlanHeader);
            PurchaseLine2.ModifyAll("BET FN Currency Plan Document", BETFNCurrencyPlanHeader."Document No.");
            BETFNCurrencyPlanLine."Order Quantity" := PurchaseLine2.Quantity;
            BETFNCurrencyPlanLine.Amount := PurchaseLine2."Amount Including VAT";
            BETFNCurrencyPlanLine."Purchase Status" := PurchaseHeader.Status;
        end;
        GetFirstAdviceNo(BETFNCurrencyPlanLine);
        OnBeforeInsertCurrencyPlanLine(BETFNCurrencyPlanLine, PurchaseLine, PurchaseHeader);
        BETFNCurrencyPlanLine.Insert();
    end;

    /// <summary>
    /// UpdateCurrencyPlanLinesFromT38.
    /// </summary>
    /// <param name="BETFNCurrencyPlanLine">Currency plan line that determines which related lines should be deleted.</param>
    local procedure DeleteCurrencyLine(var BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line")
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, BETFNCurrencyPlanLine."Order No.");
        PurchaseHeader."BET FN Currency Plan Document" := '';
        PurchaseHeader.Modify();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("BET FN Currency Plan Document", BETFNCurrencyPlanLine."Document No.");
        PurchaseLine.SetRange("Expected Receipt Date", BETFNCurrencyPlanLine."Expected Receipt Date");
        PurchaseLine.ModifyAll("BET FN Currency Plan Document", '');
    end;

    local procedure DeleteCurrencyHeader(var BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header")
    var
        BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line";
    begin
        BETFNCurrencyPlanLine.Reset();
        BETFNCurrencyPlanLine.SetRange("Document No.", BETFNCurrencyPlanHeader."Document No.");
        if BETFNCurrencyPlanLine.FindSet(true) then
            repeat
                DeleteCurrencyLine(BETFNCurrencyPlanLine);
            until BETFNCurrencyPlanLine.Next() = 0;
    end;

    local procedure GetFirstAdviceNo(var BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line")
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
        NoOfAdvices: Integer;
        CurrentDocNo: Code[20];
    begin
        CurrentDocNo := '';
        BETFNAdviceLine.Reset();
        BETFNAdviceLine.SetRange("Origin Order No.", BETFNCurrencyPlanLine."Order No.");
        if not BETFNAdviceLine.FindSet(false) then
            exit;

        BETFNCurrencyPlanLine."First Advice No." := BETFNAdviceLine."Document No.";

        Clear(NoOfAdvices);

        repeat
            if CurrentDocNo = '' then begin
                CurrentDocNo := BETFNAdviceLine."Document No.";
                NoOfAdvices += 1;
            end;

            if CurrentDocNo <> BETFNAdviceLine."Document No." then begin
                CurrentDocNo := BETFNAdviceLine."Document No.";
                NoOfAdvices += 1;
            end;
        until BETFNAdviceLine.Next() = 0;

        BETFNCurrencyPlanLine."No Of. Advice No" := NoOfAdvices;
    end;

    local procedure DeleteWhseRequest(var PurchaseHeader: Record "Purchase Header")
    var
        WarehouseRequest: Record "Warehouse Request";
    begin
        FilterWarehouseRequest(WarehouseRequest, PurchaseHeader, WarehouseRequest."Document Status"::Open);
        WarehouseRequest.DeleteAll(true);
    end;

    local procedure FilterWarehouseRequest(var WarehouseRequest2: Record "Warehouse Request"; PurchaseHeader: Record "Purchase Header"; DocumentStatus: Option)
    begin
        WarehouseRequest2.Reset();
        WarehouseRequest2.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        WarehouseRequest2.SetRange("Source Type", Database::"Purchase Line");
        WarehouseRequest2.SetRange("Source Subtype", PurchaseHeader."Document Type");
        WarehouseRequest2.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseRequest2.SetRange("Document Status", DocumentStatus);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Currency Plan Line", OnAfterDeleteEvent, '', false, false)]
    local procedure OnAfterDeleteEvent(var Rec: Record "BET FN Currency Plan Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        DeleteCurrencyLine(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Currency Plan Header", OnBeforeDeleteEvent, '', false, false)]
    local procedure OnBeforeDeleteEventHeader(var Rec: Record "BET FN Currency Plan Header"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        DeleteCurrencyHeader(Rec);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterPurchaseLine(var PurchaseLine: Record "Purchase Line"; var BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterCurrencyPlanLine(var BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line"; PurchaseLine: Record "Purchase Line"; var BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCurrencyPlanLine(var BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line"; PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModfyPurchaseHeader(var PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line"; BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModfyPurchaseLine(var PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header"; var BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line"; BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header")
    begin
    end;
}

