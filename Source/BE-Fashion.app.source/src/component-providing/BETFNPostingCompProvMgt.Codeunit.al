/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
codeunit 5407733 "BET FN Posting Comp Prov Mgt"
{
    // beterna MTH 25.07.18 Objekt erstellt für Komponentenbeistellung (KBS)


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnAfterPurchRcptLineInsert(PurchaseHeader_PT: Record "Purchase Header"; PurchRcpHdrNo_P: Code[20]; RetShptHdrNo_P: Code[20]; PurchInvHdrNo_P: Code[20]; PurchCrMemoHdrNo_P: Code[20])
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        ConsQty_L: Decimal;
    begin

        if PurchRcpHdrNo_P = '' then
            exit;

        if not ProvidingSetup_LT.Get() then
            exit;

        if not ProvidingSetup_LT."Component Providing active" then
            exit;

        PurchRcptLine_LT.Reset();
        PurchRcptLine_LT.SetRange("Document No.", PurchRcpHdrNo_P);
        PurchRcptLine_LT.SetRange(Type, PurchRcptLine_LT.Type::Item);
        PurchRcptLine_LT.SetFilter(Quantity, '<>%1', 0);
        if PurchRcptLine_LT.FindSet() then
            repeat
                PurchaseComponentLine_LT.Reset();
                PurchaseComponentLine_LT.SetRange("Document Type", PurchaseComponentLine_LT."Document Type"::Order);
                PurchaseComponentLine_LT.SetRange("Document No.", PurchRcptLine_LT."Order No.");
                PurchaseComponentLine_LT.SetRange("Document Line No.", PurchRcptLine_LT."Order Line No.");
                if PurchaseComponentLine_LT.IsEmpty() then
                    exit;

                PurchaseComponentLine_LT.FindSet(true, false);
                repeat
                    PurchaseComponentLine_LT.TestField("Qty. per Unit of Measure");
                    ConsQty_L := PurchRcptLine_LT."Quantity (Base)" * PurchaseComponentLine_LT."Component Quantity";

                    PostComponentAdjustment(PurchaseHeader_PT, PurchRcptLine_LT, PurchaseComponentLine_LT, ConsQty_L);
                    UpdateComponentLines(PurchRcptLine_LT, PurchaseComponentLine_LT, ConsQty_L);
                    CreatePstdComponentLine(PurchRcptLine_LT, PurchaseComponentLine_LT, ConsQty_L);
                until PurchaseComponentLine_LT.Next() = 0;
            until PurchRcptLine_LT.Next() = 0;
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
    begin

        ProvidingSetup_LT.Get();
        ProvidingSetup_LT.TestField("Comp. neg.Adj. GenB.Post. Grp.");
        ProvidingSetup_LT.TestField("Comp. neg.Adj. Reason Code");

        ItemJournalLine_LT.Init();
        ItemJournalLine_LT."Entry Type" := ItemJournalLine_LT."Entry Type"::"Negative Adjmt.";
        ItemJournalLine_LT.Validate(ItemJournalLine_LT."Item No.", PurchaseComponentLine_PT."Item No.");
        ItemJournalLine_LT.Validate(ItemJournalLine_LT."Variant Code", PurchaseComponentLine_PT."Variant Code");
        ItemJournalLine_LT.Validate(ItemJournalLine_LT."Unit of Measure Code", PurchaseComponentLine_PT."Unit of Measure Code");

        ItemJournalLine_LT."Posting Date" := PurchRcptLine_PT."Posting Date";
        ItemJournalLine_LT."Reason Code" := ProvidingSetup_LT."Comp. neg.Adj. Reason Code";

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
        ItemJournalLine_LT."BET FN Warehouse Source Code" := PurchRcptLine_PT."Buy-from Vendor No.";


        Clear(ItemJnlPostLine_LC);
        ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
    end;

    local procedure CreatePstdComponentLine(PurchRcptLine_PT: Record "Purch. Rcpt. Line"; PurchaseComponentLine_PT: Record "BET FN Purchase Component Line"; ConsQty_P: Decimal)
    var
        PstdPurchaseComponentLine_LT: Record "BET FN Posted Purchase Comp Ln";
    begin

        PstdPurchaseComponentLine_LT.Init();
        PstdPurchaseComponentLine_LT.TransferFields(PurchaseComponentLine_PT);
        PstdPurchaseComponentLine_LT."Document No." := PurchRcptLine_PT."Document No.";
        PstdPurchaseComponentLine_LT."Document Line No." := PurchRcptLine_PT."Line No.";
        PstdPurchaseComponentLine_LT.Validate(Quantity, ConsQty_P);
        PstdPurchaseComponentLine_LT."Unit Amount (LCY)" := PstdPurchaseComponentLine_LT."Unit Cost (LCY)" * PstdPurchaseComponentLine_LT.Quantity;
        PstdPurchaseComponentLine_LT."Source Type" := Database::"Purchase Line";
        PstdPurchaseComponentLine_LT."Source Subtype" := 1;
        PstdPurchaseComponentLine_LT."Source No." := PurchRcptLine_PT."Order No.";
        PstdPurchaseComponentLine_LT."Source Line No." := PurchRcptLine_PT."Order Line No.";
        PstdPurchaseComponentLine_LT.Insert();
    end;
}

