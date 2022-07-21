/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
codeunit 5407665 "BET FN Sanction Mgt"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#18560 Pending removal - codeunit will be replaced by new table BET FN Deficiency Mgt';
    ObsoleteTag = '20.2';

    trigger OnRun()
    begin
    end;

    procedure GetTemplate(SanctTemplNo_P: Code[20]; var SanctionHeader_PT: Record "BET FN Sanction Header")
    var
        SanctTemplLine_LT: Record "BET FN Sanction Template Line";
        SanctLine_LT: Record "BET FN Sanction Line";
        NextEntryNo_L: Integer;
    begin
        SanctionHeader_PT.TestField(Status, SanctionHeader_PT.Status::Open);
        NextEntryNo_L := 0;

        SanctTemplLine_LT.Reset();
        SanctTemplLine_LT.SetRange("Document No.", SanctTemplNo_P);
        if SanctTemplLine_LT.Find('-') then begin
            SanctLine_LT.Reset();
            SanctLine_LT.SetRange("Document No.", SanctionHeader_PT."No.");
            if not SanctLine_LT.IsEmpty() then
                SanctLine_LT.DeleteAll();

            repeat
                SanctLine_LT.Init();
                SanctLine_LT."Document No." := SanctionHeader_PT."No.";
                NextEntryNo_L += 10000;
                SanctLine_LT."Line No." := NextEntryNo_L;
                SanctLine_LT.Type := SanctTemplLine_LT.Type;
                SanctLine_LT."Task No." := SanctTemplLine_LT."Task No.";
                SanctLine_LT.Description := SanctTemplLine_LT.Description;
                SanctLine_LT."Description 2" := SanctTemplLine_LT."Description 2";
                SanctLine_LT.Quantity := SanctTemplLine_LT."Base Quantity";
                SanctLine_LT."Unit Price (LCY)" := SanctTemplLine_LT."Unit Price (LCY)";
                SanctLine_LT.Indentation := SanctTemplLine_LT.Indentation;
                SanctLine_LT.Insert();
            until SanctTemplLine_LT.Next() = 0;
        end;
    end;

    procedure UpdateIndentationOnTemplateLine(SanctionTemplateLine_PT: Record "BET FN Sanction Template Line"; Direction_P: Option " ",Left,Right)
    var
        SanctTemplateLine_LT: Record "BET FN Sanction Template Line";
    begin
        SanctTemplateLine_LT.LockTable();
        SanctTemplateLine_LT.Get(SanctionTemplateLine_PT."Document No.", SanctionTemplateLine_PT."Line No.");

        case Direction_P of
            Direction_P::Left:
                if SanctTemplateLine_LT.Indentation > 0 then
                    SanctTemplateLine_LT.Indentation -= 1;
            Direction_P::Right:
                SanctTemplateLine_LT.Indentation += 1;
            else
                exit;
        end;

        SanctTemplateLine_LT.Modify();
    end;

    procedure CreateSanctionFromReceiptBook(ReceiptBook_PT: Record "BET FN Receipt Book")
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        SanctionHeader_LT: Record "BET FN Sanction Header";
        OrderNo_L: Code[20];
        OneSanctionPerOrder_L: Boolean;
        IsHandled: Boolean;
        CreateSanctionListQst: Label 'More than one Purchase Order were found to %1 %2.\Do you want to create a Sanction List per Purchase Order?', Comment = '%1, %2';
        NoSanctionListCanBeCreatedErr: Label 'No Sanction List can be created for %1 %2.', Comment = '%1, %2';
    begin
        OnBeforeCreateSanctionFromReceiptBook(ReceiptBook_PT, IsHandled);
        if IsHandled then
            exit;

        if not (ReceiptBook_PT."Source Document" in [ReceiptBook_PT."Source Document"::Advice, ReceiptBook_PT."Source Document"::"Purchase Order"]) then
            Error(NoSanctionListCanBeCreatedErr, ReceiptBook_PT.FieldCaption("Source Document"), ReceiptBook_PT."Source Document");
        ReceiptBook_PT.TestField("Source Document No.");

        if ReceiptBook_PT."Source Document" = ReceiptBook_PT."Source Document"::Advice then begin
            AdviceLine_LT.Reset();
            AdviceLine_LT.SetRange("Document No.", ReceiptBook_PT."Source Document No.");
            if AdviceLine_LT.FindFirst() then begin
                OrderNo_L := AdviceLine_LT."Source No.";
                OneSanctionPerOrder_L := false;
                AdviceLine_LT.SetFilter(AdviceLine_LT."Source No.", '<>%1', AdviceLine_LT."Source No.");
                if AdviceLine_LT.FindFirst() then
                    if GuiAllowed() then
                        if Confirm(CreateSanctionListQst, true, ReceiptBook_PT."Source Document", ReceiptBook_PT."Source Document No.") then
                            OneSanctionPerOrder_L := true
                        else
                            OneSanctionPerOrder_L := false;
            end else
                exit;

            if not OneSanctionPerOrder_L then
                CreateSanction(OrderNo_L, ReceiptBook_PT)
            else begin
                AdviceLine_LT.Reset();
                AdviceLine_LT.SetRange("Document No.", ReceiptBook_PT."Source Document No.");
                AdviceLine_LT.SetCurrentKey("Source No.", "Source Line No.");
                if AdviceLine_LT.Find('-') then begin
                    Clear(OrderNo_L);
                    repeat
                        if OrderNo_L <> AdviceLine_LT."Source No." then
                            CreateSanction(AdviceLine_LT."Source No.", ReceiptBook_PT);
                        OrderNo_L := AdviceLine_LT."Source No.";
                    until AdviceLine_LT.Next() = 0;
                end;
            end;
        end else
            CreateSanction(ReceiptBook_PT."Source Document No.", ReceiptBook_PT);

        if GuiAllowed() then begin
            SanctionHeader_LT.Reset();
            SanctionHeader_LT.SetRange("Source Type", Database::"BET FN Receipt Book");
            SanctionHeader_LT.SetRange("Source No.", ReceiptBook_PT."No.");
            if not SanctionHeader_LT.IsEmpty() then
                Page.Run(0, SanctionHeader_LT);
        end;
    end;

    local procedure CreateSanction(OrderNo_P: Code[20]; ReceiptBook_PT: Record "BET FN Receipt Book")
    var
        SanctionHeader_LT: Record "BET FN Sanction Header";
        Vendor_LT: Record Vendor;
        SanctTemplHeader_LT: Record "BET FN Sanction Template Hdr";
        PurchHeader_LT: Record "Purchase Header";
    begin
        PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, OrderNo_P);

        SanctionHeader_LT.Reset();
        SanctionHeader_LT.SetRange("Vendor No.", PurchHeader_LT."Buy-from Vendor No.");
        SanctionHeader_LT.SetRange("Order No.", PurchHeader_LT."No.");
        if not SanctionHeader_LT.FindSet(true, false) then begin
            Vendor_LT.Get(PurchHeader_LT."Buy-from Vendor No.");
            if not SanctTemplHeader_LT.Get(Vendor_LT."BET FN Sanction Template No") then begin
                SanctTemplHeader_LT.Reset();
                SanctTemplHeader_LT.SetCurrentKey("Default Template");
                SanctTemplHeader_LT.SetRange("Default Template", true);
                SanctTemplHeader_LT.FindFirst();
            end;

            SanctionHeader_LT.Init();
            SanctionHeader_LT."No." := '';
            SanctionHeader_LT.Insert(true);

            SanctionHeader_LT."Order No." := PurchHeader_LT."No.";
            SanctionHeader_LT.Validate("Vendor No.", PurchHeader_LT."Buy-from Vendor No.");
            SanctionHeader_LT.Validate("Sanction Template No.", SanctTemplHeader_LT."No.");
            SanctionHeader_LT."Source Type" := Database::"BET FN Receipt Book";
            SanctionHeader_LT."Source No." := ReceiptBook_PT."No.";
            SanctionHeader_LT.Modify();
        end;
    end;

    procedure CreateCreditMemo(SanctionHeader_PT: Record "BET FN Sanction Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        GLSetup_LT: Record "General Ledger Setup";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        CreditMemo_LT: Record "Purch. Cr. Memo Hdr.";
        SanctionHeader_LT: Record "BET FN Sanction Header";
        SanctionLine_LT: Record "BET FN Sanction Line";
        Vendor_LT: Record Vendor;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        PurchCredMemo_LF: Page "Purchase Credit Memo";
        PostedCreditMemo_LF: Page "Posted Purchase Credit Memo";
        NextLineNo_L: Integer;
        PurchLineCount_L: Integer;
        NothingToCreateErr: Label 'There is nothing to create.';
        SanctionListAlreadyHasCreditMemoMsg: Label 'This Sanction List already has a Credit Memo.';
        CreateCreditMemoQst: Label 'Do you really want to create a Credit Memo to this Sanction List?';
        CreditMemoHasBeenPostedMsg: Label 'A Credit Memo has already been posted to this Sanction List.';
        CreatingCreditMemoMsg: Label 'Creating Credit Memo';
        IsHandled: Boolean;
    begin
        if SanctionHeader_PT.Status = SanctionHeader_PT.Status::Open then
            SanctionHeader_PT.FieldError(Status);

        if not Confirm(CreateCreditMemoQst) then
            exit;

        GLSetup_LT.Get();
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Default Sanction Account");

        //Existierende Gutschrift suchen
        PurchaseHeader_LT.Reset();
        PurchaseHeader_LT.SetRange(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."Document Type"::"Credit Memo");
        PurchaseHeader_LT.SetRange("BET FN Source Type", Database::"BET FN Sanction Header");
        PurchaseHeader_LT.SetRange("BET FN Source No", SanctionHeader_PT."No.");
        if PurchaseHeader_LT.FindFirst() then begin
            Message(SanctionListAlreadyHasCreditMemoMsg);
            PurchCredMemo_LF.SetTableView(PurchaseHeader_LT);
            PurchCredMemo_LF.Run();
            exit;
        end;

        //Gebuchte Gutschrift suchen
        CreditMemo_LT.Reset();
        CreditMemo_LT.SetRange("BET FN Source Type", Database::"BET FN Sanction Header");
        CreditMemo_LT.SetRange("BET FN Source No", SanctionHeader_PT."No.");
        if CreditMemo_LT.FindFirst() then begin
            Message(CreditMemoHasBeenPostedMsg);
            PostedCreditMemo_LF.SetTableView(CreditMemo_LT);
            PostedCreditMemo_LF.Run();
            exit;
        end;

        //Gutschrift Kopf + Zeilen
        SanctionHeader_LT.Reset();
        if SanctionHeader_LT.Get(SanctionHeader_PT."No.") then begin
            IsHandled := false;
            OnCreateCreditMemoOnBeforeTestFieldOrderNo(SanctionHeader_LT, IsHandled);
            if not IsHandled then
                SanctionHeader_LT.TestField("Order No.");

            SanctionHeader_LT.TestField("Vendor No.");

            SanctionLine_LT.Reset();
            NextLineNo_L := 0;
            SanctionLine_LT.SetRange("Document No.", SanctionHeader_PT."No.");
            SanctionLine_LT.SetRange(Fault, true);
            SanctionLine_LT.SetFilter(Quantity, '>%1', 0);
            if SanctionLine_LT.Find('-') then begin
                PurchaseHeader_LT.Reset();
                PurchaseHeader_LT.Init();
                PurchaseHeader_LT."Document Type" := PurchaseHeader_LT."Document Type"::"Credit Memo";
                PurchaseHeader_LT."No." := '';
                PurchaseHeader_LT."BET FN Source Type" := Database::"BET FN Sanction Header";
                PurchaseHeader_LT."BET FN Source No" := SanctionHeader_PT."No.";
                PurchaseHeader_LT.Insert(true);

                PurchaseHeader_LT.Validate("Buy-from Vendor No.", SanctionHeader_LT."Vendor No.");
                if SanctionHeader_LT."Purchaser Code" <> '' then
                    PurchaseHeader_LT.Validate("Purchaser Code", SanctionHeader_LT."Purchaser Code");
                PurchaseHeader_LT."Vendor Cr. Memo No." := SanctionHeader_PT."No.";
                PurchaseHeader_LT.Modify();
                DialogMgt_LC.OpenDialog(SanctionLine_LT.Count(), CreatingCreditMemoMsg);
                PurchLineCount_L := 0;

                repeat
                    PurchaseLine_LT.Init();
                    PurchaseLine_LT."Document Type" := PurchaseLine_LT."Document Type"::"Credit Memo";
                    PurchaseLine_LT."Document No." := PurchaseHeader_LT."No.";
                    NextLineNo_L += 10000;
                    PurchaseLine_LT."Line No." := NextLineNo_L;
                    PurchaseLine_LT.Insert();

                    PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::"G/L Account");
                    PurchaseLine_LT.Validate("No.", FashionSetup_LT."Default Sanction Account");
                    PurchaseLine_LT."Buy-from Vendor No." := SanctionHeader_LT."Vendor No.";

                    Vendor_LT.Reset();
                    if Vendor_LT.Get(SanctionHeader_PT."Vendor No.") and
                       ((Vendor_LT."Language Code" = 'DEU') or (Vendor_LT."Language Code" = '')) then begin
                        PurchaseLine_LT.Description := CopyStr(SanctionLine_LT.Description, 1, MaxStrLen(PurchaseLine_LT.Description));
                        if (StrLen(SanctionLine_LT.Description) > MaxStrLen(PurchaseLine_LT.Description)) then
                            PurchaseLine_LT."Description 2" := CopyStr(SanctionLine_LT.Description, MaxStrLen(PurchaseLine_LT.Description) + 1, StrLen(SanctionLine_LT.Description));
                    end else begin
                        PurchaseLine_LT.Description := CopyStr(SanctionLine_LT."Description 2", 1, MaxStrLen(PurchaseLine_LT.Description));
                        if (StrLen(SanctionLine_LT."Description 2") > MaxStrLen(PurchaseLine_LT.Description)) then
                            PurchaseLine_LT."Description 2" := CopyStr(SanctionLine_LT."Description 2", MaxStrLen(PurchaseLine_LT.Description) + 1, StrLen(SanctionLine_LT."Description 2"));
                    end;

                    PurchaseLine_LT.Validate("Direct Unit Cost", GetDirectUnitCost(PurchaseHeader_LT, SanctionLine_LT."Unit Price (LCY)"));
                    PurchaseLine_LT.Validate(Quantity, SanctionLine_LT.Quantity);
                    PurchaseLine_LT.Modify();
                    PurchLineCount_L += 1;
                    DialogMgt_LC.UpdateDialog(PurchLineCount_L);
                until SanctionLine_LT.Next() = 0;
                DialogMgt_LC.CloseDialog();

                PurchaseHeader_LT.Reset();
                PurchaseHeader_LT.SetRange(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."Document Type"::"Credit Memo");
                PurchaseHeader_LT.SetRange("BET FN Source Type", Database::"BET FN Sanction Header");
                PurchaseHeader_LT.SetRange("BET FN Source No", SanctionHeader_PT."No.");
                PurchCredMemo_LF.SetTableView(PurchaseHeader_LT);
                PurchCredMemo_LF.Run();
            end else
                Message(NothingToCreateErr);

            SanctionHeader_LT.Status := SanctionHeader_LT.Status::Finished;
            SanctionHeader_LT.Modify();
        end;
    end;

    local procedure GetDirectUnitCost(PurchHeader_PT: Record "Purchase Header"; DirectUnitCostLCY_P: Decimal): Decimal
    var
        GLSetup_LT: Record "General Ledger Setup";
        CurrExchRate_LT: Record "Currency Exchange Rate";
    begin
        GLSetup_LT.Get();
        if (PurchHeader_PT."Currency Code" = '') or (PurchHeader_PT."Currency Code" = GLSetup_LT."LCY Code") then
            exit(DirectUnitCostLCY_P);

        PurchHeader_PT.TestField("Currency Factor");
        exit(Round(CurrExchRate_LT.ExchangeAmtLCYToFCY(GetDate(PurchHeader_PT),
                                                       PurchHeader_PT."Currency Code",
                                                       DirectUnitCostLCY_P,
                                                       PurchHeader_PT."Currency Factor"), GLSetup_LT."Unit-Amount Rounding Precision"));
    end;

    local procedure GetDate(PurchHeader_PT: Record "Purchase Header"): Date
    begin
        if PurchHeader_PT."Posting Date" <> 0D then
            exit(PurchHeader_PT."Posting Date");
        exit(WorkDate());
    end;

    procedure ReleaseSanction(var SanctionHeader_PT: Record "BET FN Sanction Header")
    begin
        if SanctionHeader_PT.Status = SanctionHeader_PT.Status::Open then
            SanctionHeader_PT.Status := SanctionHeader_PT.Status::Released;

        SanctionHeader_PT.Modify();
    end;

    procedure CloseSanction(var SanctionHeader_PT: Record "BET FN Sanction Header")
    var
        CloseWithoutCreatingCreditMemoQst: Label 'Close sanction list without creating a credit memo?';
        InsertReasonInFieldErr: Label 'Please insert a reason in field %1.', Comment = '%1';
    begin
        if SanctionHeader_PT.Status <> SanctionHeader_PT.Status::Finished then
            if not SanctionHeader_PT."Credit Memo created" and not SanctionHeader_PT."Credit Memo posted" then begin
                if not Confirm(CloseWithoutCreatingCreditMemoQst) then
                    exit;
                if SanctionHeader_PT.Comment = '' then
                    Error(InsertReasonInFieldErr, SanctionHeader_PT.FieldCaption(Comment));
                SanctionHeader_PT.Status := SanctionHeader_PT.Status::Finished;
                SanctionHeader_PT.Modify();
            end;
    end;

    procedure ResetStatus(var SanctionHeader_PT: Record "BET FN Sanction Header")
    var
        CreditMemoAlreadyExistsErr: Label 'You cannot change the Status, because a Credit Memo already exists.';
        SanctionAlreadyClosedErr: Label 'You cannot change the Status because the Sanction is already closed.';
    begin
        case SanctionHeader_PT.Status of
            SanctionHeader_PT.Status::Open:
                exit;
            SanctionHeader_PT.Status::Released:
                if not SanctionHeader_PT."Credit Memo created" and
                    not SanctionHeader_PT."Credit Memo posted"
                then begin
                    SanctionHeader_PT.Status := SanctionHeader_PT.Status::Open;
                    SanctionHeader_PT.Modify();
                end else
                    Error(CreditMemoAlreadyExistsErr);
            SanctionHeader_PT.Status::Finished:
                Error(SanctionAlreadyClosedErr);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSanctionFromReceiptBook(ReceiptBook_PT: Record "BET FN Receipt Book"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateCreditMemoOnBeforeTestFieldOrderNo(var SanctionHeader_LT: Record "BET FN Sanction Header"; var IsHandled: Boolean)
    begin
    end;
}

