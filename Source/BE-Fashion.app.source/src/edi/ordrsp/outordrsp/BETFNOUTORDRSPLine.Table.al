/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079474 "BET FN OUT ORDRSP Line"
{
    Caption = 'OUT ORDRSP Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN OUT ORDRSP Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#ORDRSP';
        }
        field(1002; "Order Response No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Response No.';
        }
        field(1003; "Message Function Code"; Text[2])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Function Code';
        }
        field(1004; "Order Response Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Response Date';
        }
        field(1005; "Vendor Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Order No. Vendor';
        }
        field(1006; "Mobi Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Mobi Order No.';
        }
        field(1007; "Customer Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Order No.';
        }
        field(1008; "Shipment Date from"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date from';
        }
        field(1009; "Shipment Date to"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date to';
        }
        field(1010; "GLN Customer"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Customer';
        }
        field(1011; "GLN Vendor"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Vendor';
        }
        field(1012; "GLN Consignee"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Consignee';
        }
        field(1013; "GLN Invoice Recipient"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Invoice Recipient';
        }
        field(1014; "GLN Invoicing Party"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'ILN Invoicing Party';
        }
        field(1015; "Currency Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
        }
        field(1016; "Sales Campaign Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Campaign Code';
        }
        field(1017; "Price Catalog Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Catalog Code';
        }
        field(1018; "Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Position No.';
        }
        field(1019; "Flag Main-/Sub Item"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Flag Main-/Sub Item';
        }
        field(1020; "Activity Type"; Text[2])
        {
            DataClassification = CustomerContent;
            Caption = 'Activity Type';
        }
        field(1021; EAN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
        }
        field(1022; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(1023; "Customer Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Item No.';
        }
        field(1024; Size; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
        }
        field(1025; Colour; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(1026; "Colour Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(1027; "Item Description"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
        }
        field(1028; "Order Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity';
        }
        field(1029; "Unit of Measure"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure';
        }
        field(1030; "Quantity Difference"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Difference';
        }
        field(1031; "Qty. Difference Reason Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Difference Reason Code';
        }
        field(1032; "Changing Reason Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Changing Reason Code';
        }
        field(1033; "Net Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Net Price';
        }
        field(1034; "Suggested Retail Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
        }
        field(1035; "Cancelling Reason Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancelling Reason Code';
        }
        field(1036; "GLN Branch"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Branch';
        }
        field(1037; "Miscellaneous Text"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Miscellaneous Text';
        }
        field(1038; "Price Base"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Base';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}