/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407875 "BET FN Posted Whse Rec Hd Ext" extends "Posted Whse. Receipt Header"
{
    // Fashion EDI,IC
    // 
    // BEDAV USC 20.03.15 - Feld 5232661 angelegt
    //                      Key Whse. Receipt No.,Created from IN DESADV,Send as RECADV,Vendor Shipment No. angelegt
    // BEDAV SF 09.03.16 new fields 5079298..5079309 Avise , new field 5079485
    // BEDAV FD 15.03.16 - new fields 5079310..5079311 Advice
    //                   - Field 5079298 Boats Name renamed to Transport Reference (Name of Ship, Flight No., etc.)
    //                   - Field 5079309 Tariff Number renamed to Customs Registration No.
    // Fashion CLI 06.04.16 Prüfung Lagermitarbeiter
    // BEDAV BL 27.05.2016 - neue Source Felder 5407700 - 5407701, alte EDI Felder 5079440 (Created From IN DESADV), 5079441 (IN DESADV No.), 5232661 (Send as RECADV) gelöscht
    //                     - Key 4 angepasst statt: Whse. Receipt No.,Created From IN DESADV,Send as RECADV,Vendor Shipment No. -> Whse. Receipt No.,Source Type,Vendor Shipment No.
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeErrorIfUserIsNotWhseEmployee_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Code-Isolierung: - FN-Events vom 21.03.19 durch Standard-Events aus zukünftigem Release ersetzt
    // beterna CLI 12.08.19 Merge BC140RTM auf BC140CU2
    // beterna KWE 27.08.2019 - "OnInsertOnBeforeTestfieldWhseReceiptNos_FN" angelegt
    //                        - OnInsert() in COD5407784 ausgelagert
    // beterna KWE 06.12.19 OnDelete um IsWhseRcptDeletionAllowed erweitert
    // beterna KWE 06.01.2020 - Event aus bc15cu2 übernommen

    // Alte FN-Keys:
    // key(Key4; "Whse. Receipt No.", "Source Type", "Vendor Shipment No.")
    // {
    // }
    // key(Key5; "Posting Date")
    // {
    // }

    fields
    {
        field(5079291; "BET FN Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            Description = 'FN';
            TableRelation = Vendor;
        }
        field(5079292; "BET FN Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("BET FN Vendor No")));
            Caption = 'Name';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079293; "BET FN Shipping Agent Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            Description = 'FN';
            TableRelation = Vendor;
        }
        field(5079294; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN';
            TableRelation = Currency;
        }
        field(5079296; "BET FN Vendor Invoice No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Invoice No.';
            Description = 'FN, beterna USC 13.03.2018 Code20 => Code35';
        }
        field(5079298; "BET FN Transport Reference"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Reference';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079299; "BET FN Estimated Time Of Dep"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Est. Time of Departure ETD';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079300; "BET FN Port Of Departure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Port of Departure';
            Description = 'FN BEDAV SF 09.03.16 Advice';
            TableRelation = "Entry/Exit Point";
        }
        field(5079301; "BET FN Port Of Arrival"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Port of Arrival';
            Description = 'FN BEDAV SF 09.03.16 Advice';
            TableRelation = "Entry/Exit Point";
        }
        field(5079302; "BET FN Estimated Time Of Arriv"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Time of Arrival ETA';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079303; "BET FN Bill Of Freight No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill of Lading No.';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079304; "BET FN Container No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Information Container No.';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079305; "BET FN No Of Boxes"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'No. of Boxes';
            DecimalPlaces = 0 : 2;
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079306; "BET FN Type Of Shipment"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type of shipment';
            Description = 'FN BEDAV SF 09.03.16 Advice';
            OptionCaption = ' ,Package,Palette';
            OptionMembers = " ",Package,Palette;
        }
        field(5079307; "BET FN Unit Volume"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Volume (m³)';
            DecimalPlaces = 0 : 5;
            Description = 'FN BEDAV SF 09.03.16 Advice';
            MinValue = 0;
        }
        field(5079308; "BET FN Weight"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Weight (kg)';
            DecimalPlaces = 0 : 5;
            Description = 'FN BEDAV SF 09.03.16 Advice';
            MinValue = 0;
        }
        field(5079309; "BET FN Customers Regn No"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Customs Registration No.';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079310; "BET FN Container Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Containertyp';
            Description = 'FN BEDAV FD 15.03.16 Advice';
            OptionCaption = ' ,20ft Container,40ft Container,40ft High Cube,LCL';
            OptionMembers = " ","20ft Container","40ft Container","40ft High Cube",LCL;
        }
        field(5079311; "BET FN Transport Method"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Method';
            Description = 'FN BEDAV FD 15.03.16 Advice';
            TableRelation = "Transport Method";
        }
        field(5079312; "BET FN Destination Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Type';
            Description = 'FN BEDAV FD 15.03.16 Advice';
            OptionCaption = ' ,Customer,Vendor,Location';
            OptionMembers = " ",Customer,Vendor,Location;
        }
        field(5079313; "BET FN Destination No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination No.';
            Description = 'FN BEDAV FD 15.03.16 Advice';
            TableRelation = IF ("BET FN Destination Type" = CONST(Customer)) Customer."No."
            ELSE
            IF ("BET FN Destination Type" = CONST(Vendor)) Vendor."No."
            ELSE
            IF ("BET FN Destination Type" = CONST(Location)) Location.Code;
        }
        field(5079314; "BET FN Destination Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Name';
            Description = 'FN BEDAV FD 15.03.16 Advice';
            Editable = false;
        }
        field(5079315; "BET FN Transport Method Desc"; Text[100])
        {

            CalcFormula = Lookup("Transport Method".Description WHERE(Code = FIELD("BET FN Transport Method")));
            Caption = 'Transport Method Description';
            Description = 'FN BEDAV LT 16.03.16 Advice';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079442; "BET FN Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Posted Whse. Receipt Line".Quantity WHERE("No." = FIELD("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079443; "BET FN Total Amount"; Decimal)
        {

            CalcFormula = Sum("Posted Whse. Receipt Line"."BET FN Amount" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079444; "BET FN Total Amount LCY"; Decimal)
        {

            CalcFormula = Sum("Posted Whse. Receipt Line"."BET FN Amount LCY" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount (LCY)';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079448; "BET FN Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';
            Description = 'FN';
        }
        field(5079449; "BET FN Create Advice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Advice';
            Description = 'FN';
        }
        field(5079450; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN';
            Editable = false;
        }
        field(5079480; "BET FN Advice Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created';
            Description = 'FN';
        }
        field(5079481; "BET FN Advice Created From"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created from';
            Description = 'FN';
            TableRelation = User;
        }
        field(5079482; "BET FN Advice Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created Date';
            Description = 'FN';
        }
        field(5079483; "BET FN Advice Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created Time';
            Description = 'FN';
        }
        field(5079484; "BET FN Advice No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice No.';
            Description = 'FN';
            TableRelation = "BET FN Advice Header"."No." WHERE("No." = FIELD("BET FN Advice No"));
        }
        field(5079485; "BET FN Canceled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
            Description = 'FN BEDAV SF 15.12.15';
            Editable = false;
        }
        field(5232600; "BET FN Crtd Frm ICInbx Transac"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from IC Inbox Trans.';
            Description = 'FN IC';
        }
        field(5232601; "BET FN Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5407700; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN BL 27.05.2016';
        }
        field(5407701; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN BL 27.05.2016';
        }
    }

    trigger OnBeforeDelete()
    var
        PostWhseDelete: Codeunit "BET FN Post Whse Delete";
    begin
        PostWhseDelete.IsWhseRcptDeletionAllowed("Posting Date");
    end;
}
