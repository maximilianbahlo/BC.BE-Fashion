/// <summary>
/// [commission]
/// Modules: 
/// </summary>
codeunit 5079326 "BET FN Commission Mgt"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    Access = Public;
    /// <summary>
    /// Tombstone (29.0 -> 31.0). Behavior is preserved for direct callers and existing event
    /// subscribers until removal in 31.0. DO NOT change bodies of public procedures - fix any
    /// behavior change in the corresponding "...Default" codeunit under namespace
    /// BeTerna.Fashion.Commission instead. See docu/Commission/Migration-29.0.md.
    /// </summary>

    Permissions = tabledata "BET FN Agent" = r,
        tabledata "BET FN Agents Assigned" = r,
        tabledata "BET FN Commission" = r,
        tabledata "BET FN Commission Calcu Hdr" = rmid,
        tabledata "BET FN Commission Calcu Ln" = rmd,
        tabledata "BET FN Commission Entry" = rim,
        tabledata "BET FN Commission Line 2" = r,
        tabledata "BET FN Commission Setup" = r,
        tabledata "BET FN Document Comm Ln Arch" = rid,
        tabledata "BET FN Document Commission Ln" = rmid,
        tabledata "BET FN Posted Document Comm Ln" = ri,
        tabledata "Currency" = r,
        tabledata "Customer" = r,
        tabledata "Cust. Ledger Entry" = r,
        tabledata "Purchase Header" = im,
        tabledata "Purchase Line" = rmi,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Header" = im,
        tabledata "Sales Invoice Header" = rm,
        tabledata "Report Selections" = r,
        tabledata "Vendor" = r,
        tabledata "Sales Line" = rmi;

    var
        CommissionEmailNoticeIdLbl: Label 'BE-TERNA-COMMISSION-EMAIL', Locked = true;
        PrivacyConsentRequiredErr: Label 'Privacy notice consent is required before sending the commission settlement document.';
    // Tombstone codeunit: internal calls to obsolete local events are intentional — the events
    // are raised here to support any remaining direct callers until removal in 31.0.
    // Subscribers should rebind to "Comm Legacy Event Provider"; see Migration-29.0.md.

    local procedure CalcCommissionFromDocComLine(var DocCommissionLine_PT: Record "BET FN Document Commission Ln"; DocAmt_P: Decimal; DocAmtVAT_P: Decimal; DocDiscPercent_P: Decimal): Decimal
    var
        CommissionCode_LT: Record "BET FN Commission";
        CommissionCodeLine_LT: Record "BET FN Commission Line 2";
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
        AmtLCY_L: Decimal;
        AmtVATLCY_L: Decimal;
        Commission_L: Decimal;
        MinAmtFilterUpperValue_L: Decimal;
        IsHandledExitValue: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
#pragma warning disable AL0432
        OnBeforeCalcCommission_CalcCommissionFromDocComLine(DocCommissionLine_PT, DocAmt_P, DocAmtVAT_P, DocDiscPercent_P, IsHandled, IsHandledExitValue);
#pragma warning restore AL0432
        if IsHandled then
            exit(IsHandledExitValue);

        AmtLCY_L := DocAmt_P / CurrencyExchangeRate_LT.ExchangeRate(DocCommissionLine_PT."Posting Date", DocCommissionLine_PT."Currency Code");
        AmtVATLCY_L := DocAmtVAT_P / CurrencyExchangeRate_LT.ExchangeRate(DocCommissionLine_PT."Posting Date", DocCommissionLine_PT."Currency Code");

        if DocCommissionLine_PT.Amount = 0 then
            exit(0);

        if DocCommissionLine_PT."Commission Code 20" = '' then begin
            DocCommissionLine_PT."Base Amount" := DocCommissionLine_PT.Amount;
            exit(DocCommissionLine_PT."Commission %");
        end else begin
            CommissionCode_LT.Get(DocCommissionLine_PT."Commission Code 20");

            CommissionCodeLine_LT.Reset();
            CommissionCodeLine_LT.SetRange("Commission Code", DocCommissionLine_PT."Commission Code 20");
            CommissionCodeLine_LT.SetFilter("Maximum Line Discount %", '%1..', DocDiscPercent_P);

            case CommissionCode_LT.Type of
                CommissionCode_LT.Type::"Gross Turnover":
                    begin
                        DocCommissionLine_PT."Base Amount" := DocCommissionLine_PT."Amount Including VAT";
                        CommissionCodeLine_LT.SetRange("Minimum Amount (Document)", 0, AmtVATLCY_L);
                    end;
                CommissionCode_LT.Type::"Net Turnover":
                    begin
                        DocCommissionLine_PT."Base Amount" := DocCommissionLine_PT.Amount;
                        CommissionCodeLine_LT.SetRange("Minimum Amount (Document)", 0, AmtLCY_L);
                    end;
            end;

            if CommissionCodeLine_LT.IsEmpty() then
                exit(0);

            MinAmtFilterUpperValue_L := CommissionCodeLine_LT.GetRangeMax("Minimum Amount (Document)");
            repeat
                CommissionCodeLine_LT.FindFirst();

                Commission_L := CommissionCodeLine_LT."Commission %";
                CommissionCodeLine_LT.SetFilter("Minimum Amount (Document)", '>%1 & <=%2', CommissionCodeLine_LT."Minimum Amount (Document)", MinAmtFilterUpperValue_L);
            until CommissionCodeLine_LT.IsEmpty();

            exit(Commission_L);
        end;

    end;

    local procedure CalcCommissionFromCommEntry(CommEntry_PT: Record "BET FN Commission Entry"; var CommCalcLine_PT: Record "BET FN Commission Calcu Ln"; DocAmtinclVAT_LCY_P: Decimal; DocAmtLCY_P: Decimal)
    var
        CommissionCode_LT: Record "BET FN Commission";
        CommissionCodeLine_LT: Record "BET FN Commission Line 2";
        Currency_LT: Record Currency;
        Found_L: Boolean;
        IsHandled: Boolean;
        MinAmtFilterUpperValue_L: Decimal;
    begin
        IsHandled := false;
#pragma warning disable AL0432
        OnBeforeFindCommission_CalcCommissionFromCommEntry(CommEntry_PT, CommCalcLine_PT, DocAmtinclVAT_LCY_P, DocAmtLCY_P, IsHandled);
#pragma warning restore AL0432
        if not IsHandled then
            if CommEntry_PT."Commission Code" = '' then begin
                CommCalcLine_PT."Commission %" := CommEntry_PT."Commission %";
                CommCalcLine_PT."Base Amount (LCY)" := CommEntry_PT."Amount (LCY)";
            end else begin
                CommissionCode_LT.Get(CommEntry_PT."Commission Code");

                CommissionCodeLine_LT.Reset();
                CommissionCodeLine_LT.SetRange("Commission Code", CommissionCode_LT.Code);
                CommissionCodeLine_LT.SetFilter("Maximum Line Discount %", '%1..', CommCalcLine_PT."Discount %");

                case CommissionCode_LT.Type of
                    CommissionCode_LT.Type::"Gross Turnover":
                        begin
                            CommCalcLine_PT."Base Amount (LCY)" := CommEntry_PT."Amount Including VAT (LCY)";

                            if CommCalcLine_PT."Source Document Type" in [CommCalcLine_PT."Source Document Type"::"Sales Credit Memo", CommCalcLine_PT."Source Document Type"::"Purchase Credit Memo"] then
                                CommissionCodeLine_LT.SetRange("Minimum Amount (Document)", 0, -DocAmtinclVAT_LCY_P)
                            else
                                CommissionCodeLine_LT.SetRange("Minimum Amount (Document)", 0, DocAmtinclVAT_LCY_P);

                        end;
                    CommissionCode_LT.Type::"Net Turnover":
                        begin
                            CommCalcLine_PT."Base Amount (LCY)" := CommEntry_PT."Amount (LCY)";

                            if CommCalcLine_PT."Source Document Type" in [CommCalcLine_PT."Source Document Type"::"Sales Credit Memo", CommCalcLine_PT."Source Document Type"::"Purchase Credit Memo"] then
                                CommissionCodeLine_LT.SetRange("Minimum Amount (Document)", 0, -DocAmtLCY_P)
                            else
                                CommissionCodeLine_LT.SetRange("Minimum Amount (Document)", 0, DocAmtLCY_P);

                        end;
                end;

                Found_L := not CommissionCodeLine_LT.IsEmpty();

                if Found_L then begin
                    MinAmtFilterUpperValue_L := CommissionCodeLine_LT.GetRangeMax("Minimum Amount (Document)");

                    repeat
                        CommissionCodeLine_LT.FindFirst();

                        CommCalcLine_PT."Commission %" := CommissionCodeLine_LT."Commission %";
                        CommissionCodeLine_LT.SetFilter("Minimum Amount (Document)", '>%1&<=%2', CommissionCodeLine_LT."Minimum Amount (Document)", MinAmtFilterUpperValue_L);
                    until CommissionCodeLine_LT.IsEmpty();

                end else
                    CommCalcLine_PT."Commission %" := 0;
            end;

        CommCalcLine_PT."No Commission % found" := CommCalcLine_PT."Commission %" = 0;
        Currency_LT.InitRoundingPrecision();
        CommCalcLine_PT."Base Amount (LCY)" := Round(CommCalcLine_PT."Base Amount (LCY)", Currency_LT."Amount Rounding Precision");
        if CommCalcLine_PT."Currency Code (Document)" <> '' then begin
            Currency_LT.Get(CommCalcLine_PT."Currency Code (Document)");
            Currency_LT.TestField("Amount Rounding Precision");
            CommCalcLine_PT."Base Amount" := Round(CommCalcLine_PT."Base Amount (LCY)" * CommCalcLine_PT."Currency Factor (Document)", Currency_LT."Amount Rounding Precision");
        end else
            CommCalcLine_PT."Base Amount" := Round(CommCalcLine_PT."Base Amount (LCY)", Currency_LT."Amount Rounding Precision");
        //statt:
        // end;
        // CommCalcLine_PT."Base Amount" := Round(CommCalcLine_PT."Base Amount (LCY)" * CommCalcLine_PT."Currency Factor (Document)",Currency_LT."Amount Rounding Precision");

        //CommCalcLine_PT."Base Amount" := CommCalcLine_PT."Base Amount (LCY)" * CommCalcLine_PT."Currency Factor (Document)";

        CommCalcLine_PT."Original Base Amount" := CommCalcLine_PT."Base Amount";
        CommCalcLine_PT."Original Base Amount (LCY)" := CommCalcLine_PT."Base Amount (LCY)";

        CommCalcLine_PT.Validate("Commission %");   // Werte Berechnen
    end;

    /// <summary>
    /// RecalculationCommCalcLines.
    /// </summary>
    /// <param name="CommCalculationHeader_PT">Record "BET FN Commission Calcu Hdr".</param>
    procedure RecalculationCommCalcLines(CommCalculationHeader_PT: Record "BET FN Commission Calcu Hdr")
    var
        CommCalcLine_LT: Record "BET FN Commission Calcu Ln";
        SumCommLine_LT: Record "BET FN Commission Calcu Ln";
        CommissionEntry_LT: Record "BET FN Commission Entry";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DocAmtinclVAT_LCY_L: Decimal;
        DocAmtLCY_L: Decimal;
        RefreshCommissionLbl: Label 'Refresh Commission %';
    begin

        CommCalculationHeader_PT.TestField(Status, CommCalculationHeader_PT.Status::open);

        DocAmtinclVAT_LCY_L := 0;
        DocAmtLCY_L := 0;

        SumCommLine_LT.Reset();
        SumCommLine_LT.SetRange("Document No.", CommCalculationHeader_PT."No.");
        SumCommLine_LT.SetRange(Indentation, 0);
        if SumCommLine_LT.FindSet(true) then begin

            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(SumCommLine_LT.Count(), RefreshCommissionLbl);

            repeat
                DocAmtinclVAT_LCY_L := SumCommLine_LT."Amount Including VAT (LCY)";
                DocAmtLCY_L := SumCommLine_LT."Amount (LCY)";

                SumCommLine_LT."Commission (Document)" := 0;
                SumCommLine_LT."Commission (LCY)" := 0;
                SumCommLine_LT."Commission (Agent)" := 0;
                SumCommLine_LT."Original Base Amount" := 0;
                SumCommLine_LT."Original Base Amount (LCY)" := 0;
                SumCommLine_LT."Base Amount" := 0;
                SumCommLine_LT."Base Amount (LCY)" := 0;
                SumCommLine_LT."Commission %" := 0;

                CommCalcLine_LT.Reset();
                CommCalcLine_LT.SetRange("Document No.", SumCommLine_LT."Document No.");
                CommCalcLine_LT.SetRange("Source Document Type", SumCommLine_LT."Source Document Type");
                CommCalcLine_LT.SetRange("Source Document No.", SumCommLine_LT."Source Document No.");
                CommCalcLine_LT.SetRange("Attached to Sum Line No.", SumCommLine_LT."Line No.");
                CommCalcLine_LT.SetRange(Indentation, 1);
                CommCalcLine_LT.FindSet();
                repeat

                    CommissionEntry_LT.Get(CommCalcLine_LT."Commission Entry No.");

                    CommCalcLine_LT.SetNoUpdateSumLine(true);
                    CalcCommissionFromCommEntry(CommissionEntry_LT, CommCalcLine_LT, DocAmtinclVAT_LCY_L, DocAmtLCY_L);

                    CommCalcLine_LT."Commission Allowed" := true;   // Im Projekt zu klären, ob es hier best. Bedingungen gelten sollen
                    CommCalcLine_LT.Modify();

                    if CommCalcLine_LT."Commission Allowed" then begin
                        SumCommLine_LT."Commission (Document)" += CommCalcLine_LT."Commission (Document)";
                        SumCommLine_LT."Commission (LCY)" += CommCalcLine_LT."Commission (LCY)";
                        SumCommLine_LT."Commission (Agent)" += CommCalcLine_LT."Commission (Agent)";
                        SumCommLine_LT."Base Amount" += CommCalcLine_LT."Base Amount";
                        SumCommLine_LT."Base Amount (LCY)" += CommCalcLine_LT."Base Amount (LCY)";
                    end;
                    SumCommLine_LT."Original Base Amount" := SumCommLine_LT."Base Amount";
                    SumCommLine_LT."Original Base Amount (LCY)" := SumCommLine_LT."Base Amount (LCY)";
                    if SumCommLine_LT."Base Amount (LCY)" <> 0 then
                        SumCommLine_LT."Commission %" := Round(100 * SumCommLine_LT."Commission (LCY)" / SumCommLine_LT."Base Amount (LCY)", 0.00001)
                    else
                        SumCommLine_LT."Commission %" := 0;

                until CommCalcLine_LT.Next() = 0;
                CommCalcLine_LT.Reset();
                CommCalcLine_LT.SetRange("Document No.", SumCommLine_LT."Document No.");
                CommCalcLine_LT.SetRange("Attached to Sum Line No.", SumCommLine_LT."Line No.");
                CommCalcLine_LT.SetFilter("Line No.", '<>%1', SumCommLine_LT."Line No.");
                CommCalcLine_LT.SetRange("Commission Allowed", false);
                SumCommLine_LT."Commission Allowed" := CommCalcLine_LT.IsEmpty();

                CommCalcLine_LT.SetRange("Commission Allowed");
                CommCalcLine_LT.SetRange("No Commission % found", false);
                SumCommLine_LT."No Commission % found" := CommCalcLine_LT.IsEmpty();

                SumCommLine_LT.Modify();

                DialogMgt_LC.UpdateDialog(0);

            until SumCommLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    local procedure TransferDocCommToPstdDocComm(DocumentCommissionLine_PT: Record "BET FN Document Commission Ln"; DocNo_P: Code[20]; LineNo_P: Integer)
    var
        PostedDocCommissionLine_LT: Record "BET FN Posted Document Comm Ln";
    begin
        PostedDocCommissionLine_LT.Init();
#pragma warning disable PC0020
        PostedDocCommissionLine_LT.TransferFields(DocumentCommissionLine_PT);
#pragma warning restore PC0020
        PostedDocCommissionLine_LT."Posted Document No." := DocNo_P;
        PostedDocCommissionLine_LT."Posted Document Line No." := LineNo_P;
        PostedDocCommissionLine_LT.Insert();
    end;

    /// <summary>
    /// CallResetCommissionHeaderClosed.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    procedure CallResetCommissionHeaderClosed(var PurchaseHeader_PT: Record "Purchase Header")
    begin
        if (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice) then
            ResetCommissionHeaderClosed(1, PurchaseHeader_PT."No.");
    end;

    /// <summary>
    /// ResetCommissionHeaderClosed.
    /// </summary>
    /// <param name="AppltoDocType_P">Integer.</param>
    /// <param name="DocNo_P">Code[20].</param>
    procedure ResetCommissionHeaderClosed(AppltoDocType_P: Integer; DocNo_P: Code[20])
    var
        CommissionHeader_LT: Record "BET FN Commission Calcu Hdr";
    begin
        CommissionHeader_LT.Reset();
        CommissionHeader_LT.SetCurrentKey("Applies to Document No.", "Applies to Document Type");
        CommissionHeader_LT.SetRange("Applies to Document Type", AppltoDocType_P);
        CommissionHeader_LT.SetRange("Applies to Document No.", DocNo_P);
        CommissionHeader_LT.SetRange(Status, CommissionHeader_LT.Status::"in Invoice/Credit Memo");

        CommissionHeader_LT.ReadIsolation(CommissionHeader_LT.ReadIsolation::UpdLock);

        if CommissionHeader_LT.FindFirst() then begin
            CommissionHeader_LT.Status := CommissionHeader_LT.Status::closed;
            CommissionHeader_LT.Validate("Applies to Document Type", CommissionHeader_LT."Applies to Document Type"::" ");
            CommissionHeader_LT.Validate("Applies to Document No.", '');
            CommissionHeader_LT.Modify();
        end;
    end;

    /// <summary>
    /// SetSalesInvoiceCommissionBlocked.
    /// </summary>
    /// <param name="SalesInvoiceHeader_PT">VAR Record "Sales Invoice Header".</param>
    /// <param name="NoCommission_P">Boolean.</param>
    procedure SetSalesInvoiceCommissionBlocked(var SalesInvoiceHeader_PT: Record "Sales Invoice Header"; NoCommission_P: Boolean)
    var
        CommissionEntry_LT: Record "BET FN Commission Entry";
        ConfirmManagement: Codeunit "Confirm Management";
        BlockInvoiceForCommissionQst: Label 'Do You really want to block invoice "%1" for commission?', Comment = '%1';
        InvoiceAlreadyCapturedErr: Label 'The invoice "%1" is already captured in calculation document "%2".', Comment = '%1 %2';
        ReleaseInvoiceForCommissionQst: Label 'Do You really want to release invoice "%1" for commission?', Comment = '%1';
    begin
        if NoCommission_P then begin
            if not ConfirmManagement.GetResponse(StrSubstNo(BlockInvoiceForCommissionQst, SalesInvoiceHeader_PT."No."), false) then
                exit;

            CommissionEntry_LT.Reset();
            CommissionEntry_LT.SetCurrentKey("Document No.", "Document Type", "Document Line No.");
            CommissionEntry_LT.SetRange("Document Type", CommissionEntry_LT."Document Type"::"Sales Invoice");
            CommissionEntry_LT.SetRange("Document No.", SalesInvoiceHeader_PT."No.");
            if not CommissionEntry_LT.IsEmpty() then begin
                CommissionEntry_LT.SetRange("Commission captured", true);
                if not CommissionEntry_LT.IsEmpty() then begin
                    CommissionEntry_LT.FindFirst();
                    Error(InvoiceAlreadyCapturedErr, SalesInvoiceHeader_PT."No.", CommissionEntry_LT."Commission Calculation No.");
                end;
                CommissionEntry_LT.SetRange("Commission captured");

                CommissionEntry_LT.ModifyAll("Document Comm. Blocked", true);
            end;
        end else begin
            if not ConfirmManagement.GetResponse(StrSubstNo(ReleaseInvoiceForCommissionQst, SalesInvoiceHeader_PT."No."), false) then
                exit;

            CommissionEntry_LT.Reset();
            CommissionEntry_LT.SetCurrentKey("Document No.", "Document Type", "Document Line No.");
            CommissionEntry_LT.SetRange("Document Type", CommissionEntry_LT."Document Type"::"Sales Invoice");
            CommissionEntry_LT.SetRange("Document No.", SalesInvoiceHeader_PT."No.");
            if not CommissionEntry_LT.IsEmpty() then
                CommissionEntry_LT.ModifyAll("Document Comm. Blocked", false);
        end;

        SalesInvoiceHeader_PT."BET FN No Commission" := NoCommission_P;
        SalesInvoiceHeader_PT.Modify();
    end;

    /// <summary>
    /// OpenSourceDoc.
    /// </summary>
    /// <param name="CommissionCalculationLine_PT">Record "BET FN Commission Calcu Ln".</param>
    procedure OpenSourceDoc(CommissionCalculationLine_PT: Record "BET FN Commission Calcu Ln")
    var
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        PageManagement: Codeunit "Page Management";
    begin
        case CommissionCalculationLine_PT."Source Document Type" of
            CommissionCalculationLine_PT."Source Document Type"::"Sales Invoice":
                begin
                    SalesInvoiceHeader_LT.Get(CommissionCalculationLine_PT."Source Document No.");
                    PageManagement.PageRun(SalesInvoiceHeader_LT);
                end;
            CommissionCalculationLine_PT."Source Document Type"::"Sales Credit Memo":
                begin
                    SalesCrMemoHeader_LT.Get(CommissionCalculationLine_PT."Source Document No.");
                    PageManagement.PageRun(SalesCrMemoHeader_LT);
                end;

        end;
    end;

    /// <summary>
    /// CreateCommissionsPerAgent.
    /// </summary>
    /// <param name="Agent_PT">VAR Record "BET FN Agent".</param>
    procedure CreateCommissionsPerAgent(var Agent_PT: Record "BET FN Agent")
    var
        Agent_LT: Record "BET FN Agent";
        CommissionCalculationHeader_LT: Record "BET FN Commission Calcu Hdr";
        CommissionCalculationLine_LT: Record "BET FN Commission Calcu Ln";
        ReplenishmentLocations_LT: Record "BET FN Replenishment Locations";
        CommissionCalculation_LR: Report "BET FN Create Commission Calcu";
        ConfirmManagement: Codeunit "Confirm Management";
        FilterPage_LP: FilterPageBuilder;
        CalculationPeriodTxt: Label 'Calculation Period';
        CancelledByUserErr: Label 'Canceled by User.';
        GenerateCommissionDocumentForAgentsQst: Label 'Do you want to generate Commission Document for %1 Agents?\Continue.', Comment = '%1';
        OnlyPaidDocumentsTxt: Label 'Only payed Documents';
        SelectPeriodErr: Label 'Please select a period';
    begin
        Agent_PT.SetRange("No Commission", false);

        if not ConfirmManagement.GetResponse(StrSubstNo(GenerateCommissionDocumentForAgentsQst, Agent_PT.Count()), true) then
            Error(CancelledByUserErr);

        FilterPage_LP.AddRecord(OnlyPaidDocumentsTxt, Agent_LT);
        FilterPage_LP.AddField(OnlyPaidDocumentsTxt, Agent_LT."Only Paid Documents", 'false');

        FilterPage_LP.AddRecord(CalculationPeriodTxt, ReplenishmentLocations_LT);
        FilterPage_LP.AddField(CalculationPeriodTxt, ReplenishmentLocations_LT."Starting Date");
        FilterPage_LP.AddField(CalculationPeriodTxt, ReplenishmentLocations_LT."Ending Date", Format(CalcDate('<+CM>', CalcDate('<-1M>', WorkDate()))));   //letzte Tag des letzten Monats

        if not FilterPage_LP.RunModal() then
            exit;

        Agent_LT.SetView(FilterPage_LP.GetView(OnlyPaidDocumentsTxt));
        ReplenishmentLocations_LT.SetView(FilterPage_LP.GetView(CalculationPeriodTxt));

        if (ReplenishmentLocations_LT.GetFilter("Starting Date") = '') and (ReplenishmentLocations_LT.GetFilter("Ending Date") = '') then
            Error(SelectPeriodErr);

        Agent_PT.FindSet(true);
        repeat
            if not Agent_PT."Personal Accounting" then begin
                Agent_PT.TestField("Accounting Type");
                Agent_PT.TestField("Assigned No.");
            end;

            CommissionCalculationHeader_LT.Init();
            CommissionCalculationHeader_LT."No." := '';
            CommissionCalculationHeader_LT.Insert(true);
            CommissionCalculationHeader_LT.Validate("Agent No.", Agent_PT.Code);
            Evaluate(CommissionCalculationHeader_LT."Only Paid Documents", Agent_LT.GetFilter("Only Paid Documents"));
            CommissionCalculationHeader_LT."Calculated Automatically" := true;
            CommissionCalculationHeader_LT."Calculation Period" := Format(ReplenishmentLocations_LT.GetFilter("Starting Date")) + '..' + Format(ReplenishmentLocations_LT.GetFilter("Ending Date"));
            CommissionCalculationHeader_LT.Modify();

            CommissionCalculationHeader_LT.TestField("Calculation Period");

            CommissionCalculationHeader_LT.SetRecFilter();

            Clear(CommissionCalculation_LR);
            CommissionCalculation_LR.SetTableView(CommissionCalculationHeader_LT);
            CommissionCalculation_LR.UseRequestPage(false);
            CommissionCalculation_LR.RunModal();

            //Löschen Falls keine Zeilen vorhanden
            CommissionCalculationLine_LT.Reset();
            CommissionCalculationLine_LT.SetRange("Document No.", CommissionCalculationHeader_LT."No.");
            if CommissionCalculationLine_LT.IsEmpty() then
                CommissionCalculationHeader_LT.Delete(true);

            Commit(); // persist the current changes before processing the next record
        until Agent_PT.Next() = 0;
    end;

    /// <summary>
    /// CreateManuallyDocumentCommissionLine.
    /// </summary>
    /// <param name="DocumentCommissionLine_PT">Record "BET FN Document Commission Ln".</param>
    procedure CreateManuallyDocumentCommissionLine(DocumentCommissionLine_PT: Record "BET FN Document Commission Ln")
    var
        Agent_LT: Record "BET FN Agent";
        NewDocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        ConfirmManagement: Codeunit "Confirm Management";
        AgentList_LP: Page "BET FN Agent List";
        CancelledByUserErr: Label 'Canceled by User.';
        CommissionLineCreatedMsg: Label 'Commission Line was created.';
        CreateManualCommissionLineQst: Label 'Do you want for the Agent (%1,%2) to create a manual commission line?\Continue.', Comment = '%1 %2';
    begin
        Agent_LT.Reset();
        Agent_LT.SetFilter(Code, '<>%1', DocumentCommissionLine_PT."Agent No.");

        Clear(AgentList_LP);
        AgentList_LP.SetTableView(Agent_LT);
        AgentList_LP.LookupMode(true);
        if AgentList_LP.RunModal() = Action::LookupOK then begin
            AgentList_LP.GetRecord(Agent_LT);
            if not ConfirmManagement.GetResponse(StrSubstNo(CreateManualCommissionLineQst, Agent_LT.Code, Agent_LT.Description), true) then
                Error(CancelledByUserErr);

            NewDocumentCommissionLine_LT.Init();
            NewDocumentCommissionLine_LT.TransferFields(DocumentCommissionLine_PT);
            NewDocumentCommissionLine_LT."Agent No." := Agent_LT.Code;
            NewDocumentCommissionLine_LT.Validate("Manually Created Line", true);
            NewDocumentCommissionLine_LT.Insert();

            Message(CommissionLineCreatedMsg);
        end;
    end;

    /// <summary>
    /// SetSalesCommissionHeaderPosted.
    /// </summary>
    /// <param name="SalesCrMemoHeader_PT">Record "Sales Cr.Memo Header".</param>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    procedure SetSalesCommissionHeaderPosted(SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; SalesHeader_PT: Record "Sales Header")
    var
        CommissionHeader_LT: Record "BET FN Commission Calcu Hdr";
        CommissionLine_LT: Record "BET FN Commission Calcu Ln";
        CommissionEntry_LT: Record "BET FN Commission Entry";
    begin
        if not SalesCrMemoHeader_PT."BET FN Created From Commission" then
            exit;

        CommissionHeader_LT.Reset();
        CommissionHeader_LT.SetCurrentKey("Applies to Document No.", "Applies to Document Type");
        CommissionHeader_LT.SetRange("Applies to Document Type", CommissionHeader_LT."Applies to Document Type"::"Sales Credit Memo");
        CommissionHeader_LT.SetRange("Applies to Document No.", SalesHeader_PT."No.");
        CommissionHeader_LT.FindFirst();
        CommissionHeader_LT.Status := CommissionHeader_LT.Status::posted;
        CommissionHeader_LT."Applies to Document No." := SalesCrMemoHeader_PT."No.";
        CommissionHeader_LT.Modify();

        CommissionLine_LT.Reset();
        CommissionLine_LT.SetRange("Document No.", CommissionHeader_LT."No.");
        if CommissionLine_LT.FindSet(true) then
            repeat
                if CommissionLine_LT.Indentation = 0 then begin
                    CommissionLine_LT."Applies to Document No." := SalesCrMemoHeader_PT."No.";
                    CommissionLine_LT.Modify();
                end else begin
                    CommissionEntry_LT.Get(CommissionLine_LT."Commission Entry No.");
                    CommissionEntry_LT."Commission posted" := true;
                    CommissionEntry_LT.Modify();
                end;
            until CommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// SetPurchaseCommissionHeaderPosted.
    /// </summary>
    /// <param name="PurchInvHeader_PT">Record "Purch. Inv. Header".</param>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    procedure SetPurchaseCommissionHeaderPosted(PurchInvHeader_PT: Record "Purch. Inv. Header"; PurchHeader_PT: Record "Purchase Header")
    var
        CommissionHeader_LT: Record "BET FN Commission Calcu Hdr";
        CommissionLine_LT: Record "BET FN Commission Calcu Ln";
        CommissionEntry_LT: Record "BET FN Commission Entry";
    begin
        if not PurchInvHeader_PT."BET FN Created From Commission" then
            exit;

        CommissionHeader_LT.Reset();
        CommissionHeader_LT.SetCurrentKey("Applies to Document No.", "Applies to Document Type");
        CommissionHeader_LT.SetFilter("Applies to Document Type", '%1|%2', CommissionHeader_LT."Applies to Document Type"::"Purchase Invoice", CommissionHeader_LT."Applies to Document Type"::"Purchase Credit Memo");
        //CommissionHeader_LT.SetRange("Applies to Document Type", CommissionHeader_LT."Applies to Document Type"::"Purchase Invoice");
        CommissionHeader_LT.SetRange("Applies to Document No.", PurchHeader_PT."No.");
        CommissionHeader_LT.FindFirst();
        CommissionHeader_LT.Status := CommissionHeader_LT.Status::posted;
        CommissionHeader_LT."Applies to Document No." := PurchInvHeader_PT."No.";
        CommissionHeader_LT.Modify();

        CommissionLine_LT.Reset();
        CommissionLine_LT.SetRange("Document No.", CommissionHeader_LT."No.");
        if CommissionLine_LT.FindSet(true) then
            repeat
                if CommissionLine_LT.Indentation = 0 then begin
                    CommissionLine_LT."Applies to Document No." := PurchInvHeader_PT."No.";
                    CommissionLine_LT.Modify();
                end else begin
                    CommissionEntry_LT.Get(CommissionLine_LT."Commission Entry No.");
                    CommissionEntry_LT."Commission posted" := true;
                    CommissionEntry_LT.Modify();
                end;
            until CommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CreateSalesCommissionLines.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure CreateSalesCommissionLines(var SalesLine_PT: Record "Sales Line")
    var
        Agent_LT: Record "BET FN Agent";
        AgentsAssigned_LT: Record "BET FN Agents Assigned";
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        IsHandled: Boolean;
    begin
        IsHandled := false;
#pragma warning disable AL0432
        OnBeforeCreateSalesCommissionLines(SalesLine_PT, IsHandled);
#pragma warning restore AL0432
        if IsHandled then
            exit;

        // Create sales commission lines for sales line
        DeleteSalesDocCommissionLines(SalesLine_PT);

        if (SalesLine_PT."BET FN Agent No" <> '') and (SalesLine_PT.Type = SalesLine_PT.Type::Item) and (SalesLine_PT."Line No." <> 0) then begin
            Agent_LT.Get(SalesLine_PT."BET FN Agent No");

            DocumentCommissionLine_LT.Init();
            DocumentCommissionLine_LT.Type := DocumentCommissionLine_LT.Type::Sale;
            DocumentCommissionLine_LT."Document Type" := SalesLine_PT."Document Type";
            DocumentCommissionLine_LT."Document No." := SalesLine_PT."Document No.";
            DocumentCommissionLine_LT."Document Line No." := SalesLine_PT."Line No.";
            DocumentCommissionLine_LT."Agent No." := Agent_LT.Code;
            DocumentCommissionLine_LT."Commission Code 20" := Agent_LT."Commission Code";
            DocumentCommissionLine_LT."Commission %" := Agent_LT."Commission %";
            DocumentCommissionLine_LT."Original Commission Code 20" := DocumentCommissionLine_LT."Commission Code 20";
            DocumentCommissionLine_LT."Original Commission %" := DocumentCommissionLine_LT."Commission %";
            DocumentCommissionLine_LT."Main Agent" := true;

            GetCommissionFromPostedInvoice(DocumentCommissionLine_LT, SalesLine_PT);

#pragma warning disable AL0432
            OnBeforeDocumentCommissionLineInsert_CreateSalesCommissionLines(DocumentCommissionLine_LT, SalesLine_PT, Agent_LT);
#pragma warning restore AL0432

            DocumentCommissionLine_LT.Insert();

            AgentsAssigned_LT.Reset();
            AgentsAssigned_LT.SetRange("Main Agent No.", Agent_LT.Code);
            if AgentsAssigned_LT.FindSet() then
                repeat
                    DocumentCommissionLine_LT.Init();
                    DocumentCommissionLine_LT.Type := DocumentCommissionLine_LT.Type::Sale;
                    DocumentCommissionLine_LT."Document Type" := SalesLine_PT."Document Type";
                    DocumentCommissionLine_LT."Document No." := SalesLine_PT."Document No.";
                    DocumentCommissionLine_LT."Document Line No." := SalesLine_PT."Line No.";
                    DocumentCommissionLine_LT."Agent No." := AgentsAssigned_LT."Sub Agent No.";
#pragma warning disable AL0432
                    DocumentCommissionLine_LT."Commission Code 20" := AgentsAssigned_LT."Commission Code (Sub Agent)";
                    DocumentCommissionLine_LT."Commission %" := AgentsAssigned_LT."Commission % (Sub Agent)";
#pragma warning restore AL0432
                    DocumentCommissionLine_LT."Original Commission Code 20" := DocumentCommissionLine_LT."Commission Code 20";
                    DocumentCommissionLine_LT."Original Commission %" := DocumentCommissionLine_LT."Commission %";
                    DocumentCommissionLine_LT."Main Agent" := false;

                    GetCommissionFromPostedInvoice(DocumentCommissionLine_LT, SalesLine_PT);

                    DocumentCommissionLine_LT.Insert();
                until AgentsAssigned_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// CalculateSalesCommissionLines.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    procedure CalculateSalesCommissionLines(SalesHeader_PT: Record "Sales Header")
    var
        DocCommissionLine_LT: Record "BET FN Document Commission Ln";
        SalesLine_LT: Record "Sales Line";
        DocAmt_L: Decimal;
        DocAmtinclVAT_L: Decimal;
    begin
        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocCommissionLine_LT.SetRange(Type, DocCommissionLine_LT.Type::Sale);
        DocCommissionLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        if DocCommissionLine_LT.IsEmpty() then
            exit;

        DocAmt_L := 0;
        DocAmtinclVAT_L := 0;

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.CalcSums(Amount, "Amount Including VAT");
        if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Credit Memo" then begin
            DocAmt_L := -SalesLine_LT.Amount;
            DocAmtinclVAT_L := -SalesLine_LT."Amount Including VAT";
        end else begin
            DocAmt_L := SalesLine_LT.Amount;
            DocAmtinclVAT_L := SalesLine_LT."Amount Including VAT";
        end;

        SalesLine_LT.FindSet(true);
        repeat
            DocCommissionLine_LT.SetRange("Document Line No.", SalesLine_LT."Line No.");
            if DocCommissionLine_LT.FindSet(true) then
                repeat
                    if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Credit Memo" then begin
                        DocCommissionLine_LT.Amount := -SalesLine_LT.Amount;
                        DocCommissionLine_LT."Amount Including VAT" := -SalesLine_LT."Amount Including VAT";
                    end else begin
                        DocCommissionLine_LT.Amount := SalesLine_LT.Amount;
                        DocCommissionLine_LT."Amount Including VAT" := SalesLine_LT."Amount Including VAT";
                    end;

                    DocCommissionLine_LT."Discount %" := SalesLine_LT."Line Discount %";
                    if (1 - DocCommissionLine_LT."Discount %" / 100) <> 0 then begin
                        DocCommissionLine_LT."Discount Amount" := (DocCommissionLine_LT.Amount / (1 - DocCommissionLine_LT."Discount %" / 100)) * (DocCommissionLine_LT."Discount %" / 100);
                        DocCommissionLine_LT."Discount Amount Including VAT" := (DocCommissionLine_LT."Amount Including VAT" / (1 - DocCommissionLine_LT."Discount %" / 100)) * (DocCommissionLine_LT."Discount %" / 100);
                    end else begin
                        DocCommissionLine_LT."Discount Amount" := DocCommissionLine_LT.Amount;
                        ;
                        DocCommissionLine_LT."Discount Amount Including VAT" := DocCommissionLine_LT."Amount Including VAT";
                    end;
                    DocCommissionLine_LT."Currency Code" := SalesLine_LT."Currency Code";
                    DocCommissionLine_LT."Posting Date" := SalesHeader_PT."Posting Date";

                    DocCommissionLine_LT."Calculated Commission %" := CalcCommissionFromDocComLine(DocCommissionLine_LT, DocAmt_L, DocAmtinclVAT_L, SalesLine_LT."Line Discount %");
#pragma warning disable AL0432
                    OnAfterCalculateCommission_CalculateSalesCommissionLines(DocCommissionLine_LT, SalesHeader_PT, SalesLine_LT);
#pragma warning restore AL0432
                    DocCommissionLine_LT."Commission Amount" := (DocCommissionLine_LT."Base Amount" / 100) * DocCommissionLine_LT."Calculated Commission %";
                    DocCommissionLine_LT.Status := DocCommissionLine_LT.Status::Released;
                    DocCommissionLine_LT.Modify();

                until DocCommissionLine_LT.Next() = 0;
        until SalesLine_LT.Next() = 0;
    end;

    /// <summary>
    /// UpdateSalesCommissionLines.
    /// </summary>
    /// <param name="ChangedFieldName">Text[100].</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure UpdateSalesCommissionLines(ChangedFieldName: Text[100]; SalesLine_PT: Record "Sales Line")
    var
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
    begin
        case ChangedFieldName of
            SalesLine_PT.FieldName("BET FN Commission Code"):
                begin
                    DocumentCommissionLine_LT.Reset();
                    DocumentCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
                    DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Sale);
                    DocumentCommissionLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
                    DocumentCommissionLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
                    DocumentCommissionLine_LT.SetRange("Document Line No.", SalesLine_PT."Line No.");
                    if DocumentCommissionLine_LT.FindSet(true) then
                        repeat
                            DocumentCommissionLine_LT.Validate("Commission Code 20", SalesLine_PT."BET FN Commission Code");
                            DocumentCommissionLine_LT.Modify();
                        until DocumentCommissionLine_LT.Next() = 0;
                end;
            SalesLine_PT.FieldName("BET FN Agent No"):
                CreateSalesCommissionLines(SalesLine_PT);

            else
#pragma warning disable AL0432
                OnCaseChangedFieldNameElse_UpdateSalesCommissionLines(ChangedFieldName, SalesLine_PT);
#pragma warning restore AL0432
        end;
    end;

    /// <summary>
    /// DeleteSalesDocCommissionLines.
    /// </summary>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure DeleteSalesDocCommissionLines(SalesLine_PT: Record "Sales Line")
    var
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
    begin
        DocumentCommissionLine_LT.Reset();
        DocumentCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Sale);
        DocumentCommissionLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        DocumentCommissionLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        DocumentCommissionLine_LT.SetRange("Document Line No.", SalesLine_PT."Line No.");
        if not DocumentCommissionLine_LT.IsEmpty() then
            DocumentCommissionLine_LT.DeleteAll();
    end;

    /// <summary>
    /// ArchiveSalesCommissionLines.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    /// <param name="SalesHeaderArchive_PT">Record "Sales Header Archive".</param>
    procedure ArchiveSalesCommissionLines(SalesHeader_PT: Record "Sales Header"; SalesLine_PT: Record "Sales Line"; SalesHeaderArchive_PT: Record "Sales Header Archive")
    var
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        DocCommissionLineArchiv_LT: Record "BET FN Document Comm Ln Arch";
    begin
        DocumentCommissionLine_LT.Reset();
        DocumentCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Sale);
        DocumentCommissionLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        DocumentCommissionLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        DocumentCommissionLine_LT.SetRange("Document Line No.", SalesLine_PT."Line No.");
        if DocumentCommissionLine_LT.FindSet() then
            repeat
                DocCommissionLineArchiv_LT.Init();
#pragma warning disable PC0020
                DocCommissionLineArchiv_LT.TransferFields(DocumentCommissionLine_LT);
#pragma warning restore PC0020
                DocCommissionLineArchiv_LT."Version No." := SalesHeaderArchive_PT."Version No.";
                DocCommissionLineArchiv_LT."Doc. No. Occurrence" := SalesHeader_PT."Doc. No. Occurrence";
                DocCommissionLineArchiv_LT.Insert();
            until DocumentCommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// DeleteArchivedSalesCommissionLines.
    /// </summary>
    /// <param name="SalesHeaderArchive_PT">VAR Record "Sales Header Archive".</param>
    procedure DeleteArchivedSalesCommissionLines(var SalesHeaderArchive_PT: Record "Sales Header Archive")
    var
        DocCommissionLineArchiv_LT: Record "BET FN Document Comm Ln Arch";
    begin
        DocCommissionLineArchiv_LT.Reset();
        DocCommissionLineArchiv_LT.SetRange(Type, DocCommissionLineArchiv_LT.Type::Sale);
        DocCommissionLineArchiv_LT.SetRange("Document Type", SalesHeaderArchive_PT."Document Type");
        DocCommissionLineArchiv_LT.SetRange("Document No.", SalesHeaderArchive_PT."No.");
        DocCommissionLineArchiv_LT.SetRange("Version No.", SalesHeaderArchive_PT."Version No.");
        DocCommissionLineArchiv_LT.SetRange("Doc. No. Occurrence", SalesHeaderArchive_PT."Doc. No. Occurrence");
        if not DocCommissionLineArchiv_LT.IsEmpty() then
            DocCommissionLineArchiv_LT.DeleteAll();
    end;

    /// <summary>
    /// DeleteArchivedSalesCommissionLinesForSalesLine.
    /// </summary>
    /// <param name="SalesLineArchive_PT">VAR Record "Sales Line Archive".</param>
    procedure DeleteArchivedSalesCommissionLinesForSalesLine(var SalesLineArchive_PT: Record "Sales Line Archive")
    var
        DocCommissionLineArchiv_LT: Record "BET FN Document Comm Ln Arch";
    begin
        DocCommissionLineArchiv_LT.Reset();
        DocCommissionLineArchiv_LT.SetRange("Document Type", SalesLineArchive_PT."Document Type");
        DocCommissionLineArchiv_LT.SetRange("Document No.", SalesLineArchive_PT."Document No.");
        DocCommissionLineArchiv_LT.SetRange("Document Line No.", SalesLineArchive_PT."Line No.");
        DocCommissionLineArchiv_LT.SetRange("Version No.", SalesLineArchive_PT."Version No.");
        DocCommissionLineArchiv_LT.SetRange("Doc. No. Occurrence", SalesLineArchive_PT."Doc. No. Occurrence");
        if not DocCommissionLineArchiv_LT.IsEmpty() then
            DocCommissionLineArchiv_LT.DeleteAll();
    end;

    /// <summary>
    /// DeleteArchivedPurchCommissionLines.
    /// </summary>
    /// <param name="PurchaseHeaderArchive_PT">VAR Record "Purchase Header Archive".</param>
    internal procedure DeleteArchivedPurchCommissionLines(var PurchaseHeaderArchive_PT: Record "Purchase Header Archive")
    var
        DocCommissionLineArchiv_LT: Record "BET FN Document Comm Ln Arch";
    begin
        DocCommissionLineArchiv_LT.Reset();
        DocCommissionLineArchiv_LT.SetRange(Type, DocCommissionLineArchiv_LT.Type::Purchase);
        DocCommissionLineArchiv_LT.SetRange("Document Type", PurchaseHeaderArchive_PT."Document Type");
        DocCommissionLineArchiv_LT.SetRange("Document No.", PurchaseHeaderArchive_PT."No.");
        DocCommissionLineArchiv_LT.SetRange("Version No.", PurchaseHeaderArchive_PT."Version No.");
        DocCommissionLineArchiv_LT.SetRange("Doc. No. Occurrence", PurchaseHeaderArchive_PT."Doc. No. Occurrence");
        if not DocCommissionLineArchiv_LT.IsEmpty() then
            DocCommissionLineArchiv_LT.DeleteAll();
    end;

    /// <summary>
    /// ResetSalesCommissionLines.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    procedure ResetSalesCommissionLines(var SalesHeader_PT: Record "Sales Header")
    var
        DocCommissionLine_LT: Record "BET FN Document Commission Ln";
        SalesLine_LT: Record "Sales Line";
    begin
        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocCommissionLine_LT.SetRange(Type, DocCommissionLine_LT.Type::Sale);
        DocCommissionLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        if not DocCommissionLine_LT.IsEmpty() then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
            SalesLine_LT.FindSet(false);
            repeat
                DocCommissionLine_LT.SetRange("Document Line No.", SalesLine_LT."Line No.");
                if DocCommissionLine_LT.FindSet(true) then
                    repeat
                        DocCommissionLine_LT.Amount := 0;
                        DocCommissionLine_LT."Amount Including VAT" := 0;
                        DocCommissionLine_LT."Discount Amount" := 0;
                        DocCommissionLine_LT."Currency Code" := '';
                        DocCommissionLine_LT."Posting Date" := 0D;
                        DocCommissionLine_LT."Calculated Commission %" := 0;
                        DocCommissionLine_LT."Commission Amount" := 0;
                        DocCommissionLine_LT."Base Amount" := 0;
                        DocCommissionLine_LT.Status := DocCommissionLine_LT.Status::Open;
                        DocCommissionLine_LT.Modify();
                    until DocCommissionLine_LT.Next() = 0;
            until SalesLine_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// CopySalesDocCommToDocComm.
    /// </summary>
    /// <param name="FromSalesLine_PT">Record "Sales Line".</param>
    /// <param name="ToSalesLine_PT">Record "Sales Line".</param>
    procedure CopySalesDocCommToDocComm(FromSalesLine_PT: Record "Sales Line"; ToSalesLine_PT: Record "Sales Line")
    var
        DocCommissionLine_LT: Record "BET FN Document Commission Ln";
        NEWDocCommissionLine_LT: Record "BET FN Document Commission Ln";
    begin
        DeleteSalesDocCommissionLines(ToSalesLine_PT);

        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocCommissionLine_LT.SetRange(Type, DocCommissionLine_LT.Type::Sale);
        DocCommissionLine_LT.SetRange("Document Type", FromSalesLine_PT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", FromSalesLine_PT."Document No.");
        DocCommissionLine_LT.SetRange("Document Line No.", FromSalesLine_PT."Line No.");
        if DocCommissionLine_LT.FindSet() then
            repeat
                NEWDocCommissionLine_LT.Init();
                NEWDocCommissionLine_LT.TransferFields(DocCommissionLine_LT);
                NEWDocCommissionLine_LT."Document Type" := ToSalesLine_PT."Document Type";
                NEWDocCommissionLine_LT."Document No." := ToSalesLine_PT."Document No.";
                NEWDocCommissionLine_LT."Document Line No." := ToSalesLine_PT."Line No.";
                NEWDocCommissionLine_LT.Insert();
            until DocCommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CopySalesPstdDocCommToDocComm.
    /// </summary>
    /// <param name="FromDocNo_P">Code[20].</param>
    /// <param name="FromLineNo_P">Integer.</param>
    /// <param name="ToSalesLine_PT">Record "Sales Line".</param>
    procedure CopySalesPstdDocCommToDocComm(FromDocNo_P: Code[20]; FromLineNo_P: Integer; ToSalesLine_PT: Record "Sales Line")
    var
        NEWDocCommissionLine_LT: Record "BET FN Document Commission Ln";
        PostedDocCommissionLine_LT: Record "BET FN Posted Document Comm Ln";
    begin
        DeleteSalesDocCommissionLines(ToSalesLine_PT);

        PostedDocCommissionLine_LT.Reset();
        PostedDocCommissionLine_LT.SetCurrentKey("Posted Document No.", "Posted Document Line No.", "Agent No.", Type);
        PostedDocCommissionLine_LT.SetRange(Type, PostedDocCommissionLine_LT.Type::Sale);
        PostedDocCommissionLine_LT.SetRange("Posted Document No.", FromDocNo_P);
        PostedDocCommissionLine_LT.SetRange("Posted Document Line No.", FromLineNo_P);
        if PostedDocCommissionLine_LT.FindSet() then
            repeat
                NEWDocCommissionLine_LT.Init();
#pragma warning disable PC0020
                NEWDocCommissionLine_LT.TransferFields(PostedDocCommissionLine_LT);
#pragma warning restore PC0020
                NEWDocCommissionLine_LT."Document Type" := ToSalesLine_PT."Document Type";
                NEWDocCommissionLine_LT."Document No." := ToSalesLine_PT."Document No.";
                NEWDocCommissionLine_LT."Document Line No." := ToSalesLine_PT."Line No.";
                NEWDocCommissionLine_LT.Insert();
            until PostedDocCommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// GetCommissionFromPostedInvoice.
    /// </summary>
    /// <param name="DocumentCommissionLine_PT">VAR Record "BET FN Document Commission Ln".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure GetCommissionFromPostedInvoice(var DocumentCommissionLine_PT: Record "BET FN Document Commission Ln"; SalesLine_PT: Record "Sales Line")
    var
        PostedDocCommissionLine_LT: Record "BET FN Posted Document Comm Ln";
    begin
        // Prüfen, ob es eine geb. Rechnung in der Reklamation gibt, wenn ja, dann die Provision von der geb. Rechnung nehmen
        if SalesLine_PT."Document Type" <> SalesLine_PT."Document Type"::"Return Order" then
            exit;

        // Bei geb. Rechnung stehen die Provisionen nicht mehr als Beleg, sondern im geb. Comm Doc Line!
        if SalesLine_PT."BET FN Price From Sales Inv No" = '' then
            exit;

        PostedDocCommissionLine_LT.Reset();
        PostedDocCommissionLine_LT.SetCurrentKey("Posted Document No.", "Posted Document Line No.", "Agent No.", Type);
        PostedDocCommissionLine_LT.SetRange(Type, PostedDocCommissionLine_LT.Type::Sale);
        PostedDocCommissionLine_LT.SetRange("Posted Document No.", SalesLine_PT."BET FN Price From Sales Inv No");
        PostedDocCommissionLine_LT.SetRange("Posted Document Line No.", SalesLine_PT."BET FN Pr Frm Sales Inv Ln No");
        PostedDocCommissionLine_LT.SetRange("Agent No.", DocumentCommissionLine_PT."Agent No.");
        if PostedDocCommissionLine_LT.FindFirst() then begin
            DocumentCommissionLine_PT."Commission %" := PostedDocCommissionLine_LT."Commission %";
            DocumentCommissionLine_PT."Commission Code 20" := PostedDocCommissionLine_LT."Commission Code 20";
            DocumentCommissionLine_PT."Commission From Posted Invoice" := true;
        end;
    end;

    /// <summary>
    /// CreatePurchaseCommissionLines.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    procedure CreatePurchaseCommissionLines(PurchaseLine_PT: Record "Purchase Line")
    var
        Agent_LT: Record "BET FN Agent";
        AgentsAssigned_LT: Record "BET FN Agents Assigned";
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
    begin
        DeletePurchaseDocCommissionLines(PurchaseLine_PT);

        if (PurchaseLine_PT."BET FN Agent No" <> '') and (PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item) then begin
            Agent_LT.Get(PurchaseLine_PT."BET FN Agent No");

            DocumentCommissionLine_LT.Init();
            DocumentCommissionLine_LT.Type := DocumentCommissionLine_LT.Type::Purchase;
            DocumentCommissionLine_LT."Document Type" := PurchaseLine_PT."Document Type";
            DocumentCommissionLine_LT."Document No." := PurchaseLine_PT."Document No.";
            DocumentCommissionLine_LT."Document Line No." := PurchaseLine_PT."Line No.";
            DocumentCommissionLine_LT."Agent No." := Agent_LT.Code;
            DocumentCommissionLine_LT."Commission Code 20" := Agent_LT."Commission Code";
            DocumentCommissionLine_LT."Commission %" := Agent_LT."Commission %";
            DocumentCommissionLine_LT."Original Commission Code 20" := DocumentCommissionLine_LT."Commission Code 20";
            DocumentCommissionLine_LT."Original Commission %" := DocumentCommissionLine_LT."Commission %";
            DocumentCommissionLine_LT."Main Agent" := true;
            DocumentCommissionLine_LT.Insert();

            AgentsAssigned_LT.Reset();
            AgentsAssigned_LT.SetRange("Main Agent No.", Agent_LT.Code);
            if AgentsAssigned_LT.FindSet() then
                repeat
                    DocumentCommissionLine_LT.Init();
                    DocumentCommissionLine_LT.Type := DocumentCommissionLine_LT.Type::Purchase;
                    DocumentCommissionLine_LT."Document Type" := PurchaseLine_PT."Document Type";
                    DocumentCommissionLine_LT."Document No." := PurchaseLine_PT."Document No.";
                    DocumentCommissionLine_LT."Document Line No." := PurchaseLine_PT."Line No.";
                    DocumentCommissionLine_LT."Agent No." := AgentsAssigned_LT."Sub Agent No.";
#pragma warning disable AL0432
                    DocumentCommissionLine_LT."Commission Code 20" := AgentsAssigned_LT."Commission Code (Sub Agent)";
                    DocumentCommissionLine_LT."Commission %" := AgentsAssigned_LT."Commission % (Sub Agent)";
#pragma warning restore AL0432
                    DocumentCommissionLine_LT."Original Commission Code 20" := DocumentCommissionLine_LT."Commission Code 20";
                    DocumentCommissionLine_LT."Original Commission %" := DocumentCommissionLine_LT."Commission %";
                    DocumentCommissionLine_LT."Main Agent" := false;
                    DocumentCommissionLine_LT.Insert();
                until AgentsAssigned_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// CalculatePurchaseCommissionLines.
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase Header".</param>
    procedure CalculatePurchaseCommissionLines(var PurchaseHeader: Record "Purchase Header")
    var
        DocCommissionLine_LT: Record "BET FN Document Commission Ln";
        PurchaseLine_LT: Record "Purchase Line";
        DocAmt_L: Decimal;
        DocAmtinclVAT_L: Decimal;
    begin
        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocCommissionLine_LT.SetRange(Type, DocCommissionLine_LT.Type::Purchase);
        DocCommissionLine_LT.SetRange("Document Type", PurchaseHeader."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", PurchaseHeader."No.");
        if DocCommissionLine_LT.IsEmpty() then
            exit;

        DocAmt_L := 0;
        DocAmtinclVAT_L := 0;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine_LT.CalcSums(Amount, "Amount Including VAT");
        if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Credit Memo" then begin
            DocAmt_L := -PurchaseLine_LT.Amount;
            DocAmtinclVAT_L := -PurchaseLine_LT."Amount Including VAT";
        end else begin
            DocAmt_L := PurchaseLine_LT.Amount;
            DocAmtinclVAT_L := PurchaseLine_LT."Amount Including VAT";
        end;

        PurchaseLine_LT.FindSet(true);
        repeat
            DocCommissionLine_LT.SetRange("Document Line No.", PurchaseLine_LT."Line No.");
            if DocCommissionLine_LT.FindSet(true) then
                repeat
                    if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Credit Memo" then begin
                        DocCommissionLine_LT.Amount := -PurchaseLine_LT.Amount;
                        DocCommissionLine_LT."Amount Including VAT" := -PurchaseLine_LT."Amount Including VAT";
                    end else begin
                        DocCommissionLine_LT.Amount := PurchaseLine_LT.Amount;
                        DocCommissionLine_LT."Amount Including VAT" := PurchaseLine_LT."Amount Including VAT";
                    end;

                    DocCommissionLine_LT."Discount %" := PurchaseLine_LT."Line Discount %";
                    if (1 - DocCommissionLine_LT."Discount %" / 100) <> 0 then begin
                        DocCommissionLine_LT."Discount Amount" := (DocCommissionLine_LT.Amount / (1 - DocCommissionLine_LT."Discount %" / 100)) * (DocCommissionLine_LT."Discount %" / 100);
                        DocCommissionLine_LT."Discount Amount Including VAT" := (DocCommissionLine_LT."Amount Including VAT" / (1 - DocCommissionLine_LT."Discount %" / 100)) * (DocCommissionLine_LT."Discount %" / 100);
                    end else begin
                        DocCommissionLine_LT."Discount Amount" := DocCommissionLine_LT.Amount;
                        ;
                        DocCommissionLine_LT."Discount Amount Including VAT" := DocCommissionLine_LT."Amount Including VAT";
                    end;

                    DocCommissionLine_LT."Currency Code" := PurchaseLine_LT."Currency Code";
                    DocCommissionLine_LT."Posting Date" := PurchaseHeader."Posting Date";

                    DocCommissionLine_LT."Calculated Commission %" := CalcCommissionFromDocComLine(DocCommissionLine_LT, DocAmt_L, DocAmtinclVAT_L, PurchaseLine_LT."Line Discount %");
                    DocCommissionLine_LT."Commission Amount" := (DocCommissionLine_LT."Base Amount" / 100) * DocCommissionLine_LT."Calculated Commission %";
                    DocCommissionLine_LT.Status := DocCommissionLine_LT.Status::Released;
                    DocCommissionLine_LT.Modify();

                until DocCommissionLine_LT.Next() = 0;
        until PurchaseLine_LT.Next() = 0;
    end;

    /// <summary>
    /// UpdatePurchaseCommissionLines.
    /// </summary>
    /// <param name="ChangedFieldName">Text[100].</param>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    procedure UpdatePurchaseCommissionLines(ChangedFieldName: Text[100]; PurchaseLine_PT: Record "Purchase Line")
    var
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
    begin
        DocumentCommissionLine_LT.Reset();
        DocumentCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Purchase);
        DocumentCommissionLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        DocumentCommissionLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        DocumentCommissionLine_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
        if DocumentCommissionLine_LT.FindSet() then
            case ChangedFieldName of
                PurchaseLine_PT.FieldCaption("BET FN Commission Code"):
                    repeat
                        DocumentCommissionLine_LT.Validate("Commission Code 20", PurchaseLine_PT."BET FN Commission Code");
                        DocumentCommissionLine_LT.Modify();
                    until DocumentCommissionLine_LT.Next() = 0;
            end;
    end;

    /// <summary>
    /// DeletePurchaseDocCommissionLines.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    procedure DeletePurchaseDocCommissionLines(PurchaseLine_PT: Record "Purchase Line")
    var
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
    begin
        DocumentCommissionLine_LT.Reset();
        DocumentCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Purchase);
        DocumentCommissionLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        DocumentCommissionLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        DocumentCommissionLine_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
        if not DocumentCommissionLine_LT.IsEmpty() then
            DocumentCommissionLine_LT.DeleteAll();
    end;

    /// <summary>
    /// ArchivePurchCommissionLines.
    /// </summary>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    /// <param name="PurchLine_PT">Record "Purchase Line".</param>
    /// <param name="PurchHeaderArchive_PT">Record "Purchase Header Archive".</param>
    procedure ArchivePurchCommissionLines(PurchHeader_PT: Record "Purchase Header"; PurchLine_PT: Record "Purchase Line"; PurchHeaderArchive_PT: Record "Purchase Header Archive")
    var
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        DocCommissionLineArchiv_LT: Record "BET FN Document Comm Ln Arch";
    begin
        DocumentCommissionLine_LT.Reset();
        DocumentCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Purchase);
        DocumentCommissionLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        DocumentCommissionLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        DocumentCommissionLine_LT.SetRange("Document Line No.", PurchLine_PT."Line No.");
        if DocumentCommissionLine_LT.FindSet() then
            repeat
                DocCommissionLineArchiv_LT.Init();
#pragma warning disable PC0020
                DocCommissionLineArchiv_LT.TransferFields(DocumentCommissionLine_LT);
#pragma warning restore PC0020
                DocCommissionLineArchiv_LT."Version No." := PurchHeaderArchive_PT."Version No.";
                DocCommissionLineArchiv_LT."Doc. No. Occurrence" := PurchHeader_PT."Doc. No. Occurrence";
                DocCommissionLineArchiv_LT.Insert();
            until DocumentCommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// ResetPurchCommissionLines.
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase Header".</param>
    procedure ResetPurchCommissionLines(var PurchaseHeader: Record "Purchase Header")
    var
        DocCommissionLine_LT: Record "BET FN Document Commission Ln";
        PurchaseLine_LT: Record "Purchase Line";
    begin
        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocCommissionLine_LT.SetRange(Type, DocCommissionLine_LT.Type::Purchase);
        DocCommissionLine_LT.SetRange("Document Type", PurchaseHeader."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", PurchaseHeader."No.");
        if not DocCommissionLine_LT.IsEmpty() then begin
            PurchaseLine_LT.Reset();
            PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            PurchaseLine_LT.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchaseLine_LT.SetRange("Document No.", PurchaseHeader."No.");
            PurchaseLine_LT.FindSet(false);
            repeat
                DocCommissionLine_LT.SetRange("Document Line No.", PurchaseLine_LT."Line No.");
                if DocCommissionLine_LT.FindSet(true) then
                    repeat
                        DocCommissionLine_LT.Amount := 0;
                        DocCommissionLine_LT."Amount Including VAT" := 0;
                        DocCommissionLine_LT."Discount Amount" := 0;
                        DocCommissionLine_LT."Currency Code" := '';
                        DocCommissionLine_LT."Posting Date" := 0D;
                        DocCommissionLine_LT."Calculated Commission %" := 0;
                        DocCommissionLine_LT."Commission Amount" := 0;
                        DocCommissionLine_LT."Base Amount" := 0;
                        DocCommissionLine_LT.Status := DocCommissionLine_LT.Status::Open;
                        DocCommissionLine_LT.Modify();
                    until DocCommissionLine_LT.Next() = 0;
            until PurchaseLine_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// CopyPurchDocCommToDocComm.
    /// </summary>
    /// <param name="FromPurchaseLine_PT">Record "Purchase Line".</param>
    /// <param name="ToPurchaseLine_PT">Record "Purchase Line".</param>
    procedure CopyPurchDocCommToDocComm(FromPurchaseLine_PT: Record "Purchase Line"; ToPurchaseLine_PT: Record "Purchase Line")
    var
        DocCommissionLine_LT: Record "BET FN Document Commission Ln";
        NEWDocCommissionLine_LT: Record "BET FN Document Commission Ln";
    begin
        DeletePurchaseDocCommissionLines(ToPurchaseLine_PT);

        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocCommissionLine_LT.SetRange(Type, DocCommissionLine_LT.Type::Purchase);
        DocCommissionLine_LT.SetRange("Document Type", FromPurchaseLine_PT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", FromPurchaseLine_PT."Document No.");
        DocCommissionLine_LT.SetRange("Document Line No.", FromPurchaseLine_PT."Line No.");
        if DocCommissionLine_LT.FindSet() then
            repeat
                NEWDocCommissionLine_LT.Init();
                NEWDocCommissionLine_LT.TransferFields(DocCommissionLine_LT);
                NEWDocCommissionLine_LT."Document Type" := ToPurchaseLine_PT."Document Type";
                NEWDocCommissionLine_LT."Document No." := ToPurchaseLine_PT."Document No.";
                NEWDocCommissionLine_LT."Document Line No." := ToPurchaseLine_PT."Line No.";
                NEWDocCommissionLine_LT.Insert();
            until DocCommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CopyPurchPstdDocCommToDocComm.
    /// </summary>
    /// <param name="FromDocNo_P">Code[20].</param>
    /// <param name="FromLineNo_P">Integer.</param>
    /// <param name="ToPurchaseLine_PT">Record "Purchase Line".</param>
    procedure CopyPurchPstdDocCommToDocComm(FromDocNo_P: Code[20]; FromLineNo_P: Integer; ToPurchaseLine_PT: Record "Purchase Line")
    var
        NEWDocCommissionLine_LT: Record "BET FN Document Commission Ln";
        PostedDocCommissionLine_LT: Record "BET FN Posted Document Comm Ln";
    begin
        DeletePurchaseDocCommissionLines(ToPurchaseLine_PT);

        PostedDocCommissionLine_LT.Reset();
        PostedDocCommissionLine_LT.SetCurrentKey("Posted Document No.", "Posted Document Line No.", "Agent No.", Type);
        PostedDocCommissionLine_LT.SetRange(Type, PostedDocCommissionLine_LT.Type::Purchase);
        PostedDocCommissionLine_LT.SetRange("Posted Document No.", FromDocNo_P);
        PostedDocCommissionLine_LT.SetRange("Posted Document Line No.", FromLineNo_P);
        if PostedDocCommissionLine_LT.FindSet() then
            repeat
                NEWDocCommissionLine_LT.Init();
#pragma warning disable PC0020
                NEWDocCommissionLine_LT.TransferFields(PostedDocCommissionLine_LT);
#pragma warning restore PC0020
                NEWDocCommissionLine_LT."Document Type" := ToPurchaseLine_PT."Document Type";
                NEWDocCommissionLine_LT."Document No." := ToPurchaseLine_PT."Document No.";
                NEWDocCommissionLine_LT."Document Line No." := ToPurchaseLine_PT."Line No.";
                NEWDocCommissionLine_LT.Insert();
            until PostedDocCommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CreateCommissionEntrySalesInv.
    /// </summary>
    /// <param name="SalesInvLine_PT">Record "Sales Invoice Line".</param>
    /// <param name="SalesInvHeader_PT">Record "Sales Invoice Header".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure CreateCommissionEntrySalesInv(SalesInvLine_PT: Record "Sales Invoice Line"; SalesInvHeader_PT: Record "Sales Invoice Header"; SalesLine_PT: Record "Sales Line")
    var
        CommissionEntry_LT: Record "BET FN Commission Entry";
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    begin
        DocumentCommissionLine_LT.Reset();
        DocumentCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Sale);
        DocumentCommissionLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        DocumentCommissionLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        DocumentCommissionLine_LT.SetRange("Document Line No.", SalesLine_PT."Line No.");
        if DocumentCommissionLine_LT.FindSet() then
            repeat

                CommissionEntry_LT.Init();
                CommissionEntry_LT."Entry No." := 0;
                CommissionEntry_LT."Document Type" := CommissionEntry_LT."Document Type"::"Sales Invoice";
                CommissionEntry_LT."Document No." := SalesInvLine_PT."Document No.";
                CommissionEntry_LT."Document Line No." := SalesInvLine_PT."Line No.";
                CommissionEntry_LT."Sell-To Customer No." := SalesInvLine_PT."Sell-to Customer No.";
                CommissionEntry_LT."Bill-to Customer No." := SalesInvLine_PT."Bill-to Customer No.";
                CommissionEntry_LT."Agent No." := DocumentCommissionLine_LT."Agent No.";
                CommissionEntry_LT."Currency Code (Document)" := SalesInvLine_PT."BET FN Currency Code";
                CommissionEntry_LT."Currency Factor (Document)" := SalesInvHeader_PT."Currency Factor";
                CommissionEntry_LT."Source Document No." := SalesInvLine_PT."Order No.";
                CommissionEntry_LT."Source Order Date" := SalesInvLine_PT."BET FN Order Date";
                CommissionEntry_LT."Shipment Date" := SalesInvLine_PT."Shipment Date";
                CommissionEntry_LT."Posting Date" := SalesInvLine_PT."Posting Date";

                CommissionEntry_LT.Amount := SalesInvLine_PT.Amount;
                CommissionEntry_LT."Amount (LCY)" := SalesInvLine_PT.Amount /
                                                     CurrencyExchangeRate_LT.ExchangeRate(SalesInvLine_PT."Posting Date",
                                                                                          SalesInvLine_PT."BET FN Currency Code");
                CommissionEntry_LT."Amount Including VAT" := SalesInvLine_PT."Amount Including VAT";
                CommissionEntry_LT."Amount Including VAT (LCY)" := SalesInvLine_PT."Amount Including VAT" /
                                                     CurrencyExchangeRate_LT.ExchangeRate(SalesInvLine_PT."Posting Date",
                                                                                          SalesInvLine_PT."BET FN Currency Code");

                CommissionEntry_LT."Discount %" := SalesInvLine_PT."Line Discount %";
                if SalesInvLine_PT."Line Discount %" <> 100 then begin
                    CommissionEntry_LT."Discount Amount" := (SalesInvLine_PT.Amount / (1 - SalesInvLine_PT."Line Discount %" / 100))
                                                            * (SalesInvLine_PT."Line Discount %" / 100);
                    CommissionEntry_LT."Discount Amount Including VAT" := (SalesInvLine_PT."Amount Including VAT" / (1 - SalesInvLine_PT."Line Discount %" / 100))
                                                                          * (SalesInvLine_PT."Line Discount %" / 100);
                end else begin
                    CommissionEntry_LT."Discount Amount" := SalesInvLine_PT."Line Discount Amount";
                    CommissionEntry_LT."Discount Amount Including VAT" := SalesInvLine_PT."Line Discount Amount";
                end;

                CommissionEntry_LT."Discount Amount (LCY)" := CommissionEntry_LT."Discount Amount"
                                                              / CurrencyExchangeRate_LT.ExchangeRate(SalesInvLine_PT."Posting Date", SalesInvLine_PT."BET FN Currency Code");
                CommissionEntry_LT."Disc. Amount Incl. VAT (LCY)" := CommissionEntry_LT."Discount Amount Including VAT"
                                                                     / CurrencyExchangeRate_LT.ExchangeRate(SalesInvLine_PT."Posting Date", SalesInvLine_PT."BET FN Currency Code");

                CommissionEntry_LT.Quantity := SalesInvLine_PT.Quantity;

                CommissionEntry_LT."Commission %" := DocumentCommissionLine_LT."Commission %";
                CommissionEntry_LT."Commission Code" := DocumentCommissionLine_LT."Commission Code 20";
                CommissionEntry_LT."Manual Commission" := DocumentCommissionLine_LT."Manual Commission";
                CommissionEntry_LT."Original Commission %" := DocumentCommissionLine_LT."Original Commission %";
                CommissionEntry_LT."Original Commission Code 20" := DocumentCommissionLine_LT."Original Commission Code 20";
                CommissionEntry_LT."Item No." := SalesInvLine_PT."No.";
                CommissionEntry_LT."Variant Code" := SalesInvLine_PT."Variant Code";
                CommissionEntry_LT."Size Run" := SalesInvLine_PT."BET FN Size Run";
                CommissionEntry_LT.Size := SalesInvLine_PT."BET FN Size";
                CommissionEntry_LT.Colour := SalesInvLine_PT."BET FN Colour";
                CommissionEntry_LT."Order Season" := SalesInvLine_PT."BET FN Order Season";

#pragma warning disable AL0432
                OnBeforeInsertCommissionEntry_CreateCommissionEntrySalesInv(CommissionEntry_LT, DocumentCommissionLine_LT, SalesInvLine_PT, SalesInvHeader_PT, SalesLine_PT);
#pragma warning restore AL0432

                CommissionEntry_LT.Insert(true);

                TransferDocCommToPstdDocComm(DocumentCommissionLine_LT, SalesInvLine_PT."Document No.", SalesInvLine_PT."Line No.");

            until DocumentCommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CreateCommissionEntrySalesCrMemo.
    /// </summary>
    /// <param name="SalesCrMemoLine_PT">Record "Sales Cr.Memo Line".</param>
    /// <param name="SalesCrMemoHeader_PT">Record "Sales Cr.Memo Header".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure CreateCommissionEntrySalesCrMemo(SalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; SalesLine_PT: Record "Sales Line")
    var
        CommissionEntry_LT: Record "BET FN Commission Entry";
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    begin
        DocumentCommissionLine_LT.Reset();
        DocumentCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Sale);
        DocumentCommissionLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        DocumentCommissionLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        DocumentCommissionLine_LT.SetRange("Document Line No.", SalesLine_PT."Line No.");
        if DocumentCommissionLine_LT.FindSet() then
            repeat
                CommissionEntry_LT.Init();
                CommissionEntry_LT."Entry No." := 0;
                CommissionEntry_LT."Document Type" := CommissionEntry_LT."Document Type"::"Sales Credit Memo";
                CommissionEntry_LT."Document No." := SalesCrMemoLine_PT."Document No.";
                CommissionEntry_LT."Document Line No." := SalesCrMemoLine_PT."Line No.";
                CommissionEntry_LT."Sell-To Customer No." := SalesCrMemoLine_PT."Sell-to Customer No.";
                CommissionEntry_LT."Bill-to Customer No." := SalesCrMemoLine_PT."Bill-to Customer No.";
                CommissionEntry_LT."Agent No." := DocumentCommissionLine_LT."Agent No.";

                CommissionEntry_LT."Source Document No." := SalesCrMemoLine_PT."Order No.";
                CommissionEntry_LT."Source Order Date" := SalesCrMemoLine_PT."BET FN Order Date";
                CommissionEntry_LT."Shipment Date" := SalesCrMemoLine_PT."Shipment Date";
                CommissionEntry_LT."Posting Date" := SalesCrMemoLine_PT."Posting Date";

                CommissionEntry_LT."Currency Code (Document)" := SalesCrMemoLine_PT."BET FN Currency Code";
                CommissionEntry_LT."Currency Factor (Document)" := SalesCrMemoHeader_PT."Currency Factor";

                CommissionEntry_LT.Amount := -SalesCrMemoLine_PT.Amount;
                CommissionEntry_LT."Amount (LCY)" := -SalesCrMemoLine_PT.Amount /
                                                     CurrencyExchangeRate_LT.ExchangeRate(SalesCrMemoLine_PT."Posting Date",
                                                                                          SalesCrMemoLine_PT."BET FN Currency Code");
                CommissionEntry_LT."Amount Including VAT" := -SalesCrMemoLine_PT."Amount Including VAT";
                CommissionEntry_LT."Amount Including VAT (LCY)" := -SalesCrMemoLine_PT."Amount Including VAT" /
                                                     CurrencyExchangeRate_LT.ExchangeRate(SalesCrMemoLine_PT."Posting Date",
                                                                                          SalesCrMemoLine_PT."BET FN Currency Code");

                CommissionEntry_LT."Discount %" := SalesCrMemoLine_PT."Line Discount %";

                if CommissionEntry_LT."Discount %" <> 100 then begin
                    CommissionEntry_LT."Discount Amount" := -(SalesCrMemoLine_PT.Amount / (1 - SalesCrMemoLine_PT."Line Discount %" / 100))
                                                            * (SalesCrMemoLine_PT."Line Discount %" / 100);
                    CommissionEntry_LT."Discount Amount Including VAT" := -(SalesCrMemoLine_PT."Amount Including VAT" / (1 - SalesCrMemoLine_PT."Line Discount %" / 100))
                                                                          * (SalesCrMemoLine_PT."Line Discount %" / 100);
                end else begin
                    CommissionEntry_LT."Discount Amount" := -SalesCrMemoLine_PT."Line Discount Amount";
                    CommissionEntry_LT."Discount Amount Including VAT" := -SalesCrMemoLine_PT."Line Discount Amount";
                end;

                CommissionEntry_LT."Discount Amount (LCY)" := CommissionEntry_LT."Discount Amount"
                                                              / CurrencyExchangeRate_LT.ExchangeRate(SalesCrMemoLine_PT."Posting Date", SalesCrMemoLine_PT."BET FN Currency Code");
                CommissionEntry_LT."Disc. Amount Incl. VAT (LCY)" := CommissionEntry_LT."Discount Amount Including VAT"
                                                                     / CurrencyExchangeRate_LT.ExchangeRate(SalesCrMemoLine_PT."Posting Date", SalesCrMemoLine_PT."BET FN Currency Code");

                CommissionEntry_LT.Quantity := SalesCrMemoLine_PT.Quantity;

                CommissionEntry_LT."Commission %" := DocumentCommissionLine_LT."Commission %";
                CommissionEntry_LT."Commission Code" := DocumentCommissionLine_LT."Commission Code 20";
                CommissionEntry_LT."Manual Commission" := DocumentCommissionLine_LT."Manual Commission";
                CommissionEntry_LT."Original Commission %" := DocumentCommissionLine_LT."Original Commission %";
                CommissionEntry_LT."Original Commission Code 20" := DocumentCommissionLine_LT."Original Commission Code 20";
                CommissionEntry_LT."Item No." := SalesCrMemoLine_PT."No.";
                CommissionEntry_LT."Variant Code" := SalesCrMemoLine_PT."Variant Code";
                CommissionEntry_LT."Size Run" := SalesCrMemoLine_PT."BET FN Size Run";
                CommissionEntry_LT.Size := SalesCrMemoLine_PT."BET FN Size";
                CommissionEntry_LT.Colour := SalesCrMemoLine_PT."BET FN Colour";
                CommissionEntry_LT."Order Season" := SalesCrMemoLine_PT."BET FN Order Season";

#pragma warning disable AL0432
                OnBeforeInsertCommissionEntry_CreateCommissionEntrySalesCrMemo(CommissionEntry_LT, DocumentCommissionLine_LT, SalesCrMemoLine_PT, SalesCrMemoHeader_PT, SalesLine_PT);
#pragma warning restore AL0432

                CommissionEntry_LT.Insert(true);

                TransferDocCommToPstdDocComm(DocumentCommissionLine_LT, SalesCrMemoLine_PT."Document No.", SalesCrMemoLine_PT."Line No.");

            until DocumentCommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CreateCommissionEntryPurchaseInv.
    /// </summary>
    /// <param name="PurchInvLine_PT">Record "Purch. Inv. Line".</param>
    /// <param name="PurchInvHeader_PT">Record "Purch. Inv. Header".</param>
    /// <param name="PurchLine_PT">Record "Purchase Line".</param>
    procedure CreateCommissionEntryPurchaseInv(PurchInvLine_PT: Record "Purch. Inv. Line"; PurchInvHeader_PT: Record "Purch. Inv. Header"; PurchLine_PT: Record "Purchase Line")
    var
        CommissionEntry_LT: Record "BET FN Commission Entry";
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    begin
        DocumentCommissionLine_LT.Reset();
        DocumentCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Purchase);
        DocumentCommissionLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        DocumentCommissionLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        DocumentCommissionLine_LT.SetRange("Document Line No.", PurchLine_PT."Line No.");
        if DocumentCommissionLine_LT.FindSet() then
            repeat

                CommissionEntry_LT.Init();
                CommissionEntry_LT."Entry No." := 0;
                CommissionEntry_LT."Document Type" := CommissionEntry_LT."Document Type"::"Purchase Invoice";
                CommissionEntry_LT."Document No." := PurchInvLine_PT."Document No.";
                CommissionEntry_LT."Document Line No." := PurchInvLine_PT."Line No.";
                //CommissionEntry_LT."Sell-To Customer No." := PurchInvLine_PT."Sell-to Customer No.";
                //CommissionEntry_LT."Bill-to Customer No." := PurchInvLine_PT."Bill-to Customer No.";
                CommissionEntry_LT."Agent No." := DocumentCommissionLine_LT."Agent No.";
                CommissionEntry_LT."Currency Code (Document)" := PurchInvHeader_PT."Currency Code";
                CommissionEntry_LT."Currency Factor (Document)" := PurchInvHeader_PT."Currency Factor";

                CommissionEntry_LT."Source Document No." := PurchInvLine_PT."Order No.";
                CommissionEntry_LT."Source Order Date" := PurchInvHeader_PT."Order Date";
                CommissionEntry_LT."Shipment Date" := PurchInvLine_PT."Expected Receipt Date";
                CommissionEntry_LT."Posting Date" := PurchInvLine_PT."Posting Date";

                CommissionEntry_LT.Amount := PurchInvLine_PT.Amount;
                CommissionEntry_LT."Amount (LCY)" := PurchInvLine_PT.Amount /
                                                     CurrencyExchangeRate_LT.ExchangeRate(PurchInvLine_PT."Posting Date",
                                                                                          PurchInvHeader_PT."Currency Code");
                CommissionEntry_LT."Amount Including VAT" := PurchInvLine_PT."Amount Including VAT";
                CommissionEntry_LT."Amount Including VAT (LCY)" := PurchInvLine_PT."Amount Including VAT" /
                                                     CurrencyExchangeRate_LT.ExchangeRate(PurchInvLine_PT."Posting Date",
                                                                                          PurchInvHeader_PT."Currency Code");
                CommissionEntry_LT."Discount %" := PurchInvLine_PT."Line Discount %";
                if CommissionEntry_LT."Discount %" <> 100 then begin
                    CommissionEntry_LT."Discount Amount" := (PurchInvLine_PT.Amount / (1 - PurchInvLine_PT."Line Discount %" / 100))
                                                            * (PurchInvLine_PT."Line Discount %" / 100);
                    CommissionEntry_LT."Discount Amount Including VAT" := (PurchInvLine_PT."Amount Including VAT" / (1 - PurchInvLine_PT."Line Discount %" / 100))
                                                                          * (PurchInvLine_PT."Line Discount %" / 100);
                end else begin
                    CommissionEntry_LT."Discount Amount" := PurchInvLine_PT."Line Discount Amount";
                    CommissionEntry_LT."Discount Amount Including VAT" := PurchInvLine_PT."Line Discount Amount";
                end;
                CommissionEntry_LT."Discount Amount (LCY)" := CommissionEntry_LT."Discount Amount"
                                                              / CurrencyExchangeRate_LT.ExchangeRate(PurchInvLine_PT."Posting Date", PurchInvHeader_PT."Currency Code");
                CommissionEntry_LT."Disc. Amount Incl. VAT (LCY)" := CommissionEntry_LT."Discount Amount Including VAT"
                                                                     / CurrencyExchangeRate_LT.ExchangeRate(PurchInvLine_PT."Posting Date",
                                                                                          PurchInvHeader_PT."Currency Code");

                CommissionEntry_LT.Quantity := PurchInvLine_PT.Quantity;

                CommissionEntry_LT."Commission %" := DocumentCommissionLine_LT."Commission %";
                CommissionEntry_LT."Commission Code" := DocumentCommissionLine_LT."Commission Code 20";
                CommissionEntry_LT."Manual Commission" := DocumentCommissionLine_LT."Manual Commission";
                CommissionEntry_LT."Original Commission %" := DocumentCommissionLine_LT."Original Commission %";
                CommissionEntry_LT."Original Commission Code 20" := DocumentCommissionLine_LT."Original Commission Code 20";
                CommissionEntry_LT."Item No." := PurchInvLine_PT."No.";
                CommissionEntry_LT."Variant Code" := PurchInvLine_PT."Variant Code";
                CommissionEntry_LT."Size Run" := PurchInvLine_PT."BET FN Size Run";
                CommissionEntry_LT.Size := PurchInvLine_PT."BET FN Size";
                CommissionEntry_LT.Colour := PurchInvLine_PT."BET FN Colour";
                CommissionEntry_LT."Order Season" := PurchInvLine_PT."BET FN Order Season";
                CommissionEntry_LT.Insert(true);

                TransferDocCommToPstdDocComm(DocumentCommissionLine_LT, PurchInvLine_PT."Document No.", PurchInvLine_PT."Line No.");

            until DocumentCommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CreateCommissionEntryPurchaseCrMemo.
    /// </summary>
    /// <param name="PurchCrMemoLine_PT">Record "Purch. Cr. Memo Line".</param>
    /// <param name="PurchCrMemoHdr_PT">Record "Purch. Cr. Memo Hdr.".</param>
    /// <param name="PurchLine_PT">Record "Purchase Line".</param>
    procedure CreateCommissionEntryPurchaseCrMemo(PurchCrMemoLine_PT: Record "Purch. Cr. Memo Line"; PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr."; PurchLine_PT: Record "Purchase Line")
    var
        CommissionEntry_LT: Record "BET FN Commission Entry";
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    begin
        DocumentCommissionLine_LT.Reset();
        DocumentCommissionLine_LT.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Purchase);
        DocumentCommissionLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        DocumentCommissionLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        DocumentCommissionLine_LT.SetRange("Document Line No.", PurchLine_PT."Line No.");
        if DocumentCommissionLine_LT.FindSet() then
            repeat

                CommissionEntry_LT.Init();
                CommissionEntry_LT."Entry No." := 0;
                CommissionEntry_LT."Document Type" := CommissionEntry_LT."Document Type"::"Purchase Credit Memo";
                CommissionEntry_LT."Document No." := PurchCrMemoLine_PT."Document No.";
                CommissionEntry_LT."Document Line No." := PurchCrMemoLine_PT."Line No.";
                //CommissionEntry_LT."Sell-To Customer No." := PurchCrMemoLine_PT."Sell-to Customer No.";
                //CommissionEntry_LT."Bill-to Customer No." := PurchCrMemoLine_PT."Bill-to Customer No.";
                CommissionEntry_LT."Agent No." := DocumentCommissionLine_LT."Agent No.";

                CommissionEntry_LT."Source Document No." := PurchCrMemoLine_PT."Order No.";
                //CommissionEntry_LT."Source Order Date" := PurchCrMemoHdr_PT."Order Date";
                CommissionEntry_LT."Shipment Date" := PurchCrMemoLine_PT."Expected Receipt Date";
                CommissionEntry_LT."Posting Date" := PurchCrMemoLine_PT."Posting Date";

                CommissionEntry_LT."Currency Code (Document)" := PurchCrMemoHdr_PT."Currency Code";
                CommissionEntry_LT."Currency Factor (Document)" := PurchCrMemoHdr_PT."Currency Factor";

                CommissionEntry_LT.Amount := -PurchCrMemoLine_PT.Amount;
                CommissionEntry_LT."Amount (LCY)" := -PurchCrMemoLine_PT.Amount /
                                                     CurrencyExchangeRate_LT.ExchangeRate(PurchCrMemoLine_PT."Posting Date",
                                                                                          PurchCrMemoHdr_PT."Currency Code");
                CommissionEntry_LT."Amount Including VAT" := -PurchCrMemoLine_PT."Amount Including VAT";
                CommissionEntry_LT."Amount Including VAT (LCY)" := -PurchCrMemoLine_PT."Amount Including VAT" /
                                                     CurrencyExchangeRate_LT.ExchangeRate(PurchCrMemoLine_PT."Posting Date",
                                                                                          PurchCrMemoHdr_PT."Currency Code");
                CommissionEntry_LT."Discount %" := PurchCrMemoLine_PT."Line Discount %";
                if CommissionEntry_LT."Discount %" <> 100 then begin
                    CommissionEntry_LT."Discount Amount" := -(PurchCrMemoLine_PT.Amount / (1 - PurchCrMemoLine_PT."Line Discount %" / 100))
                                                            * (PurchCrMemoLine_PT."Line Discount %" / 100);
                    CommissionEntry_LT."Discount Amount Including VAT" := -(PurchCrMemoLine_PT."Amount Including VAT" / (1 - PurchCrMemoLine_PT."Line Discount %" / 100))
                                                                          * (PurchCrMemoLine_PT."Line Discount %" / 100);
                end else begin
                    CommissionEntry_LT."Discount Amount" := -PurchCrMemoLine_PT."Line Discount Amount";
                    CommissionEntry_LT."Discount Amount Including VAT" := -PurchCrMemoLine_PT."Line Discount Amount";
                end;

                CommissionEntry_LT."Discount Amount (LCY)" := CommissionEntry_LT."Discount Amount"
                                                              / CurrencyExchangeRate_LT.ExchangeRate(PurchCrMemoLine_PT."Posting Date", PurchCrMemoHdr_PT."Currency Code");
                CommissionEntry_LT."Disc. Amount Incl. VAT (LCY)" := CommissionEntry_LT."Discount Amount Including VAT"
                                                                     / CurrencyExchangeRate_LT.ExchangeRate(PurchCrMemoLine_PT."Posting Date", PurchCrMemoHdr_PT."Currency Code");

                CommissionEntry_LT.Quantity := PurchCrMemoLine_PT.Quantity;

                CommissionEntry_LT."Commission %" := DocumentCommissionLine_LT."Commission %";
                CommissionEntry_LT."Commission Code" := DocumentCommissionLine_LT."Commission Code 20";
                CommissionEntry_LT."Manual Commission" := DocumentCommissionLine_LT."Manual Commission";
                CommissionEntry_LT."Original Commission %" := DocumentCommissionLine_LT."Original Commission %";
                CommissionEntry_LT."Original Commission Code 20" := DocumentCommissionLine_LT."Original Commission Code 20";
                CommissionEntry_LT."Item No." := PurchCrMemoLine_PT."No.";
                CommissionEntry_LT."Variant Code" := PurchCrMemoLine_PT."Variant Code";
                CommissionEntry_LT."Size Run" := PurchCrMemoLine_PT."BET FN Size Run";
                CommissionEntry_LT.Size := PurchCrMemoLine_PT."BET FN Size";
                CommissionEntry_LT.Colour := PurchCrMemoLine_PT."BET FN Colour";
                CommissionEntry_LT."Order Season" := PurchCrMemoLine_PT."BET FN Order Season";
                CommissionEntry_LT.Insert(true);

                TransferDocCommToPstdDocComm(DocumentCommissionLine_LT, PurchCrMemoLine_PT."Document No.", PurchCrMemoLine_PT."Line No.");

            until DocumentCommissionLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CreateSalesCrMemoFromComDoc.
    /// </summary>
    /// <param name="CommCalculationHeader_PT">VAR Record "BET FN Commission Calcu Hdr".</param>
    procedure CreateSalesCrMemoFromComDoc(var CommCalculationHeader_PT: Record "BET FN Commission Calcu Hdr")
    var
        Agent_LT: Record "BET FN Agent";
        CommissionLine_LT: Record "BET FN Commission Calcu Ln";
        CommissionSetup_LT: Record "BET FN Commission Setup";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        DialogManagement_LC: Codeunit "BET FN Dialog Mgt";
        NoSeries: Codeunit "No. Series";
        ReleaseSalesDoc_LC: Codeunit "Release Sales Document";
        SalesCreditMemo_LP: Page "Sales Credit Memo";
        SalesInvoice: Page "Sales Invoice";
        NextNo_L: Integer;
        CommissionFromTxt: Label 'Commission from ';
        CreateSalesCrMemoLinesTxt: Label 'Create Sales Credit Memo Lines ...';
        CreateSalesInvoice: Boolean;
    begin
        CheckCommissionHeader(CommCalculationHeader_PT);

        CommissionSetup_LT.Get();
        CommissionSetup_LT.TestField("Account Document Nos.");

        Agent_LT.Get(CommCalculationHeader_PT."Agent No.");
        Agent_LT.TestField("Accounting Type", Agent_LT."Accounting Type"::"Sales Credit Memo");

        CommissionLine_LT.Reset();
        CommissionLine_LT.SetCurrentKey("Document No.", Indentation);
        CommissionLine_LT.SetRange("Document No.", CommCalculationHeader_PT."No.");
        CommissionLine_LT.SetRange(Indentation, 0);
        CommissionLine_LT.CalcSums("Commission (Agent)");
        if CommissionLine_LT."Commission (Agent)" <= 0 then
            CreateSalesInvoice := true;

        CommissionLine_LT.FindSet(true);

        Clear(DialogManagement_LC);
        DialogManagement_LC.OpenDialog(CommissionLine_LT.Count(), CreateSalesCrMemoLinesTxt);

        SalesHeader_LT.Init();
        SalesHeader_LT."No." := '';
        if NoSeries.AreRelated(CommissionSetup_LT."Account Document Nos.", '') then
            SalesHeader_LT."No. Series" := ''
        else
            SalesHeader_LT."No. Series" := CommissionSetup_LT."Account Document Nos.";
        SalesHeader_LT."No." := NoSeries.GetNextNo(SalesHeader_LT."No. Series", WorkDate());
        if CreateSalesInvoice then
            SalesHeader_LT.Validate("Document Type", SalesHeader_LT."Document Type"::Invoice)
        else
            SalesHeader_LT.Validate("Document Type", SalesHeader_LT."Document Type"::"Credit Memo");
        SalesHeader_LT.Insert(true);

        SalesHeader_LT."Posting No. Series" := CommissionSetup_LT."Account Document Nos.";

        SalesHeader_LT.Validate("Posting Date", WorkDate());
        SalesHeader_LT.Validate("Sell-to Customer No.", Agent_LT."Assigned No.");
        SalesHeader_LT.Validate("Shipment Date", WorkDate());
        SalesHeader_LT.Validate("Currency Code", CommCalculationHeader_PT."Currency Code (Agent)");
        SalesHeader_LT."BET FN Created From Commission" := true;
        SalesHeader_LT.Modify();

        NextNo_L := 10000;

        repeat
            SalesLine_LT.Init();
            SalesLine_LT.Validate("Document Type", SalesHeader_LT."Document Type");
            SalesLine_LT.Validate("Document No.", SalesHeader_LT."No.");
            SalesLine_LT."Line No." := NextNo_L;
            SalesLine_LT.Insert(true);

            SalesLine_LT.Validate(Type, SalesLine_LT.Type::"G/L Account");
            SalesLine_LT.Validate("No.", Agent_LT."G/L Account Commission");
            SalesLine_LT.Validate(Quantity, 1);
            if CreateSalesInvoice then
                SalesLine_LT.Validate("Unit Price", CommissionLine_LT."Commission (Agent)" * -1)
            else
                SalesLine_LT.Validate("Unit Price", CommissionLine_LT."Commission (Agent)");
            SalesLine_LT.Description := Format(CommissionFromTxt + ' - ' + CommissionLine_LT."Bill-to Customer No." + ' - ' + CommissionLine_LT."Source Document No.");
            SalesLine_LT.Modify();

            if CreateSalesInvoice then
                CommissionLine_LT."Applies to Document Type" := CommissionLine_LT."Applies to Document Type"::"Sales Invoice"
            else
                CommissionLine_LT."Applies to Document Type" := CommissionLine_LT."Applies to Document Type"::"Sales Credit Memo";
            CommissionLine_LT."Applies to Document No." := SalesHeader_LT."No.";
            CommissionLine_LT."Applies to Document Line No." := NextNo_L;
            CommissionLine_LT.Modify();

            NextNo_L := NextNo_L + 10000;

            DialogManagement_LC.UpdateDialog(0);

        until CommissionLine_LT.Next() = 0;

        if CreateSalesInvoice then
            CommCalculationHeader_PT."Applies to Document Type" := CommCalculationHeader_PT."Applies to Document Type"::"Sales Invoice"
        else
            CommCalculationHeader_PT."Applies to Document Type" := CommCalculationHeader_PT."Applies to Document Type"::"Sales Credit Memo";
        CommCalculationHeader_PT."Applies to Document No." := SalesHeader_LT."No.";
        CommCalculationHeader_PT.Status := CommCalculationHeader_PT.Status::"in Invoice/Credit Memo";
        CommCalculationHeader_PT.Modify();

        Clear(ReleaseSalesDoc_LC);
        ReleaseSalesDoc_LC.PerformManualRelease(SalesHeader_LT);

        DialogManagement_LC.CloseDialog();

        if CreateSalesInvoice then begin
            Clear(SalesInvoice);
            SalesInvoice.SetRecord(SalesHeader_LT);
            SalesInvoice.Run();
        end else begin
            Clear(SalesCreditMemo_LP);
            SalesCreditMemo_LP.SetRecord(SalesHeader_LT);
            SalesCreditMemo_LP.Run();
        end;
    end;

    /// <summary>
    /// CreatePurchInvFromComDoc.
    /// </summary>
    /// <param name="CommCalculationHeader_PT">VAR Record "BET FN Commission Calcu Hdr".</param>
    procedure CreatePurchInvFromComDoc(var CommCalculationHeader_PT: Record "BET FN Commission Calcu Hdr")
    var
        Agent_LT: Record "BET FN Agent";
        CommissionLine_LT: Record "BET FN Commission Calcu Ln";
        CommissionSetup_LT: Record "BET FN Commission Setup";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        DialogManagement_LC: Codeunit "BET FN Dialog Mgt";
        NoSeries: Codeunit "No. Series";
        ReleasePurchDoc_LC: Codeunit "Release Purchase Document";
        FashionPurchaseInvoice_LP: Page "Purchase Invoice";
        PurchaseCreditMemo: Page "Purchase Credit Memo";
        IsHandled: Boolean;
        NextNo_L: Integer;
        CommissionFromTxt: Label 'Commission from ';
        CreatePurchaseLinesTxt: Label 'Create Purchase Lines ...';
        CreateCreditMemo: Boolean;
    begin
        CheckCommissionHeader(CommCalculationHeader_PT);

        Agent_LT.Get(CommCalculationHeader_PT."Agent No.");
        Agent_LT.TestField("Accounting Type", Agent_LT."Accounting Type"::"Purchase Invoice");

        CommissionSetup_LT.Get();
        CommissionSetup_LT.TestField("Account Document Nos.");

        CommissionLine_LT.Reset();
        CommissionLine_LT.SetCurrentKey("Document No.", Indentation);
        CommissionLine_LT.SetRange("Document No.", CommCalculationHeader_PT."No.");
        CommissionLine_LT.SetRange(Indentation, 0);

#pragma warning disable AL0432
        OnBeforeCommissionLineCalcSums_CreatePurchInvFromComDoc(CommissionLine_LT, CommCalculationHeader_PT);
#pragma warning restore AL0432

        CommissionLine_LT.CalcSums("Commission (Agent)");
        if CommissionLine_LT."Commission (Agent)" <= 0 then
            CreateCreditMemo := true;

        CommissionLine_LT.FindSet(true);

        Clear(DialogManagement_LC);
        DialogManagement_LC.OpenDialog(CommissionLine_LT.Count(), CreatePurchaseLinesTxt);

        PurchaseHeader_LT.Init();
        PurchaseHeader_LT."No." := '';
        if NoSeries.AreRelated(CommissionSetup_LT."Account Document Nos.", '') then
            PurchaseHeader_LT."No. Series" := ''
        else
            PurchaseHeader_LT."No. Series" := CommissionSetup_LT."Account Document Nos.";
        PurchaseHeader_LT."No." := NoSeries.GetNextNo(PurchaseHeader_LT."No. Series", WorkDate());
        if CreateCreditMemo then
            PurchaseHeader_LT.Validate("Document Type", PurchaseHeader_LT."Document Type"::"Credit Memo")
        else
            PurchaseHeader_LT.Validate("Document Type", PurchaseHeader_LT."Document Type"::Invoice);
        PurchaseHeader_LT.Insert(true);

        PurchaseHeader_LT."Posting No. Series" := CommissionSetup_LT."Account Document Nos.";

        PurchaseHeader_LT.Validate("Posting Date", WorkDate());
        PurchaseHeader_LT.Validate("Buy-from Vendor No.", Agent_LT."Assigned No.");
        PurchaseHeader_LT.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader_LT.Validate("Currency Code", CommCalculationHeader_PT."Currency Code (Agent)");
        PurchaseHeader_LT."BET FN Created From Commission" := true;

#pragma warning disable AL0432
        OnBeforeModifyPurchasHeader_CreatePurchInvFromComDoc(PurchaseHeader_LT, CommCalculationHeader_PT);
#pragma warning restore AL0432

        PurchaseHeader_LT.Modify();

        NextNo_L := 10000;

        repeat
            PurchaseLine_LT.Init();
            PurchaseLine_LT.Validate("Document Type", PurchaseHeader_LT."Document Type");
            PurchaseLine_LT.Validate("Document No.", PurchaseHeader_LT."No.");
            PurchaseLine_LT."Line No." := NextNo_L;
            PurchaseLine_LT.Insert(true);

            PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::"G/L Account");
            PurchaseLine_LT.Validate("No.", Agent_LT."G/L Account Commission");
            PurchaseLine_LT.Validate(Quantity, 1);
            if CreateCreditMemo then
                PurchaseLine_LT.Validate("Direct Unit Cost", CommissionLine_LT."Commission (Agent)" * -1)
            else
                PurchaseLine_LT.Validate("Direct Unit Cost", CommissionLine_LT."Commission (Agent)");
            PurchaseLine_LT.Description := Format(CommissionFromTxt + ' - ' + CommissionLine_LT."Bill-to Customer No." + ' - ' + CommissionLine_LT."Source Document No.");

#pragma warning disable AL0432
            OnBeforeModifyPurchaseLn_CreatePurchInvFromComDoc(PurchaseLine_LT, CommissionLine_LT);
#pragma warning restore AL0432

            PurchaseLine_LT.Modify();

            if CreateCreditMemo then
                CommissionLine_LT."Applies to Document Type" := CommissionLine_LT."Applies to Document Type"::"Purchase Credit Memo"
            else
                CommissionLine_LT."Applies to Document Type" := CommissionLine_LT."Applies to Document Type"::"Purchase Invoice";
            CommissionLine_LT."Applies to Document No." := PurchaseHeader_LT."No.";
            CommissionLine_LT."Applies to Document Line No." := NextNo_L;
            CommissionLine_LT.Modify();

            NextNo_L := NextNo_L + 10000;

            DialogManagement_LC.UpdateDialog(0);

        until CommissionLine_LT.Next() = 0;

        if CreateCreditMemo then
            CommCalculationHeader_PT."Applies to Document Type" := CommCalculationHeader_PT."Applies to Document Type"::"Purchase Credit Memo"
        else
            CommCalculationHeader_PT."Applies to Document Type" := CommCalculationHeader_PT."Applies to Document Type"::"Purchase Invoice";
        CommCalculationHeader_PT."Applies to Document No." := PurchaseHeader_LT."No.";
        CommCalculationHeader_PT.Status := CommCalculationHeader_PT.Status::"in Invoice/Credit Memo";
        CommCalculationHeader_PT.Modify();

        IsHandled := false;
#pragma warning disable AL0432
        OnBeforeReleasePurchInvoice_CreatePurchInvFromComDoc(CommCalculationHeader_PT, PurchaseHeader_LT, IsHandled);
#pragma warning restore AL0432
        if not IsHandled then begin
            Clear(ReleasePurchDoc_LC);
            ReleasePurchDoc_LC.PerformManualRelease(PurchaseHeader_LT);
        end;

        DialogManagement_LC.CloseDialog();

        if CreateCreditMemo then begin
            Clear(PurchaseCreditMemo);
            PurchaseCreditMemo.SetRecord(PurchaseHeader_LT);
            PurchaseCreditMemo.Run();
        end else begin
            Clear(FashionPurchaseInvoice_LP);
            FashionPurchaseInvoice_LP.SetRecord(PurchaseHeader_LT);
            FashionPurchaseInvoice_LP.Run();
        end;
    end;

    /// <summary>
    /// CheckCommissionHeader.
    /// </summary>
    /// <param name="CommissionHeader_PT">Record "BET FN Commission Calcu Hdr".</param>
    procedure CheckCommissionHeader(CommissionHeader_PT: Record "BET FN Commission Calcu Hdr")
    var
        Agent_LT: Record "BET FN Agent";
        CommissionLine_LT: Record "BET FN Commission Calcu Ln";
        ConfirmManagement: Codeunit "Confirm Management";
        AccountDocumentCreatedErr: Label 'Account Document (%1 %2) created, yet.', Comment = '%1 %2';
        CreatePurchaseInvoiceQst: Label 'Would you like to create a purchase invoice from commission document?';
        CreateSalesCreditMemoQst: Label 'Would you like to create a sale credit memo from commission document?';
        NoCommissionLinesCapturedErr: Label 'There are no commission lines captured.';
    begin
        Agent_LT.Get(CommissionHeader_PT."Agent No.");
        Agent_LT.TestField("Assigned No.");
        Agent_LT.TestField("G/L Account Commission");
        Agent_LT.TestField("No Commission", false);

        CommissionHeader_PT.TestField("Agent No.");
        CommissionHeader_PT.TestField("Personal Accounting", false);
        if CommissionHeader_PT."Only Paid Documents" then
            CommissionHeader_PT.TestField("Payment Status", CommissionHeader_PT."Payment Status"::"full paid");

        case CommissionHeader_PT.Status of
            CommissionHeader_PT.Status::open:
                CommissionHeader_PT.TestField(Status, CommissionHeader_PT.Status::closed);
            CommissionHeader_PT.Status::closed:
                case Agent_LT."Accounting Type" of
                    Agent_LT."Accounting Type"::"Sales Credit Memo":
                        if not ConfirmManagement.GetResponse(CreateSalesCreditMemoQst, false) then
                            Error('');
                    Agent_LT."Accounting Type"::"Purchase Invoice":
                        if not ConfirmManagement.GetResponse(CreatePurchaseInvoiceQst, false) then
                            Error('');
                    else
                        Error('');
                end;
            else
                Error(AccountDocumentCreatedErr, Format(CommissionHeader_PT."Applies to Document Type"), CommissionHeader_PT."Applies to Document No.");
        end;

        CommissionLine_LT.Reset();
        CommissionLine_LT.SetCurrentKey("Document No.", Indentation);
        CommissionLine_LT.SetRange("Document No.", CommissionHeader_PT."No.");
        CommissionLine_LT.SetRange(Indentation, 0);

        // // Summe muss positiv sein
        // CommissionLine_LT.CalcSums("Commission (Agent)");
        // if CommissionLine_LT."Commission (Agent)" <= 0 then
        //     Error(InvoiceAmountZeroErr);

        if CommissionLine_LT.IsEmpty() then
            Error(NoCommissionLinesCapturedErr);
    end;

    /// <summary>
    /// TestPayments.
    /// </summary>
    /// <param name="CommissionHeader_PT">VAR Record "BET FN Commission Calcu Hdr".</param>
    procedure TestPayments(var CommissionHeader_PT: Record "BET FN Commission Calcu Hdr")
    var
        Agent_LT: Record "BET FN Agent";
        CommissionLine2_LT: Record "BET FN Commission Calcu Ln";
        CommissionLine_LT: Record "BET FN Commission Calcu Ln";
        CustLedgerEntry_LT: Record "Cust. Ledger Entry";
    begin
        CommissionLine_LT.Reset();
        CommissionLine_LT.SetCurrentKey("Document No.", Indentation);
        CommissionLine_LT.SetRange("Document No.", CommissionHeader_PT."No.");
        CommissionLine_LT.SetRange(Indentation, 0);
        CommissionLine_LT.SetRange(Paid, false);
        if not CommissionLine_LT.FindSet(true) then
            exit;

        repeat
            CustLedgerEntry_LT.Reset();
            CustLedgerEntry_LT.SetCurrentKey("Document No.", "Document Type", "Customer No.");
            CustLedgerEntry_LT.SetRange("Document No.", CommissionLine_LT."Source Document No.");
            case CommissionLine_LT."Source Document Type" of
                CommissionLine_LT."Source Document Type"::"Sales Invoice":
                    CustLedgerEntry_LT.SetRange("Document Type", CustLedgerEntry_LT."Document Type"::Invoice);
                CommissionLine_LT."Source Document Type"::"Sales Credit Memo":
                    CustLedgerEntry_LT.SetRange("Document Type", CustLedgerEntry_LT."Document Type"::"Credit Memo");
            end;
            CustLedgerEntry_LT.SetRange("Customer No.", CommissionLine_LT."Bill-to Customer No.");
            CustLedgerEntry_LT.SetRange(Open, false);
            if CustLedgerEntry_LT.FindFirst() then begin
                CommissionLine2_LT.Get(CommissionLine_LT."Document No.", CommissionLine_LT."Line No.");
                CommissionLine2_LT.Validate(Paid, true);
                CommissionLine2_LT."Paid on" := CustLedgerEntry_LT."Closed at Date";

                Agent_LT.Get(CommissionLine_LT."Agent No.");
                if Agent_LT."Regard Cash Discount" then begin
                    CommissionLine2_LT.Validate("Base Amount (LCY)", CustLedgerEntry_LT."Closed by Amount (LCY)" - CustLedgerEntry_LT."Pmt. Disc. Given (LCY)");
                    CommissionLine2_LT.Validate("Cash Discount Regarded", true);
                end;
                CommissionLine2_LT.Modify();
            end;
        until CommissionLine_LT.Next() = 0;

        CommissionLine_LT.Reset();
        CommissionLine_LT.SetCurrentKey("Document No.", Indentation);
        CommissionLine_LT.SetRange("Document No.", CommissionHeader_PT."No.");
        CommissionLine_LT.SetRange(Indentation, 0);
        CommissionLine_LT.SetRange(Paid, false);
        if CommissionLine_LT.IsEmpty() then
            CommissionHeader_PT."Payment Status" := CommissionHeader_PT."Payment Status"::"full paid"
        else begin
            CommissionLine_LT.SetRange(Paid, true);
            if not CommissionLine_LT.IsEmpty() then
                CommissionHeader_PT."Payment Status" := CommissionHeader_PT."Payment Status"::"partially paid"
            else
                CommissionHeader_PT."Payment Status" := CommissionHeader_PT."Payment Status"::" ";
        end;
        CommissionHeader_PT.Modify();
    end;

    /// <summary>
    /// DeleteUnpaidCommissionLines.
    /// </summary>
    /// <param name="CommissionCalculationHeader_PT">VAR Record "BET FN Commission Calcu Hdr".</param>
    procedure DeleteUnpaidCommissionLines(var CommissionCalculationHeader_PT: Record "BET FN Commission Calcu Hdr")
    var
        CommissionCalculationLine_LT: Record "BET FN Commission Calcu Ln";
    begin
        CommissionCalculationLine_LT.Reset();
        CommissionCalculationLine_LT.SetRange("Document No.", CommissionCalculationHeader_PT."No.");
        CommissionCalculationLine_LT.SetRange(Paid, false);
        if not CommissionCalculationLine_LT.IsEmpty() then
            CommissionCalculationLine_LT.DeleteAll(true);

        CommissionCalculationLine_LT.Reset();
        CommissionCalculationLine_LT.SetRange("Document No.", CommissionCalculationHeader_PT."No.");
        if not CommissionCalculationLine_LT.IsEmpty() then
            CommissionCalculationHeader_PT."Payment Status" := CommissionCalculationHeader_PT."Payment Status"::"full paid"
        else
            CommissionCalculationHeader_PT."Payment Status" := CommissionCalculationHeader_PT."Payment Status"::" ";
        CommissionCalculationHeader_PT.Modify();
    end;

    /// <summary>
    /// SaveSalesLineCommissionLinesInBuffer.
    /// </summary>
    /// <param name="OldSalesLine_PT">Record "Sales Line".</param>
    procedure SaveSalesLineCommissionLinesInBuffer(OldSalesLine_PT: Record "Sales Line")
    var
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        DocCommissionLineBuffer_LC: Codeunit "BET FN Document Comm Ln Buf";
    begin
        // copy commission lines for sales line to single instance codeunit with global buffer
        DocumentCommissionLine_LT.Reset();
        DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Sale);
        DocumentCommissionLine_LT.SetRange("Document Type", OldSalesLine_PT."Document Type");
        DocumentCommissionLine_LT.SetRange("Document No.", OldSalesLine_PT."Document No.");
        DocumentCommissionLine_LT.SetRange("Document Line No.", OldSalesLine_PT."Line No.");

        DocCommissionLineBuffer_LC.SetDocComLinesToBuffer(DocumentCommissionLine_LT);

        if not DocumentCommissionLine_LT.IsEmpty() then
            DocumentCommissionLine_LT.DeleteAll();
    end;

    /// <summary>
    /// RewriteSalesLineCommissionLinesFromBuffer.
    /// </summary>
    /// <param name="OldSalesLine_PT">Record "Sales Line".</param>
    /// <param name="NewSalesLine_PT">Record "Sales Line".</param>
    procedure RewriteSalesLineCommissionLinesFromBuffer(OldSalesLine_PT: Record "Sales Line"; NewSalesLine_PT: Record "Sales Line")
    var
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        TempDocumentCommissionLine_LTT: Record "BET FN Document Commission Ln" temporary;
        DocCommissionLineBuffer_LC: Codeunit "BET FN Document Comm Ln Buf";
        IsHandled: Boolean;
    begin
        // rewrite commission lines for sales line from single instance codeunit with global buffer
        DocCommissionLineBuffer_LC.GetDocComLinesFromBuffer(TempDocumentCommissionLine_LTT, OldSalesLine_PT);
        TempDocumentCommissionLine_LTT.Reset();
        if TempDocumentCommissionLine_LTT.FindSet() then
            repeat
                // in some cases the line might already exist
                // I get it - the initial idea was to save the lines temporarily right before deleting them to recreate them thereafter
                // so the plan was to restore the lines after the recreation was done
                // but - in some cases the lines are created when fields are validated or the sales line is modified 
                // so we should be aware and check if the line already exists
                // BUT we could run into some issues when the stored line has different values than meanwhile created one
                // to have a possibility I will implement an event here - please subscribe to this event to decide for yourself which values you like
                if not DocumentCommissionLine_LT.Get(TempDocumentCommissionLine_LTT.Type,
                                                         TempDocumentCommissionLine_LTT."Document Type",
                                                         TempDocumentCommissionLine_LTT."Document No.",
                                                         NewSalesLine_PT."Line No.",
                                                         TempDocumentCommissionLine_LTT."Agent No.") then begin

                    IsHandled := false;
#pragma warning disable AL0432
                    OnBufferDocumentCommissionLineWasNotThere(TempDocumentCommissionLine_LTT, OldSalesLine_PT, NewSalesLine_PT, IsHandled);
#pragma warning restore AL0432
                    if not IsHandled then begin
                        // create new line from buffer
                        DocumentCommissionLine_LT := TempDocumentCommissionLine_LTT;
                        DocumentCommissionLine_LT."Document Line No." := NewSalesLine_PT."Line No.";
                        DocumentCommissionLine_LT.Insert();
                    end;
                end else
#pragma warning disable AL0432
                    OnBufferDocumentCommissionLineIsAlreadyThere(DocumentCommissionLine_LT, TempDocumentCommissionLine_LTT, OldSalesLine_PT, NewSalesLine_PT);
#pragma warning restore AL0432
            until TempDocumentCommissionLine_LTT.Next() = 0;
    end;

    /// <summary>
    /// SavePurchLineCommissionLinesInBuffer.
    /// </summary>
    /// <param name="OldPurchaseLine_PT">Record "Purchase Line".</param>
    procedure SavePurchLineCommissionLinesInBuffer(OldPurchaseLine_PT: Record "Purchase Line")
    var
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        DocCommissionLineBuffer_LC: Codeunit "BET FN Document Comm Ln Buf";
    begin
        // copy commission lines for Purchase line to single instance codeunit with global buffer
        DocumentCommissionLine_LT.Reset();
        DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Purchase);
        DocumentCommissionLine_LT.SetRange("Document Type", OldPurchaseLine_PT."Document Type");
        DocumentCommissionLine_LT.SetRange("Document No.", OldPurchaseLine_PT."Document No.");
        DocumentCommissionLine_LT.SetRange("Document Line No.", OldPurchaseLine_PT."Line No.");

        DocCommissionLineBuffer_LC.SetDocComLinesToBuffer(DocumentCommissionLine_LT);

        if not DocumentCommissionLine_LT.IsEmpty() then
            DocumentCommissionLine_LT.DeleteAll();
    end;

    /// <summary>
    /// RewritePurchLineCommissionLinesFromBuffer.
    /// </summary>
    /// <param name="OldPurchaseLine_PT">Record "Purchase Line".</param>
    /// <param name="NewPurchaseLine_PT">Record "Purchase Line".</param>
    procedure RewritePurchLineCommissionLinesFromBuffer(OldPurchaseLine_PT: Record "Purchase Line"; NewPurchaseLine_PT: Record "Purchase Line")
    var
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        TempDocumentCommissionLine_LTT: Record "BET FN Document Commission Ln" temporary;
        DocCommissionLineBuffer_LC: Codeunit "BET FN Document Comm Ln Buf";
    begin
        // rewrite commission lines for purchase line from single instance codeunit with global buffer
        DocCommissionLineBuffer_LC.GetDocComLinesFromBuffer(TempDocumentCommissionLine_LTT, OldPurchaseLine_PT);
        TempDocumentCommissionLine_LTT.Reset();
        if TempDocumentCommissionLine_LTT.FindSet() then
            repeat
                // create new line from buffer
                DocumentCommissionLine_LT := TempDocumentCommissionLine_LTT;
                DocumentCommissionLine_LT."Document Line No." := NewPurchaseLine_PT."Line No.";
                DocumentCommissionLine_LT.Insert();
            until TempDocumentCommissionLine_LTT.Next() = 0;
    end;

    /// <summary>
    /// CreatePurchaseCommissionLinesForNo.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    /// <param name="xPurchaseLine_PT">Record "Purchase Line".</param>
    procedure CreatePurchaseCommissionLinesForNo(PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    begin
        // Calc Commission for Purchase Line No.
        if (PurchaseLine_PT."No." <> xPurchaseLine_PT."No.") and (PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item) then
            // if not PurchHeader_LT."Create No Commission Lines" then begin // siehe #12768 refactoring notwendig
            CreatePurchaseCommissionLines(PurchaseLine_PT);
        // end;
    end;

    /// <summary>
    /// CreateSalesCommissionLines.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="RunTrigger">Specifies whether triggers should be executed.</param>
    procedure CreateSalesCommissionLinesFromModify(var SalesLine: Record "Sales Line"; RunTrigger: Boolean)
    var
        DocumentCommissionLine: Record "BET FN Document Commission Ln";
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
        IsHandled: Boolean;
    begin
        IsHandled := false;
#pragma warning disable AL0432
        OnBeforeCreateSalesCommissionLinesFromModify(SalesLine, RunTrigger, IsHandled);
#pragma warning restore AL0432
        if IsHandled then
            exit;

        if SalesLine."Document Type" <> SalesLine."Document Type"::Order then
            exit;


        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetCurrentKey("Document No.", "Document Line No.", "Agent No.", Type, "Document Type");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Document Type", SalesLine."Document Type");
        DocumentCommissionLine.SetRange("Document No.", SalesLine."Document No.");
        DocumentCommissionLine.SetRange("Document Line No.", SalesLine."Line No.");
        if DocumentCommissionLine.IsEmpty() then
            BETFNCommissionMgt.CreateSalesCommissionLines(SalesLine);

    end;

    /// <summary>
    /// Sends the commission calculation report to the representative's assigned account.
    /// </summary>
    /// <param name="CommissionHeader">The commission calculation to send.</param>
    [Obsolete('Use Commission Email Mgt.SendCommissionCalculationByEmail in the BE-terna Fashion Commission app. Removed in 31.0.', '29.0')]
    internal procedure SendCommissionCalculationByEmail(CommissionHeader: Record "BET FN Commission Calcu Hdr")
    begin
#pragma warning disable AL0432
        ConfirmCommissionEmailPrivacyNotice();
#pragma warning restore AL0432
        OpenCommissionCalculationEmailDialog(CommissionHeader);
    end;

    [Obsolete('Privacy approval is included in Commission Email Mgt.SendCommissionCalculationByEmail in the BE-terna Fashion Commission app. Removed in 31.0.', '29.0')]
    internal procedure ConfirmCommissionEmailPrivacyNotice()
    var
        PrivacyNotice: Codeunit "Privacy Notice";
    begin
        if not PrivacyNotice.ConfirmPrivacyNoticeApproval(CommissionEmailNoticeIdLbl) then
            Error(PrivacyConsentRequiredErr);
    end;

    local procedure OpenCommissionCalculationEmailDialog(CommissionHeader: Record "BET FN Commission Calcu Hdr")
    var
        TempReportSelections: Record "Report Selections" temporary;
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
        BodyBlob: Codeunit "Temp Blob";
        AttachmentBlob: Codeunit "Temp Blob";
        Email: Codeunit "Email";
        EmailMessage: Codeunit "Email Message";
        SourceRecord: RecordRef;
        CustomerNo: Code[20];
        VendorNo: Code[20];
        IsVendor: Boolean;
        EmailAddressForBody: Text[250];
        ReportSelectionUsage: Enum "Report Selection Usage";
        SendToAddress: Text;
        EmailSubject: Text[250];
        FileName: Text[250];
        BodyText: Text;
        AttachmentStream: InStream;
    begin
        CommissionHeader.SetRecFilter();
#pragma warning disable AL0432
        BETFNEmailDocumentMgt.GetSourceMailData(
            CommissionHeader, SourceRecord, CustomerNo, VendorNo, IsVendor, EmailAddressForBody,
            ReportSelectionUsage, SendToAddress, EmailSubject, FileName);
#pragma warning restore AL0432
        BETFNEmailDocumentMgt.PrepareSourceEmailContent(
            CommissionHeader, SourceRecord, ReportSelectionUsage, CustomerNo, VendorNo, IsVendor,
            EmailAddressForBody, TempReportSelections, AttachmentBlob, BodyBlob, BodyText);

        AttachmentBlob.CreateInStream(AttachmentStream);
        EmailMessage.Create(SendToAddress, EmailSubject, BodyText, true);
        EmailMessage.AddAttachment(FileName, 'application/pdf', false, '', AttachmentStream);
        Email.OpenInEditorModally(EmailMessage, Enum::"Email Scenario"::Default);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Privacy Notice", OnRegisterPrivacyNotices, '', false, false)]
    local procedure PrivacyNotice_OnRegisterPrivacyNotices(var TempPrivacyNotice: Record "Privacy Notice" temporary)
    begin
        TempPrivacyNotice.Init();
        TempPrivacyNotice.ID := CommissionEmailNoticeIdLbl;
        TempPrivacyNotice."Integration Service Name" := 'BE-terna Commission Email';
        TempPrivacyNotice.Link := 'https://www.be-terna.com/legal';
        if not TempPrivacyNotice.Insert() then;
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Implement "I Commission Line Mgr" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesCommissionLines(var SalesLine_PT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Use the identical event on "Commission Calculator Default" or implement "I Commission Calculator" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindCommission_CalcCommissionFromCommEntry(BETFNCommissionEntry: Record "BET FN Commission Entry"; var BETFNCommissionCalcuLn: Record "BET FN Commission Calcu Ln"; DocAmtinclVAT_LCY_P: Decimal; DocAmtLCY_P: Decimal; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Use the identical event on "Commission Doc Mgr Default" or implement "I Commission Document Mgr" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleasePurchInvoice_CreatePurchInvFromComDoc(CommCalculationHeader: Record "BET FN Commission Calcu Hdr";
                                                                         PurchaseHeader: Record "Purchase Header";
                                                                         var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Use the identical event on "Comm Entry Poster Default" or implement "I Commission Entry Poster" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCommissionEntry_CreateCommissionEntrySalesCrMemo(var CommissionEntry: Record "BET FN Commission Entry";
                                                                                   DocumentCommissionLine: Record "BET FN Document Commission Ln";
                                                                                   SalesCrMemoLine: Record "Sales Cr.Memo Line";
                                                                                   SalesCrMemoHeader: Record "Sales Cr.Memo Header";
                                                                                   SalesLine: Record "Sales Line")
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Use the identical event on "Comm Entry Poster Default" or implement "I Commission Entry Poster" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCommissionEntry_CreateCommissionEntrySalesInv(var CommissionEntry: Record "BET FN Commission Entry";
                                                                                DocumentCommissionLine: Record "BET FN Document Commission Ln";
                                                                                SalesInvLine: Record "Sales Invoice Line";
                                                                                SalesInvHeader: Record "Sales Invoice Header";
                                                                                SalesLine: Record "Sales Line")
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Use the identical event on "Commission Doc Mgr Default" or implement "I Commission Document Mgr" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCommissionLineCalcSums_CreatePurchInvFromComDoc(var CommissionLine: Record "BET FN Commission Calcu Ln";
                                                                            var CommCalculationHeader: Record "BET FN Commission Calcu Hdr")
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Use the identical event on "Commission Doc Mgr Default" or implement "I Commission Document Mgr" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchasHeader_CreatePurchInvFromComDoc(var PurchaseHeader: Record "Purchase Header";
                                                                         var CommCalculationHeader: Record "BET FN Commission Calcu Hdr")
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Use the identical event on "Commission Doc Mgr Default" or implement "I Commission Document Mgr" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseLn_CreatePurchInvFromComDoc(var PurchaseLine: Record "Purchase Line";
                                                                     var CommissionLine: Record "BET FN Commission Calcu Ln")
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Implement "I Commission Line Mgr" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnCaseChangedFieldNameElse_UpdateSalesCommissionLines(ChangedFieldName: Text[100];
                                                                          SalesLine_PT: Record "Sales Line")
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Implement "I Commission Line Mgr" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeDocumentCommissionLineInsert_CreateSalesCommissionLines(var DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
                                                                                    var SalesLine_PT: Record "Sales Line";
                                                                                    Agent_LT: Record "BET FN Agent")
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Use the identical event on "Commission Calculator Default" or implement "I Commission Calculator" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcCommission_CalcCommissionFromDocComLine(var DocCommissionLine: Record "BET FN Document Commission Ln";
                                                         DocAmt: Decimal;
                                                         DocAmtVAT: Decimal;
                                                         DocDiscPercent: Decimal;
                                                         var IsHandled: Boolean;
                                                         var IsHandledExitValue: Decimal)
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Implement "I Commission Line Mgr" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterCalculateCommission_CalculateSalesCommissionLines(var DocCommissionLine: Record "BET FN Document Commission Ln"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Implement "I Commission Line Mgr" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesCommissionLinesFromModify(var SalesLine: Record "Sales Line"; RunTrigger: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Implement "I Commission Line Mgr" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBufferDocumentCommissionLineWasNotThere(var TempDocumentCommissionLine: Record "BET FN Document Commission Ln" temporary; OldSalesLine: Record "Sales Line"; NewSalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Only fired in Legacy mode (Line Mgr Ext. Mode = LegacyEvents). Implement "I Commission Line Mgr" instead. Removed in 31.0.', '29.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBufferDocumentCommissionLineIsAlreadyThere(DocumentCommissionLine: Record "BET FN Document Commission Ln"; var TempDocumentCommissionLine: Record "BET FN Document Commission Ln" temporary; OldSalesLine: Record "Sales Line"; NewSalesLine: Record "Sales Line")
    begin
    end;

    procedure RaiseOnBeforeCreateSalesCommissionLines(var SalesLine_PT: Record "Sales Line"; var IsHandled: Boolean)
    begin
#pragma warning disable AL0432
        OnBeforeCreateSalesCommissionLines(SalesLine_PT, IsHandled);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBeforeDocumentCommissionLineInsert_CreateSalesCommLines(var DocumentCommissionLine_LT: Record "BET FN Document Commission Ln"; var SalesLine_PT: Record "Sales Line"; Agent_LT: Record "BET FN Agent")
    begin
#pragma warning disable AL0432
        OnBeforeDocumentCommissionLineInsert_CreateSalesCommissionLines(DocumentCommissionLine_LT, SalesLine_PT, Agent_LT);
#pragma warning restore AL0432
    end;

    procedure RaiseOnAfterCalculateCommission_CalcSalesCommLines(var DocCommissionLine: Record "BET FN Document Commission Ln"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    begin
#pragma warning disable AL0432
        OnAfterCalculateCommission_CalculateSalesCommissionLines(DocCommissionLine, SalesHeader, SalesLine);
#pragma warning restore AL0432
    end;

    procedure RaiseOnCaseChangedFieldNameElse_UpdateSalesCommLines(ChangedFieldName: Text[100]; SalesLine_PT: Record "Sales Line")
    begin
#pragma warning disable AL0432
        OnCaseChangedFieldNameElse_UpdateSalesCommissionLines(ChangedFieldName, SalesLine_PT);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBeforeCreateSalesCommissionLinesFromModify(var SalesLine: Record "Sales Line"; RunTrigger: Boolean; var IsHandled: Boolean)
    begin
#pragma warning disable AL0432
        OnBeforeCreateSalesCommissionLinesFromModify(SalesLine, RunTrigger, IsHandled);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBufferDocCommLineWasNotThere(var TempDocumentCommissionLine: Record "BET FN Document Commission Ln" temporary; OldSalesLine: Record "Sales Line"; NewSalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
#pragma warning disable AL0432
        OnBufferDocumentCommissionLineWasNotThere(TempDocumentCommissionLine, OldSalesLine, NewSalesLine, IsHandled);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBufferDocCommLineIsAlreadyThere(DocumentCommissionLine: Record "BET FN Document Commission Ln"; var TempDocumentCommissionLine: Record "BET FN Document Commission Ln" temporary; OldSalesLine: Record "Sales Line"; NewSalesLine: Record "Sales Line")
    begin
#pragma warning disable AL0432
        OnBufferDocumentCommissionLineIsAlreadyThere(DocumentCommissionLine, TempDocumentCommissionLine, OldSalesLine, NewSalesLine);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBeforeCalcCommission_CalcCommissionFromDocComLine(var DocCommissionLine: Record "BET FN Document Commission Ln"; DocAmt: Decimal; DocAmtVAT: Decimal; DocDiscPercent: Decimal; var IsHandled: Boolean; var IsHandledExitValue: Decimal)
    begin
#pragma warning disable AL0432
        OnBeforeCalcCommission_CalcCommissionFromDocComLine(DocCommissionLine, DocAmt, DocAmtVAT, DocDiscPercent, IsHandled, IsHandledExitValue);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBeforeFindCommission_CalcCommissionFromCommEntry(BETFNCommissionEntry: Record "BET FN Commission Entry"; var BETFNCommissionCalcuLn: Record "BET FN Commission Calcu Ln"; DocAmtinclVAT_LCY_P: Decimal; DocAmtLCY_P: Decimal; var IsHandled: Boolean)
    begin
#pragma warning disable AL0432
        OnBeforeFindCommission_CalcCommissionFromCommEntry(BETFNCommissionEntry, BETFNCommissionCalcuLn, DocAmtinclVAT_LCY_P, DocAmtLCY_P, IsHandled);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBeforeInsertCommissionEntry_CreateCommEntrySalesInv(var CommissionEntry: Record "BET FN Commission Entry"; DocumentCommissionLine: Record "BET FN Document Commission Ln"; SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    begin
#pragma warning disable AL0432
        OnBeforeInsertCommissionEntry_CreateCommissionEntrySalesInv(CommissionEntry, DocumentCommissionLine, SalesInvLine, SalesInvHeader, SalesLine);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBeforeInsertCommissionEntry_CreateCommEntrySalesCrMemo(var CommissionEntry: Record "BET FN Commission Entry"; DocumentCommissionLine: Record "BET FN Document Commission Ln"; SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line")
    begin
#pragma warning disable AL0432
        OnBeforeInsertCommissionEntry_CreateCommissionEntrySalesCrMemo(CommissionEntry, DocumentCommissionLine, SalesCrMemoLine, SalesCrMemoHeader, SalesLine);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBeforeCommissionLineCalcSums_CreatePurchInvFromComDoc(var CommissionLine: Record "BET FN Commission Calcu Ln"; var CommCalculationHeader: Record "BET FN Commission Calcu Hdr")
    begin
#pragma warning disable AL0432
        OnBeforeCommissionLineCalcSums_CreatePurchInvFromComDoc(CommissionLine, CommCalculationHeader);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBeforeModifyPurchasHeader_CreatePurchInvFromComDoc(var PurchaseHeader: Record "Purchase Header"; var CommCalculationHeader: Record "BET FN Commission Calcu Hdr")
    begin
#pragma warning disable AL0432
        OnBeforeModifyPurchasHeader_CreatePurchInvFromComDoc(PurchaseHeader, CommCalculationHeader);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBeforeModifyPurchaseLn_CreatePurchInvFromComDoc(var PurchaseLine: Record "Purchase Line"; var CommissionLine: Record "BET FN Commission Calcu Ln")
    begin
#pragma warning disable AL0432
        OnBeforeModifyPurchaseLn_CreatePurchInvFromComDoc(PurchaseLine, CommissionLine);
#pragma warning restore AL0432
    end;

    procedure RaiseOnBeforeReleasePurchInvoice_CreatePurchInvFromComDoc(CommCalculationHeader: Record "BET FN Commission Calcu Hdr"; PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
#pragma warning disable AL0432
        OnBeforeReleasePurchInvoice_CreatePurchInvFromComDoc(CommCalculationHeader, PurchaseHeader, IsHandled);
#pragma warning restore AL0432
    end;
}