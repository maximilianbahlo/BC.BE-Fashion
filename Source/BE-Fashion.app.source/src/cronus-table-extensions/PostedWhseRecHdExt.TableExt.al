/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407875 "Posted Whse. Rec. Hd. Ext" extends "Posted Whse. Receipt Header"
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
        field(5079291; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            Description = 'FN';
            TableRelation = Vendor;
        }
        field(5079292; Name; Text[100])
        {

            CalcFormula = Lookup (Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Name';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079293; "Shipping Agent Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            Description = 'FN';
            TableRelation = Vendor;
        }
        field(5079294; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN';
            TableRelation = Currency;
        }
        field(5079296; "Vendor Invoice No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Invoice No.';
            Description = 'FN, beterna USC 13.03.2018 Code20 => Code35';
        }
        field(5079298; "Transport Reference"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Reference';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079299; "Est. Time of Departure ETD"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Est. Time of Departure ETD';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079300; "Port of Departure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Port of Departure';
            Description = 'FN BEDAV SF 09.03.16 Advice';
            TableRelation = "Entry/Exit Point";
        }
        field(5079301; "Port of Arrival"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Port of Arrival';
            Description = 'FN BEDAV SF 09.03.16 Advice';
            TableRelation = "Entry/Exit Point";
        }
        field(5079302; "Estimated Time of Arrival ETA"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Time of Arrival ETA';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079303; "Bill of Lading No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill of Lading No.';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079304; "Container No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Information Container No.';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079305; "No. of Boxes"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'No. of Boxes';
            DecimalPlaces = 0 : 2;
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079306; "Type of shipment"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type of shipment';
            Description = 'FN BEDAV SF 09.03.16 Advice';
            OptionCaption = ' ,Package,Palette';
            OptionMembers = " ",Package,Palette;
        }
        field(5079307; "Unit Volume"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Volume (m³)';
            DecimalPlaces = 0 : 5;
            Description = 'FN BEDAV SF 09.03.16 Advice';
            MinValue = 0;
        }
        field(5079308; Weight; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Weight (kg)';
            DecimalPlaces = 0 : 5;
            Description = 'FN BEDAV SF 09.03.16 Advice';
            MinValue = 0;
        }
        field(5079309; "Customs Registration No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Customs Registration No.';
            Description = 'FN BEDAV SF 09.03.16 Advice';
        }
        field(5079310; "Container Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Containertyp';
            Description = 'FN BEDAV FD 15.03.16 Advice';
            OptionCaption = ' ,20ft Container,40ft Container,40ft High Cube,LCL';
            OptionMembers = " ","20ft Container","40ft Container","40ft High Cube",LCL;
        }
        field(5079311; "Transport Method"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Method';
            Description = 'FN BEDAV FD 15.03.16 Advice';
            TableRelation = "Transport Method";
        }
        field(5079312; "Destination Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Type';
            Description = 'FN BEDAV FD 15.03.16 Advice';
            OptionCaption = ' ,Customer,Vendor,Location';
            OptionMembers = " ",Customer,Vendor,Location;
        }
        field(5079313; "Destination No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination No.';
            Description = 'FN BEDAV FD 15.03.16 Advice';
            TableRelation = IF ("Destination Type" = CONST(Customer)) Customer."No."
            ELSE
            IF ("Destination Type" = CONST(Vendor)) Vendor."No."
            ELSE
            IF ("Destination Type" = CONST(Location)) Location.Code;
        }
        field(5079314; "Destination Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Name';
            Description = 'FN BEDAV FD 15.03.16 Advice';
            Editable = false;
        }
        field(5079315; "Transport Method Desc."; Text[100])
        {

            CalcFormula = Lookup ("Transport Method".Description WHERE(Code = FIELD("Transport Method")));
            Caption = 'Transport Method Description';
            Description = 'FN BEDAV LT 16.03.16 Advice';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079442; "Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Posted Whse. Receipt Line".Quantity WHERE("No." = FIELD("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079443; "Total Amount"; Decimal)
        {

            CalcFormula = Sum ("Posted Whse. Receipt Line".Amount WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079444; "Total Amount (LCY)"; Decimal)
        {

            CalcFormula = Sum ("Posted Whse. Receipt Line"."Amount (LCY)" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount (LCY)';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079448; "Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';
            Description = 'FN';
        }
        field(5079449; "Create Advice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Advice';
            Description = 'FN';
        }
        field(5079450; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN';
            Editable = false;
        }
        field(5079480; "Advice Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created';
            Description = 'FN';
        }
        field(5079481; "Advice Created from"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created from';
            Description = 'FN';
            TableRelation = User;
        }
        field(5079482; "Advice Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created Date';
            Description = 'FN';
        }
        field(5079483; "Advice Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created Time';
            Description = 'FN';
        }
        field(5079484; "Advice No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice No.';
            Description = 'FN';
            TableRelation = "Advice Header"."No." WHERE("No." = FIELD("Advice No."));
        }
        field(5079485; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
            Description = 'FN BEDAV SF 15.12.15';
            Editable = false;
        }
        field(5232600; "Created from IC Inbox Trans."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from IC Inbox Trans.';
            Description = 'FN IC';
        }
        field(5232601; "Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5407700; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN BL 27.05.2016';
        }
        field(5407701; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN BL 27.05.2016';
        }
    }

    trigger OnBeforeDelete()
    var
        PostWhseDelete: Codeunit "PostWhse-Delete";
    begin
        PostWhseDelete.IsWhseRcptDeletionAllowed("Posting Date");
    end;
}
