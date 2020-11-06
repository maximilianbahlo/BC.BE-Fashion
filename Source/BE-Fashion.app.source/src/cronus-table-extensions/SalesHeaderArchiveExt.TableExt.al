/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232698 "Sales Header Archive Ext" extends "Sales Header Archive"
{
    // Fashion BC,EDI,IC,FK,KBS
    // 
    // BEDAV USC 06.03.14 - fehlende Fashion-Felder angelegt
    // BEDAV USC 30.07.14 -  neue Felder 5079490..5079492
    // BEDAV LT 27.04.15 Field 5079493
    // BEDAV LT 25.08.15 Caption Field 5407541
    // BEDAV TK 05.10.2015 Ticket 569 Provisionszeilen Archiv mitlöschen
    // BEDAV SF 01.03.16 Feld 5407701
    // BEDAV BL 27.05.2016 alte EDI Felder 5079440 - 5079444 gelöscht, Source Felder 5407702 - 5407704 eingefügt
    // beterna MTH 25.07.18 KBS Feld 5407832"Comp. Prov. Document No."
    // beterna TK 13.06.19 #970 Discount % Felder auf 1:2 und Gesamtrabatt % auf 1:5 geändert
    // beterna KWE 16.08.2019 - OnDelete() in COD5407816 ausgelagert

    fields
    {
        field(5079200; "Allocation Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
            Description = 'FN';
        }
        field(5079201; "Last archieved version"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Last archieved version';
            Description = 'FN';
            InitValue = true;
        }
        field(5079241; "Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
            Description = 'FN';
        }
        field(5079242; "Attached to Block Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order No.';
            Description = 'FN';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079243; "Only One Shipment allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only One Shipment allowed';
            Description = 'FN';
        }
        field(5079244; "Invoice Copies"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Copies';
            Description = 'FN';
        }
        field(5079245; "Transfer Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Customer';
            Description = 'FN';
        }
        field(5079246; "Transfer Cust. Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Cust. Location Code';
            Description = 'FN';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(5079255; "Supplier Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Supplier Condition';
            Description = 'FN';
            TableRelation = "Supplier Condition".Code WHERE(Type = CONST(Customer),
                                                             "Source No." = FIELD("Sell-to Customer No."));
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
        field(5079263; "Whole Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Whole Discount %';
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
            TableRelation = "Order Type".Code WHERE(Type = CONST(Sale));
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
        field(5079362; "Option Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order';
            Description = 'FN';
        }
        field(5079363; "Option Order End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order End Date';
            Description = 'FN';
        }
        field(5079364; "Customer Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
            Description = 'FN';
            OptionCaption = 'Whole Sale Customer,Retail Customer,Agent,Sub Agent,Licence Partner,Franchise Partner';
            OptionMembers = "Whole Sale Customer","Retail Customer",Agent,"Sub Agent","Licence Partner","Franchise Partner";
        }
        field(5079365; "Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            Description = 'FN';
            Editable = false;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
        }
        field(5079366; "Order Type (fix)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            Description = 'FN';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079369; "Item Line Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Line Discount %';
            DecimalPlaces = 1 : 3;
            Description = 'FN';
        }
        field(5079376; Priority; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
            Description = 'FN';
        }
        field(5079447; "Substitute Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order';
            Description = 'FN';
        }
        field(5079448; "From Return Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order';
            Description = 'FN';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST("Return Order"),
                                                        "No." = FIELD("From Return Order No."));
        }
        field(5079449; "Last Modification User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            Description = 'FN';
            Editable = false;
        }
        field(5079450; "Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Description = 'FN';
            Editable = false;
        }
        field(5079451; "Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Description = 'FN';
            Editable = false;
        }
        field(5079452; "Deleted manually"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deleted manually';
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
        field(5079493; "Per Order one Whs.Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
            Description = 'FN BEDAV LT 27.04.15';
        }
        field(5232600; "IC Source Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Company';
            Description = 'FN IC';
            TableRelation = Company;
        }
        field(5232601; "IC Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Subtype';
            Description = 'FN IC';
        }
        field(5232602; "IC Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source No.';
            Description = 'FN IC';
        }
        field(5232603; "IC Transaction No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Transaction No.';
            Description = 'FN IC';
        }
        field(5407541; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            Description = 'FN BE.Commerce';
            NotBlank = true;
            TableRelation = "Webshop Channel".Code;
        }
        field(5407699; "Need Freight Cost Check"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Need Freight Cost Check';
            Description = 'FN FK BEDAV SF 26.02.16';
            Editable = false;
        }
        field(5407700; "Freight Cost Checked"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Cost Checked';
            Description = 'FN FK BEDAV SF 26.02.16';
        }
        field(5407701; "Freight Cost From Shop"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Cost From Shop';
            Description = 'FN FK BEDAV SF 26.02.16';
        }
        field(5407702; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'BEDAV BL 27.05.2016';
        }
        field(5407703; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'BEDAV BL 27.05.2016';
        }
        field(5407704; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'BEDAV BL 27.05.2016';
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
