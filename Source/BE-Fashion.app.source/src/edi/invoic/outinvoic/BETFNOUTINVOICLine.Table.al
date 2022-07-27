/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079480 "BET FN OUT INVOIC Line"
{
    Caption = 'OUT INVOIC Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN OUT INVOIC Header"."No.";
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
        field(4; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'BEDAV BL 09.05.2016';
            Editable = false;
        }
        field(5; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'BEDAV BL 09.05.2016';
        }
        field(6; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'BEDAV BL 09.05.2016';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#INVPOS';
        }
        field(1002; "Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Position No.';
        }
        field(1003; "Flag Main-/Sub Item"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Flag Main-/Sub Item';
        }
        field(1004; EAN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
        }
        field(1005; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(1006; "Customer Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Item No.';
        }
        field(1007; Size; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
        }
        field(1008; Colour; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(1009; "Colour Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(1010; "Item Description"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
        }
        field(1011; "Tariff No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Tariff No.';
        }
        field(1012; "Product Group Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Poduct Group Code';
        }
        field(1013; "Invoiced Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoiced Quantity';
        }
        field(1014; "Unit of Measure"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure';
        }
        field(1015; "Not Invoiced Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Not Invoiced Quantity';
        }
        field(1016; "Net Weight"; Text[21])
        {
            DataClassification = CustomerContent;
            Caption = 'Net Weight';
        }
        field(1017; "Origin Country Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Origin Country Code';
        }
        field(1018; "Tariff Regulation Type"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Tariff Regulation Type';
        }
        field(1019; "Discount Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Code';
        }
        field(1020; "Net Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Net Price';
        }
        field(1021; "Gross Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Price';
        }
        field(1022; "Line Amount excl. Charge"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Line Amount excl. Charge';
        }
        field(1023; "Line Amount incl. Charge"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Line Amount incl. Charge';
        }
        field(1024; "Delivery Receipt No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt No.';
        }
        field(1025; "Customer Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Order No.';
        }
        field(1026; "Charge Sign 1"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Sign 1';
        }
        field(1027; "Calculation Sequence Index 1"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Sequence Index 1';
        }
        field(1028; "Charge % 1"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 1';
        }
        field(1029; "Charge Amount 1"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 1';
        }
        field(1030; "Charge Sign 2"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Sign 1';
        }
        field(1031; "Calculation Sequence Index 2"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Sequence Index 1';
        }
        field(1032; "Charge % 2"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 1';
        }
        field(1033; "Charge Amount 2"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 1';
        }
        field(1034; "Charge Sign 3"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Sign 1';
        }
        field(1035; "Calculation Sequence Index 3"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Sequence Index 1';
        }
        field(1036; "Charge % 3"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 1';
        }
        field(1037; "Charge Amount 3"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 1';
        }
        field(1038; "Order Response No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Response No.';
        }
        field(1039; "Vendor Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Order No.';
        }
        field(1040; "VAT %"; Text[7])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT %';
        }
        field(1041; "Performance Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Performance Date';
            Description = 'JJJJMMTT';
        }
        field(1042; "Salesreport No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Salesreport No.';
        }
        field(1043; "Posting Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1044; "Order Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1045; "Answer Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Answer Date';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1046; "Shipment Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1047; "RECADV No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'RECADV No.';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1048; "RECADV Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'RECADV Date';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1049; "INVRPT No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'INVRPT No.';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1050; "INVRPT Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'INVRPT Date';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1051; "DESADV No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'DESADV No.';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1052; "DESADV Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'DESADV Date';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1053; "Serial No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Serial No.';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1054; "Assortment Classification"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Assortment Classification';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1055; "Charge No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge No.';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1056; "Campaign Item"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Campaign Item';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1057; "Invoice Unit of Measure"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Unit of Measure';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1058; "Consumption Unit of Measure"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Consumption Unit of Measure';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1059; "Size Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Description';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1060; "Quantity Shipped"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Shipped';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1061; "Recommended Sales Price"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Recommended Sales Price';
            Description = 'BEDAV BL 03.05.2016';
        }
        field(1062; "Free Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Free Text';
            Description = 'BEDAV BL 03.05.2016 - eig. 350';
        }
        field(1063; "Order Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Position No.';
            Description = 'BEDAV BL 03.05.2016';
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