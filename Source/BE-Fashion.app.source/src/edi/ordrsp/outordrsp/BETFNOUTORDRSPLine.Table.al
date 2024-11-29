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
            Caption = 'Document No.';
            TableRelation = "BET FN OUT ORDRSP Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#ORDRSP';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Order Response No."; Text[35])
        {
            Caption = 'Order Response No.';
            ToolTip = 'Specifies the Order Response No.';
        }
        field(1003; "Message Function Code"; Text[2])
        {
            Caption = 'Message Function Code';
            ToolTip = 'Specifies the Message Function Code.';
        }
        field(1004; "Order Response Date"; Text[8])
        {
            Caption = 'Order Response Date';
            ToolTip = 'Specifies the Order Response Date.';
        }
        field(1005; "Vendor Order No."; Text[35])
        {
            Caption = 'Order No. Vendor';
            ToolTip = 'Specifies the Vendor Order No.';
        }
        field(1006; "Mobi Order No."; Text[35])
        {
            Caption = 'Mobi Order No.';
            ToolTip = 'Specifies the Mobi Order No.';
        }
        field(1007; "Customer Order No."; Text[35])
        {
            Caption = 'Customer Order No.';
            ToolTip = 'Specifies the Customer Order No.';
        }
        field(1008; "Shipment Date from"; Text[8])
        {
            Caption = 'Shipment Date from';
            ToolTip = 'Specifies the Shipment Date from.';
        }
        field(1009; "Shipment Date to"; Text[8])
        {
            Caption = 'Shipment Date to';
            ToolTip = 'Specifies the Shipment Date to.';
        }
        field(1010; "GLN Customer"; Text[13])
        {
            Caption = 'GLN Customer';
            ToolTip = 'Specifies the GLN of the customer.';
        }
        field(1011; "GLN Vendor"; Text[13])
        {
            Caption = 'GLN Vendor';
            ToolTip = 'Specifies the GLN of the vendor.';
        }
        field(1012; "GLN Consignee"; Text[13])
        {
            Caption = 'GLN Consignee';
            ToolTip = 'Specifies the GLN of the consignee.';
        }
        field(1013; "GLN Invoice Recipient"; Text[13])
        {
            Caption = 'GLN Invoice Recipient';
            ToolTip = 'Specifies the GLN of the invoice recipient.';
        }
        field(1014; "GLN Invoicing Party"; Text[13])
        {
            Caption = 'ILN Invoicing Party';
            ToolTip = 'Specifies the GLN of the invoicing party.';
        }
        field(1015; "Currency Code"; Text[3])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the Currency Code.';
        }
        field(1016; "Sales Campaign Code"; Text[35])
        {
            Caption = 'Sales Campaign Code';
            ToolTip = 'Specifies the Sales Campaign Code.';
        }
        field(1017; "Price Catalog Code"; Text[35])
        {
            Caption = 'Price Catalog Code';
            ToolTip = 'Specifies the Price Catalog Code.';
        }
        field(1018; "Position No."; Text[6])
        {
            Caption = 'Position No.';
            ToolTip = 'Specifies the Position No.';
        }
        field(1019; "Flag Main-/Sub Item"; Text[3])
        {
            Caption = 'Flag Main-/Sub Item';
            ToolTip = 'Specifies the Flag Main-/Sub Item.';
        }
        field(1020; "Activity Type"; Text[2])
        {
            Caption = 'Activity Type';
            ToolTip = 'Specifies the Activity Type.';
        }
        field(1021; EAN; Text[13])
        {
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN.';
        }
        field(1022; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(1023; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
            ToolTip = 'Specifies the Customer Item No.';
        }
        field(1024; Size; Text[35])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the Size.';
        }
        field(1025; Colour; Text[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the Colour.';
        }
        field(1026; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
            ObsoleteReason = '#29640 Deprecated because of field lenght';
            ObsoleteState = Pending;
            ObsoleteTag = '23.3';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(1027; "Item Description"; Text[70])
        {
            Caption = 'Item Description';
            ObsoleteReason = '#29640 Deprecated because of field lenght';
            ObsoleteState = Pending;
            ObsoleteTag = '23.3';
            ToolTip = 'Specifies the Item Description.';
        }
        field(1028; "Order Quantity"; Text[15])
        {
            Caption = 'Order Quantity';
            ToolTip = 'Specifies the Order Quantity.';
        }
        field(1029; "Unit of Measure"; Text[3])
        {
            Caption = 'Unit of Measure';
            ToolTip = 'Specifies the Unit of Measure.';
        }
        field(1030; "Quantity Difference"; Text[15])
        {
            Caption = 'Quantity Difference';
            ToolTip = 'Specifies the Quantity Difference.';
        }
        field(1031; "Qty. Difference Reason Code"; Text[3])
        {
            Caption = 'Qty. Difference Reason Code';
            ToolTip = 'Specifies the Quantity Difference Reason Code.';
        }
        field(1032; "Changing Reason Code"; Text[3])
        {
            Caption = 'Changing Reason Code';
            ToolTip = 'Specifies the Changing Reason Code.';
        }
        field(1033; "Net Price"; Text[17])
        {
            Caption = 'Net Price';
            ToolTip = 'Specifies the Net Price.';
        }
        field(1034; "Suggested Retail Price"; Text[17])
        {
            Caption = 'Suggested Retail Price';
            ToolTip = 'Specifies the Suggested Retail Price.';
        }
        field(1035; "Cancelling Reason Code"; Text[35])
        {
            Caption = 'Cancelling Reason Code';
            ToolTip = 'Specifies the Cancelling Reason Code.';
        }
        field(1036; "GLN Branch"; Text[13])
        {
            Caption = 'GLN Branch';
            ToolTip = 'Specifies the GLN Branch.';
        }
        field(1037; "Miscellaneous Text"; Text[70])
        {
            Caption = 'Miscellaneous Text';
            ToolTip = 'Specifies the Miscellaneous Text.';
        }
        field(1038; "Price Base"; Text[6])
        {
            Caption = 'Price Base';
        }
        field(1039; "Colour Descr."; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(1040; "Item Descr."; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description.';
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