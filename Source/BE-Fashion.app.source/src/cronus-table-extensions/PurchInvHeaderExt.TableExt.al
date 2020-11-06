/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232564 "Purch. Inv. Header Ext" extends "Purch. Inv. Header"
{
    // Fashion IC,KBS
    // BEDAV CZ 24.05.16 EDI Felder 5079440..5079445 entfernt
    // beterna MTH 25.07.18 KBS Feld 5407832"Comp. Prov. Document No."
    // beterna TK 13.06.19 #970 Discount % Felder auf 1:2 und Gesamtrabatt % auf 1:5 geändert
    // beterna KWE 15.08.2019 - OnDelete() in COD5407818 ausgelagert

    fields
    {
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
        field(5079360; "Created from Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from Commission';
            Description = 'FN';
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
        field(5079451; "Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
            Description = 'FN';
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
            Description = 'beterna SKe 03.06.2019';
            Editable = false;
        }
        field(5079494; "Source Subtype"; Integer)
        {

            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
            Description = 'beterna SKe 03.06.2019';
            Editable = false;
        }
        field(5079495; "Source No."; Code[20])
        {

            Caption = 'Source No.';
            DataClassification = CustomerContent;
            Description = 'beterna SKe 03.06.2019';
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
        field(5407832; "Comp. Prov. Document No."; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "Component Providing Header"."No.";
        }
    }
}
