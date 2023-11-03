/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079452 "BET FN IN PRICAT Line Archive"
{
    // beterna BL 16.03.2017 : OnDelete (#891)
    // beterna BL 10.05.2017 : Feld 5407726 eingefügt (#820)
    // beterna BL 30.07.2018 : div. Felder archivieren

    Caption = 'IN PRICAT Line Archive';
    DrillDownPageID = "BET FN IN PRICAT Line Archive";
    LookupPageID = "BET FN IN PRICAT Line Archive";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN IN PRICAT Header"."No.";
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
        field(5; "EAN created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'EAN created';
        }
        field(6; "EAN Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Creation Date';
        }
        field(7; "EAN Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Creation Time';
        }
        field(8; "New Vendor Item No."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'New Vendor Item No.';
        }
        field(9; "EAN existing"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'EAN existing';
        }
        field(10; "New internal EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'New internal EAN-Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
        }
        field(16; "Event No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
        }
        field(101; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            //This property is currently not supported
            //TestTableRelation = true;
            ValidateTableRelation = true;
        }
        field(102; "Vendor Item No. (internal)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No. (internal)';
        }
        field(103; "Catalog Price Purchase (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Catalog Price Purchase (int.)';
        }
        field(104; "Suggested Retail Price (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Suggested Retail Price (int.)';
        }
        field(105; "Label Price (LCY) (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Label Price (LCY) (internal)';
        }
        field(106; "EAN (internal)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN (internal)';
        }
        field(107; "Vend. Text Item No. (internal)"; Text[35])
        {

            Caption = 'Vendor Item No. (internal)';
            DataClassification = CustomerContent;
            Description = 'beterna BL 30.07.2018';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#PRICAT';
        }
        field(1002; "Catalog Document No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Catalog Document No.';
        }
        field(1003; "Message Function Code"; Text[2])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Function Code';
        }
        field(1004; "Document Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Document Date';
        }
        field(1005; "GLN Vendor"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Vendor';
        }
        field(1006; "Additional Partner ID Vendor"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Additional Partner ID Vendor';
        }
        field(1007; "GLN Customer"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Customer';
        }
        field(1008; "Additional Partner ID Customer"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Additional Partner ID Customer';
        }
        field(1009; "Product Group Type Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Product Group Type Code';
        }
        field(1010; "Product Group Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Product Group Code';
        }
        field(1011; "Product Group Text"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Product Group Text';
        }
        field(1012; "Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Position No.';
        }
        field(1013; "Action Request Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Action Request Code';
        }
        field(1014; "Availability Advice Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Availability Advice Code';
        }
        field(1015; EAN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
        }
        field(1016; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(1017; "Customer Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Item No.';
        }
        field(1018; "Size 1"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
        }
        field(1019; "Size 2"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
        }
        field(1020; "Colour Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(1021; "Form-/Model Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Page-/Model Code';
        }
        field(1022; "Tariff No."; Text[12])
        {
            DataClassification = CustomerContent;
            Caption = 'Tariff No.';
        }
        field(1023; "Serial No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Serial No.';
        }
        field(1024; "Vendor Item Description"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item Description';
        }
        field(1025; "Origin Country Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Origin Country Code';
        }
        field(1026; "Starting Date Availability"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date Availability';
        }
        field(1027; "Finish Date Availability"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Finish Date Availability';
        }
        field(1028; "Catalog Price Purchase"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Catalog Price Purchase';
        }
        field(1029; "Currency Code (Purch.)"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (Purch.)';
        }
        field(1030; "Suggested Retail Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
        }
        field(1031; "Currency Code (Sales)"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (Sales)';
        }
        field(1032; "Label Price (LCY)"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Label Price (LCY)';
        }
        field(1033; "Currency Code (Label)"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (Label)';
        }
        field(1034; "Minimum Order Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Minimum Order Quantity';
        }
        field(1035; "Maximum Order Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Maximum Order Quantity';
        }
        field(1036; "Measuring Unit of Order Qty."; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Measuring Unit of Order Qty.';
        }
        field(1037; "No. of Consumer Units"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Consumer Units';
        }
        field(1038; "Packing Type"; Text[7])
        {
            DataClassification = CustomerContent;
            Caption = 'Packing Type';
        }
        field(1039; "EAN of Substitutes"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN of Substitutes';
        }
        field(1040; Colour; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(1041; "Form-/Model Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Page-/Model Description';
        }
        field(1042; "Product Group Code Vendor"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Product Group Code Vendor';
        }
        field(1043; "Product Group Code Customer"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Product Group Code Customer';
        }
        field(1044; "Product Group Code DTB"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Product Group Code DTB';
        }
        field(1045; "Purchasing Dept. Code"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchasing Dept. Code';
        }
        field(1046; "PLU Text"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'PLU Text';
        }
        field(1047; "First Possible Order Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'First Possible Order Date';
        }
        field(1048; "Last Possible Order Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Possible Order Date';
        }
        field(1049; "Earliest Delivery Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Earliest Delivery Date';
        }
        field(1050; "Latest Delivery Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Delivery Date';
        }
        field(1051; "Sales Campaign Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Campaign Code';
        }
        field(1052; "Sales Campaign Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Campaign Price';
        }
        field(1053; "First Validity Date (Cmp. Pr.)"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'First Validity Date (Cmp. Pr.)';
        }
        field(1054; "Last Validity Date (Cmp. Pr.)"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Validity Date (Cmp. Pr.)';
        }
        field(1055; Season; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
        }
        field(1056; "Collection Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Code';
        }
        field(1057; "Brand/Division"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand/Division';
        }
        field(1058; Gender; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Gender';
        }
        field(1059; "Special Item"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Special Item';
        }
        field(1060; "Area Item"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Area Item';
        }
        field(1061; NOS; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'NOS';
        }
        field(1062; Consignment; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignment';
        }
        field(1063; "Private Brand"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Private Brand';
        }
        field(1064; Present; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Present';
        }
        field(1065; Length; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Length';
        }
        field(1066; Width; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Width';
        }
        field(1067; Height; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Height';
        }
        field(1068; "Measuring Unit of Dimensions"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Measuring Unit of Dimensions';
        }
        field(1069; "Gross Weight"; Text[21])
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Weight';
        }
        field(1070; "Net Weight"; Text[21])
        {
            DataClassification = CustomerContent;
            Caption = 'Net Weight';
        }
        field(1071; "Measuring Unit of Weights"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Measuring Unit of Weights';
        }
        field(1072; "Handling Instruction Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Handling Instruction Code';
        }
        field(1073; "Handling Instruction Descr."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Handling Instruction Descr.';
        }
        field(1074; "Image No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Image No.';
        }
        field(1075; Material; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Material';
        }
        field(1076; "Function"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Function';
        }
        field(1077; "Care Instruction Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Care Instruction Code';
        }
        field(1078; Design; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Design';
        }
        field(1079; "Product Group Code BTE"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Product Group Code BTE';
        }
        field(1080; "GLN Manufacturer"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Manufacturer';
        }
        field(1081; "Manufacturer Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Manufacturer Item No.';
        }
        field(1082; "Manufacturer Colour"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Manufacturer Colour';
        }
        field(1083; "Manufacturer Size"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Manufacturer Size';
        }
        field(1084; "Manufacturer Purch. Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Manufacturer Purch. Price';
        }
        field(1085; "Base Price Group"; Text[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Base Price Group';
        }
        field(1086; "Base Price Group, Descr."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Base Price Group, Descr.';
        }
        field(1087; "Rounding rule"; Text[2])
        {
            DataClassification = CustomerContent;
            Caption = 'Rounding rule';
        }
        field(1088; "Area"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Area';
        }
        field(1089; Responsibility; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Responsibility';
        }
        field(1090; VAT; Text[7])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT';
        }
        field(1091; Fedas; Text[35])
        {

            Caption = 'Fedas';
            DataClassification = CustomerContent;
            Description = 'beterna BL 30.07.2018';
        }
        field(1092; "Picture No. 2"; Text[70])
        {

            Caption = 'Picture No. 2';
            DataClassification = CustomerContent;
            Description = 'beterna BL 30.07.2018';
        }
        field(1093; "Picture No. 3"; Text[70])
        {

            Caption = 'Picture No. 3';
            DataClassification = CustomerContent;
            Description = 'beterna BL 30.07.2018';
        }
        field(1094; "Picture No. 4"; Text[70])
        {

            Caption = 'Picture No. 4';
            DataClassification = CustomerContent;
            Description = 'beterna BL 30.07.2018';
        }
        field(1095; "BTE Season Code"; Text[35])
        {

            Caption = 'BTE Season Code';
            DataClassification = CustomerContent;
            Description = 'beterna BL 30.07.2018';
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
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407701; "Item No. (internal)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. (internal)';
            Description = 'BEDAV CZ 11.02.16';
            TableRelation = Item;
        }
        field(5407702; "Variant Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code (internal)';
            Description = 'BEDAV CZ 11.02.16';
            TableRelation = "Item Variant".Code WHERE("Item No." = field("Item No. (internal)"));
        }
        field(5407703; "Size Run (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407704; "Size (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407705; "Colour (internal)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407706; "Brand (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407707; "Season (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407708; "Item Category (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407709; "House Colour (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'House Colour (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407710; "Product Group Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Product Group Code (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407711; "First Poss. Order Date (int.)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Poss. Order Date (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407712; "Last Poss. Order Date (int.)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Poss. Order Date (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407713; "Earliest Delivery Date (int.)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Earliest Delivery Date (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407714; "Latest Delivery Date (int.)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Delivery Date (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407715; "Vendor Colour (int.)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407716; "Colour Description (int.)"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407717; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407718; "Country of Origin Code (int.)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country of Origin Code (int.)';
            Description = 'BEDAV CZ 11.02.16';
            TableRelation = "Country/Region";
        }
        field(5407719; "Currency Code (Purchase)"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (Purchase)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407720; "Currency Code (Sale)"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (Sale)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407721; "Starting Date Price (int.)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date Price (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407722; "Customer Price Group (int.)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Debitorenpreisgruppe (intern)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407723; "EDI Partner Description"; Text[80])
        {

            CalcFormula = Lookup("BET FN EDI Partner".Description where(Code = field("EDI Partner Code")));
            Caption = 'EDI Partner Description';
            Description = 'BEDAV CZ 11.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407724; "Gross Weight (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Weight';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407725; "New Item Variant"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'New Item Variant';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407726; "No Process"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore Line';
            Description = 'beterna BL 10.05.2017';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.", "Version No.")
        {
            Clustered = true;
        }
        key(Key2; "Date Archived", "Time Archived")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN PRICAT Line", "Document No.", "Line No."); //beterna BL 16.03.2017
    end;
}