/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079478 "BET FN IN INVOIC Line Archive"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 1043..1062
    // beterna BL 16.03.2017 : OnDelete Trigger (#891)

    Caption = 'IN INVOIC Line Archive';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN IN INVOIC Header Arch"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(4; "Error Text"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
        }
        field(5; "Quantity Difference"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Difference';
            DecimalPlaces = 0 : 5;
        }
        field(6; "Amount Difference"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount Difference';
        }
        field(7; "Has Quantity Difference"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Quantity Difference';
        }
        field(8; "Has Amount Difference"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Amount Difference';
        }
        field(101; "Invoiced Quantity (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoiced Quantity (internal)';
        }
        field(102; "Net Price (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Net Price (internal)';
        }
        field(103; "EAN (internal)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN (internal)';
        }
        field(104; "Gross Price (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Price (internal)';
        }
        field(105; "Charge % 1 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 1 (internal)';
        }
        field(106; "Charge Amount 1 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 1 (internal)';
        }
        field(107; "Charge % 2 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 2 (internal)';
        }
        field(108; "Charge Amount 2 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 2 (internal)';
        }
        field(109; "Charge % 3 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 3 (internal)';
        }
        field(110; "Charge Amount 3 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 3 (internal)';
        }
        field(111; "Sum Line Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sum Line Discount %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;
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
            Caption = 'Product Group Code';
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
        field(1043; "Order Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(1044; "Purchase Order Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order Date';
        }
        field(1045; "Order Response Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Response Date';
        }
        field(1046; "Delivery Receipt Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt Date';
        }
        field(1047; "Warehouse Receipt Report No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Warehouse Receipt Report No.';
        }
        field(1048; "Warehouse Receipt Report Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Warehouse Receipt Report Date';
        }
        field(1049; "Inventory Report No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Report No.';
        }
        field(1050; "Inventory Report Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Report Date';
        }
        field(1051; "Delivery Report No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Report No.';
        }
        field(1052; "Delivery Report Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Report Date';
        }
        field(1053; "Serial No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Serial No.';
        }
        field(1054; "Assortment Classification"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Assortment Classification';
        }
        field(1055; "Lot No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot No.';
        }
        field(1056; "Promotion Item"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Promotion Item';
        }
        field(1057; "Sign Invoicing Unit"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Sign Invoicing Unit';
        }
        field(1058; "Sign Invoiced Consumer Unit"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Sign Invoiced Consumer Unit';
        }
        field(1059; "Size Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Description';
        }
        field(1060; "Delivered Amount"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivered Amount';
        }
        field(1061; "Recommended Retail Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Recommended Retail Price';
        }
        field(1062; "Free Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Free Text';
            Description = 'eigentlich 350';
        }
        field(10001; "Time Archived"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Time Archived';
        }
        field(10002; "Date Archived"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date Archived';
        }
        field(10003; "Archived By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived By';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
        }
        field(10004; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
        }
        field(5407700; "Manual Archived"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Archived';
        }
        field(5407701; "Item No. (internal)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. (internal)';
            TableRelation = Item;
        }
        field(5407702; "Variant Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code (internal)';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No. (internal)"));
        }
        field(5407703; "Delivery Receipt No. (int.)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt No. (int.)';
        }
        field(5407704; "Purch. Rcpt. No. (int.)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Rcpt. No. (int.)';
            TableRelation = "Purch. Rcpt. Line"."Document No.";
        }
        field(5407705; "Purch. Rcpt. Line No. (int.)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Einkaufslieferungszeilennr. (intern)';
        }
        field(5407706; "Post as G/L Account"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post as G/L Account';
        }
        field(5407707; "Purchase Amount (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Amount (int.)';
        }
        field(5407708; "Origin EAN"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'Origin EAN';
            Description = 'BEDAV CZ 02.05.16';
        }
        field(5407709; "Ignore Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore Line';
            Description = 'BEDAV CZ 02.05.16';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.", "Version No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN INVOIC Line", "Document No.", "Line No."); //beterna BL 16.03.2017
    end;
}