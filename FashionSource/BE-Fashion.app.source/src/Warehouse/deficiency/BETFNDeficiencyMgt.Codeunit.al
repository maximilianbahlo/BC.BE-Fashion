/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
codeunit 5594090 "BET FN Deficiency Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Advice Line" = r,
                      tabledata "BET FN Posted Advice Line" = r,
                      tabledata "BET FN Posted Advice Header" = r,
                      tabledata "BET FN Deficiency Header" = rmi,
                      tabledata "BET FN Deficiency Line" = rid,
                      tabledata "BET FN Deficiency Tmplt Header" = r,
                      tabledata "BET FN Deficiency Tmplt Line" = rm,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Currency Exchange Rate" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata "Purch. Cr. Memo Hdr." = r,
                      tabledata "Purchase Header" = rmi,
                      tabledata "Purchase Line" = rmi,
                      tabledata "Vendor" = r;

    procedure GetTemplate(DeficiencyTemplNo: Code[20]; var BETFNDeficiencyHeader: Record "BET FN Deficiency Header")
    var
        BETFNDeficiencyLine: Record "BET FN Deficiency Line";
        BETFNDeficiencyTmpltLine: Record "BET FN Deficiency Tmplt Line";
        NextEntryNo: Integer;
    begin
        BETFNDeficiencyHeader.TestField(Status, BETFNDeficiencyHeader.Status::Open);
        NextEntryNo := 0;

        BETFNDeficiencyTmpltLine.Reset();
        BETFNDeficiencyTmpltLine.SetRange("Document No.", DeficiencyTemplNo);
        if BETFNDeficiencyTmpltLine.Find('-') then begin
            BETFNDeficiencyLine.Reset();
            BETFNDeficiencyLine.SetRange("Document No.", BETFNDeficiencyHeader."No.");
            if not BETFNDeficiencyLine.IsEmpty() then
                BETFNDeficiencyLine.DeleteAll();

            repeat
                BETFNDeficiencyLine.Init();
                BETFNDeficiencyLine."Document No." := BETFNDeficiencyHeader."No.";
                NextEntryNo += 10000;
                BETFNDeficiencyLine."Line No." := NextEntryNo;
                BETFNDeficiencyLine.Type := BETFNDeficiencyTmpltLine.Type;
                BETFNDeficiencyLine."Task No." := BETFNDeficiencyTmpltLine."Task No.";
                BETFNDeficiencyLine.Description := BETFNDeficiencyTmpltLine.Description;
                BETFNDeficiencyLine."Description 2" := BETFNDeficiencyTmpltLine."Description 2";
                BETFNDeficiencyLine.Quantity := BETFNDeficiencyTmpltLine."Base Quantity";
                BETFNDeficiencyLine."Unit Price (LCY)" := BETFNDeficiencyTmpltLine."Unit Price (LCY)";
                BETFNDeficiencyLine.Indentation := BETFNDeficiencyTmpltLine.Indentation;
                BETFNDeficiencyLine.Insert();
            until BETFNDeficiencyTmpltLine.Next() = 0;
        end;
    end;

    procedure UpdateIndentationOnTemplateLine(BETFNDeficiencyTmpltLine_PT: Record "BET FN Deficiency Tmplt Line"; Direction: Option " ",Left,Right)
    var
        BETFNDeficiencyTmpltLine: Record "BET FN Deficiency Tmplt Line";
    begin
        BETFNDeficiencyTmpltLine.ReadIsolation := BETFNDeficiencyTmpltLine.ReadIsolation::UpdLock;
        BETFNDeficiencyTmpltLine.Get(BETFNDeficiencyTmpltLine_PT."Document No.", BETFNDeficiencyTmpltLine_PT."Line No.");

        case Direction of
            Direction::Left:
                if BETFNDeficiencyTmpltLine.Indentation > 0 then
                    BETFNDeficiencyTmpltLine.Indentation -= 1;

            Direction::Right:
                BETFNDeficiencyTmpltLine.Indentation += 1;
            else
                exit;
        end;

        BETFNDeficiencyTmpltLine.Modify();
    end;

    procedure CreateDeficiencyFromReceiptBook(BETFNReceiptBook: Record "BET FN Receipt Book")
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
        BETFNPostedAdviceLine: Record "BET FN Posted Advice Line";
        BETFNPostedAdviceHeader: Record "BET FN Posted Advice Header";
        BETFNDeficiencyHeader: Record "BET FN Deficiency Header";
        ConfirmManagement: Codeunit "Confirm Management";
        PageManagement: Codeunit "Page Management";
        IsHandled: Boolean;
        ExitLoop: Boolean;
        OneDeficiencyPerOrder: Boolean;
        OrderNo: Code[20];
        CreateDeficiencyListQst: Label 'More than one Purchase Order were found to %1 %2.\Do you want to create a Deficiency List per Purchase Order?', Comment = '%1, %2';
        NoDeficiencyListCanBeCreatedErr: Label 'No Deficiency List can be created for %1 %2.', Comment = '%1, %2';
    begin
        OnBeforeCreateDeficiencyFromReceiptBook(BETFNReceiptBook, IsHandled);
        if IsHandled then
            exit;

        if not (BETFNReceiptBook."Source Document" in [BETFNReceiptBook."Source Document"::Advice, BETFNReceiptBook."Source Document"::"Purchase Order"]) then
            Error(NoDeficiencyListCanBeCreatedErr, BETFNReceiptBook.FieldCaption("Source Document"), BETFNReceiptBook."Source Document");
        BETFNReceiptBook.TestField("Source Document No.");

        if BETFNReceiptBook."Source Document" = BETFNReceiptBook."Source Document"::Advice then begin
            BETFNAdviceLine.Reset();
            BETFNAdviceLine.SetRange("Document No.", BETFNReceiptBook."Source Document No.");
            if BETFNAdviceLine.FindFirst() then begin
                OrderNo := BETFNAdviceLine."Source No.";
                OneDeficiencyPerOrder := false;
                BETFNAdviceLine.SetFilter(BETFNAdviceLine."Source No.", '<>%1', BETFNAdviceLine."Source No.");
                if BETFNAdviceLine.FindFirst() then
                    if GuiAllowed() then
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateDeficiencyListQst, BETFNReceiptBook."Source Document", BETFNReceiptBook."Source Document No."), true) then
                            OneDeficiencyPerOrder := true
                        else
                            OneDeficiencyPerOrder := false;
            end else begin
                BETFNPostedAdviceHeader.Reset();
                BETFNPostedAdviceHeader.SetCurrentKey("Source Advice No.");
                BETFNPostedAdviceHeader.SetRange("Source Advice No.", BETFNReceiptBook."Source Document No.");
                if BETFNPostedAdviceHeader.FindSet() then
                    repeat
                        BETFNPostedAdviceLine.Reset();
                        BETFNPostedAdviceLine.SetRange("Document No.", BETFNPostedAdviceHeader."No.");
                        if BETFNPostedAdviceLine.FindFirst() then begin
                            if OrderNo = '' then
                                OrderNo := BETFNPostedAdviceLine."Source No.";
                            OneDeficiencyPerOrder := false;
                            BETFNPostedAdviceLine.SetFilter(BETFNPostedAdviceLine."Source No.", '<>%1', OrderNo);
                            if BETFNPostedAdviceLine.FindFirst() then begin
                                if GuiAllowed() then
                                    if ConfirmManagement.GetResponse(StrSubstNo(CreateDeficiencyListQst, BETFNReceiptBook."Source Document", BETFNReceiptBook."Source Document No."), true) then
                                        OneDeficiencyPerOrder := true
                                    else
                                        OneDeficiencyPerOrder := false;
                                ExitLoop := true;
                            end;
                        end;
                    until (BETFNPostedAdviceHeader.Next() = 0) or ExitLoop
                else
                    Error(NoDeficiencyListCanBeCreatedErr, BETFNReceiptBook.FieldCaption("Source Document"), BETFNReceiptBook."Source Document No.");
            end;

            if not OneDeficiencyPerOrder then
                CreateDeficiency(OrderNo, BETFNReceiptBook)
            else begin
                BETFNAdviceLine.Reset();
                BETFNAdviceLine.SetRange("Document No.", BETFNReceiptBook."Source Document No.");
                BETFNAdviceLine.SetCurrentKey("Source No.", "Source Line No.");
                if BETFNAdviceLine.FindSet() then begin
                    Clear(OrderNo);
                    repeat
                        if OrderNo <> BETFNAdviceLine."Source No." then
                            CreateDeficiency(BETFNAdviceLine."Source No.", BETFNReceiptBook);
                        OrderNo := BETFNAdviceLine."Source No.";
                    until BETFNAdviceLine.Next() = 0;
                end else begin
                    BETFNPostedAdviceHeader.Reset();
                    BETFNPostedAdviceHeader.SetCurrentKey("Source Advice No.");
                    BETFNPostedAdviceHeader.SetRange("Source Advice No.", BETFNReceiptBook."Source Document No.");
                    if BETFNPostedAdviceHeader.FindSet() then begin
                        Clear(OrderNo);
                        repeat
                            BETFNPostedAdviceLine.Reset();
                            BETFNPostedAdviceLine.SetRange("Document No.", BETFNPostedAdviceHeader."No.");
                            BETFNPostedAdviceLine.SetCurrentKey("Source No.", "Source Line No.");
                            if BETFNPostedAdviceLine.FindSet() then
                                repeat
                                    if OrderNo <> BETFNPostedAdviceLine."Source No." then
                                        CreateDeficiency(BETFNPostedAdviceLine."Source No.", BETFNReceiptBook);
                                    OrderNo := BETFNPostedAdviceLine."Source No.";
                                until BETFNPostedAdviceLine.Next() = 0;
                        until BETFNPostedAdviceHeader.Next() = 0;
                    end;
                end;
            end;
        end else
            CreateDeficiency(BETFNReceiptBook."Source Document No.", BETFNReceiptBook);

        if GuiAllowed() then begin
            BETFNDeficiencyHeader.Reset();
            BETFNDeficiencyHeader.SetRange("Source Type", Database::"BET FN Receipt Book");
            BETFNDeficiencyHeader.SetRange("Source No.", BETFNReceiptBook."No.");
            if not BETFNDeficiencyHeader.IsEmpty() then
                Page.Run(PageManagement.GetDefaultLookupPageIDByVar(BETFNDeficiencyHeader), BETFNDeficiencyHeader);
        end;
    end;

    local procedure CreateDeficiency(OrderNo: Code[20]; BETFNReceiptBook: Record "BET FN Receipt Book")
    var
        BETFNDeficiencyHeader: Record "BET FN Deficiency Header";
        BETFNDeficiencyTmpltHeader: Record "BET FN Deficiency Tmplt Header";
        PurchaseHeader: Record "Purchase Header";
        Vendor: Record Vendor;
    begin
        PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, OrderNo);

        BETFNDeficiencyHeader.Reset();
        BETFNDeficiencyHeader.SetRange("Vendor No.", PurchaseHeader."Buy-from Vendor No.");
        BETFNDeficiencyHeader.SetRange("Order No.", PurchaseHeader."No.");
        if not BETFNDeficiencyHeader.FindSet(true) then begin
            Vendor.Get(PurchaseHeader."Buy-from Vendor No.");
            if not BETFNDeficiencyTmpltHeader.Get(Vendor."BET FN Deficiency Tmplt No") then begin
                BETFNDeficiencyTmpltHeader.Reset();
                BETFNDeficiencyTmpltHeader.SetCurrentKey("Default Template");
                BETFNDeficiencyTmpltHeader.SetRange("Default Template", true);
                BETFNDeficiencyTmpltHeader.FindFirst();
            end;

            BETFNDeficiencyHeader.Init();
            BETFNDeficiencyHeader."No." := '';
            BETFNDeficiencyHeader.Insert(true);

            BETFNDeficiencyHeader."Order No." := PurchaseHeader."No.";
            BETFNDeficiencyHeader.Validate("Vendor No.", PurchaseHeader."Buy-from Vendor No.");
            BETFNDeficiencyHeader.Validate("Deficiency Template No.", BETFNDeficiencyTmpltHeader."No.");
            BETFNDeficiencyHeader."Source Type" := Database::"BET FN Receipt Book";
            BETFNDeficiencyHeader."Source No." := BETFNReceiptBook."No.";
            BETFNDeficiencyHeader.Modify();
        end;
    end;

    procedure CreateCreditMemo(BETFNDeficiencyHeader_PT: Record "BET FN Deficiency Header")
    var
        BETFNDeficiencyHeader: Record "BET FN Deficiency Header";
        BETFNDeficiencyLine: Record "BET FN Deficiency Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
        CreditMemo: Record "Purch. Cr. Memo Hdr.";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Vendor: Record Vendor;
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        PostedPurchaseCreditMemo: Page "Posted Purchase Credit Memo";
        PurchaseCreditMemo: Page "Purchase Credit Memo";
        IsHandled: Boolean;
        NextLineNo: Integer;
        PurchLineCount: Integer;
        CreateCreditMemoQst: Label 'Do you really want to create a Credit Memo to this Deficiency List?';
        CreatingCreditMemoMsg: Label 'Creating Credit Memo';
        CreditMemoHasBeenPostedMsg: Label 'A Credit Memo has already been posted to this Deficiency List.';
        DeficiencyListAlreadyHasCreditMemoMsg: Label 'This Deficiency List already has a Credit Memo.';
        NothingToCreateErr: Label 'There is nothing to create.';
    begin
        if BETFNDeficiencyHeader_PT.Status = BETFNDeficiencyHeader_PT.Status::Open then
            BETFNDeficiencyHeader_PT.FieldError(Status);

        if not ConfirmManagement.GetResponse(CreateCreditMemoQst, false) then
            exit;

        GeneralLedgerSetup.Get();
        BETFNFashionSetup.Get();
        BETFNFashionSetup.TestField("Default Deficiency Account");

        //Existierende Gutschrift suchen
        PurchaseHeader.Reset();
        PurchaseHeader.SetRange(PurchaseHeader."Document Type", PurchaseHeader."Document Type"::"Credit Memo");
        PurchaseHeader.SetRange("BET FN Source Type", Database::"BET FN Deficiency Header");
        PurchaseHeader.SetRange("BET FN Source No", BETFNDeficiencyHeader_PT."No.");
        if PurchaseHeader.FindFirst() then begin
            Message(DeficiencyListAlreadyHasCreditMemoMsg);
            PurchaseCreditMemo.SetTableView(PurchaseHeader);
            PurchaseCreditMemo.Run();
            exit;
        end;

        //Gebuchte Gutschrift suchen
        CreditMemo.Reset();
        CreditMemo.SetRange("BET FN Source Type", Database::"BET FN Deficiency Header");
        CreditMemo.SetRange("BET FN Source No", BETFNDeficiencyHeader_PT."No.");
        if CreditMemo.FindFirst() then begin
            Message(CreditMemoHasBeenPostedMsg);
            PostedPurchaseCreditMemo.SetTableView(CreditMemo);
            PostedPurchaseCreditMemo.Run();
            exit;
        end;

        //Gutschrift Kopf + Zeilen
        BETFNDeficiencyHeader.Reset();
        if BETFNDeficiencyHeader.Get(BETFNDeficiencyHeader_PT."No.") then begin
            IsHandled := false;
            OnCreateCreditMemoOnBeforeTestFieldOrderNo(BETFNDeficiencyHeader, IsHandled);
            if not IsHandled then
                BETFNDeficiencyHeader.TestField("Order No.");

            BETFNDeficiencyHeader.TestField("Vendor No.");

            BETFNDeficiencyLine.Reset();
            NextLineNo := 0;
            BETFNDeficiencyLine.SetRange("Document No.", BETFNDeficiencyHeader_PT."No.");
            BETFNDeficiencyLine.SetRange(Fault, true);
            BETFNDeficiencyLine.SetFilter(Quantity, '>%1', 0);
            if BETFNDeficiencyLine.Find('-') then begin
                PurchaseHeader.Reset();
                PurchaseHeader.Init();
                PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::"Credit Memo";
                PurchaseHeader."No." := '';
                PurchaseHeader."BET FN Source Type" := Database::"BET FN Deficiency Header";
                PurchaseHeader."BET FN Source No" := BETFNDeficiencyHeader_PT."No.";
                PurchaseHeader.Insert(true);

                PurchaseHeader.Validate("Buy-from Vendor No.", BETFNDeficiencyHeader."Vendor No.");
                if BETFNDeficiencyHeader."Purchaser Code" <> '' then
                    PurchaseHeader.Validate("Purchaser Code", BETFNDeficiencyHeader."Purchaser Code");
                PurchaseHeader."Vendor Cr. Memo No." := BETFNDeficiencyHeader_PT."No.";
                PurchaseHeader.Modify();
                BETFNDialogMgt.OpenDialog(BETFNDeficiencyLine.Count(), CreatingCreditMemoMsg);
                PurchLineCount := 0;

                repeat
                    PurchaseLine.Init();
                    PurchaseLine."Document Type" := PurchaseLine."Document Type"::"Credit Memo";
                    PurchaseLine."Document No." := PurchaseHeader."No.";
                    NextLineNo += 10000;
                    PurchaseLine."Line No." := NextLineNo;
                    PurchaseLine.Insert();

                    PurchaseLine.Validate(Type, PurchaseLine.Type::"G/L Account");
                    PurchaseLine.Validate("No.", BETFNFashionSetup."Default Deficiency Account");
                    PurchaseLine."Buy-from Vendor No." := BETFNDeficiencyHeader."Vendor No.";

                    Vendor.Reset();
                    if Vendor.Get(BETFNDeficiencyHeader_PT."Vendor No.") and
                       ((Vendor."Language Code" = 'DEU') or (Vendor."Language Code" = '')) then begin
                        PurchaseLine.Description := CopyStr(BETFNDeficiencyLine.Description, 1, MaxStrLen(PurchaseLine.Description));
                        if (StrLen(BETFNDeficiencyLine.Description) > MaxStrLen(PurchaseLine.Description)) then
                            PurchaseLine."Description 2" := CopyStr(BETFNDeficiencyLine.Description, MaxStrLen(PurchaseLine.Description) + 1, StrLen(BETFNDeficiencyLine.Description));
                    end else begin
                        PurchaseLine.Description := CopyStr(BETFNDeficiencyLine."Description 2", 1, MaxStrLen(PurchaseLine.Description));
                        if (StrLen(BETFNDeficiencyLine."Description 2") > MaxStrLen(PurchaseLine.Description)) then
                            PurchaseLine."Description 2" := CopyStr(BETFNDeficiencyLine."Description 2", MaxStrLen(PurchaseLine.Description) + 1, StrLen(BETFNDeficiencyLine."Description 2"));
                    end;

                    PurchaseLine.Validate("Direct Unit Cost", GetDirectUnitCost(PurchaseHeader, BETFNDeficiencyLine."Unit Price (LCY)"));
                    PurchaseLine.Validate(Quantity, BETFNDeficiencyLine.Quantity);
                    PurchaseLine.Modify();
                    PurchLineCount += 1;
                    BETFNDialogMgt.UpdateDialog(PurchLineCount);
                until BETFNDeficiencyLine.Next() = 0;
                BETFNDialogMgt.CloseDialog();

                PurchaseHeader.Reset();
                PurchaseHeader.SetRange(PurchaseHeader."Document Type", PurchaseHeader."Document Type"::"Credit Memo");
                PurchaseHeader.SetRange("BET FN Source Type", Database::"BET FN Deficiency Header");
                PurchaseHeader.SetRange("BET FN Source No", BETFNDeficiencyHeader_PT."No.");
                PurchaseCreditMemo.SetTableView(PurchaseHeader);
                PurchaseCreditMemo.Run();
            end else
                Message(NothingToCreateErr);

            BETFNDeficiencyHeader.Status := BETFNDeficiencyHeader.Status::Finished;
            BETFNDeficiencyHeader.Modify();
        end;
    end;

    local procedure GetDirectUnitCost(PurchaseHeader: Record "Purchase Header"; DirectUnitCostLCY: Decimal): Decimal
    var
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        if (PurchaseHeader."Currency Code" = '') or (PurchaseHeader."Currency Code" = GeneralLedgerSetup."LCY Code") then
            exit(DirectUnitCostLCY);

        PurchaseHeader.TestField("Currency Factor");
        exit(Round(CurrencyExchangeRate.ExchangeAmtLCYToFCY(GetDate(PurchaseHeader),
                                                       PurchaseHeader."Currency Code",
                                                       DirectUnitCostLCY,
                                                       PurchaseHeader."Currency Factor"), GeneralLedgerSetup."Unit-Amount Rounding Precision"));
    end;

    local procedure GetDate(PurchaseHeader: Record "Purchase Header"): Date
    begin
        if PurchaseHeader."Posting Date" <> 0D then
            exit(PurchaseHeader."Posting Date");
        exit(WorkDate());
    end;

    procedure ReleaseDeficiency(var BETFNDeficiencyHeader: Record "BET FN Deficiency Header")
    begin
        if BETFNDeficiencyHeader.Status = BETFNDeficiencyHeader.Status::Open then
            BETFNDeficiencyHeader.Status := BETFNDeficiencyHeader.Status::Released;

        BETFNDeficiencyHeader.Modify();
    end;

    procedure CloseDeficiency(var BETFNDeficiencyHeader: Record "BET FN Deficiency Header")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CloseWithoutCreatingCreditMemoQst: Label 'Close deficiency list without creating a credit memo?';
        InsertReasonInFieldErr: Label 'Please insert a reason in field %1.', Comment = '%1';
    begin
        if BETFNDeficiencyHeader.Status <> BETFNDeficiencyHeader.Status::Finished then
            if not BETFNDeficiencyHeader."Credit Memo created" and not BETFNDeficiencyHeader."Credit Memo posted" then begin
                if not ConfirmManagement.GetResponse(CloseWithoutCreatingCreditMemoQst, false) then
                    exit;
                if BETFNDeficiencyHeader.Comment = '' then
                    Error(InsertReasonInFieldErr, BETFNDeficiencyHeader.FieldCaption(Comment));
                BETFNDeficiencyHeader.Status := BETFNDeficiencyHeader.Status::Finished;
                BETFNDeficiencyHeader.Modify();
            end;
    end;

    procedure ResetStatus(var BETFNDeficiencyHeader: Record "BET FN Deficiency Header")
    var
        CreditMemoAlreadyExistsErr: Label 'You cannot change the Status, because a Credit Memo already exists.';
        DeficiencyAlreadyClosedErr: Label 'You cannot change the Status because the Deficiency is already closed.';
    begin
        case BETFNDeficiencyHeader.Status of
            BETFNDeficiencyHeader.Status::Open:
                exit;
            BETFNDeficiencyHeader.Status::Released:
                if not BETFNDeficiencyHeader."Credit Memo created" and
                    not BETFNDeficiencyHeader."Credit Memo posted"
                then begin
                    BETFNDeficiencyHeader.Status := BETFNDeficiencyHeader.Status::Open;
                    BETFNDeficiencyHeader.Modify();
                end else
                    Error(CreditMemoAlreadyExistsErr);
            BETFNDeficiencyHeader.Status::Finished:
                Error(DeficiencyAlreadyClosedErr);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateDeficiencyFromReceiptBook(ReceiptBook: Record "BET FN Receipt Book"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateCreditMemoOnBeforeTestFieldOrderNo(var BETFNDeficiencyHeader: Record "BET FN Deficiency Header"; var IsHandled: Boolean)
    begin
    end;
}

