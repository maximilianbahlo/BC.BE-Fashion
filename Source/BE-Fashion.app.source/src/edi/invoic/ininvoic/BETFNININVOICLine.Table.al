/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079476 "BET FN IN INVOIC Line"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 1043..1062

    Caption = 'IN INVOIC Line';
    DrillDownPageId = "BET FN IN INVOIC Lines";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN IN INVOIC Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the document has an error.';
        }
        field(4; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes Assgd"."Error Description" where("Source Type" = const(5079476),
                                                                                       "Source No." = field("Document No."),
                                                                                       "Source Line No." = field("Line No.")));
            Caption = 'Error Text';
            Description = '80 -> 250';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Error Text.';
        }
        field(5; "Quantity Difference"; Decimal)
        {
            Caption = 'Quantity Difference';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity Difference.';
        }
        field(6; "Amount Difference"; Decimal)
        {
            Caption = 'Amount Difference';
            ToolTip = 'Specifies the Amount Difference.';
        }
        field(7; "Has Quantity Difference"; Boolean)
        {
            Caption = 'Has Quantity Difference';
        }
        field(8; "Has Amount Difference"; Boolean)
        {
            Caption = 'Has Amount Difference';
        }
        field(101; "Invoiced Quantity (internal)"; Decimal)
        {
            Caption = 'Invoiced Quantity (internal)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Invoiced Quantity (internal).';
        }
        field(102; "Net Price (internal)"; Decimal)
        {
            Caption = 'Net Price (internal)';
            ToolTip = 'Specifies the Net Price (internal).';
        }
        field(103; "EAN (internal)"; Code[20])
        {
            Caption = 'EAN (internal)';
        }
        field(104; "Gross Price (internal)"; Decimal)
        {
            Caption = 'Gross Price (internal)';
            ToolTip = 'Specifies the Gross Price (internal).';
        }
        field(105; "Charge % 1 (internal)"; Decimal)
        {
            Caption = 'Charge % 1 (internal)';
        }
        field(106; "Charge Amount 1 (internal)"; Decimal)
        {
            Caption = 'Charge Amount 1 (internal)';
        }
        field(107; "Charge % 2 (internal)"; Decimal)
        {
            Caption = 'Charge % 2 (internal)';
        }
        field(108; "Charge Amount 2 (internal)"; Decimal)
        {
            Caption = 'Charge Amount 2 (internal)';
        }
        field(109; "Charge % 3 (internal)"; Decimal)
        {
            Caption = 'Charge % 3 (internal)';
        }
        field(110; "Charge Amount 3 (internal)"; Decimal)
        {
            Caption = 'Charge Amount 3 (internal)';
        }
        field(111; "Sum Line Discount %"; Decimal)
        {
            Caption = 'Sum Line Discount %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;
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
            Caption = 'Product Group Code';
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
            Caption = 'Charge Sign 2';
            ToolTip = 'Specifies the Charge Sign 2.';
        }
        field(1031; "Calculation Sequence Index 2"; Text[3])
        {
            Caption = 'Calculation Sequence Index 2';
            ToolTip = 'Specifies the Calculation Sequence Index 2.';
        }
        field(1032; "Charge % 2"; Text[9])
        {
            Caption = 'Charge % 2';
            ToolTip = 'Specifies the Charge % 2.';
        }
        field(1033; "Charge Amount 2"; Text[20])
        {
            Caption = 'Charge Amount 2';
            ToolTip = 'Specifies the Charge Amount 2.';
        }
        field(1034; "Charge Sign 3"; Text[3])
        {
            Caption = 'Charge Sign 3';
            ToolTip = 'Specifies the Charge Sign 3.';
        }
        field(1035; "Calculation Sequence Index 3"; Text[3])
        {
            Caption = 'Calculation Sequence Index 3';
            ToolTip = 'Specifies the Calculation Sequence Index 3.';
        }
        field(1036; "Charge % 3"; Text[9])
        {
            Caption = 'Charge % 3';
            ToolTip = 'Specifies the Charge % 3.';
        }
        field(1037; "Charge Amount 3"; Text[20])
        {
            Caption = 'Charge Amount 3';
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
        field(1043; "Order Date"; Text[8])
        {
            Caption = 'Order Date';
            ToolTip = 'Specifies the Order Date.';
        }
        field(1044; "Purchase Order Date"; Text[8])
        {
            Caption = 'Purchase Order Date';
            ToolTip = 'Specifies the Purchase Order Date.';
        }
        field(1045; "Order Response Date"; Text[8])
        {
            Caption = 'Order Response Date';
            ToolTip = 'Specifies the Order Response Date.';
        }
        field(1046; "Delivery Receipt Date"; Text[8])
        {
            Caption = 'Delivery Receipt Date';
            ToolTip = 'Specifies the Delivery Receipt Date.';
        }
        field(1047; "Warehouse Receipt Report No."; Text[35])
        {
            Caption = 'Warehouse Receipt Report No.';
            ToolTip = 'Specifies the Warehouse Receipt Report No.';
        }
        field(1048; "Warehouse Receipt Report Date"; Text[8])
        {
            Caption = 'Warehouse Receipt Report Date';
            ToolTip = 'Specifies the Warehouse Receipt Report Date.';
        }
        field(1049; "Inventory Report No."; Text[35])
        {
            Caption = 'Inventory Report No.';
            ToolTip = 'Specifies the Inventory Report No.';
        }
        field(1050; "Inventory Report Date"; Text[8])
        {
            Caption = 'Inventory Report Date';
            ToolTip = 'Specifies the Inventory Report Date.';
        }
        field(1051; "Delivery Report No."; Text[35])
        {
            Caption = 'Delivery Report No.';
            ToolTip = 'Specifies the Delivery Report No.';
        }
        field(1052; "Delivery Report Date"; Text[8])
        {
            Caption = 'Delivery Report Date';
            ToolTip = 'Specifies the Delivery Report Date.';
        }
        field(1053; "Serial No."; Text[35])
        {
            Caption = 'Serial No.';
            ToolTip = 'Specifies the Serial No.';
        }
        field(1054; "Assortment Classification"; Text[35])
        {
            Caption = 'Assortment Classification';
            ToolTip = 'Specifies the Assortment Classification.';
        }
        field(1055; "Lot No."; Text[35])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the Lot No.';
        }
        field(1056; "Promotion Item"; Text[35])
        {
            Caption = 'Promotion Item';
            ToolTip = 'Specifies the Promotion Item.';
        }
        field(1057; "Sign Invoicing Unit"; Text[3])
        {
            Caption = 'Sign Invoicing Unit';
            ToolTip = 'Specifies the Sign Invoicing Unit.';
        }
        field(1058; "Sign Invoiced Consumer Unit"; Text[3])
        {
            Caption = 'Sign Invoiced Consumer Unit';
            ToolTip = 'Specifies the Sign Invoiced Consumer Unit.';
        }
        field(1059; "Size Description"; Text[35])
        {
            Caption = 'Size Description';
            ToolTip = 'Specifies the Size Description.';
        }
        field(1060; "Delivered Amount"; Text[15])
        {
            Caption = 'Delivered Amount';
            ToolTip = 'Specifies the Delivered Amount.';
        }
        field(1061; "Recommended Retail Price"; Text[17])
        {
            Caption = 'Recommended Retail Price';
            ToolTip = 'Specifies the Recommended Retail Price.';
        }
        field(1062; "Free Text"; Text[250])
        {
            Caption = 'Free Text';
            Description = 'eigentlich 350';
            ToolTip = 'Specifies the Free Text.';
        }
        field(5407700; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
        }
        field(5407701; "Item No. (internal)"; Code[20])
        {
            Caption = 'Item No. (internal)';
            TableRelation = Item;
        }
        field(5407702; "Variant Code (internal)"; Code[10])
        {
            Caption = 'Variant Code (internal)';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No. (internal)"));
        }
        field(5407703; "Delivery Receipt No. (int.)"; Code[35])
        {
            Caption = 'Delivery Receipt No. (int.)';
        }
        field(5407704; "Purch. Rcpt. No. (int.)"; Code[20])
        {
            Caption = 'Purch. Rcpt. No. (int.)';
            TableRelation = "Purch. Rcpt. Line"."Document No.";
            ToolTip = 'Specifies the Purch. Rcpt. No. (internal).';
        }
        field(5407705; "Purch. Rcpt. Line No. (int.)"; Integer)
        {
            Caption = 'Einkaufslieferungszeilennr. (intern)';
            ToolTip = 'Specifies the Purch. Rcpt. Line No. (internal).';
        }
        field(5407707; "Purchase Amount (int.)"; Decimal)
        {
            Caption = 'Purchase Amount (int.)';
        }
        field(5407708; "Origin EAN"; Text[13])
        {
            Caption = 'Origin EAN';
            Description = 'BEDAV CZ 02.05.16';
        }
        field(5407709; "Ignore Line"; Boolean)
        {
            Caption = 'Ignore Line';
            Description = 'BEDAV CZ 02.05.16';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Has Amount Difference", "Has Quantity Difference")
        {
            SumIndexFields = "Amount Difference", "Quantity Difference";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_LTR: RecordRef;
    begin
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);
    end;
}