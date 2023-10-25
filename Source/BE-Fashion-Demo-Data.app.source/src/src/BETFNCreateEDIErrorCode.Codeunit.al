codeunit 50536 "BET FN Create EDI Error Code"
{
    trigger OnRun()
    begin
        CreateEDIErrorCodes();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo error codes
    /// </summary>
    /// <param name="EDIErrorCodes"></param>
    /// <param name="ErrorCode"></param>
    /// <param name="MessageType"></param>
    /// <param name="Description"></param>
    local procedure CreateErrorCode(var EDIErrorCodes: Record "BET FN EDI Error Codes"; ErrorCode: Code[10]; MessageType: Integer; Description: Text)
    begin
        EDIErrorCodes.Init();
        EDIErrorCodes."Error Code" := ErrorCode;
        EDIErrorCodes."Message Type" := MessageType;
        EDIErrorCodes."Error Description" := Description;
        EDIErrorCodes.Insert();
    end;

    /// <summary>
    /// Creates fashion EDI error codes
    /// </summary>
    local procedure CreateEDIErrorCodes()
    var
        EDIErrorCodes: Record "BET FN EDI Error Codes";
        EDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
    begin
        EDIErrorCodesSetup.Get();

        //Standard Error Code
        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'DEF0001', 0, 'EAN ist ungültig.');
        EDIErrorCodesSetup."EAN not Valid" := 'DEF0001';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'DEF0002', 0, 'Keine interne Teilnehmernummer.');
        EDIErrorCodesSetup."No Internal Participant" := 'DEF0002';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'DEF0003', 0, 'Kein EDI Partner Code.');
        EDIErrorCodesSetup."No EDI Partner" := 'DEF0003';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'DEF0004', 0, 'Keine Verarbeitung im Mandanten.');
        EDIErrorCodesSetup."No Process" := 'DEF0004';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'DEF0005', 0, 'Fehler in Zeilen.');
        EDIErrorCodesSetup."Error in Lines" := 'DEF0005';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'DEF0006', 0, 'Standardfehlercode.');
        EDIErrorCodesSetup."Default Error Code" := 'DEF0006';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'DEF0007', 0, 'EAN existiert nicht im System.');
        EDIErrorCodesSetup."EAN Not Existing" := 'DEF0007';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'DEF0008', 0, 'Bestellmenge nicht gültig.');
        EDIErrorCodesSetup."Order Quantity not Valid" := 'DEF0008';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'DEF0009', 0, 'Keine Verarbeitung des EDI Partners.');
        EDIErrorCodesSetup."No Process EDI Partner" := 'DEF0009';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'DEF0010', 0, 'Modelstatus des Artikels ist auf nicht verkaufsfähig.');
        EDIErrorCodesSetup."Model Status" := 'DEF0010';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'DEF0011', 0, 'Bericht wurde bereits gesendet.');
        EDIErrorCodesSetup."Document Copy" := 'DEF0011';

        //IN PRICAT Error Code
        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0001', 1, 'Keine Farbkonvertierung.');
        EDIErrorCodesSetup."IN PRICAT No Colour Conversion" := 'IPRI0001';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0002', 1, 'Keine Artikelkategoriekonvertierung.');
        EDIErrorCodesSetup."IN PRICAT No Item C Conversion" := 'IPRI0002';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0003', 1, 'Keine Größenkonvertierung.');
        EDIErrorCodesSetup."IN PRICAT No Size Conversion" := 'IPRI0003';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0004', 1, 'Keine Saisonkonvertierung.');
        EDIErrorCodesSetup."IN PRICAT No Season Conversion" := 'IPRI0004';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0005', 1, 'Keine Markenkonvertierung.');
        EDIErrorCodesSetup."IN PRICAT No Brand Conversion" := 'IPRI0005';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0006', 1, 'EAN existi. und PRICAT hat andere Kred.-Artikelnr.');
        EDIErrorCodesSetup."IN PRICAT EAN Diff. V. Item No" := 'IPRI0006';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0007', 1, 'Ungültiger EK-Preis.');
        EDIErrorCodesSetup."IN PRICAT No Purchase Price" := 'IPRI0007';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0008', 1, 'Ungültiger VK-Preis.');
        EDIErrorCodesSetup."IN PRICAT No Gr. Sales Price" := 'IPRI0008';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0009', 1, 'Keine Farbinformationen in PRICAT Zeile.');
        EDIErrorCodesSetup."IN PRICAT No Colours" := 'IPRI0009';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0010', 1, 'Keine Kred.-Artikelbeschreibung.');
        EDIErrorCodesSetup."IN PRICAT No Vendor Item Descr" := 'IPRI0010';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0011', 1, 'Keine Kred.-Artikelnummer.');
        EDIErrorCodesSetup."IN PRICAT No Vendor Item No." := 'IPRI0011';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0012', 1, 'Keine Zolltarifnummer.');
        EDIErrorCodesSetup."IN PRICAT No Tariff Number" := 'IPRI0012';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0013', 1, 'Die zugehörige Artikelvariante besitzt bereits eine nicht gesperrte EAN.');
        EDIErrorCodesSetup."IN PRICAT Item Variant Exist." := 'IPRI0013';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IPRI0014', 1, 'Nicht ausreichend Preisableitungszeilen vorhanden.');
        EDIErrorCodesSetup."IN PRICAT No Corr. Price Der." := 'IPRI0014';

        //IN ORDRSP Error Code
        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRSP0001', 2, 'Keine gültige Währung.');
        EDIErrorCodesSetup."IN ORDRSP Currency Not Valid" := 'IRSP0001';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRSP0002', 2, 'Datum Bestellbestätigung nicht gültig.');
        EDIErrorCodesSetup."IN ORDRSP Date not valid" := 'IRSP0002';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRSP0003', 2, 'Lieferdatum nicht gültig.');
        EDIErrorCodesSetup."IN ORDRSP Ship. Date not Valid" := 'IRSP0003';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRSP0004', 2, 'EK-Preis nicht gültig.');
        EDIErrorCodesSetup."IN ORDRSP Net Price not valid" := 'IRSP0004';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRSP0005', 2, 'Lieferdatum nicht gültig.');
        EDIErrorCodesSetup."IN ORDRSP Sug. Ret. Pri. nVali" := 'IRSP0005';

        //IN DESADV Error Code
        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IDES0001', 3, 'Kein gültiges Lieferscheindatum.');
        EDIErrorCodesSetup."IN DESADV Del. Rcpt. Date nVal" := 'IDES0001';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IDES0002', 3, 'Für die Lieferscheinnr. existiert bereits ein Wareneingang.');
        EDIErrorCodesSetup."IN DESADV Existing Whse. Rcpt." := 'IDES0002';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IDES0003', 3, 'Für die Lieferscheinnr. existiert bereits ein geb. Wareneingang.');
        EDIErrorCodesSetup."IN DESADV Existing Po.Wh.Rcpt." := 'IDES0003';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IDES0004', 3, 'Auftragsdatum nicht gültig.');
        EDIErrorCodesSetup."IN DESADV Order Date nVali" := 'IDES0004';

        //IN SLSRPT Error Code
        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'SRPT0001', 4, 'Anfang Verkaufsperiode ist ungültig.');
        EDIErrorCodesSetup."IN SLSRPT S. Pd. Start n. val." := 'SRPT0001';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'SRPT0002', 4, 'Ende Verkaufsperiode ist ungültig.');
        EDIErrorCodesSetup."IN SLSRPT S. Pd. End n. val." := 'SRPT0002';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'SRPT0003', 4, 'Währungscode ist ungültig.');
        EDIErrorCodesSetup."IN SLSRPT Curr. Code n. val." := 'SRPT0003';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'SRPT0004', 4, 'Abverkaufsmenge nicht gültig.');
        EDIErrorCodesSetup."IN SLSRPT Sales Quty n. val." := 'SRPT0004';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'SRPT0005', 4, 'Real. Verkaufspreis nicht gültig.');
        EDIErrorCodesSetup."IN SLSRPT R. Gr. S. Pr n. val." := 'SRPT0005';

        //IN INVRPT Error Code
        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRPT0001', 5, 'Keine gültige Empfänger ID');
        EDIErrorCodesSetup."IN INVRPT No Valid ID Receiver" := 'IRPT0001';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRPT0002', 5, 'Keine gültige Dokumentenart');
        EDIErrorCodesSetup."IN INVRPT No Valid Doc. Type" := 'IRPT0002';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRPT0003', 5, 'Kein gültiger Inventurstichtag (Inventur)');
        EDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Dat" := 'IRPT0003';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRPT0004', 5, 'Kein gültiger Inventurlagerort (Inventur)');
        EDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Loc" := 'IRPT0004';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRPT0005', 5, 'Kein gültiger Versandlagerort (Umlagerung)');
        EDIErrorCodesSetup."IN INVRPT No Valid Tr. Se. Loc" := 'IRPT0005';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRPT0006', 5, 'Kein gültiger Empfangslagerort (Umlagerung)');
        EDIErrorCodesSetup."IN INVRPT No Valid Tr. Re. Loc" := 'IRPT0006';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRPT0007', 5, 'Kein gültiges Umlagerungsdatum (Umlagerung)');
        EDIErrorCodesSetup."IN INVRPT No Valid Tr. Date" := 'IRPT0007';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRPT0008', 5, 'Kein gültige Zählmenge (Inventur)');
        EDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Qty" := 'IRPT0008';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IRPT0009', 5, 'Keine gültige Umlagerungsmenge (Umlagerung)');
        EDIErrorCodesSetup."IN INVRPT No Valid Tr. Qty" := 'IRPT0009';

        //IN ORDERS Error Code
        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IORD0001', 6, 'Datum nicht gültig.');
        EDIErrorCodesSetup."IN ORDERS Date Not Valid" := 'IORD0001';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IORD0002', 6, 'GLN nicht gültig.');
        EDIErrorCodesSetup."IN ORDERS GLN Not Valid" := 'IORD0002';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IORD0003', 6, 'Keine gültige Empfänger ID.');
        EDIErrorCodesSetup."IN ORDERS ID Receiver NotValid" := 'IORD0003';

        Clear(EDIErrorCodes);
        CreateErrorCode(EDIErrorCodes, 'IORD0004', 6, 'Keine gültige Absender ID.');
        EDIErrorCodesSetup."IN ORDERS ID Sender Not Valid" := 'IORD0004';

        EDIErrorCodesSetup.Modify();
    end;
}