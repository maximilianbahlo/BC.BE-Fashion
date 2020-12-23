/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407560 "BET FN WS Document Header"
{
    // [be-commerce]
    // BEDAV SF 16.02.16 new fields 1428, 428
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'Webshop Document Header';
    DataCaptionFields = "No.";
    DrillDownPageID = "BET FN WS Documents";
    LookupPageID = "BET FN WS Documents";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
            Editable = false;

            trigger OnValidate()
            begin
                TestField("Has Error", true);
            end;
        }
        field(5; "Error Text"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
            Editable = false;
        }
        field(6; "Document created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document created';
            Editable = false;
        }
        field(7; "Document Type"; Enum "BET FN WS Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
        }
        field(8; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(9; "Document Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Creation Date';
            Editable = false;
        }
        field(10; "Import Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Date';
            Editable = false;
        }
        field(13; "File Name"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
            Editable = false;
        }
        field(14; "Document Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Creation Time';
            Editable = false;
        }
        field(15; "Import Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Time';
            Editable = false;
        }
        field(16; "Event No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
            Editable = false;
            TableRelation = "BET FN WS Event Journal"."Event No.";
        }
        field(17; Warning; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Warning';
            Editable = false;
        }
        field(18; "Order Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Change';
            Editable = false;
        }
        field(22; Skip; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Skip';
        }
        field(23; "Ignore Availability"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore Availability';

            trigger OnValidate()
            begin
                if "Ignore Availability" then begin
                    "Ignore Availability at" := WorkDate();
                    "Ignore Availability from" := UserId();
                end else begin
                    "Ignore Availability at" := 0D;
                    "Ignore Availability from" := '';

                end;
            end;
        }
        field(24; "Ignore Availability at"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore Availability at';
        }
        field(25; "Ignore Availability from"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore Availability durch';
        }
        field(26; "Error Notification sent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Notification sent';
        }
        field(101; "Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
            TableRelation = Customer;
        }
        field(102; "Contact No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
            TableRelation = Contact."No.";
        }
        field(103; "Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region".Code;
        }
        field(104; "Gift Wrapped"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Gift Wrapped';
        }
        field(201; "Bill to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill to Customer No.';
            TableRelation = Customer;
        }
        field(202; "Bill to Contact No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill to Contact No.';
            TableRelation = Contact."No.";
        }
        field(203; "Bill Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill Country/Region Code';
            TableRelation = "Country/Region".Code;
        }
        field(301; "Ship-to Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region".Code;
        }
        field(302; "Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            Editable = false;
        }
        field(401; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel";
        }
        field(402; "Order Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type';
        }
        field(403; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(404; "Sub Total"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Zwischensumme';
        }
        field(405; "VAT Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Amount';
        }
        field(407; "Shipping Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Cost';
        }
        field(408; "Total Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Amount';
        }
        field(409; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency.Code;
        }
        field(410; "Shipping Method ID"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Method ID';
        }
        field(411; "Payment Method ID"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Method ID';
        }
        field(412; "Language Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Language Code';
            TableRelation = Language;
        }
        field(413; "Customs Duty"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Duty';
        }
        field(414; "VAT Registration No."; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Registration No.';
        }
        field(415; "Order Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Time';
        }
        field(416; "Lines Total"; Decimal)
        {

            CalcFormula = Sum("BET FN WS Document Line"."Total Line Amount" WHERE("Document No." = FIELD("No.")));
            Caption = 'Lines Total';
            Editable = false;
            FieldClass = FlowField;
        }
        field(417; "Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(418; "Shipping Agent Service Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
        field(419; "Payment Method Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Method Code';
            TableRelation = "Payment Method";
        }
        field(420; "Vouchers Total"; Decimal)
        {

            CalcFormula = Sum("BET FN WS Document Line"."Total Line Amount" WHERE("Document No." = FIELD("No."),
                                                                                 "Line Type" = CONST(5)));
            Caption = 'Vouchers Total';
            Editable = false;
            FieldClass = FlowField;
        }
        field(421; "Release Prepayment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Release Prepayment';
        }
        field(422; "Consider pickup by customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Consider pickup by customer';
        }
        field(423; "Only Ressource/Accounts"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only Ressources/Accounts';
        }
        field(424; "Test Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Test Order';
        }
        field(425; "registered Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'registrierter Kunde';
        }
        field(426; "Lines Total to pay"; Decimal)
        {

            CalcFormula = Sum("BET FN WS Document Line"."Total Line Amount" WHERE("Document No." = FIELD("No."),
                                                                                 "Line Type" = FILTER(<> 5)));
            Caption = 'Lines Total to pay';
            Editable = false;
            FieldClass = FlowField;
        }
        field(427; "Payment Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Cost';
        }
        field(428; "Warhouse Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Warhouse Shipment Date';
            Description = 'BEDAV SF 16.02.16';
        }
        field(1101; customerNo; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(1102; contactNo; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(1103; salutation; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1104; title; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1105; name; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1106; name2; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1107; street; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1108; housenumber; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1109; addressSecondLine; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1110; zip; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(1111; city; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1112; iso_country; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1113; state; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1114; email; Text[80])
        {
            DataClassification = CustomerContent;
        }
        field(1115; phone; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1201; "customerNo (Billing)"; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(1202; "contactNo (Billing)"; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(1203; "salutation (Billing)"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1204; "title (Billing)"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1205; "name (Billing)"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1206; "name2 (Billing)"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1207; "street (Billing)"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1208; "housenumber (Billing)"; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1209; "addressSecondLine (Billing)"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1210; "zip (Billing)"; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(1211; "city (Billing)"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1212; "iso_country (Billing)"; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1213; "state (Billing)"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1214; "email (Billing)"; Text[80])
        {
            DataClassification = CustomerContent;
        }
        field(1215; "phone (Billing)"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1301; "salutation (Shipping)"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1302; "title (Shipping)"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1303; "name (Shipping)"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1304; "name2 (Shipping)"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1305; "street (Shipping)"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1306; "housenumber (Shipping)"; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1307; "addressSecondLine (Shipping)"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1308; "zip (Shipping)"; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(1309; "city (Shipping)"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1310; "iso_country (Shipping)"; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1311; "state (Shipping)"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1312; "phone (Shipping)"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1401; webshopChannel; Text[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "BET FN WS Channel".Code;
        }
        field(1402; testOrder; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1403; registeredCustomer; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1404; subclient; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1405; customerIP; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1406; orderId; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1407; orderType; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1408; orderDate; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1409; adChannel; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1410; adMedia; Text[80])
        {
            DataClassification = CustomerContent;
        }
        field(1411; subtotal; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1412; tax; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1414; shippingCosts; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1415; totalAmount; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1416; currency; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1417; customerComment; Text[80])
        {
            DataClassification = CustomerContent;
        }
        field(1418; shippingMethodId; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1420; paymentMethodId; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1421; language; Text[3])
        {
            DataClassification = CustomerContent;
        }
        field(1422; transactionId; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1423; customsDuty; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1424; ustIdNo; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1425; giftWrapped; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1426; paymentCosts; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1428; warhouseShipmentDate; Text[20])
        {
            DataClassification = CustomerContent;
            Description = 'BEDAV bf SF 16.02.16';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Document created", "Has Error")
        {
        }
        key(Key3; "Document No.", "Document Type", "Document created")
        {
        }
        key(Key4; "Event No.")
        {
        }
        key(Key5; orderId)
        {
        }
        key(Key6; "Has Error", "Error Notification sent", Skip, "Webshop Channel Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
    begin
        WebshopDocumentLine_LT.Reset();
        WebshopDocumentLine_LT.SetRange("Document No.", "No.");
        WebshopDocumentLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        WebshopSetup_LT: Record "BET FN WS Setup";
        WebshopDocumentHeader_LT: Record "BET FN WS Document Header";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            WebshopSetup_LT.Get();
            WebshopSetup_LT.TestField("Webshop Document Nos.");
            NoSeriesMgt_LC.InitSeries(WebshopSetup_LT."Webshop Document Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;

        WebshopDocumentHeader_LT.Reset();
        WebshopDocumentHeader_LT.LockTable();
        WebshopDocumentHeader_LT.SetCurrentKey(orderId);
        WebshopDocumentHeader_LT.SetRange(webshopChannel, webshopChannel);
        WebshopDocumentHeader_LT.SetRange(orderId, orderId);
        WebshopDocumentHeader_LT.SetRange(orderType, orderType);
        WebshopDocumentHeader_LT.SetRange(Skip, false);
        if not WebshopDocumentHeader_LT.IsEmpty() then begin
            WebshopDocumentHeader_LT.FindSet(true, false);
            WebshopDocumentHeader_LT.Skip := true;
            WebshopDocumentHeader_LT.Modify();
        end;
    end;
}

