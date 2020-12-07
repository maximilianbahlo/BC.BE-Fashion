/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232703 "BET FN Transfer Header Ext" extends "Transfer Header"
{
    // Fashion Keys:
    // key(Key2; "Transfer-from Code", "Transfer-to Code")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key3; "From Replenishment Doc.-No.", "Transfer-from Code", "Transfer-to Code", Status)
    // {
    //     MaintainSIFTIndex = false;
    // }

    // Fashion Keys:  Transfer-from Code,Transfer-to Code
    //                From Replenishment Doc.-No.,Transfer-from Code,Transfer-to Code,Status  => Nachsortierung
    // 
    // Fashion BC (neue Felder 5407541..5407543)
    // Fashion NOS (Feld 5079250 umbenannt)
    // Fashion WHS
    // 
    // BEDAV USC 14.11.14 nur bei stellplatzgeführten Lagerorten muss keine Prüfung auf "Transfer-from Location" <> "Transfer-to Location" erfolgen
    // BEDAV SF 20.03.15 new fkt GetLastScannInformation
    // BEDAV CZ 22.04.15 Geschäftsbuchungsgruppe aus Fashion Setup
    // BEDAV SF 27.04.15 new fkt GetCompletlyInventory, GetAvailableQuantityWithItemFilter,InsertTransferLineFromItemNo2
    // BEDAV SF 28.04.15 Anp. 27.04.15
    // BEDAV TK 02.09.2015 Ticket 254
    // BEDAV USC 27.10.15 Anpassung an neues Farbdatenmodell
    // FN BEDAV TJ 08.02.17 new field 5232668
    // 
    // BE.Terna FN FL 20.03.17 Feld 5232650 gelöscht und zugehörige Fkt. / Programmierungen auf FN Standard Feld 5407541f verschoben
    // beterna DAN 28.09.17 #1011 Anpassung Identnummern in GetLastScanInformation_FN
    // BEterna TK #1143 28.05.18 BEGIN END ergänzt
    // beterna CLI 12.11.2018 #1238 Filter auf Typ Lagerbestand in Fkt. GetCompletlyInventory_FN ergänzt
    // beterna CLI 24.07.2019 Neues Feld 5407544 Post as Sales.
    // beterna CLI 02.08.19 Code-Isolierung: Funktionsaufrufe angepasst
    // beterna CLI 02.08.19 Code-Isolierung: - FN-Funktionen in COD5079405 "Transfer Header Functions" ausgelagert:
    //                                                   - GetLastScannInformation_FN
    //                                                   - GetCompletlyInventory_FN
    //                                                   - GetAvailableQuantityWithItemFilter_FN
    //                                                   - InsertTransferLineFromItemNo2_FN
    //                                       - FN-Funktion "PrintRecords_FN" aufgrund Nichtverwendung gelöscht
    // beterna KWE 19.08.2019 - "UpdateTransLines" FN-Code in COD5079405 ausgelagert
    // beterna KWE 06.09.2019 - "DeleteOneTransferOrder" FN-Code entfernt
    // beterna KWE 28.01.2020 - "OnBeforeShouldDeleteOneTransferOrder" angelegt

    fields
    {
        field(5079250; "BET FN From Rplnsht Doc No"; Code[20])
        {

            Caption = 'From Replenishment Doc.-No.';
            DataClassification = CustomerContent;
            Description = 'FN NOS';
            Editable = false;
        }
        field(5232651; "BET FN Creation From User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From User';
            Description = 'FN WHS';
        }
        field(5232652; "BET FN Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            Description = 'FN WHS';
        }
        field(5232653; "BET FN Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
            Description = 'FN WHS';
        }
        field(5232654; "BET FN Picking Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Picking Status';
            Description = 'FN WHS';
            OptionCaption = 'Ready,In Transit,Binned';
            OptionMembers = Ready,"In Transit",Binned;
        }
        field(5232655; "BET FN Completed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Completed';
            Description = 'FN WHS';
        }
        field(5232656; "BET FN No FN Whse Post Code 80"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'DontPostFashWhsePostingInC80';
            Description = 'FN WHS, NUR INTERN temp. füllen, analog Ship, Invoice Felder';
        }
        field(5232657; "BET FN Shipping No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping No.';
            Description = 'FN WHS';
        }
        field(5232658; "BET FN Receiving No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving No.';
            Description = 'FN WHS';
        }
        field(5232659; "BET FN Quantity Received"; Decimal)
        {

            CalcFormula = Sum("Transfer Line"."Quantity Received" WHERE("Document No." = FIELD("No."),
                                                                         "Derived From Line No." = CONST(0)));
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232660; "BET FN Outstanding Quantity"; Decimal)
        {

            CalcFormula = Sum("Transfer Line"."Outstanding Quantity" WHERE("Document No." = FIELD("No."),
                                                                            "Derived From Line No." = CONST(0)));
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232661; "BET FN Quantity Shipped"; Decimal)
        {

            CalcFormula = Sum("Transfer Line"."Quantity Shipped" WHERE("Document No." = FIELD("No."),
                                                                        "Derived From Line No." = CONST(0)));
            Caption = 'Quantity Shipped';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232662; "BET FN Quantity"; Decimal)
        {

            CalcFormula = Sum("Transfer Line".Quantity WHERE("Document No." = FIELD("No."),
                                                              "Derived From Line No." = CONST(0)));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
            MinValue = 0;
        }
        field(5232663; "BET FN Transfer From Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Zone Code';
            Description = 'FN WHS,wird durch Freigabe gefüllt';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Transfer-from Code"));
        }
        field(5232664; "BET FN Transfer To Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-to Zone Code';
            Description = 'FN WHS,wird durch Freigabe gefüllt';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Transfer-to Code"));
        }
        field(5232665; "BET FN Sequence Scan Form"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sequence Scan-Form';
            Description = 'FN WHS';
        }
        field(5232666; "BET FN Ignore Transfer Frm Bin"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore Transfer From Bin';
            Description = 'FN WHS';
        }
        field(5232667; "BET FN General Bus Post Gr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
            Description = 'FN BEDAV CZ 22.04.15';

            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
                UpdateTransLines(Rec, FieldNo("BET FN General Bus Post Gr"));
            end;
        }
        field(5232668; "BET FN Return Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Reason Code';
            Description = 'FN BEDAV 08.02.17';
            TableRelation = "Return Reason";
        }
        field(5407541; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN BE.Commerce,NOS';
            Editable = false;
        }
        field(5407542; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN BE.Commerce,NOS';
            Editable = false;
        }
        field(5407543; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN BE.Commerce';
            Editable = false;
        }
        field(5407544; "BET FN Post As Sales"; Boolean)
        {

            Caption = 'Buchen als VK';
            DataClassification = CustomerContent;
            Description = 'beterna CLI 24.07.19';
        }
    }
}
