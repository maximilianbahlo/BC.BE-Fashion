/// <summary>
/// [purch-freight-cost]
/// Modules: 
/// </summary>
/// <summary>
/// Codeunit contains functions to add a freight cost line to the document.
/// Modules: [freight-cost-line]
/// </summary>
codeunit 5232564 "BET FN Purch Freight Chrg Mgt"
{

    trigger OnRun()
    begin
    end;


    procedure CreateFreightChargeLine_FN(var PurchaseHeader_PT: Record "Purchase Header"; ItemChargeAmount_P: Decimal; ChargeType_P: Option ,"&Zu gleichen Teilen","&Betrag")
    var
        PurchaseLine_LT: Record "Purchase Line";
        ItemChargeAssgntPurch_LC: Codeunit "Item Charge Assgnt. (Purch.)";
        ItemChargeText_L: Text[150];
        NextCounter_L: Integer;
        Sign_L: Decimal;
        Text001_L: Label 'Zuschlag (Mengenrabatt) alle Pos. ( %1)';
        ReleasePurchHeader_L: Boolean;
    begin
        // Frachtkostenzeile Artikelzuschlag erstellen.
        // Aus Purchase Header
        // ursprünglich BEDAV CZ 24.02.16
        if not (PurchaseHeader_PT."Document Type" in [PurchaseHeader_PT."Document Type"::Invoice]) then
            exit;

        // Div. Prüfungen...
        if ItemChargeAmount_P = 0 then
            exit;

        // Div. Prüfungen...
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        if PurchaseLine_LT.IsEmpty() then
            exit;

        // zuvor Frachtkosten löschen
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange("BET FN Freight Charge Line", true);
        PurchaseLine_LT.DeleteAll(true);

        // beterna CLI 08.11.2018 #1237...
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.FindLast;
        NextCounter_L := PurchaseLine_LT."Line No." + 10000;
        // ...beterna CLI 08.11.2018

        // neue Zeile anlegen.....
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.Init();
        PurchaseLine_LT."Document Type" := PurchaseHeader_PT."Document Type";
        PurchaseLine_LT."Document No." := PurchaseHeader_PT."No.";
        PurchaseLine_LT."Line No." := NextCounter_L;
        PurchaseLine_LT.Insert();
        PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::"Charge (Item)");
        PurchaseLine_LT.Validate("No.", PurchaseHeader_PT."BET FN Freight Charge Code");
        PurchaseLine_LT.Validate("Expected Receipt Date", PurchaseHeader_PT."Expected Receipt Date");
        PurchaseLine_LT.Validate(Quantity, 1);
        // Bei Freigabe des Beleges wird der Betrag der im Kopf eingegeben wird der "Rechnungsbetrag (Beleg)" im Kopf mit dem Bruttobetrag der Rechnung verglichen
        PurchaseLine_LT.Validate("Direct Unit Cost", ItemChargeAmount_P);
        PurchaseLine_LT."BET FN Freight Charge Line" := true;
        PurchaseLine_LT.Modify();

        // Verteilung durchführen.....
        // PurchaseLine_LT.DontOpenItemChargePage_FN(TRUE);
        // PurchaseLine_LT.ShowItemChargeAssgnt();
        ShowItemChargeAssgnt_FN(PurchaseLine_LT);

        Clear(ItemChargeAssgntPurch_LC);
        ItemChargeAssgntPurch_LC.SuggestAssgnt2(PurchaseLine_LT,
                                                PurchaseLine_LT.Quantity,
                                                PurchaseLine_LT."Direct Unit Cost",
                                                ChargeType_P);
    end;

    procedure AddItemChargeLineToPurchInvCrM(ININVOICHeader_PT: Record "BET FN IN INVOIC Header"; ChargeAmount_P: Decimal; var PurchaseHeader_PT: Record "Purchase Header"; ItemChargeCode_P: Code[20])
    var
        PurchaseLine_LT: Record "Purchase Line";
        NextLineNo_L: Integer;
    begin
        // Aus cod 5232563 "IN INVOIC Mgt."
        // MR CZ 20.07.15
        if ChargeAmount_P = 0 then
            exit;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        if PurchaseLine_LT.FindLast then
            NextLineNo_L := PurchaseLine_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.Init();
        PurchaseLine_LT."Document Type" := PurchaseHeader_PT."Document Type";
        PurchaseLine_LT."Document No." := PurchaseHeader_PT."No.";
        PurchaseLine_LT."Line No." := NextLineNo_L;
        PurchaseLine_LT.Insert(true);
        PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::"Charge (Item)");
        PurchaseLine_LT.Validate("No.", ItemChargeCode_P);
        PurchaseLine_LT.Validate(Quantity, 1);
        PurchaseLine_LT.Validate("Direct Unit Cost", ChargeAmount_P);
        PurchaseLine_LT.Validate("Location Code", ININVOICHeader_PT."Location Code");
        PurchaseLine_LT.Modify();

        // PurchaseLine_LT.DontOpenItemChargePage_FN(TRUE);
        // PurchaseLine_LT.ShowItemChargeAssgnt();
        ShowItemChargeAssgnt_FN(PurchaseLine_LT);

        StartSuggestAssgnt(PurchaseLine_LT, PurchaseLine_LT.Quantity, PurchaseLine_LT."Line Amount", 1);
    end;

    local procedure ShowItemChargeAssgnt_FN(var PurchaseLine_PT: Record "Purchase Line")
    var
        Currency_LT: Record Currency;
        PurchaseHeader_LT: Record "Purchase Header";
        ItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)";
        AssignItemChargePurch: Codeunit "Item Charge Assgnt. (Purch.)";
        ItemChargeAssgnts: Page "Item Charge Assignment (Purch)";
        ItemChargeAssgntLineAmt: Decimal;
        ItemChargeAssignmentErr: Label 'You can only assign Item Charges for Line Types of Charge (Item).';
    begin
        // This function replaces tab39 Purchase Line ShowItemChargeAssgnt() without opening the page.
        PurchaseLine_PT.TestField("No.");
        PurchaseLine_PT.TestField(Quantity);

        if PurchaseLine_PT.Type <> PurchaseLine_PT.Type::"Charge (Item)" then
            Error(ItemChargeAssignmentErr);

        PurchaseHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");
        if PurchaseHeader_LT."Currency Code" = '' then
            Currency_LT.InitRoundingPrecision()
        else
            Currency_LT.Get(PurchaseHeader_LT."Currency Code");
        if (PurchaseLine_PT."Inv. Discount Amount" = 0) and
           (PurchaseLine_PT."Line Discount Amount" = 0) and
           (not PurchaseHeader_LT."Prices Including VAT")
        then
            ItemChargeAssgntLineAmt := PurchaseLine_PT."Line Amount"
        else
            if PurchaseHeader_LT."Prices Including VAT" then
                ItemChargeAssgntLineAmt :=
                  Round(PurchaseLine_PT.CalcLineAmount / (1 + PurchaseLine_PT."VAT %" / 100), Currency_LT."Amount Rounding Precision")
            else
                ItemChargeAssgntLineAmt := PurchaseLine_PT.CalcLineAmount();

        ItemChargeAssgntPurch.Reset();
        ItemChargeAssgntPurch.SetRange("Document Type", PurchaseLine_PT."Document Type");
        ItemChargeAssgntPurch.SetRange("Document No.", PurchaseLine_PT."Document No.");
        ItemChargeAssgntPurch.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
        ItemChargeAssgntPurch.SetRange("Item Charge No.", PurchaseLine_PT."No.");
        if not ItemChargeAssgntPurch.FindLast then begin
            ItemChargeAssgntPurch."Document Type" := PurchaseLine_PT."Document Type";
            ItemChargeAssgntPurch."Document No." := PurchaseLine_PT."Document No.";
            ItemChargeAssgntPurch."Document Line No." := PurchaseLine_PT."Line No.";
            ItemChargeAssgntPurch."Item Charge No." := PurchaseLine_PT."No.";
            ItemChargeAssgntPurch."Unit Cost" :=
              Round(ItemChargeAssgntLineAmt / PurchaseLine_PT.Quantity,
                Currency_LT."Unit-Amount Rounding Precision");
        end;

        ItemChargeAssgntLineAmt :=
          Round(
            ItemChargeAssgntLineAmt * (PurchaseLine_PT."Qty. to Invoice" / PurchaseLine_PT.Quantity),
            Currency_LT."Amount Rounding Precision");

        if PurchaseLine_PT.IsCreditDocType then
            AssignItemChargePurch.CreateDocChargeAssgnt(ItemChargeAssgntPurch, PurchaseLine_PT."Return Shipment No.")
        else
            AssignItemChargePurch.CreateDocChargeAssgnt(ItemChargeAssgntPurch, PurchaseLine_PT."Receipt No.");
        Clear(AssignItemChargePurch);

        // Skip for BE-Fashion:
        // ItemChargeAssgnts.Initialize(Rec,ItemChargeAssgntLineAmt);
        // ItemChargeAssgnts.RUNMODAL;
        // CALCFIELDS("Qty. to Assign");
    end;

    local procedure StartSuggestAssgnt(PurchaseLine_PT: Record "Purchase Line"; TotalQtyToAssign_P: Decimal; TotalAmtToAssign_P: Decimal; Selection_P: Integer)
    var
        ItemChargeAssgntPurch_LC: Codeunit "Item Charge Assgnt. (Purch.)";
    begin
        // Aus cod 5232563 "IN INVOIC Mgt."
        // MR CZ 20.07.15
        // Fkt. wurde aus Codeunit 5805 kopiert

        // PurchLine2        = Zu-/Abschlagszeile die gerade erstellt wurde
        // TotalQtyToAssign  = Menge die zu verteilen ist auf die EK-Rechnungszeilen
        // TotalAmtToAssign  = Gesamtbetrag der zu verteilen ist
        // Selection         = entsprechend ausgewählte Methode, (&Zu gleichen Teilen,&Betrag)

        PurchaseLine_PT.TestField(Type, PurchaseLine_PT.Type::"Charge (Item)");

        Clear(ItemChargeAssgntPurch_LC);
        ItemChargeAssgntPurch_LC.SuggestAssgnt2(PurchaseLine_PT, TotalQtyToAssign_P, TotalAmtToAssign_P, Selection_P);
    end;
}

