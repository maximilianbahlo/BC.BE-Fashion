/// <summary>
/// Codeunit contains functions to add a freight cost line to the document.
/// Modules: [purch-freight-cost] [freight-cost-line]
/// </summary>
codeunit 5232564 "BET FN Purch Freight Chrg Mgt"
{
    Access = Public;
    Permissions = tabledata "Currency" = r,
                      tabledata "Item Charge Assignment (Purch)" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = rmid;

    procedure CreateFreightChargeLine_FN(var PurchaseHeader: Record "Purchase Header"; ItemChargeAmount: Decimal; ChargeType: Option ,"&Zu gleichen Teilen","&Betrag")
    var
        PurchaseLine: Record "Purchase Line";
        ItemChargeAssgntPurch: Codeunit "Item Charge Assgnt. (Purch.)";
        NextCounter: Integer;
    begin
        // Frachtkostenzeile Artikelzuschlag erstellen.
        // Aus Purchase Header
        if not (PurchaseHeader."Document Type" in [PurchaseHeader."Document Type"::Invoice]) then
            exit;

        // Div. Prüfungen...
        if ItemChargeAmount = 0 then
            exit;

        // Div. Prüfungen...
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.IsEmpty() then
            exit;

        // zuvor Frachtkosten löschen
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("BET FN Freight Charge Line", true);
        PurchaseLine.DeleteAll(true);
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindLast();
        NextCounter := PurchaseLine."Line No." + 10000;

        // neue Zeile anlegen.....
        PurchaseLine.Reset();
        PurchaseLine.Init();
        PurchaseLine."Document Type" := PurchaseHeader."Document Type";
        PurchaseLine."Document No." := PurchaseHeader."No.";
        PurchaseLine."Line No." := NextCounter;
        PurchaseLine.Insert();
        PurchaseLine.Validate(Type, PurchaseLine.Type::"Charge (Item)");
        PurchaseLine.Validate("No.", PurchaseHeader."BET FN Freight Charge Code");
        PurchaseLine.Validate("Expected Receipt Date", PurchaseHeader."Expected Receipt Date");
        PurchaseLine.Validate(Quantity, 1);
        // Bei Freigabe des Beleges wird der Betrag der im Kopf eingegeben wird der "Rechnungsbetrag (Beleg)" im Kopf mit dem Bruttobetrag der Rechnung verglichen
        PurchaseLine.Validate("Direct Unit Cost", ItemChargeAmount);
        PurchaseLine."BET FN Freight Charge Line" := true;
        PurchaseLine.Modify();

        // Verteilung durchführen.....
        // PurchaseLine_LT.DontOpenItemChargePage_FN(true);
        // PurchaseLine_LT.ShowItemChargeAssgnt();
        ShowItemChargeAssgnt_FN(PurchaseLine);

        Clear(ItemChargeAssgntPurch);
        ItemChargeAssgntPurch.AssignItemCharges(PurchaseLine, PurchaseLine.Quantity, PurchaseLine."Direct Unit Cost", ChargeType);
    end;

    [Obsolete('#37985 Pending removal - not used anywhere (will be removed on version 29.0)', '26.1')]
    procedure AddItemChargeLineToPurchInvCrM(BETFNININVOICHeader: Record "BET FN IN INVOIC Header"; ChargeAmount: Decimal; var PurchaseHeader: Record "Purchase Header"; ItemChargeCode: Code[20])
    var
        PurchaseLine: Record "Purchase Line";
        NextLineNo: Integer;
    begin
        // Aus cod 5232563 "IN INVOIC Mgt."
        // MR CZ 20.07.15
        if ChargeAmount = 0 then
            exit;

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.FindLast() then
            NextLineNo := PurchaseLine."Line No." + 10000
        else
            NextLineNo := 10000;

        PurchaseLine.Reset();
        PurchaseLine.Init();
        PurchaseLine."Document Type" := PurchaseHeader."Document Type";
        PurchaseLine."Document No." := PurchaseHeader."No.";
        PurchaseLine."Line No." := NextLineNo;
        PurchaseLine.Insert(true);
        PurchaseLine.Validate(Type, PurchaseLine.Type::"Charge (Item)");
        PurchaseLine.Validate("No.", ItemChargeCode);
        PurchaseLine.Validate(Quantity, 1);
        PurchaseLine.Validate("Direct Unit Cost", ChargeAmount);
        PurchaseLine.Validate("Location Code", BETFNININVOICHeader."Location Code");
        PurchaseLine.Modify();

        // PurchaseLine_LT.DontOpenItemChargePage_FN(true);
        // PurchaseLine_LT.ShowItemChargeAssgnt();
        ShowItemChargeAssgnt_FN(PurchaseLine);

        StartSuggestAssgnt(PurchaseLine, PurchaseLine.Quantity, PurchaseLine."Line Amount", 1);
    end;

    local procedure ShowItemChargeAssgnt_FN(var PurchaseLine: Record "Purchase Line")
    var
        Currency: Record Currency;
        ItemChargeAssignmentPurch: Record "Item Charge Assignment (Purch)";
        PurchaseHeader: Record "Purchase Header";
        ItemChargeAssgntPurch: Codeunit "Item Charge Assgnt. (Purch.)";
        ItemChargeAssgntLineAmt: Decimal;
        ItemChargeAssignmentErr: Label 'You can only assign Item Charges for Line Types of Charge (Item).';
    begin
        // This function replaces tab39 Purchase Line ShowItemChargeAssgnt() without opening the page.
        PurchaseLine.TestField("No.");
        PurchaseLine.TestField(Quantity);

        if PurchaseLine.Type <> PurchaseLine.Type::"Charge (Item)" then
            Error(ItemChargeAssignmentErr);

        PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
        if PurchaseHeader."Currency Code" = '' then
            Currency.InitRoundingPrecision()
        else
            Currency.Get(PurchaseHeader."Currency Code");
        if (PurchaseLine."Inv. Discount Amount" = 0) and
           (PurchaseLine."Line Discount Amount" = 0) and
           (not PurchaseHeader."Prices Including VAT")
        then
            ItemChargeAssgntLineAmt := PurchaseLine."Line Amount"
        else
            if PurchaseHeader."Prices Including VAT" then
                ItemChargeAssgntLineAmt :=
                  Round(PurchaseLine.CalcLineAmount() / (1 + PurchaseLine."VAT %" / 100), Currency."Amount Rounding Precision")
            else
                ItemChargeAssgntLineAmt := PurchaseLine.CalcLineAmount();

        ItemChargeAssignmentPurch.Reset();
        ItemChargeAssignmentPurch.SetRange("Document Type", PurchaseLine."Document Type");
        ItemChargeAssignmentPurch.SetRange("Document No.", PurchaseLine."Document No.");
        ItemChargeAssignmentPurch.SetRange("Document Line No.", PurchaseLine."Line No.");
        ItemChargeAssignmentPurch.SetRange("Item Charge No.", PurchaseLine."No.");
        if not ItemChargeAssignmentPurch.FindLast() then begin
            ItemChargeAssignmentPurch."Document Type" := PurchaseLine."Document Type";
            ItemChargeAssignmentPurch."Document No." := PurchaseLine."Document No.";
            ItemChargeAssignmentPurch."Document Line No." := PurchaseLine."Line No.";
            ItemChargeAssignmentPurch."Item Charge No." := PurchaseLine."No.";
            ItemChargeAssignmentPurch."Unit Cost" :=
              Round(ItemChargeAssgntLineAmt / PurchaseLine.Quantity,
                Currency."Unit-Amount Rounding Precision");
        end;

        ItemChargeAssgntLineAmt :=
          Round(
            ItemChargeAssgntLineAmt * (PurchaseLine."Qty. to Invoice" / PurchaseLine.Quantity),
            Currency."Amount Rounding Precision");

        if PurchaseLine.IsCreditDocType() then
            ItemChargeAssgntPurch.CreateDocChargeAssgnt(ItemChargeAssignmentPurch, PurchaseLine."Return Shipment No.")
        else
            ItemChargeAssgntPurch.CreateDocChargeAssgnt(ItemChargeAssignmentPurch, PurchaseLine."Receipt No.");
        Clear(ItemChargeAssgntPurch);

        // Skip for BE-terna Fashion:
        // ItemChargeAssgnts.Initialize(Rec,ItemChargeAssgntLineAmt);
        // ItemChargeAssgnts.RunModal();
        // CalcFields("Qty. to Assign");
    end;

    local procedure StartSuggestAssgnt(PurchaseLine: Record "Purchase Line"; TotalQtyToAssign: Decimal; TotalAmtToAssign: Decimal; Selection: Integer)
    var
        ItemChargeAssgntPurch: Codeunit "Item Charge Assgnt. (Purch.)";
    begin
        // Aus cod 5232563 "IN INVOIC Mgt."
        // MR CZ 20.07.15
        // Fkt. wurde aus Codeunit 5805 kopiert

        // PurchLine2        = Zu-/Abschlagszeile die gerade erstellt wurde
        // TotalQtyToAssign  = Menge die zu verteilen ist auf die EK-Rechnungszeilen
        // TotalAmtToAssign  = Gesamtbetrag der zu verteilen ist
        // Selection         = entsprechend ausgewählte Methode, (&Zu gleichen Teilen,&Betrag)

        PurchaseLine.TestField(Type, PurchaseLine.Type::"Charge (Item)");

        Clear(ItemChargeAssgntPurch);
        ItemChargeAssgntPurch.AssignItemCharges(PurchaseLine, TotalQtyToAssign, TotalAmtToAssign, Selection);
    end;
}

