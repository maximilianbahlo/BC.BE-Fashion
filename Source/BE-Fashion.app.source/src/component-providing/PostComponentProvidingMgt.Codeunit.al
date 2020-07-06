codeunit 5407733 "Post Component Providing Mgt."
{
    // beterna MTH 25.07.18 Objekt erstellt für Komponentenbeistellung (KBS)


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnAfterPurchRcptLineInsert(PurchaseHeader_PT: Record "Purchase Header"; PurchRcpHdrNo_P: Code[20]; RetShptHdrNo_P: Code[20]; PurchInvHdrNo_P: Code[20]; PurchCrMemoHdrNo_P: Code[20])
    var
        ProvidingSetup_LT: Record "Providing Setup";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseComponentLine_LT: Record "Purchase Component Line";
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

    local procedure UpdateComponentLines(PurchRcptLine_PT: Record "Purch. Rcpt. Line"; var PurchaseComponentLine_PT: Record "Purchase Component Line"; ConsQty_P: Decimal)
    begin

        PurchaseComponentLine_PT."Purchase Outstanding Qty." := PurchaseComponentLine_PT."Purchase Outstanding Qty." - PurchRcptLine_PT.Quantity;
        PurchaseComponentLine_PT."Purch. Outstanding Qty. (Base)" := PurchaseComponentLine_PT."Purch. Outstanding Qty. (Base)" - PurchRcptLine_PT."Quantity (Base)";
        PurchaseComponentLine_PT.Validate("Consumed Quantity", PurchaseComponentLine_PT."Consumed Quantity" + ConsQty_P);
        PurchaseComponentLine_PT.Modify();
    end;

    local procedure PostComponentAdjustment(PurchaseHeader_PT: Record "Purchase Header"; PurchRcptLine_PT: Record "Purch. Rcpt. Line"; PurchaseComponentLine_PT: Record "Purchase Component Line"; ConsQty_P: Decimal)
    var
        ProvidingSetup_LT: Record "Providing Setup";
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
    begin

        ProvidingSetup_LT.Get();
        ProvidingSetup_LT.TestField("Comp. neg.Adj. GenB.Post. Grp.");
        ProvidingSetup_LT.TestField("Comp. neg.Adj. Reason Code");

        with ItemJournalLine_LT do begin
            Init();
            "Entry Type" := "Entry Type"::"Negative Adjmt.";
            Validate("Item No.", PurchaseComponentLine_PT."Item No.");
            Validate("Variant Code", PurchaseComponentLine_PT."Variant Code");
            Validate("Unit of Measure Code", PurchaseComponentLine_PT."Unit of Measure Code");

            "Posting Date" := PurchRcptLine_PT."Posting Date";
            "Reason Code" := ProvidingSetup_LT."Comp. neg.Adj. Reason Code";

            Validate("Location Code", PurchaseComponentLine_PT."Vendor Component Location Code");
            Validate("Gen. Bus. Posting Group", ProvidingSetup_LT."Comp. neg.Adj. GenB.Post. Grp.");
            Validate(Quantity, ConsQty_P);
            Validate("Unit Amount", PurchaseComponentLine_PT."Unit Cost (LCY)");
            "Source Type" := "Source Type"::Vendor;
            "Source No." := PurchRcptLine_PT."Buy-from Vendor No.";
            "Document Type" := "Document Type"::"Purchase Receipt";
            "Document No." := PurchRcptLine_PT."Document No.";
            "Document Line No." := PurchRcptLine_PT."Line No.";
            "Order No." := PurchRcptLine_PT."Order No.";
            "Order Line No." := PurchRcptLine_PT."Order Line No.";
            "Whse. Source Type" := Database::"Purchase Line";
            "Whse. Source Subtype" := PurchaseHeader_PT."Document Type".AsInteger();
            "Whse. Source No." := PurchaseHeader_PT."No.";
            "Whse. Source Line No." := PurchRcptLine_PT."Order Line No.";
            "Whse. Source Subline No." := 0;
            case PurchaseHeader_PT."Document Type" of
                PurchaseHeader_PT."Document Type"::Order:
                    "Whse. Source Document" := "Whse. Source Document"::"P. Order";
                PurchaseHeader_PT."Document Type"::Invoice:
                    "Whse. Source Document" := "Whse. Source Document"::"P. Invoice";
                PurchaseHeader_PT."Document Type"::"Credit Memo":
                    "Whse. Source Document" := "Whse. Source Document"::"P. Credit Memo";
                PurchaseHeader_PT."Document Type"::"Return Order":
                    "Whse. Source Document" := "Whse. Source Document"::"P. Return Order";
            end;
            "Whse. Source Code" := PurchRcptLine_PT."Buy-from Vendor No.";
        end;

        Clear(ItemJnlPostLine_LC);
        ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
    end;

    local procedure CreatePstdComponentLine(PurchRcptLine_PT: Record "Purch. Rcpt. Line"; PurchaseComponentLine_PT: Record "Purchase Component Line"; ConsQty_P: Decimal)
    var
        PstdPurchaseComponentLine_LT: Record "Posted Purchase Component Line";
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

