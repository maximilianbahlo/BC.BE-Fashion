/// <summary>
/// [advice]
/// Modules: 
/// </summary>
table 5079418 "BET FN Advice Header"
{
    // BEDAV LT 14.08.15 Field 48
    // BEDAV FD 17.12.15 DropDown Fieldgroup
    // BEDAV FD 15.03.16 - Ergänzung Importdaten um Containertyp, Transportart und Transportreferenz (Schiffsname, Flugnummer, etc.)
    //                   - Neuer Schlüssel "Posted Whse. Receipt No." für Avisanlage
    // BEDAV DP 17.03.16 - Captions angepasst
    // BEDAV DP 01.04.16 - altes Whse. Request löschen bei neuem Ziellagerort
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 2 No. Series, Feld 71 Shipping No. Series

    Caption = 'Advice Header';
    DrillDownPageID = "BET FN Advice List";
    LookupPageID = "BET FN Advice List";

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
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));

            trigger OnValidate()
            begin
                CheckIfLinesExists();
            end;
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

            trigger OnValidate()
            var
                AdviceLine_LT: Record "BET FN Advice Line";
            begin
                AdviceLine_LT.Reset();
                AdviceLine_LT.SetRange("Document No.", "No.");
                AdviceLine_LT.ModifyAll("Expected Receipt Date", "Expected Receipt Date");
            end;
        }
        field(11; "Buy-from Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;

            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
            begin
                CheckIfLinesExists();

                if "Buy-from Vendor No." <> '' then begin
                    Vendor_LT.Get("Buy-from Vendor No.");
                    "Buy-from Vendor Name" := Vendor_LT.Name;
                end else begin
                    "Buy-from Vendor Name" := '';
                end;
            end;
        }
        field(12; "Buy-from Vendor Name"; Text[100])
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
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));

            trigger OnValidate()
            var
                AdviceLine_LT: Record "BET FN Advice Line";
                AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
                CannotBeLbl: Label 'cannot be %1', Comment = '%1';
            begin
                TestField("Transf. posted to targ. loc.", false);
                if ("Location Code" = "Target Location Code") and "Automatically created" then
                    FieldError("Target Location Code", StrSubstNo(CannotBeLbl, "Target Location Code"));

                // BEDAV DP 01.04.16..
                Clear(AdviceMgt_LC);
                if "Target Location Code" <> xRec."Target Location Code" then
                    AdviceMgt_LC.DeleteWhseRequest(xRec);
                // ..BEDAV DP 01.04.16

                //BEDAV SF 09.03.16...
                AdviceLine_LT.Reset();
                AdviceLine_LT.SetRange("Document No.", "No.");
                AdviceLine_LT.ModifyAll("Target Location Code", "Target Location Code");

                Clear(AdviceMgt_LC);
                AdviceMgt_LC.CreateWhseRequest(Rec, false);
                //...BEDAV SF 09.03.16
            end;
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

            CalcFormula = Lookup("Salesperson/Purchaser".Name WHERE(Code = FIELD("Purchaser Code")));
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

            trigger OnValidate()
            begin
                CheckIfLinesExists();
            end;
        }
        field(48; Quantity; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Advice Line".Quantity WHERE("Document No." = FIELD("No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(49; "First Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'First Order No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(50; "Qty. Outstanding"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Advice Line"."Outstanding Quantity" WHERE("Document No." = FIELD("No.")));
            Caption = 'Qty. Outstanding';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Order Type (variable)"; Code[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Purchase));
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
            CalcFormula = Sum("BET FN Advice Line"."Quantity Received Total" WHERE("Document No." = FIELD("No.")));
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

            CalcFormula = Lookup("Transport Method".Description WHERE(Code = FIELD("Transport Method")));
            Caption = 'Transport Method Description';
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
        key(Key2; "Vendor Shipment No.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Posted Whs. Receipt No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "Vendor Shipment No.", "Expected Receipt Date", "Target Location Code")
        {
        }
    }

    trigger OnDelete()
    var
        AdviceLine_LT: Record "BET FN Advice Line";
    begin
        if CurrFieldNo = 0 then
            TestField("Automatically created", false);


        AdviceLine_LT.Reset();
        AdviceLine_LT.SetRange("Document No.", "No.");
        AdviceLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        "Creation Date" := WorkDate();
        "Created by User" := UserId();

        if "No." = '' then begin
            FashionSetup_LT.Get();
            FashionSetup_LT.TestField(Advices);
            NoSeriesMgt_LC.InitSeries(FashionSetup_LT.Advices, xRec."No. Series", "Creation Date", "No.", "No. Series");
        end;
    end;

    [Scope('OnPrem')]
    procedure AssistEdit(OldQualityControlHeader_PT: Record "BET FN Advice Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField(Advices);
        if NoSeriesMgt_LC.SelectSeries(FashionSetup_LT.Advices,
           OldQualityControlHeader_PT."No. Series", "No. Series")
        then begin
            NoSeriesMgt_LC.SetSeries("No.");
            exit(true);
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckIfLinesExists()
    var
        AdviseLine_LT: Record "BET FN Advice Line";
        ChangeNotAllowedErr: Label 'Change not allowed becaus advise lines exists.';
    begin
        AdviseLine_LT.Reset();
        AdviseLine_LT.SetRange("Document No.", "No.");
        if not AdviseLine_LT.IsEmpty() then
            Error(ChangeNotAllowedErr);
    end;
}

