/// <summary>
/// [document-search]
/// Modules: 
/// </summary>
table 5407524 "BET FN Document Search"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Document Search';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(2; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(3; "Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            OptionCaption = ' ,Sales Order,Whse. Shipment,Posted Whse. Shipment,Sales Shipment,Sales Invoice,Posted Sales Invoice,Cr. Memo,Posted Cr. Memo,Arch. Sales Order,Purch. Order,Whse. Receipt,Posted Whse. Receipt,Purch. Receipt,Purch. Invoice,Posted Purch. Invoice,Purch. Cr. Memo,Posted Purch. Cr. Memo,Arch. Purch. Order,Advice,Posted Advice,Sanction,Package,Package Archive,Sales Return Order,Posted Sales Return Order,Purchase Return Order,Posted Purchase Return Order';
            OptionMembers = " ","Sales Order","Whse. Shipment","Posted Whse. Shipment","Sales Shipment",Invoice,"Posted Invoice","Cr. Memo","Posted Cr. Memo","Arch. Sales Order","Purch. Order","Whse. Receipt","Posted Whse. Receipt","Purch. Receipt","Purch. Invoice","Posted Purch. Invoice","Purch. Cr. Memo","Posted Purch. Cr. Memo","Arch. Purch. Order",Advice,"Posted Advice","Adviced Order",Sanction,Package,"Package Archive","Sales Return Order","Posted Sales Return Order","Purchase Return Order","Posted Purchase Return Order";
        }
        field(4; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation';
        }
        field(5; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(6; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(7; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(8; Description; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; "Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order No.';
        }
        field(11; "Destination Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Type';
            OptionMembers = " ",Customer,Vendor;
        }
        field(12; "Destination No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination No.';
            TableRelation = if ("Destination Type" = CONST(Customer)) Customer
            else
            if ("Destination Type" = CONST(Vendor)) Vendor;
        }
        field(13; "Destination Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Name';
        }
        field(14; "Attached To Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached To Entry No.';
        }
        field(15; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(16; "Originally Searched"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Originally Searched';
        }
        field(100; "Origin Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Origin Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(101; "Outstanding Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Outstanding Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(102; "Qty. Shipped"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. Shipped';
            DecimalPlaces = 0 : 5;
        }
        field(103; "Qty. Invoiced"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. Invoiced';
            DecimalPlaces = 0 : 5;
        }
        field(1000; "Document No. Filter"; Code[20])
        {

            Caption = 'Document No. Filter';
            FieldClass = FlowFilter;
        }
        field(1001; "Document Date Filter"; Text[30])
        {

            Caption = 'Document Date Filter';
            FieldClass = FlowFilter;
        }
        field(1002; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(1003; "Item No. Filter"; Code[20])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Item;
        }
        field(1004; "Customer No. Filter"; Code[20])
        {

            Caption = 'Customer No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Customer;
        }
        field(1005; "Season Filter"; Code[10])
        {

            Caption = 'Season Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
        }
        field(1006; "Vendor No. Filter"; Code[35])
        {

            Caption = 'Vendor No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
        }
        field(1007; "External Document No. Filter"; Code[35])
        {

            Caption = 'External Document No. Filter';
            Description = 'beterna USC 13.03.2018 Code20 => Code35';
            FieldClass = FlowFilter;
        }
        field(1008; "Vendor Shipment No. Filter"; Code[35])
        {

            Caption = 'Kred.-Lieferungsnr. Filter';
            Description = 'beterna USC 13.03.2018 Code20 => Code35';
            FieldClass = FlowFilter;
        }
        field(1009; "Vendor Invoice No. Filter"; Code[35])
        {

            Caption = 'Kred.-Rechnungsnr. Filter';
            Description = 'beterna USC 13.03.2018 Code20 => Code35';
            FieldClass = FlowFilter;
        }
        field(1010; "Starting Level"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Level';
            OptionCaption = ' ,Order,Whse. Shipment,Posted W. Shipment,Invoice,Posted Invoice,Return Order,Posted Return Order,Cr. Memo,Posted Cr. Memo';
            OptionMembers = " ","Order","Whse. Shipment","Posted W. Shipment",Invoice,"Posted Invoice","Return Order","Posted Return Order","Cr. Memo","Posted Cr. Memo";
        }
    }

    keys
    {
        key(Key1; "Document No.", "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

