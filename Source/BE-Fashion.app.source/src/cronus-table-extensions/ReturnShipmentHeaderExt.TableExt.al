/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232561 "Return Shipment Header Ext" extends "Return Shipment Header"
{
    // Fashion IC
    // BEDAV USC 28.01.15 Felder 5079483..5079485 --> für Rücklieferbelege holen in ungeb. EK-GS  --> analog auf der EK-Lieferzeile in der EK-REchnung --> Lieferzeilen holen
    // CZ 24.05.16 Felder 5079440..5079445
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 09.07.2019 #1310 Felder 5079493..5079495 eingefügt

    fields
    {
        field(5079228; "Vendor Invoice No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Invoice No.';
            Description = 'FN';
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
            Caption = 'Attached to Order No.';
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
            DecimalPlaces = 1 : 1;
            Description = 'FN';
        }
        field(5079259; "2. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Discount %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
        }
        field(5079260; "3. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Discount %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
        }
        field(5079261; "4. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '4. Discount %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
        }
        field(5079262; "5. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '5. Discount %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
        }
        field(5079263; "Whole Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Whole Discount %';
            DecimalPlaces = 1 : 3;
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
        field(5079366; "Order Type (fix)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            Description = 'FN';
            OptionCaption = ',Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079451; "Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
            Description = 'FN';
        }
        field(5079454; "Created From Advice No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From Advice No.';
            Description = 'FN';
        }
        field(5079483; "Pick To Cr. Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Pick To Cr. Memo';
            Description = 'FN - Temp. Felder';
        }
        field(5079484; "Qty. Rcd. Not Invoiced"; Decimal)
        {

            CalcFormula = Sum ("Purch. Rcpt. Line"."Qty. Rcd. Not Invoiced" WHERE("Document No." = FIELD("No."),
                                                                                  Type = CONST(Item)));
            Caption = 'Qty. Rcd. Not Invoiced';
            DecimalPlaces = 0 : 5;
            Description = 'FN - Temp. Felder';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079485; "Quantity in Invoice"; Decimal)
        {

            CalcFormula = Sum ("Purch. Rcpt. Line".Quantity WHERE("Document No." = FIELD("No."),
                                                                  Type = CONST(Item)));
            Caption = 'Quantity in Invoice';
            DecimalPlaces = 0 : 5;
            Description = 'FN - Temp. Felder';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079490; "Vendor Shipment No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Shipment No.';
            Description = 'FN, beterna USC 13.03.2018 Code20 => Code35';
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
            TableRelation = Company;
        }
        field(5232601; "IC Destination Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
            Description = 'FN IC';
        }
        field(5232602; "IC Destination No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
            Description = 'FN IC';
        }
        field(5232603; "Created from IC Inbox Trans."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from IC Inbox Trans.';
            Description = 'FN IC';
        }
        field(5232609; "Buy-from IC Partner Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from IC Partner Code';
            Description = 'FN IC';
            Editable = false;
            TableRelation = "IC Partner";
        }
    }
}
