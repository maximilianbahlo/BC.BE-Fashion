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
            Caption = 'Document No.';
            TableRelation = "BET FN OUT INVOIC Header"."No.";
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
        field(4; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Description = 'BEDAV BL 09.05.2016';
            Editable = false;
        }
        field(5; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Description = 'BEDAV BL 09.05.2016';
        }
        field(6; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Description = 'BEDAV BL 09.05.2016';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#INVPOS';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Position No."; Text[6])
        {
            Caption = 'Position No.';
            ToolTip = 'Specifies the Position No.';
        }
        field(1003; "Flag Main-/Sub Item"; Text[3])
        {
            Caption = 'Flag Main-/Sub Item';
            ToolTip = 'Specifies the Flag Main-/Sub Item.';
        }
        field(1004; EAN; Text[13])
        {
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN.';
        }
        field(1005; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(1006; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
            ToolTip = 'Specifies the Customer Item No.';
        }
        field(1007; Size; Text[35])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the Size.';
        }
        field(1008; Colour; Text[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the Colour.';
        }
        field(1009; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(1010; "Item Description"; Text[70])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description.';
        }
        field(1011; "Tariff No."; Text[35])
        {
            Caption = 'Tariff No.';
            ToolTip = 'Specifies the Tariff No.';
        }
        field(1012; "Product Group Code"; Text[35])
        {
            Caption = 'Poduct Group Code';
            ToolTip = 'Specifies the Product Group Code.';
        }
        field(1013; "Invoiced Quantity"; Text[15])
        {
            Caption = 'Invoiced Quantity';
            ToolTip = 'Specifies the Invoiced Quantity.';
        }
        field(1014; "Unit of Measure"; Text[3])
        {
            Caption = 'Unit of Measure';
            ToolTip = 'Specifies the Unit of Measure.';
        }
        field(1015; "Not Invoiced Quantity"; Text[15])
        {
            Caption = 'Not Invoiced Quantity';
            ToolTip = 'Specifies the Not Invoiced Quantity.';
        }
        field(1016; "Net Weight"; Text[21])
        {
            Caption = 'Net Weight';
            ToolTip = 'Specifies the Net Weight.';
        }
        field(1017; "Origin Country Code"; Text[3])
        {
            Caption = 'Origin Country Code';
            ToolTip = 'Specifies the Origin Country Code.';
        }
        field(1018; "Tariff Regulation Type"; Text[3])
        {
            Caption = 'Tariff Regulation Type';
            ToolTip = 'Specifies the Tariff Regulation Type.';
        }
        field(1019; "Discount Code"; Text[3])
        {
            Caption = 'Discount Code';
            ToolTip = 'Specifies the Discount Code.';
        }
        field(1020; "Net Price"; Text[17])
        {
            Caption = 'Net Price';
            ToolTip = 'Specifies the Net Price.';
        }
        field(1021; "Gross Price"; Text[17])
        {
            Caption = 'Gross Price';
            ToolTip = 'Specifies the Gross Price.';
        }
        field(1022; "Line Amount excl. Charge"; Text[20])
        {
            Caption = 'Line Amount excl. Charge';
            ToolTip = 'Specifies the Line Amount excl. Charge.';
        }
        field(1023; "Line Amount incl. Charge"; Text[20])
        {
            Caption = 'Line Amount incl. Charge';
            ToolTip = 'Specifies the Line Amount incl. Charge.';
        }
        field(1024; "Delivery Receipt No."; Text[35])
        {
            Caption = 'Delivery Receipt No.';
            ToolTip = 'Specifies the Delivery Receipt No.';
        }
        field(1025; "Customer Order No."; Text[35])
        {
            Caption = 'Customer Order No.';
            ToolTip = 'Specifies the Customer Order No.';
        }
        field(1026; "Charge Sign 1"; Text[3])
        {
            Caption = 'Charge Sign 1';
            ToolTip = 'Specifies the Charge Sign 1.';
        }
        field(1027; "Calculation Sequence Index 1"; Text[3])
        {
            Caption = 'Calculation Sequence Index 1';
            ToolTip = 'Specifies the Calculation Sequence Index 1.';
        }
        field(1028; "Charge % 1"; Text[9])
        {
            Caption = 'Charge % 1';
            ToolTip = 'Specifies the Charge % 1.';
        }
        field(1029; "Charge Amount 1"; Text[20])
        {
            Caption = 'Charge Amount 1';
            ToolTip = 'Specifies the Charge Amount 1.';
        }
        field(1030; "Charge Sign 2"; Text[3])
        {
            Caption = 'Charge Sign 1';
            ToolTip = 'Specifies the Charge Sign 2.';
        }
        field(1031; "Calculation Sequence Index 2"; Text[3])
        {
            Caption = 'Calculation Sequence Index 1';
            ToolTip = 'Specifies the Calculation Sequence Index 2.';
        }
        field(1032; "Charge % 2"; Text[9])
        {
            Caption = 'Charge % 1';
            ToolTip = 'Specifies the Charge % 2.';
        }
        field(1033; "Charge Amount 2"; Text[20])
        {
            Caption = 'Charge Amount 1';
            ToolTip = 'Specifies the Charge Amount 2.';
        }
        field(1034; "Charge Sign 3"; Text[3])
        {
            Caption = 'Charge Sign 1';
            ToolTip = 'Specifies the Charge Sign 3.';
        }
        field(1035; "Calculation Sequence Index 3"; Text[3])
        {
            Caption = 'Calculation Sequence Index 1';
            ToolTip = 'Specifies the Calculation Sequence Index 3.';
        }
        field(1036; "Charge % 3"; Text[9])
        {
            Caption = 'Charge % 1';
            ToolTip = 'Specifies the Charge % 3.';
        }
        field(1037; "Charge Amount 3"; Text[20])
        {
            Caption = 'Charge Amount 1';
            ToolTip = 'Specifies the Charge Amount 3.';
        }
        field(1038; "Order Response No."; Text[35])
        {
            Caption = 'Order Response No.';
            ToolTip = 'Specifies the Order Response No.';
        }
        field(1039; "Vendor Order No."; Text[35])
        {
            Caption = 'Vendor Order No.';
            ToolTip = 'Specifies the Vendor Order No.';
        }
        field(1040; "VAT %"; Text[7])
        {
            Caption = 'VAT %';
            ToolTip = 'Specifies the VAT %.';
        }
        field(1041; "Performance Date"; Text[8])
        {
            Caption = 'Performance Date';
            Description = 'JJJJMMTT';
            ToolTip = 'Specifies the Performance Date.';
        }
        field(1042; "Salesreport No."; Text[35])
        {
            Caption = 'Salesreport No.';
            ToolTip = 'Specifies the Salesreport No.';
        }
        field(1043; "Posting Date"; Text[8])
        {
            Caption = 'Posting Date';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(1044; "Order Date"; Text[8])
        {
            Caption = 'Order Date';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Order Date.';
        }
        field(1045; "Answer Date"; Text[8])
        {
            Caption = 'Answer Date';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Answer Date.';
        }
        field(1046; "Shipment Date"; Text[8])
        {
            Caption = 'Shipment Date';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Shipment Date.';
        }
        field(1047; "RECADV No."; Text[35])
        {
            Caption = 'RECADV No.';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the RECADV No.';
        }
        field(1048; "RECADV Date"; Text[8])
        {
            Caption = 'RECADV Date';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the RECADV Date.';
        }
        field(1049; "INVRPT No."; Text[35])
        {
            Caption = 'INVRPT No.';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the INVRPT No.';
        }
        field(1050; "INVRPT Date"; Text[8])
        {
            Caption = 'INVRPT Date';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the INVRPT Date.';
        }
        field(1051; "DESADV No."; Text[35])
        {
            Caption = 'DESADV No.';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the DESADV No.';
        }
        field(1052; "DESADV Date"; Text[8])
        {
            Caption = 'DESADV Date';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the DESADV Date.';
        }
        field(1053; "Serial No."; Text[35])
        {
            Caption = 'Serial No.';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Serial No.';
        }
        field(1054; "Assortment Classification"; Text[35])
        {
            Caption = 'Assortment Classification';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Assortment Classification.';
        }
        field(1055; "Charge No."; Text[35])
        {
            Caption = 'Charge No.';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Charge No.';
        }
        field(1056; "Campaign Item"; Text[35])
        {
            Caption = 'Campaign Item';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Campaign Item.';
        }
        field(1057; "Invoice Unit of Measure"; Text[3])
        {
            Caption = 'Invoice Unit of Measure';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Invoice Unit of Measure.';
        }
        field(1058; "Consumption Unit of Measure"; Text[3])
        {
            Caption = 'Consumption Unit of Measure';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Consumption Unit of Measure.';
        }
        field(1059; "Size Description"; Text[35])
        {
            Caption = 'Size Description';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Size Description.';
        }
        field(1060; "Quantity Shipped"; Text[15])
        {
            Caption = 'Quantity Shipped';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Shipped Quantity.';
        }
        field(1061; "Recommended Sales Price"; Text[15])
        {
            Caption = 'Recommended Sales Price';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Recommended Sales Price.';
        }
        field(1062; "Free Text"; Text[250])
        {
            Caption = 'Free Text';
            Description = 'BEDAV BL 03.05.2016 - eig. 350';
            ToolTip = 'Specifies the Free Text.';
        }
        field(1063; "Order Position No."; Text[6])
        {
            Caption = 'Order Position No.';
            Description = 'BEDAV BL 03.05.2016';
            ToolTip = 'Specifies the Order Position No.';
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