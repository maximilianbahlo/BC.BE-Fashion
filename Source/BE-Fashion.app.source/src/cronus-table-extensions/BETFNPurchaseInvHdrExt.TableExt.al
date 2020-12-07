/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232564 "BET FN Purchase Inv Hdr Ext" extends "Purch. Inv. Header"
{
    // Fashion IC,KBS
    // BEDAV CZ 24.05.16 EDI Felder 5079440..5079445 entfernt
    // beterna MTH 25.07.18 KBS Feld 5407832"Comp. Prov. Document No."
    // beterna TK 13.06.19 #970 Discount % Felder auf 1:2 und Gesamtrabatt % auf 1:5 geändert
    // beterna KWE 15.08.2019 - OnDelete() in COD5407818 ausgelagert

    fields
    {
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
            Caption = 'Attached to Order No.';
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
        field(5079360; "BET FN Created From Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from Commission';
            Description = 'FN';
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
        field(5079451; "BET FN Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
            Description = 'FN';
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
            Description = 'beterna SKe 03.06.2019';
            Editable = false;
        }
        field(5079494; "BET FN Source Subtype"; Integer)
        {

            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
            Description = 'beterna SKe 03.06.2019';
            Editable = false;
        }
        field(5079495; "BET FN Source No"; Code[20])
        {

            Caption = 'Source No.';
            DataClassification = CustomerContent;
            Description = 'beterna SKe 03.06.2019';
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
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
    }
}
