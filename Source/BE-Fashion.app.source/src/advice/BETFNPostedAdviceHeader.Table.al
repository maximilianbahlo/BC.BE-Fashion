/// <summary>
/// [advice]
/// Modules: 
/// </summary>
table 5079419 "BET FN Posted Advice Header"
{
    // BEDAV LT 14.08.15 Field 48 u. 61710
    // BEDAV FD 15.03.16 Ergänzung Importdaten um Containertyp, Transportart und Transportreferenz (Schiffsname, Flugnummer, etc.)
    // BEDAV DP 17.03.16 - Captions angepasst
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 2 No. Series, Feld 71 Shipping No. Series

    Caption = 'Posted Advice Header';
    DrillDownPageID = "BET FN Posted Advice List";
    LookupPageID = "BET FN Posted Advice List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
        }
        field(2; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            Editable = false;
        }
        field(4; "Created by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by User';
            Editable = false;
        }
        field(5; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(6; "Vendor Shipment No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Shipment No.';
        }
        field(9; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(10; "Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';
        }
        field(11; "Buy-from Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
        }
        field(12; "Buy-from Vendor Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor Name';
        }
        field(13; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Created,Received';
            OptionMembers = Created,Received;
        }
        field(14; "Target Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(15; "Automatically created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Automatically created';
        }
        field(16; "Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(17; "Purchaser Name"; Text[100])
        {

            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("Purchaser Code")));
            Caption = 'Purchaser Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Transf. posted to targ. loc."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transf. posted to targ. loc.';
        }
        field(26; "Vendor Invoice No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Invoice No.';
            Description = 'beterna USC 13.03.2018 Code20 => Code35';
        }
        field(35; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(49; "First Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'First Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }
        field(51; "Order Type (variable)"; Code[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(52; "Transport Reference"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Reference';
        }
        field(53; "Est. Time of Departure ETD"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Est. Time of Departure ETD';
        }
        field(54; "Port of Departure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Port of Departure';
            TableRelation = "Entry/Exit Point";
        }
        field(55; "Port of Arrival"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Port of Arrival';
            TableRelation = "Entry/Exit Point";
        }
        field(56; "Estimated Time of Arrival ETA"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Time of Arrival ETA';
        }
        field(57; "Bill of Lading No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill of Lading No.';
        }
        field(58; "Container No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Information Container No.';
        }
        field(59; "No. of Boxes"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'No. of Boxes';
            DecimalPlaces = 0 : 2;
        }
        field(60; "Type of shipment"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type of shipment';
            OptionCaption = ' ,Package,Palette';
            OptionMembers = " ",Package,Palette;
        }
        field(61; "Unit Volume"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Volume (m³)';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(62; Weight; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Weight (kg)';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(63; "Customs Registration No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Customs Registration No.';
        }
        field(64; "Whse. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
            Editable = false;
        }
        field(65; "Posted Whs. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Receipt No.';
            TableRelation = "Posted Whse. Receipt Header";
        }
        field(66; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Storniert';
        }
        field(67; "Cancel Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Stornodatum';
        }
        field(68; "Canceled by"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Storniert von';
        }
        field(69; "Shipping No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping No.';
        }
        field(70; Finished; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished';
        }
        field(71; "Shipping No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(72; "Quantity Received"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Posted Advice Line"."Quantity Received" where("Document No." = field("No.")));
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(73; "Container Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Container Type';
            OptionCaption = ' ,20ft Container,40ft Container,40ft High Cube,LCL';
            OptionMembers = " ","20ft Container","40ft Container","40ft High Cube",LCL;
        }
        field(74; "Transport Method"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Method';
            TableRelation = "Transport Method";
        }
        field(75; "Transport Method Desc."; Text[100])
        {

            CalcFormula = lookup("Transport Method".Description where(Code = field("Transport Method")));
            Caption = 'Transport Method Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "Finished from User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Finished from User';
        }
        field(201; "Finished at Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished at Date';
        }
        field(202; "Finished at Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished at Time';
        }
        field(204; "Source Advice No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Advice No.';
        }
        field(205; "Missing Qty. in Adv.Finished"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Posted Advice Line"."Missing Qty. in Adv.Finished" where("Document No." = field("No.")));
            Caption = 'Missing Qty. in Advice Finished';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PostedAdviceLine_LT: Record "BET FN Posted Advice Line";
    begin
        PostedAdviceLine_LT.Reset();
        PostedAdviceLine_LT.SetRange("Document No.", "No.");
        PostedAdviceLine_LT.DeleteAll();
    end;
}

