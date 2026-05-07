/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407703 "BET FN EDI Error Codes"
{

    Caption = 'EDI Error Codes';
    DrillDownPageId = "BET FN EDI Error Codes";
    LookupPageId = "BET FN EDI Error Codes";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN EDI Error Codes" = rid,
                      tabledata "BET FN EDI Error Codes Setup" = rmid;

    fields
    {
        field(1; "Error Code"; Code[10])
        {
            Caption = 'Error Code';
            NotBlank = true;
            ToolTip = 'Specifies the Error Code.';
        }
        field(2; "Message Type"; Enum "BET FN EDI Error Msg. Type")
        {
            Caption = 'Message Type';
            ToolTip = 'Specifies the Message Type.';
        }
        field(3; "Error Description"; Text[250])
        {
            Caption = 'Error Description';
            ToolTip = 'Specifies the Error Description.';
        }
    }

    keys
    {
        key(Key1; "Error Code")
        {
            Clustered = true;
        }
        key(Key2; "Error Description")
        {
            MaintainSiftIndex = false;
            MaintainSqlIndex = false;
        }
        key(Key3; "Message Type")
        {
            MaintainSiftIndex = false;
            MaintainSqlIndex = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Error Code", "Error Description", "Message Type")
        {
        }
    }

    trigger OnRename()
    begin
#pragma warning disable LC0048
        Error('Verboten.');
#pragma warning restore LC0048
    end;

    procedure CreateEdiErrorCodes()
    var
        BETFNEDIErrorCodes: Record "BET FN EDI Error Codes";
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
    begin
        BETFNEDIErrorCodes.DeleteAll();

        BETFNEDIErrorCodesSetup.DeleteAll();

        BETFNEDIErrorCodesSetup.Init();
        BETFNEDIErrorCodesSetup.Code := '';
        BETFNEDIErrorCodesSetup.Insert();

        //Standardfehlercodes
        CreateErrorCode('DEF0001', 0, 'EAN ist ungültig.');
        BETFNEDIErrorCodesSetup."EAN not Valid" := 'DEF0001';

        CreateErrorCode('DEF0002', 0, 'Keine interne Teilnehmernummer.');
        BETFNEDIErrorCodesSetup."No Internal Participant" := 'DEF0002';

        CreateErrorCode('DEF0003', 0, 'Kein EDI Partner Code.');
        BETFNEDIErrorCodesSetup."No EDI Partner" := 'DEF0003';

        CreateErrorCode('DEF0004', 0, 'Keine Verarbeitung im Mandanten.');
        BETFNEDIErrorCodesSetup."No Process" := 'DEF0004';

        CreateErrorCode('DEF0005', 0, 'Fehler in Zeilen.');
        BETFNEDIErrorCodesSetup."Error in Lines" := 'DEF0005';

        CreateErrorCode('DEF0006', 0, 'Standardfehlercode.');
        BETFNEDIErrorCodesSetup."Default Error Code" := 'DEF0006';

        CreateErrorCode('DEF0007', 0, 'EAN existiert nicht im System.');
        BETFNEDIErrorCodesSetup."EAN Not Existing" := 'DEF0007';

        CreateErrorCode('DEF0008', 0, 'Bestellmenge nicht gültig.');
        BETFNEDIErrorCodesSetup."Order Quantity not Valid" := 'DEF0008';

        CreateErrorCode('DEF0009', 0, 'Keine Verarbeitung des EDI Partners.');
        BETFNEDIErrorCodesSetup."No Process EDI Partner" := 'DEF0009';

        CreateErrorCode('DEF0010', 0, 'Modelstatus des Artikels ist auf nicht verkaufsfähig.');
        BETFNEDIErrorCodesSetup."Model Status" := 'DEF0010';

        CreateErrorCode('DEF0011', 0, 'Bericht wurde bereits gesendet.');
        BETFNEDIErrorCodesSetup."Document Copy" := 'DEF0011';

        //IN PRICAT Fehlercodes
        CreateErrorCode('IPRI0001', 1, 'Keine Farbkonvertierung.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Colour Conversion" := 'IPRI0001';

        CreateErrorCode('IPRI0002', 1, 'Keine Artikelkategoriekonvertierung.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Item C Conversion" := 'IPRI0002';

        CreateErrorCode('IPRI0003', 1, 'Keine Größenkonvertierung.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Size Conversion" := 'IPRI0003';

        CreateErrorCode('IPRI0004', 1, 'Keine Saisonkonvertierung.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Season Conversion" := 'IPRI0004';

        CreateErrorCode('IPRI0005', 1, 'Keine Markenkonvertierung.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Brand Conversion" := 'IPRI0005';

        CreateErrorCode('IPRI0006', 1, 'EAN existi. und PRICAT hat andere Kred.-Artikelnr.');
        BETFNEDIErrorCodesSetup."IN PRICAT EAN Diff. V. Item No" := 'IPRI0006';

        CreateErrorCode('IPRI0007', 1, 'Ungültiger EK-Preis.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Purchase Price" := 'IPRI0007';

        CreateErrorCode('IPRI0008', 1, 'Ungültiger VK-Preis.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Gr. Sales Price" := 'IPRI0008';

        CreateErrorCode('IPRI0009', 1, 'Keine Farbinformationen in PRICAT Zeile.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Colours" := 'IPRI0009';

        CreateErrorCode('IPRI0010', 1, 'Keine Kred.-Artikelbeschreibung.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Vendor Item Descr" := 'IPRI0010';

        CreateErrorCode('IPRI0011', 1, 'Keine Kred.-Artikelnummer.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Vendor Item No." := 'IPRI0011';

        CreateErrorCode('IPRI0012', 1, 'Keine Zolltarifnummer.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Tariff Number" := 'IPRI0012';

        CreateErrorCode('IPRI0013', 1, 'Die zugehörige Artikelvariante besitzt bereits eine nicht gesperrte EAN.');
        BETFNEDIErrorCodesSetup."IN PRICAT Item Variant Exist." := 'IPRI0013';

        CreateErrorCode('IPRI0014', 1, 'Nicht ausreichend Preisableitungszeilen vorhanden.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Corr. Price Der." := 'IPRI0014';

        //IN ORDRSP Fehlercodes
        CreateErrorCode('IRSP0001', 2, 'Keine gültige Währung.');
        BETFNEDIErrorCodesSetup."IN ORDRSP Currency Not Valid" := 'IRSP0001';

        CreateErrorCode('IRSP0002', 2, 'Datum Bestellbestätigung nicht gültig.');
        BETFNEDIErrorCodesSetup."IN ORDRSP Date not valid" := 'IRSP0002';

        CreateErrorCode('IRSP0003', 2, 'Lieferdatum nicht gültig.');
        BETFNEDIErrorCodesSetup."IN ORDRSP Ship. Date not Valid" := 'IRSP0003';

        CreateErrorCode('IRSP0004', 2, 'EK-Preis nicht gültig.');
        BETFNEDIErrorCodesSetup."IN ORDRSP Net Price not valid" := 'IRSP0004';

        CreateErrorCode('IRSP0005', 2, 'Lieferdatum nicht gültig.');
        BETFNEDIErrorCodesSetup."IN ORDRSP Sug. Ret. Pri. nVali" := 'IRSP0005';

        //IN DESADV Fehlercodes
        CreateErrorCode('IDES0001', 3, 'Kein gültiges Lieferscheindatum.');
        BETFNEDIErrorCodesSetup."IN DESADV Del. Rcpt. Date nVal" := 'IDES0001';

        CreateErrorCode('IDES0002', 3, 'Für die Lieferscheinnr. existiert bereits ein Wareneingang.');
        BETFNEDIErrorCodesSetup."IN DESADV Existing Whse. Rcpt." := 'IDES0002';

        CreateErrorCode('IDES0003', 3, 'Für die Lieferscheinnr. existiert bereits ein geb. Wareneingang.');
        BETFNEDIErrorCodesSetup."IN DESADV Existing Po.Wh.Rcpt." := 'IDES0003';

        CreateErrorCode('IDES0004', 3, 'Auftragsdatum nicht gültig.');
        BETFNEDIErrorCodesSetup."IN DESADV Order Date nVali" := 'IDES0004';

        //IN SLSRPT Fehlercodes
        CreateErrorCode('SRPT0001', 4, 'Anfang Verkaufsperiode ist ungültig.');
        BETFNEDIErrorCodesSetup."IN SLSRPT S. Pd. Start n. val." := 'SRPT0001';

        CreateErrorCode('SRPT0002', 4, 'Ende Verkaufsperiode ist ungültig.');
        BETFNEDIErrorCodesSetup."IN SLSRPT S. Pd. End n. val." := 'SRPT0002';

        CreateErrorCode('SRPT0003', 4, 'Währungscode ist ungültig.');
        BETFNEDIErrorCodesSetup."IN SLSRPT Curr. Code n. val." := 'SRPT0003';

        CreateErrorCode('SRPT0004', 4, 'Abverkaufsmenge nicht gültig.');
        BETFNEDIErrorCodesSetup."IN SLSRPT Sales Quty n. val." := 'SRPT0004';

        CreateErrorCode('SRPT0005', 4, 'Real. Verkaufspreis nicht gültig.');
        BETFNEDIErrorCodesSetup."IN SLSRPT R. Gr. S. Pr n. val." := 'SRPT0005';

        //IN INVRPT Fehlercodes
        CreateErrorCode('IRPT0001', 5, 'Keine gültige Empfänger ID');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid ID Receiver" := 'IRPT0001';

        CreateErrorCode('IRPT0002', 5, 'Keine gültige Dokumentenart');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Doc. Type" := 'IRPT0002';

        CreateErrorCode('IRPT0003', 5, 'Kein gültiger Inventurstichtag (Inventur)');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Dat" := 'IRPT0003';

        CreateErrorCode('IRPT0004', 5, 'Kein gültiger Inventurlagerort (Inventur)');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Loc" := 'IRPT0004';

        CreateErrorCode('IRPT0005', 5, 'Kein gültiger Versandlagerort (Umlagerung)');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Tr. Se. Loc" := 'IRPT0005';

        CreateErrorCode('IRPT0006', 5, 'Kein gültiger Empfangslagerort (Umlagerung)');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Tr. Re. Loc" := 'IRPT0006';

        CreateErrorCode('IRPT0007', 5, 'Kein gültiges Umlagerungsdatum (Umlagerung)');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Tr. Date" := 'IRPT0007';

        CreateErrorCode('IRPT0008', 5, 'Kein gültige Zählmenge (Inventur)');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Qty" := 'IRPT0008';

        CreateErrorCode('IRPT0009', 5, 'Keine gültige Umlagerungsmenge (Umlagerung)');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Tr. Qty" := 'IRPT0009';
        //IN ORDERS Fehlercodes
        CreateErrorCode('IORD0001', 6, 'Datum nicht gültig.');
        BETFNEDIErrorCodesSetup."IN ORDERS Date Not Valid" := 'IORD0001';

        CreateErrorCode('IORD0002', 6, 'GLN nicht gültig.');
        BETFNEDIErrorCodesSetup."IN ORDERS GLN Not Valid" := 'IORD0002';

        CreateErrorCode('IORD0003', 6, 'Keine gültige Empfänger ID.');
        BETFNEDIErrorCodesSetup."IN ORDERS ID Receiver NotValid" := 'IORD0003';

        CreateErrorCode('IORD0004', 6, 'Keine gültige Absender ID.');
        BETFNEDIErrorCodesSetup."IN ORDERS ID Sender Not Valid" := 'IORD0004';

        BETFNEDIErrorCodesSetup.Modify();
    end;

    procedure CreateErrorCode(ErrorCode_P: Code[10]; MessageType_P: Integer; Description_P: Text)
    var
        EDIErrorCodes_LT: Record "BET FN EDI Error Codes";
    begin
        // !! EDIErrorCodes_LT.ChangeCompany('99998_Stammdatenmandant');

        EDIErrorCodes_LT.Init();
        EDIErrorCodes_LT."Error Code" := ErrorCode_P;
        EDIErrorCodes_LT."Message Type" := Enum::"BET FN EDI Error Msg. Type".FromInteger(MessageType_P);
        EDIErrorCodes_LT."Error Description" := CopyStr(Description_P, 1, MaxStrLen(EDIErrorCodes_LT."Error Description"));
        EDIErrorCodes_LT.Insert();
    end;
}