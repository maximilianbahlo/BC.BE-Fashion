codeunit 5079421 "Release Purch. Document Fcts."
{
    // beterna SKe 17.06.2019 - erstellt.
    // beterna CLI 09.08.2019 - setzen "Do not open Item Charge Page" in Fkt. CreateFreightChargeLine_FN


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CreateFreightChargeLine_FN(var PurchaseHeader_PT: Record "Purchase Header"; ItemChargeAmount_P: Decimal; ChargeType_P: Option ,"&Zu gleichen Teilen","&Betrag")
    var
        PurchaseLine_LT: Record "Purchase Line";
        ItemChargeAssgntPurch_LC: Codeunit "Item Charge Assgnt. (Purch.)";
        NextCounter_L: Integer;
    begin
        // beterna SKe 17.06.2019
        // Frachtkostenzeile Artikelzuschlag erstellen.
        // Aus Purchase Header -  Fashion BEDAV CZ 24.02.16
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
        PurchaseLine_LT.SetRange("Freight Charge Line", true);
        PurchaseLine_LT.DeleteAll(true);

        // beterna CLI 08.11.2018 #1237...
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.FindLast();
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
        PurchaseLine_LT.Validate("No.", PurchaseHeader_PT."Freight Charge Code");
        PurchaseLine_LT.Validate("Expected Receipt Date", PurchaseHeader_PT."Expected Receipt Date");
        PurchaseLine_LT.Validate(Quantity, 1);
        // Bei Freigabe des Beleges wird der Betrag der im Kopf eingegeben wird der "Rechnungsbetrag (Beleg)" im Kopf mit dem Bruttobetrag der Rechnung verglichen
        PurchaseLine_LT.Validate("Direct Unit Cost", ItemChargeAmount_P);
        PurchaseLine_LT."Freight Charge Line" := true;
        PurchaseLine_LT.Modify();

        // PurchaseLine_LT.DontOpenItemChargePage_FN(true);
        PurchaseLine_LT.ShowItemChargeAssgnt();

        Clear(ItemChargeAssgntPurch_LC);
        ItemChargeAssgntPurch_LC.SuggestAssgnt2(PurchaseLine_LT,
                                                PurchaseLine_LT.Quantity,
                                                PurchaseLine_LT."Direct Unit Cost",
                                                ChargeType_P);
    end;

    [Scope('OnPrem')]
    procedure SetStatusOnPurchLinesOnReopen_FN(PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 03.07.2019
        // Status auf Purchase Lines setzen (Reopen)
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.ModifyAll(Status, PurchHeader_PT.Status);
    end;

    [Scope('OnPrem')]
    procedure SetStatusOnPurchLinesOnRelease_FN(PurchHeader_PT: Record "Purchase Header"; var LinesWereModified_P: Boolean)
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 03.07.2019
        // Status auf Purchase Lines setzen (Release)
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.ModifyAll(Status, PurchHeader_PT.Status);
        LinesWereModified_P := true;
    end;


}

