codeunit 50536 "BET FN Create EDI Error Code"
{
    trigger OnRun()
    begin
        CreateEDIErrorCodes();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo error codes
    /// </summary>
    /// <param name="ErrorCode"></param>
    /// <param name="MessageType"></param>
    /// <param name="Description"></param>
    procedure CreateErrorCode(ErrorCode: Code[10]; MessageType: Integer; Description: Text)
    var
        EDIErrorCodes: Record "BET FN EDI Error Codes";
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
    procedure CreateEDIErrorCodes()
    var
        EDIErrorCodes: Record "BET FN EDI Error Codes";
        EDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
    begin
        //Reset the corresponding tables
        EDIErrorCodes.DeleteAll();

        EDIErrorCodesSetup.DeleteAll();

        EDIErrorCodesSetup.Init();
        EDIErrorCodesSetup.Code := '';
        EDIErrorCodesSetup.Insert();

        //Standard Error Code
        CreateErrorCode('DEF0001', 0, 'EAN ist ungültig.');
        EDIErrorCodesSetup."EAN not Valid" := 'DEF0001';

        CreateErrorCode('DEF0002', 0, 'Keine interne Teilnehmernummer.');
        EDIErrorCodesSetup."No Internal Participant" := 'DEF0002';

        CreateErrorCode('DEF0003', 0, 'Kein EDI Partner Code.');
        EDIErrorCodesSetup."No EDI Partner" := 'DEF0003';

        CreateErrorCode('DEF0004', 0, 'Keine Verarbeitung im Mandanten.');
        EDIErrorCodesSetup."No Process" := 'DEF0004';

        CreateErrorCode('DEF0005', 0, 'Fehler in Zeilen.');
        EDIErrorCodesSetup."Error in Lines" := 'DEF0005';

        CreateErrorCode('DEF0006', 0, 'Standardfehlercode.');
        EDIErrorCodesSetup."Default Error Code" := 'DEF0006';

        CreateErrorCode('DEF0007', 0, 'EAN existiert nicht im System.');
        EDIErrorCodesSetup."EAN Not Existing" := 'DEF0007';

        CreateErrorCode('DEF0008', 0, 'Bestellmenge nicht gültig.');
        EDIErrorCodesSetup."Order Quantity not Valid" := 'DEF0008';

        CreateErrorCode('DEF0009', 0, 'Keine Verarbeitung des EDI Partners.');
        EDIErrorCodesSetup."No Process EDI Partner" := 'DEF0009';

        CreateErrorCode('DEF0010', 0, 'Modelstatus des Artikels ist auf nicht verkaufsfähig.');
        EDIErrorCodesSetup."Model Status" := 'DEF0010';

        CreateErrorCode('DEF0011', 0, 'Bericht wurde bereits gesendet.');
        EDIErrorCodesSetup."Document Copy" := 'DEF0011';

        //IN PRICAT Error Code
        CreateErrorCode('IPRI0001', 1, 'Keine Farbkonvertierung.');
        EDIErrorCodesSetup."IN PRICAT No Colour Conversion" := 'IPRI0001';

        CreateErrorCode('IPRI0002', 1, 'Keine Artikelkategoriekonvertierung.');
        EDIErrorCodesSetup."IN PRICAT No Item C Conversion" := 'IPRI0002';

        CreateErrorCode('IPRI0003', 1, 'Keine Größenkonvertierung.');
        EDIErrorCodesSetup."IN PRICAT No Size Conversion" := 'IPRI0003';

        CreateErrorCode('IPRI0004', 1, 'Keine Saisonkonvertierung.');
        EDIErrorCodesSetup."IN PRICAT No Season Conversion" := 'IPRI0004';

        CreateErrorCode('IPRI0005', 1, 'Keine Markenkonvertierung.');
        EDIErrorCodesSetup."IN PRICAT No Brand Conversion" := 'IPRI0005';

        CreateErrorCode('IPRI0006', 1, 'EAN existi. und PRICAT hat andere Kred.-Artikelnr.');
        EDIErrorCodesSetup."IN PRICAT EAN Diff. V. Item No" := 'IPRI0006';

        CreateErrorCode('IPRI0007', 1, 'Ungültiger EK-Preis.');
        EDIErrorCodesSetup."IN PRICAT No Purchase Price" := 'IPRI0007';

        CreateErrorCode('IPRI0008', 1, 'Ungültiger VK-Preis.');
        EDIErrorCodesSetup."IN PRICAT No Gr. Sales Price" := 'IPRI0008';

        CreateErrorCode('IPRI0009', 1, 'Keine Farbinformationen in PRICAT Zeile.');
        EDIErrorCodesSetup."IN PRICAT No Colours" := 'IPRI0009';

        CreateErrorCode('IPRI0010', 1, 'Keine Kred.-Artikelbeschreibung.');
        EDIErrorCodesSetup."IN PRICAT No Vendor Item Descr" := 'IPRI0010';

        CreateErrorCode('IPRI0011', 1, 'Keine Kred.-Artikelnummer.');
        EDIErrorCodesSetup."IN PRICAT No Vendor Item No." := 'IPRI0011';

        CreateErrorCode('IPRI0012', 1, 'Keine Zolltarifnummer.');
        EDIErrorCodesSetup."IN PRICAT No Tariff Number" := 'IPRI0012';

        CreateErrorCode('IPRI0013', 1, 'Die zugehörige Artikelvariante besitzt bereits eine nicht gesperrte EAN.');
        EDIErrorCodesSetup."IN PRICAT Item Variant Exist." := 'IPRI0013';

        CreateErrorCode('IPRI0014', 1, 'Nicht ausreichend Preisableitungszeilen vorhanden.');
        EDIErrorCodesSetup."IN PRICAT No Corr. Price Der." := 'IPRI0014';

        //IN ORDRSP Error Code
        CreateErrorCode('IRSP0001', 2, 'Keine gültige Währung.');
        EDIErrorCodesSetup."IN ORDRSP Currency Not Valid" := 'IRSP0001';

        CreateErrorCode('IRSP0002', 2, 'Datum Bestellbestätigung nicht gültig.');
        EDIErrorCodesSetup."IN ORDRSP Date not valid" := 'IRSP0002';

        CreateErrorCode('IRSP0003', 2, 'Lieferdatum nicht gültig.');
        EDIErrorCodesSetup."IN ORDRSP Ship. Date not Valid" := 'IRSP0003';

        CreateErrorCode('IRSP0004', 2, 'EK-Preis nicht gültig.');
        EDIErrorCodesSetup."IN ORDRSP Net Price not valid" := 'IRSP0004';

        CreateErrorCode('IRSP0005', 2, 'Lieferdatum nicht gültig.');
        EDIErrorCodesSetup."IN ORDRSP Sug. Ret. Pri. nVali" := 'IRSP0005';

        //IN DESADV Error Code
        CreateErrorCode('IDES0001', 3, 'Kein gültiges Lieferscheindatum.');
        EDIErrorCodesSetup."IN DESADV Del. Rcpt. Date nVal" := 'IDES0001';

        CreateErrorCode('IDES0002', 3, 'Für die Lieferscheinnr. existiert bereits ein Wareneingang.');
        EDIErrorCodesSetup."IN DESADV Existing Whse. Rcpt." := 'IDES0002';

        CreateErrorCode('IDES0003', 3, 'Für die Lieferscheinnr. existiert bereits ein geb. Wareneingang.');
        EDIErrorCodesSetup."IN DESADV Existing Po.Wh.Rcpt." := 'IDES0003';

        CreateErrorCode('IDES0004', 3, 'Auftragsdatum nicht gültig.');
        EDIErrorCodesSetup."IN DESADV Order Date nVali" := 'IDES0004';

        //IN SLSRPT Error Code
        CreateErrorCode('SRPT0001', 4, 'Anfang Verkaufsperiode ist ungültig.');
        EDIErrorCodesSetup."IN SLSRPT S. Pd. Start n. val." := 'SRPT0001';

        CreateErrorCode('SRPT0002', 4, 'Ende Verkaufsperiode ist ungültig.');
        EDIErrorCodesSetup."IN SLSRPT S. Pd. End n. val." := 'SRPT0002';

        CreateErrorCode('SRPT0003', 4, 'Währungscode ist ungültig.');
        EDIErrorCodesSetup."IN SLSRPT Curr. Code n. val." := 'SRPT0003';

        CreateErrorCode('SRPT0004', 4, 'Abverkaufsmenge nicht gültig.');
        EDIErrorCodesSetup."IN SLSRPT Sales Quty n. val." := 'SRPT0004';

        CreateErrorCode('SRPT0005', 4, 'Real. Verkaufspreis nicht gültig.');
        EDIErrorCodesSetup."IN SLSRPT R. Gr. S. Pr n. val." := 'SRPT0005';

        //IN INVRPT Error Code
        CreateErrorCode('IRPT0001', 5, 'Keine gültige Empfänger ID');
        EDIErrorCodesSetup."IN INVRPT No Valid ID Receiver" := 'IRPT0001';

        CreateErrorCode('IRPT0002', 5, 'Keine gültige Dokumentenart');
        EDIErrorCodesSetup."IN INVRPT No Valid Doc. Type" := 'IRPT0002';

        CreateErrorCode('IRPT0003', 5, 'Kein gültiger Inventurstichtag (Inventur)');
        EDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Dat" := 'IRPT0003';

        CreateErrorCode('IRPT0004', 5, 'Kein gültiger Inventurlagerort (Inventur)');
        EDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Loc" := 'IRPT0004';

        CreateErrorCode('IRPT0005', 5, 'Kein gültiger Versandlagerort (Umlagerung)');
        EDIErrorCodesSetup."IN INVRPT No Valid Tr. Se. Loc" := 'IRPT0005';

        CreateErrorCode('IRPT0006', 5, 'Kein gültiger Empfangslagerort (Umlagerung)');
        EDIErrorCodesSetup."IN INVRPT No Valid Tr. Re. Loc" := 'IRPT0006';

        CreateErrorCode('IRPT0007', 5, 'Kein gültiges Umlagerungsdatum (Umlagerung)');
        EDIErrorCodesSetup."IN INVRPT No Valid Tr. Date" := 'IRPT0007';

        CreateErrorCode('IRPT0008', 5, 'Kein gültige Zählmenge (Inventur)');
        EDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Qty" := 'IRPT0008';

        CreateErrorCode('IRPT0009', 5, 'Keine gültige Umlagerungsmenge (Umlagerung)');
        EDIErrorCodesSetup."IN INVRPT No Valid Tr. Qty" := 'IRPT0009';

        //IN ORDERS Error Code
        CreateErrorCode('IORD0001', 6, 'Datum nicht gültig.');
        EDIErrorCodesSetup."IN ORDERS Date Not Valid" := 'IORD0001';

        CreateErrorCode('IORD0002', 6, 'GLN nicht gültig.');
        EDIErrorCodesSetup."IN ORDERS GLN Not Valid" := 'IORD0002';

        CreateErrorCode('IORD0003', 6, 'Keine gültige Empfänger ID.');
        EDIErrorCodesSetup."IN ORDERS ID Receiver NotValid" := 'IORD0003';

        CreateErrorCode('IORD0004', 6, 'Keine gültige Absender ID.');
        EDIErrorCodesSetup."IN ORDERS ID Sender Not Valid" := 'IORD0004';

        EDIErrorCodesSetup.Modify();
    end;
}