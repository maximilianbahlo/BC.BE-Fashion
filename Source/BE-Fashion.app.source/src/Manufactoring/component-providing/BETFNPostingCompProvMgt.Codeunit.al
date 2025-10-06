/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
codeunit 5407733 "BET FN Posting Comp Prov Mgt"
{
    Access = Public;
    TableNo = "BET FN Post Consumptions";
    Permissions = tabledata "BET FN Post Consumptions" = rim,
                              tabledata "BET FN Posted Purchase Comp Ln" = ri,
                              tabledata "BET FN Providing Setup" = r,
                              tabledata "BET FN Purchase Component Line" = rm,
                              tabledata "Item Journal Line" = r,
                              tabledata "Purch. Rcpt. Line" = r,
                              tabledata "Purchase Header" = r;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnRun()
    begin
        if PostConsumptions(Rec."Purchase Order No.", Rec."Purch. Rcpt. No.") then begin
            Rec.Posted := true;
            Rec."Posted at" := CurrentDateTime();
            Rec."Has Error" := false;
            Rec."Error Text" := '';
        end else
            Rec."Not Needed" := true;
        Rec.Modify();
    end;

    /// <summary>
    /// OnAfterPurchRcptLineInsert.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="PurchRcpHdrNo_P">Code[20].</param>
    /// <param name="RetShptHdrNo_P">Code[20].</param>
    /// <param name="PurchInvHdrNo_P">Code[20].</param>
    /// <param name="PurchCrMemoHdrNo_P">Code[20].</param>
    procedure OnAfterPurchRcptLineInsert(PurchaseHeader_PT: Record "Purchase Header"; PurchRcpHdrNo_P: Code[20]; RetShptHdrNo_P: Code[20]; PurchInvHdrNo_P: Code[20]; PurchCrMemoHdrNo_P: Code[20])
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
    begin
        if PurchRcpHdrNo_P = '' then
            exit;

        if not ProvidingSetup_LT.Get() then
            exit;

        if not ProvidingSetup_LT."Component Providing active" then
            exit;

        if PurchInvHdrNo_P <> '' then
            exit;
        ProvidingSetup_LT.Get();
        if ProvidingSetup_LT."Post Consumption with NAS" then
            CreatePostConsumptionEntry(PurchRcpHdrNo_P, PurchaseHeader_PT."No.")
        else
            PostConsumptions(PurchaseHeader_PT."No.", PurchRcpHdrNo_P);
    end;

    local procedure UpdateComponentLines(PurchRcptLine_PT: Record "Purch. Rcpt. Line"; var PurchaseComponentLine_PT: Record "BET FN Purchase Component Line"; ConsQty_P: Decimal)
    begin

        PurchaseComponentLine_PT."Purchase Outstanding Qty." := PurchaseComponentLine_PT."Purchase Outstanding Qty." - PurchRcptLine_PT.Quantity;
        PurchaseComponentLine_PT."Purch. Outstanding Qty. (Base)" := PurchaseComponentLine_PT."Purch. Outstanding Qty. (Base)" - PurchRcptLine_PT."Quantity (Base)";
        PurchaseComponentLine_PT.Validate("Consumed Quantity", PurchaseComponentLine_PT."Consumed Quantity" + ConsQty_P);
        PurchaseComponentLine_PT.Modify();
    end;

    local procedure PostComponentAdjustment(PurchaseHeader_PT: Record "Purchase Header"; PurchRcptLine_PT: Record "Purch. Rcpt. Line"; PurchaseComponentLine_PT: Record "BET FN Purchase Component Line"; ConsQty_P: Decimal)
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin

        ProvidingSetup_LT.Get();
        if ProvidingSetup_LT."Comp. neg.Adj. GenB.Post. Grp." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", ProvidingSetup_LT.FieldNo("Comp. neg.Adj. GenB.Post. Grp."));
        if ProvidingSetup_LT."Comp. neg.Adj. Reason Code" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", ProvidingSetup_LT.FieldNo("Comp. neg.Adj. Reason Code"));

        ItemJournalLine_LT.Init();
        ItemJournalLine_LT."Entry Type" := ItemJournalLine_LT."Entry Type"::"Negative Adjmt.";
        ItemJournalLine_LT.Validate(ItemJournalLine_LT."Item No.", PurchaseComponentLine_PT."Item No.");
        ItemJournalLine_LT.Validate(ItemJournalLine_LT."Variant Code", PurchaseComponentLine_PT."Variant Code");
        ItemJournalLine_LT.Validate(ItemJournalLine_LT."Unit of Measure Code", PurchaseComponentLine_PT."Unit of Measure Code");

        ItemJournalLine_LT."Posting Date" := PurchRcptLine_PT."Posting Date";
        ItemJournalLine_LT."Reason Code" := CopyStr(ProvidingSetup_LT."Comp. neg.Adj. Reason Code", 1, 10);

        ItemJournalLine_LT.Validate(ItemJournalLine_LT."Location Code", PurchaseComponentLine_PT."Vendor Component Location Code");
        ItemJournalLine_LT.Validate(ItemJournalLine_LT."Gen. Bus. Posting Group", ProvidingSetup_LT."Comp. neg.Adj. GenB.Post. Grp.");
        ItemJournalLine_LT.Validate(ItemJournalLine_LT.Quantity, ConsQty_P);
        ItemJournalLine_LT.Validate(ItemJournalLine_LT."Unit Amount", PurchaseComponentLine_PT."Unit Cost (LCY)");
        ItemJournalLine_LT."Source Type" := ItemJournalLine_LT."Source Type"::Vendor;
        ItemJournalLine_LT."Source No." := PurchRcptLine_PT."Buy-from Vendor No.";
        ItemJournalLine_LT."Document Type" := ItemJournalLine_LT."Document Type"::"Purchase Receipt";
        ItemJournalLine_LT."Document No." := PurchRcptLine_PT."Document No.";
        ItemJournalLine_LT."Document Line No." := PurchRcptLine_PT."Line No.";
        ItemJournalLine_LT."Order No." := PurchRcptLine_PT."Order No.";
        ItemJournalLine_LT."Order Line No." := PurchRcptLine_PT."Order Line No.";
        ItemJournalLine_LT."BET FN Warehouse Source Type" := Database::"Purchase Line";
        ItemJournalLine_LT."BET FN Warehouse Source Subt" := PurchaseHeader_PT."Document Type".AsInteger();
        ItemJournalLine_LT."BET FN Warehouse Source No" := PurchaseHeader_PT."No.";
        ItemJournalLine_LT."BET FN Warehouse Source Ln No" := PurchRcptLine_PT."Order Line No.";
        ItemJournalLine_LT."BET FN Warehouse Src Subl No" := 0;
        case PurchaseHeader_PT."Document Type" of
            PurchaseHeader_PT."Document Type"::Order:
                ItemJournalLine_LT."BET FN Warehouse Source Doc" := ItemJournalLine_LT."BET FN Warehouse Source Doc"::"P. Order";
            PurchaseHeader_PT."Document Type"::Invoice:
                ItemJournalLine_LT."BET FN Warehouse Source Doc" := ItemJournalLine_LT."BET FN Warehouse Source Doc"::"P. Invoice";
            PurchaseHeader_PT."Document Type"::"Credit Memo":
                ItemJournalLine_LT."BET FN Warehouse Source Doc" := ItemJournalLine_LT."BET FN Warehouse Source Doc"::"P. Credit Memo";
            PurchaseHeader_PT."Document Type"::"Return Order":
                ItemJournalLine_LT."BET FN Warehouse Source Doc" := ItemJournalLine_LT."BET FN Warehouse Source Doc"::"P. Return Order";
        end;

        OnBeforePostItemJnlLine(ItemJournalLine_LT, PurchRcptLine_PT, PurchaseComponentLine_PT);

        Clear(ItemJnlPostLine_LC);
        ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
    end;

    local procedure CreatePstdComponentLine(PurchRcptLine_PT: Record "Purch. Rcpt. Line"; PurchaseComponentLine_PT: Record "BET FN Purchase Component Line"; ConsQty_P: Decimal)
    var
        BETFNPostedPurchaseCompLn_LT: Record "BET FN Posted Purchase Comp Ln";
    begin
        BETFNPostedPurchaseCompLn_LT.Init();
        BETFNPostedPurchaseCompLn_LT.TransferFields(PurchaseComponentLine_PT);
        BETFNPostedPurchaseCompLn_LT."Document No." := PurchRcptLine_PT."Document No.";
        BETFNPostedPurchaseCompLn_LT."Document Line No." := PurchRcptLine_PT."Line No.";
        BETFNPostedPurchaseCompLn_LT.Validate(Quantity, ConsQty_P);
        BETFNPostedPurchaseCompLn_LT."Unit Amount (LCY)" := BETFNPostedPurchaseCompLn_LT."Unit Cost (LCY)" * BETFNPostedPurchaseCompLn_LT.Quantity;
        BETFNPostedPurchaseCompLn_LT."Source Type" := Database::"Purchase Line";
        BETFNPostedPurchaseCompLn_LT."Source Subtype" := 1;
        BETFNPostedPurchaseCompLn_LT."Source No." := PurchRcptLine_PT."Order No.";
        BETFNPostedPurchaseCompLn_LT."Source Line No." := PurchRcptLine_PT."Order Line No.";
        BETFNPostedPurchaseCompLn_LT.Insert();
    end;

    local procedure PostConsumptions(PurchaseOrderNo_P: Code[20]; PurchRcpHdrNo_P: Code[20]): Boolean;
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
        PurchPurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        ConsQty_L: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostConsumptions(PurchaseOrderNo_P, PurchRcpHdrNo_P, IsHandled);
        if IsHandled then
            exit(false);

        //Call from NAS or from heare
        if PurchRcpHdrNo_P = '' then
            exit(false);

        if PurchaseOrderNo_P = '' then
            exit(false);

        PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, PurchaseOrderNo_P);

        PurchPurchRcptLine.Reset();
        PurchPurchRcptLine.SetRange("Document No.", PurchRcpHdrNo_P);
        PurchPurchRcptLine.SetRange(Type, PurchPurchRcptLine.Type::Item);
        PurchPurchRcptLine.SetFilter(Quantity, '<>%1', 0);
        if PurchPurchRcptLine.FindSet() then
            repeat
                BETFNPurchaseComponentLine.Reset();
                BETFNPurchaseComponentLine.SetRange("Document Type", BETFNPurchaseComponentLine."Document Type"::Order);
                BETFNPurchaseComponentLine.SetRange("Document No.", PurchPurchRcptLine."Order No.");
                BETFNPurchaseComponentLine.SetRange("Document Line No.", PurchPurchRcptLine."Order Line No.");
                if BETFNPurchaseComponentLine.IsEmpty() then
                    exit(false);

                BETFNPurchaseComponentLine.FindSet(true);
                repeat
                    BETFNPurchaseComponentLine.TestField("Qty. per Unit of Measure");
                    ConsQty_L := Round(PurchPurchRcptLine."Quantity (Base)" * BETFNPurchaseComponentLine."Component Quantity", 0.01);

                    OnBeforePostComponentAdjustment(PurchaseHeader, BETFNPurchaseComponentLine, ConsQty_L);

                    if ConsQty_L <> 0 then
                        PostComponentAdjustment(PurchaseHeader, PurchPurchRcptLine, BETFNPurchaseComponentLine, ConsQty_L);
                    UpdateComponentLines(PurchPurchRcptLine, BETFNPurchaseComponentLine, ConsQty_L);
                    CreatePstdComponentLine(PurchPurchRcptLine, BETFNPurchaseComponentLine, ConsQty_L);
                until BETFNPurchaseComponentLine.Next() = 0;
            until PurchPurchRcptLine.Next() = 0;

        OnAfterPostConsumptions(PurchaseOrderNo_P);

        exit(true);
    end;

    /// <summary>
    /// CreatePostConsumptionEntry.
    /// </summary>
    /// <param name="PurchRcpHdrNo">Code[20].</param>
    /// <param name="PurchaseOrderNo">Code[20].</param>
    procedure CreatePostConsumptionEntry(PurchRcpHdrNo: Code[20]; PurchaseOrderNo: Code[20])
    var
        BETFNPostConsumptions: Record "BET FN Post Consumptions";
    begin
        if (PurchRcpHdrNo <> '') and not BETFNPostConsumptions.Get(PurchRcpHdrNo) then begin
            BETFNPostConsumptions.Init();
            BETFNPostConsumptions."Purch. Rcpt. No." := PurchRcpHdrNo;
            BETFNPostConsumptions."Created at" := CurrentDateTime();
            BETFNPostConsumptions."Created from" := BETFNHelpersGeneral.ReturnUserId();
            BETFNPostConsumptions."Purchase Order No." := PurchaseOrderNo;
            BETFNPostConsumptions.Insert();
        end;
    end;

    /// <summary>
    /// ResetErrorsPostConsumptionEntry.
    /// </summary>
    /// <param name="BETFNPostConsumptions">Record "BET FN Post Consumptions".</param>
    procedure ResetErrorsPostConsumptionEntry(BETFNPostConsumptions: Record "BET FN Post Consumptions")
    begin
        BETFNPostConsumptions."Has Error" := false;
        BETFNPostConsumptions."Error Text" := '';
        BETFNPostConsumptions.Modify();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; PurchRcptLine: Record "Purch. Rcpt. Line"; PurchaseComponentLine: Record "BET FN Purchase Component Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostConsumptions(PurchaseOrderNo: Code[20]; PurchRcpHdrNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostConsumptions(PurchaseOrderNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostComponentAdjustment(PurchaseHeader: Record "Purchase Header"; BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; var ConsumptionQty: Decimal)
    begin
    end;
}