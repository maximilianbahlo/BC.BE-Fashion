/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079486 "BET FN OUT DESADV Line"
{
    // BEDAV BL 02.01.2017 : Feld 1028 lt. Schnittstellenbeschreibung ergänzt

    Caption = 'OUT DESADV Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN OUT DESADV Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Source Line No.2"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(4; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Herkunftsart';
        }
        field(5; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(6; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Herkunftsnr.';
        }
        field(7; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Herkunftszeilennr.';
        }
        field(10; "OUT Verpac Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'OUT Verpac Line No.';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#DESADV';
        }
        field(1002; "Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Position No.';
        }
        field(1003; "Vendor Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Order No.';
        }
        field(1004; "Delivery Receipt No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt No.';
        }
        field(1005; "Delivery Receipt Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt Date';
        }
        field(1006; "Shipping Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Date';
        }
        field(1007; "Customer Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Order No.';
        }
        field(1008; "Order Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Position No.';
        }
        field(1009; "Order Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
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
        field(1013; EAN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
        }
        field(1014; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(1015; Size; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
        }
        field(1016; Colour; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(1017; "Colour Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(1018; "Item Description"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
        }
        field(1019; "Delivery Qty"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Qty';
        }
        field(1020; "Measuring Unit"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Measuring Unit';
        }
        field(1021; "Order Response No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Response No.';
        }
        field(1022; "Customer Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Item No.';
        }
        field(1023; "GLN Distributive Channel"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Distributive Channel';
        }
        field(1024; "Additional Partner ID Vendor"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Additional Partner ID Vendor';
        }
        field(1025; "GLN Branch"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Branch';
        }
        field(1026; "GLN Carrier"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Carrier';
        }
        field(1027; "Purchasing Dept. Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchasing Dept. Code';
        }
        field(1028; EPC; Text[24])
        {
            DataClassification = CustomerContent;
            Caption = 'EPC';
            Description = 'BEDAV BL 02.01.2017';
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