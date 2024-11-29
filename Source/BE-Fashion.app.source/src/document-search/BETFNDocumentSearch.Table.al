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
            Caption = 'Document No.';
        }
        field(2; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(3; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = ' ,Sales Order,Whse. Shipment,Posted Whse. Shipment,Sales Shipment,Sales Invoice,Posted Sales Invoice,Cr. Memo,Posted Cr. Memo,Arch. Sales Order,Purch. Order,Whse. Receipt,Posted Whse. Receipt,Purch. Receipt,Purch. Invoice,Posted Purch. Invoice,Purch. Cr. Memo,Posted Purch. Cr. Memo,Arch. Purch. Order,Advice,Posted Advice,Sanction,Package,Package Archive,Sales Return Order,Posted Sales Return Order,Purchase Return Order,Posted Purchase Return Order';
            OptionMembers = " ","Sales Order","Whse. Shipment","Posted Whse. Shipment","Sales Shipment",Invoice,"Posted Invoice","Cr. Memo","Posted Cr. Memo","Arch. Sales Order","Purch. Order","Whse. Receipt","Posted Whse. Receipt","Purch. Receipt","Purch. Invoice","Posted Purch. Invoice","Purch. Cr. Memo","Posted Purch. Cr. Memo","Arch. Purch. Order",Advice,"Posted Advice","Adviced Order",Sanction,Package,"Package Archive","Sales Return Order","Posted Sales Return Order","Purchase Return Order","Posted Purchase Return Order";
        }
        field(4; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(5; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(6; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
        }
        field(7; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the Source No.';
        }
        field(8; Description; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(10; "Order No."; Code[20])
        {
            Caption = 'Order No.';
        }
        field(11; "Destination Type"; Option)
        {
            Caption = 'Destination Type';
            OptionMembers = " ",Customer,Vendor;
        }
        field(12; "Destination No."; Code[20])
        {
            Caption = 'Destination No.';
            TableRelation = if ("Destination Type" = const(Customer)) Customer
            else
            if ("Destination Type" = const(Vendor)) Vendor;
            ToolTip = 'Specifies the Destination No.';
        }
        field(13; "Destination Name"; Text[100])
        {
            Caption = 'Destination Name';
            ToolTip = 'Specifies the Destination Name.';
        }
        field(14; "Attached To Entry No."; Integer)
        {
            Caption = 'Attached To Entry No.';
        }
        field(15; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(16; "Originally Searched"; Boolean)
        {
            Caption = 'Originally Searched';
        }
        field(100; "Origin Qty."; Decimal)
        {
            BlankZero = true;
            Caption = 'Origin Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(101; "Outstanding Qty."; Decimal)
        {
            BlankZero = true;
            Caption = 'Outstanding Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(102; "Qty. Shipped"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. Shipped';
            DecimalPlaces = 0 : 5;
        }
        field(103; "Qty. Invoiced"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. Invoiced';
            DecimalPlaces = 0 : 5;
        }
        field(1000; "Document No. Filter"; Code[20])
        {

            Caption = 'Document No. Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Document No. Filter.';
        }
        field(1001; "Document Date Filter"; Text[30])
        {

            Caption = 'Document Date Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Document Date Filter.';
        }
        field(1002; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
            ToolTip = 'Specifies the Location Filter.';
        }
        field(1003; "Item No. Filter"; Code[20])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No. Filter.';
        }
        field(1004; "Customer No. Filter"; Code[20])
        {

            Caption = 'Customer No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Customer;
            ToolTip = 'Specifies the Customer No. Filter.';
        }
        field(1005; "Season Filter"; Code[10])
        {

            Caption = 'Season Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season Filter.';
        }
        field(1006; "Vendor No. Filter"; Code[35])
        {

            Caption = 'Vendor No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No. Filter.';
        }
        field(1007; "External Document No. Filter"; Code[35])
        {

            Caption = 'External Document No. Filter';
            Description = 'beterna USC 13.03.2018 Code20 => Code35';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the External Document No. Filter.';
        }
        field(1008; "Vendor Shipment No. Filter"; Code[35])
        {

            Caption = 'Kred.-Lieferungsnr. Filter';
            Description = 'beterna USC 13.03.2018 Code20 => Code35';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Vendor Shipment No. Filter.';
        }
        field(1009; "Vendor Invoice No. Filter"; Code[35])
        {

            Caption = 'Kred.-Rechnungsnr. Filter';
            Description = 'beterna USC 13.03.2018 Code20 => Code35';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Vendor Invoice No. Filter.';
        }
        field(1010; "Starting Level"; Option)
        {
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

