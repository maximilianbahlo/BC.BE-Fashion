/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232566 "BET FN Purchase Rcpt Hdr Ext" extends "Purch. Rcpt. Header"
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
        field(5079202; "BET FN Amount LCY"; Decimal)
        {

            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Purch. Rcpt. Line"."BET FN Amount LCY" WHERE("Document No." = FIELD("No.")));
            Caption = 'Amount (LCY)';
            Description = 'FN BEDAV SF 22.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079203; "BET FN Amount"; Decimal)
        {

            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Purch. Rcpt. Line"."BET FN Amount" WHERE("Document No." = FIELD("No.")));
            Caption = 'Amount';
            Description = 'FN BEDAV SF 22.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079228; "BET FN Vendor Invoice No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Invoice No.';
            Description = 'FN BEDAV USC 29.12.16 Code20=>Code35';
        }
        field(5079229; "BET FN Warehouse Receipt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
            Description = 'FN';
        }
        field(5079231; "BET FN Direct Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Order';
            Description = 'FN';
        }
        field(5079232; "BET FN Attached To Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Order';
            Description = 'FN';
            Editable = false;
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079255; "BET FN Supplier Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Supplier Condition';
            Description = 'FN';
            TableRelation = "BET FN Supplier Condition".Code WHERE("Source No." = FIELD("Buy-from Vendor No."),
                                                             Type = CONST(Vendor));
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            Description = 'FN';
            TableRelation = "BET FN Season";
        }
        field(5079257; "BET FN Discount Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Type';
            Description = 'FN';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";
        }
        field(5079258; "BET FN Discount 1 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '1. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079259; "BET FN Discount 2 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079260; "BET FN Discount 3 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079261; "BET FN Discount 4 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '4. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079262; "BET FN Discount 5 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '5. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079263; "BET FN Total Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Disount %';
            DecimalPlaces = 1 : 5;
            Description = 'FN';
        }
        field(5079264; "BET FN Value Date Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Days';
            Description = 'FN';
        }
        field(5079265; "BET FN Value Date Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Date';
            Description = 'FN';
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            Description = 'FN';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Purchase));
        }
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            Description = 'FN';
            TableRelation = "BET FN Agent";
        }
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            Description = 'FN';
            OptionCaption = ',Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079367; "BET FN Replenishment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment No.';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079368; "BET FN No Of Order"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Order';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079369; "BET FN NOS Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS Order';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            Description = 'FN';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079445; "BET FN EDI Order No Vendor"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Order No. Vendor';
            Description = 'FN EDI';
        }
        field(5079446; "BET FN EDI Number Order Vfyn"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Number Order Verification';
            Description = 'FN EDI';
        }
        field(5079449; "BET FN Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            Description = 'FN';
            TableRelation = "Shipping Agent";
        }
        field(5079450; "BET FN Shipping Agt Serv Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            Description = 'FN';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("BET FN Shipping Agent Code"));
        }
        field(5079451; "BET FN Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
            Description = 'FN';
        }
        field(5079482; "BET FN Received Not Invoiced"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Received Not Invoiced';
            Description = 'FN';
            Editable = false;
        }
        field(5079483; "BET FN Pick To Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Pick To Invoice';
            Description = 'FN';
        }
        field(5079484; "BET FN Quantity Rcd Not Invd"; Decimal)
        {

            CalcFormula = Sum("Purch. Rcpt. Line"."Qty. Rcd. Not Invoiced" WHERE("Document No." = FIELD("No."),
                                                                                  Type = CONST(Item)));
            Caption = 'Qty. Rcd. Not Invoiced';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079485; "BET FN Quantity In Invoice"; Decimal)
        {

            CalcFormula = Sum("Purch. Rcpt. Line"."BET FN Quantity In Invoice" WHERE("Document No." = FIELD("No."),
                                                                               Type = CONST(Item)));
            Caption = 'Quantity in Invoice';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079490; "BET FN Payment Terms Desc"; Text[100])
        {

            CalcFormula = Lookup("Payment Terms".Description WHERE(Code = FIELD("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079491; "BET FN Shipment Method Desc"; Text[100])
        {

            CalcFormula = Lookup("Shipment Method".Description WHERE(Code = FIELD("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079492; "BET FN Payment Method Desc"; Text[100])
        {

            CalcFormula = Lookup("Payment Method".Description WHERE(Code = FIELD("Payment Method Code")));
            Caption = 'Payment Method Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079493; "BET FN Source Type"; Integer)
        {

            Caption = 'Source Type';
            DataClassification = CustomerContent;
            Description = 'beterna CLI 09.07.2019 #1310';
            Editable = false;
        }
        field(5079494; "BET FN Source Subtype"; Integer)
        {

            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
            Description = 'beterna CLI 09.07.2019 #1310';
            Editable = false;
        }
        field(5079495; "BET FN Source No"; Code[20])
        {

            Caption = 'Source No.';
            DataClassification = CustomerContent;
            Description = 'beterna CLI 09.07.2019 #1310';
            Editable = false;
        }
        field(5232600; "BET FN Intercompany Dest Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Company';
            Description = 'FN IC';
            Editable = false;
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Dest Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232602; "BET FN Intercompany Dest No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232711; "BET FN Order Proposal No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal No.';
            Description = 'FN OV';
            Editable = false;
            TableRelation = "BET FN Order Proposal Header"."No.";
        }
        field(5407710; "BET FN Agency No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency No.';
            Description = 'FN beterna FD 09.03.17';
            TableRelation = "BET FN Agencies Assigned"."Agency No." WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
        }
        field(5407719; "BET FN Factory No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory No.';
            Description = 'FN beterna FD 09.03.17';
            TableRelation = "BET FN Factories Assigned"."Factory No." WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
        }
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
        // #region purch_rcpt_header_extended
        field(5407711; "BET FN Agency Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Name';
        }
        field(5407712; "BET FN Agency Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Name 2';
        }
        field(5407713; "BET FN Agency Address"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Address';
        }
        field(5407714; "BET FN Agency Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Address 2';
        }
        field(5407715; "BET FN Agency City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency City';
            TableRelation = IF ("BET FN Agency Country Rgn Code" = CONST('')) "Post Code".City
            ELSE
            IF ("BET FN Agency Country Rgn Code" = FILTER(<> '')) "Post Code".City WHERE("Country/Region Code" = FIELD("BET FN Agency Country Rgn Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5407716; "BET FN Agency Posting Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Post Code';
            TableRelation = IF ("BET FN Agency Country Rgn Code" = CONST('')) "Post Code"
            ELSE
            IF ("BET FN Agency Country Rgn Code" = FILTER(<> '')) "Post Code" WHERE("Country/Region Code" = FIELD("BET FN Agency Country Rgn Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5407717; "BET FN Agency County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency County';
        }
        field(5407718; "BET FN Agency Country Rgn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Agentur Länder-/Regionscode';
        }
        field(5407720; "BET FN Factory Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory Name';
        }
        // #endregion
    }

    trigger OnBeforeDelete()
    var
        PostPurchDelete: Codeunit "PostPurch-Delete";
    begin
        PostPurchDelete.IsDocumentDeletionAllowed("Posting Date");
    end;
}
