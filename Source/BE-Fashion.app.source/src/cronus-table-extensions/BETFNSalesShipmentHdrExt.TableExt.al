/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232702 "BET FN Sales Shipment Hdr Ext" extends "Sales Shipment Header"
{
    // Fashion Keys:
    // key(Key6; "Bill-to Customer No.", "Currency Code", "Shipped Not Invoiced")
    // {
    // }
    // key(Key7; "Shipped Not Invoiced")
    // {
    // }
    // key(Key8; "Comp. Prov. Document No.")
    // {
    // }
    // key(Key9; "Location Code")
    // {
    // }

    // Fashion Keys: Create OUT DESADV  => EDI
    //               Bill-to Customer No.,Currency Code,Shipped Not Invoiced => Lieferscheine holen
    // 
    // Fashion BC,EDI,FK,IC,KBS
    // 
    // BEDAV LT 27.04.15 Field 5079493
    // BEDAV SF 18.02.16 new field 5407541
    // BEDAV SF 19.02.16 new field 5079235
    // BEDAV SF 22.02.16 new fields 5079485..5079486
    // BEDAV SF 01.03.16 new field 5407701
    // BEDAV TK 07.03.2016 neuer Index: Bill-to Customer No.,Currency Code,Shipped Not Invoiced -> Lieferscheine holen
    // BEDAV CLI 08.04.16 neues Feld 5079487
    // BEDAV CZ 24.05.16 EDI Felder 5079440..5079445 entfernt
    // beterna USC 28.02.2018 - #1096 CalcFormula von Feld "Not Complete in Invoice" korrigiert
    // beterna MTH 25.07.18 KBS Feld 5407832"Comp. Prov. Document No."
    // beterna TK 13.06.19 #970 Discount % Felder auf 1:2 und Gesamtrabatt % auf 1:5 geändert
    // beterna KWE 09.12.2019 - OnDelete um IsDocumentDeletionAllowed erweitert

    fields
    {
        field(5079200; "BET FN Allocation Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document';
            Description = 'FN';
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            Description = 'FN';
            TableRelation = "BET FN Season";
        }
        field(5079235; "BET FN Not Complete In Invoice"; Boolean)
        {

            CalcFormula = Exist("Sales Shipment Line" WHERE("Document No." = FIELD("No."),
                                                             Type = FILTER(Item),
                                                             "BET FN Complete In Invoice" = CONST(false),
                                                             "Qty. Shipped Not Invoiced" = FILTER(<> 0)));
            Caption = 'Not Complete in Invoice';
            Description = 'FN BEDAV SF 19.02.16';
            FieldClass = FlowField;
        }
        field(5079241; "BET FN Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
            Description = 'FN';
        }
        field(5079242; "BET FN Attached To Blk Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Bock Order No.';
            Description = 'FN';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079243; "BET FN Only One Shpt Allowd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only One Shipment allowed';
            Description = 'FN';
        }
        field(5079244; "BET FN Invoice Copies"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Copies';
            Description = 'FN';
        }
        field(5079245; "BET FN Transfer Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Customer';
            Description = 'FN';
        }
        field(5079246; "BET FN Transfer Cust Loc Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Cust. Location Code';
            Description = 'FN';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(5079255; "BET FN Supplier Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Supplier Condition';
            Description = 'FN';
            TableRelation = "BET FN Supplier Condition".Code WHERE(Type = CONST(Customer),
                                                             "Source No." = FIELD("Sell-to Customer No."));
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            Description = 'FN';
            TableRelation = "BET FN Season";
        }
        field(5079257; "BET FN Reducing Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Reducing Type';
            Description = 'FN';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";
        }
        field(5079258; "BET FN Reduce 1 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '1. Reduce %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079259; "BET FN Reduce 2 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Reduce %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079260; "BET FN Reduce 3 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Reduce %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079261; "BET FN Reduce 4 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Before Order Reduce %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079262; "BET FN Reduce 5 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'After Order Reduce %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079263; "BET FN Whole Reduce Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Whole Reduce %';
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
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            Description = 'FN';
            TableRelation = "BET FN Agent";
        }
        field(5079362; "BET FN Option Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order';
            Description = 'FN';
        }
        field(5079363; "BET FN Option Order End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order End Date';
            Description = 'FN';
        }
        field(5079364; "BET FN Customer Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
            Description = 'FN';
            OptionCaption = 'Whole Sale Customer,Retail Customer,Agent,Sub Agent,Licence Partner,Franchise Partner';
            OptionMembers = "Whole Sale Customer","Retail Customer",Agent,"Sub Agent","Licence Partner","Franchise Partner";
        }
        field(5079365; "BET FN Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            Description = 'FN';
            Editable = false;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
        }
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            Description = 'FN';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079369; "BET FN Item Line Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Line Discount %';
            DecimalPlaces = 1 : 3;
            Description = 'FN';
        }
        field(5079376; "BET FN Priority"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
            Description = 'FN';
        }
        field(5079412; "BET FN Warehouse Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Shipment No.';
            Description = 'FN';
        }
        field(5079447; "BET FN Substitute Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order';
            Description = 'FN';
        }
        field(5079448; "BET FN From Return Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order';
            Description = 'FN';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST("Return Order"),
                                                        "No." = FIELD("BET FN From Return Order No"));
        }
        field(5079449; "BET FN Last Modn User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            Description = 'FN';
            Editable = false;
        }
        field(5079450; "BET FN Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Description = 'FN';
            Editable = false;
        }
        field(5079451; "BET FN Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Description = 'FN';
            Editable = false;
        }
        field(5079480; "BET FN Invoice Discount Calcu"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Discount Calculation';
            Description = 'FN';
            Editable = false;
            OptionCaption = 'None,%,Amount';
            OptionMembers = "None","%",Amount;
        }
        field(5079481; "BET FN Invoice Discount Value"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Invoice Discount Value';
            Description = 'FN';
            Editable = false;
        }
        field(5079482; "BET FN Shipped Not Invoiced"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipped Not Invoiced';
            Description = 'FN';
            Editable = false;
        }
        field(5079485; "BET FN Amount LCY"; Decimal)
        {

            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Sales Shipment Line"."BET FN Amount LCY" WHERE("Document No." = FIELD("No.")));
            Caption = 'Amount (LCY)';
            Description = 'FN BEDAV SF 22.02.16 FF';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079486; "BET FN Amount"; Decimal)
        {

            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Sales Shipment Line"."BET FN Amount" WHERE("Document No." = FIELD("No.")));
            Caption = 'Amount';
            Description = 'FN BEDAV SF 22.02.16 FF';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079487; "BET FN Quantity In Invoice"; Decimal)
        {

            CalcFormula = Sum("Sales Shipment Line"."BET FN Quantity In Invoice" WHERE("Document No." = FIELD("No."),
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
        field(5079493; "BET FN Per Order One Whse Shpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
            Description = 'FN BEDAV LT 27.04.15';
        }
        field(5232600; "BET FN Intercompany Source Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Company';
            Description = 'FN IC';
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Src Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Subtype';
            Description = 'FN IC';
        }
        field(5232602; "BET FN Intercompany Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source No.';
            Description = 'FN IC';
        }
        field(5407541; "BET FN WS Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            Description = 'FN BE.Commerce';
            NotBlank = true;
            TableRelation = "BET FN WS Channel".Code;
        }
        field(5407701; "BET FN Freight Cost From Shop"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Cost From Shop';
            Description = 'FN FK BEDAV SF 01.03.16';
        }
        field(5407702; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN CZ 12.04.16';
        }
        field(5407703; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN CZ 12.04.16';
        }
        field(5407704; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN CZ 12.04.16';
        }
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
    }

    trigger OnBeforeDelete()
    var
        PostSalesDelete: Codeunit "PostSales-Delete";
    begin
        PostSalesDelete.IsDocumentDeletionAllowed("Posting Date");
    end;
}
