/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232697 "Return Receipt Header Ext" extends "Return Receipt Header"
{
    // Fashion BC,EDI,IC,PROV
    // 
    // BEDAV SF 18.02.16 new field 5407541
    // BEDAV SF 19.02.16 new field 5079235
    // BEDAV CZ 24.05.16 EDI Felder 5079440..5079445 gelöscht
    // beterna KWE 10.12.2019 - OnDelete um IsDocumentDeletionAllowed erweitert

    fields
    {
        field(5079200; "Allocation Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
            Description = 'FN';
        }
        field(5079230; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            Description = 'FN';
            TableRelation = Season;
        }
        field(5079235; "Not Complete in Invoice"; Boolean)
        {

            CalcFormula = Exist ("Sales Shipment Line" WHERE("Document No." = FIELD("No."),
                                                             Type = FILTER(Item),
                                                             "Complete in Invoice" = CONST(false)));
            Caption = 'Not Complete in Invoice';
            Description = 'FN BEDAV SF 19.02.16';
            Enabled = false;
            FieldClass = FlowField;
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
        field(5079257; "Reducing Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Reducing Type';
            Description = 'FN';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";
        }
        field(5079258; "1. Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '1. Reduce %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
        }
        field(5079259; "2. Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Reduce %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
        }
        field(5079260; "3. Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Reduce %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
        }
        field(5079261; "4. Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Before Order Reduce %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
        }
        field(5079262; "5. Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'After Order Reduce %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
        }
        field(5079263; "Whole Reduce %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Whole Reduce %';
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
            TableRelation = "Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(5079361; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            Description = 'FN PROV';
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
            OptionCaption = ',Preorder,Immediatly Order,Sample,Special';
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
        field(5079378; "Commission Calculated"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Calculated';
            Description = 'FN PROV';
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
        field(5079452; "Create OUT DESADV"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT DESADV';
            Description = 'FN EDI';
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
        field(5407541; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            Description = 'FN BE.Commerce';
            NotBlank = true;
            TableRelation = "Webshop Channel".Code;
        }
        field(5407702; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN CZ 12.04.16';
        }
        field(5407703; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN CZ 12.04.16';
        }
        field(5407704; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN CZ 12.04.16';
        }
    }

    trigger OnBeforeDelete()
    var
        PostSalesDelete: Codeunit "PostSales-Delete";
    begin
        PostSalesDelete.IsDocumentDeletionAllowed("Posting Date");
    end;
}
