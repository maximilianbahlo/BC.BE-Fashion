tableextension 5232566 "Purch. Rcpt. Header Ext" extends "Purch. Rcpt. Header"
{
    // Fashion EDI,IC,KBS,NOS,OV
    // 
    // BEDAV USC 30.07.14 - neue Felder 5079490..5079492
    // BEDAV USC 18.11.14 - Feld "Quantity in Invoice" CalcFormula korrigiert
    // BEDAV SF 22.02.16 - new fields 5079202..5079203
    // BEDAV CZ 24.05.16 - EDI Felder 5079440..5079445 entfernt
    // BEDAV USC 29.12.16 - Feld "Vendor Invoice No." Code20=>Code35 (#798)
    // FN beterna FD 09.03.17  - #867 Agentur-/Werkverwaltung
    //                         - Neue Felder 5407710..5407720
    // FN beterna FD 23.05.17  - Felder aus Agentur-/Werkverwaltung ausgelagert und hier auf FlowField umgestellt
    // beterna MTH 25.07.18 KBS Feld 5407832"Comp. Prov. Document No."
    // beterna TK 13.06.19 #970 Discount % Felder auf 1:2 und Gesamtrabatt % auf 1:5 geändert
    // beterna CLI 09.07.2019 #1310 Felder 5079493..5079495 eingefügt
    // beterna KWE 10.12.2019 - OnDelete um IsDocumentDeletionAllowed erweitert

    fields
    {
        field(5079202; "Amount (LCY)"; Decimal)
        {

            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum ("Purch. Rcpt. Line"."Amount (LCY)" WHERE("Document No." = FIELD("No.")));
            Caption = 'Amount (LCY)';
            Description = 'FN BEDAV SF 22.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079203; Amount; Decimal)
        {

            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum ("Purch. Rcpt. Line".Amount WHERE("Document No." = FIELD("No.")));
            Caption = 'Amount';
            Description = 'FN BEDAV SF 22.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079228; "Vendor Invoice No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Invoice No.';
            Description = 'FN BEDAV USC 29.12.16 Code20=>Code35';
        }
        field(5079229; "Whse. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
            Description = 'FN';
        }
        field(5079231; "Direct Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Order';
            Description = 'FN';
        }
        field(5079232; "Attached to Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Order';
            Description = 'FN';
            Editable = false;
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079255; "Supplier Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Supplier Condition';
            Description = 'FN';
            TableRelation = "Supplier Condition".Code WHERE("Source No." = FIELD("Buy-from Vendor No."),
                                                             Type = CONST(Vendor));
        }
        field(5079256; "Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            Description = 'FN';
            TableRelation = Season;
        }
        field(5079257; "Discount Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Type';
            Description = 'FN';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";
        }
        field(5079258; "1. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '1. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079259; "2. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079260; "3. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079261; "4. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '4. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079262; "5. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '5. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079263; "Total Disount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Disount %';
            DecimalPlaces = 1 : 5;
            Description = 'FN';
        }
        field(5079264; "Valuta Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Days';
            Description = 'FN';
        }
        field(5079265; "Valuta Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Date';
            Description = 'FN';
        }
        field(5079270; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            Description = 'FN';
            TableRelation = "Order Type".Code WHERE(Type = CONST(Purchase));
        }
        field(5079361; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            Description = 'FN';
            TableRelation = Agent;
        }
        field(5079366; "Order Type (fix)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            Description = 'FN';
            OptionCaption = ',Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079367; "Replenishment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment No.';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079368; "No. of Order"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Order';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079369; "NOS Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS Order';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079382; "Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            Description = 'FN';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079445; "EDI Order No. Vendor"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Order No. Vendor';
            Description = 'FN EDI';
        }
        field(5079446; "EDI Number Order Verification"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Number Order Verification';
            Description = 'FN EDI';
        }
        field(5079449; "Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            Description = 'FN';
            TableRelation = "Shipping Agent";
        }
        field(5079450; "Shipping Agent Service Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            Description = 'FN';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
        field(5079451; "Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
            Description = 'FN';
        }
        field(5079482; "Received Not Invoiced"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Received Not Invoiced';
            Description = 'FN';
            Editable = false;
        }
        field(5079483; "Pick To Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Pick To Invoice';
            Description = 'FN';
        }
        field(5079484; "Qty. Rcd. Not Invoiced"; Decimal)
        {

            CalcFormula = Sum ("Purch. Rcpt. Line"."Qty. Rcd. Not Invoiced" WHERE("Document No." = FIELD("No."),
                                                                                  Type = CONST(Item)));
            Caption = 'Qty. Rcd. Not Invoiced';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079485; "Quantity in Invoice"; Decimal)
        {

            CalcFormula = Sum ("Purch. Rcpt. Line"."Quantity in Invoice" WHERE("Document No." = FIELD("No."),
                                                                               Type = CONST(Item)));
            Caption = 'Quantity in Invoice';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079490; "Payment Terms Description"; Text[100])
        {

            CalcFormula = Lookup ("Payment Terms".Description WHERE(Code = FIELD("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079491; "Shipment Method Description"; Text[100])
        {

            CalcFormula = Lookup ("Shipment Method".Description WHERE(Code = FIELD("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079492; "Payment Method Description"; Text[100])
        {

            CalcFormula = Lookup ("Payment Method".Description WHERE(Code = FIELD("Payment Method Code")));
            Caption = 'Payment Method Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079493; "Source Type"; Integer)
        {

            Caption = 'Source Type';
            DataClassification = CustomerContent;
            Description = 'beterna CLI 09.07.2019 #1310';
            Editable = false;
        }
        field(5079494; "Source Subtype"; Integer)
        {

            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
            Description = 'beterna CLI 09.07.2019 #1310';
            Editable = false;
        }
        field(5079495; "Source No."; Code[20])
        {

            Caption = 'Source No.';
            DataClassification = CustomerContent;
            Description = 'beterna CLI 09.07.2019 #1310';
            Editable = false;
        }
        field(5232600; "IC Destination Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Company';
            Description = 'FN IC';
            Editable = false;
            TableRelation = Company;
        }
        field(5232601; "IC Destination Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232602; "IC Destination No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232711; "Order Proposal No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal No.';
            Description = 'FN OV';
            Editable = false;
            TableRelation = "Order Proposal Header"."No.";
        }
        field(5407710; "Agency No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency No.';
            Description = 'FN beterna FD 09.03.17';
            TableRelation = "Agencies Assigned"."Agency No." WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
        }
        field(5407711; "Agency Name"; Text[50])
        {

            CalcFormula = Lookup ("Purch. Rcpt. Header Extended"."Agency Name" WHERE("No." = FIELD("No.")));
            Caption = 'Agency Name';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407712; "Agency Name 2"; Text[50])
        {

            CalcFormula = Lookup ("Purch. Rcpt. Header Extended"."Agency Name 2" WHERE("No." = FIELD("No.")));
            Caption = 'Agency Name 2';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407713; "Agency Address"; Text[50])
        {

            CalcFormula = Lookup ("Purch. Rcpt. Header Extended"."Agency Address" WHERE("No." = FIELD("No.")));
            Caption = 'Agency Address';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407714; "Agency Address 2"; Text[50])
        {

            CalcFormula = Lookup ("Purch. Rcpt. Header Extended"."Agency Address 2" WHERE("No." = FIELD("No.")));
            Caption = 'Agency Address 2';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407715; "Agency City"; Text[30])
        {

            CalcFormula = Lookup ("Purch. Rcpt. Header Extended"."Agency City" WHERE("No." = FIELD("No.")));
            Caption = 'Agency City';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407716; "Agency Post Code"; Code[20])
        {

            CalcFormula = Lookup ("Purch. Rcpt. Header Extended"."Agency Post Code" WHERE("No." = FIELD("No.")));
            Caption = 'Agency Post Code';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407717; "Agency County"; Text[30])
        {

            CalcFormula = Lookup ("Purch. Rcpt. Header Extended"."Agency County" WHERE("No." = FIELD("No.")));
            Caption = 'Agency County';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407718; "Agency Country/Region Code"; Code[10])
        {

            CalcFormula = Lookup ("Purch. Rcpt. Header Extended"."Agency Country/Region Code" WHERE("No." = FIELD("No.")));
            Caption = 'Agentur Länder-/Regionscode';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407719; "Factory No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory No.';
            Description = 'FN beterna FD 09.03.17';
            TableRelation = "Factories Assigned"."Factory No." WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
        }
        field(5407720; "Factory Name"; Text[50])
        {

            CalcFormula = Lookup ("Purch. Rcpt. Header Extended"."Factory Name" WHERE("No." = FIELD("No.")));
            Caption = 'Factory Name';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407832; "Comp. Prov. Document No."; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "Component Providing Header"."No.";
        }
    }

    trigger OnBeforeDelete()
    var
        PostPurchDelete: Codeunit "PostPurch-Delete";
    begin
        PostPurchDelete.IsDocumentDeletionAllowed("Posting Date");
    end;
}
