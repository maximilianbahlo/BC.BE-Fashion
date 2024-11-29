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
    DrillDownPageId = "BET FN IN PRICAT Line Archive";
    LookupPageId = "BET FN IN PRICAT Line Archive";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN IN PRICAT Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
        }
        field(4; "Error Text"; Text[80])
        {
            Caption = 'Error Text';
            ToolTip = 'Specifies the Error Text.';
        }
        field(5; "EAN created"; Boolean)
        {
            Caption = 'EAN created';
            ToolTip = 'Specifies if EAN is created.';
        }
        field(6; "EAN Creation Date"; Date)
        {
            Caption = 'EAN Creation Date';
            ToolTip = 'Specifies the EAN Creation Date.';
        }
        field(7; "EAN Creation Time"; Time)
        {
            Caption = 'EAN Creation Time';
            ToolTip = 'Specifies the EAN Creation Time.';
        }
        field(8; "New Vendor Item No."; Boolean)
        {
            Caption = 'New Vendor Item No.';
            ToolTip = 'Specifies the New Vendor Item No.';
        }
        field(9; "EAN existing"; Boolean)
        {
            Caption = 'EAN existing';
            ToolTip = 'Specifies if the EAN exists already.';
        }
        field(10; "New internal EAN-Code"; Code[20])
        {
            Caption = 'New internal EAN-Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the New internal EAN-Code.';
        }
        field(16; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
        }
        field(101; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            //This property is currently not supported
            //TestTableRelation = true;
            ValidateTableRelation = true;
            ToolTip = 'Specifies the Vendor No.';
        }
#pragma warning disable AS0086
        field(102; "Vendor Item No. (internal)"; Code[50])
#pragma warning restore AS0086
        {
            Caption = 'Vendor Item No. (internal)';
            ToolTip = 'Specifies the Vendor Item No. (internal).';
        }
        field(103; "Catalog Price Purchase (int.)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Catalog Price Purchase (int.)';
            ToolTip = 'Specifies the Catalog Price Purchase (internal).';
        }
        field(104; "Suggested Retail Price (int.)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Suggested Retail Price (int.)';
            ToolTip = 'Specifies the Suggested Retail Price (internal).';
        }
        field(105; "Label Price (LCY) (internal)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Label Price (LCY) (internal)';
            ToolTip = 'Specifies the Label Price (LCY) (internal).';
        }
        field(106; "EAN (internal)"; Code[20])
        {
            Caption = 'EAN (internal)';
            ToolTip = 'Specifies the EAN (internal).';
        }
        field(107; "Vend. Text Item No. (internal)"; Text[35])
        {

            Caption = 'Vendor Item No. (internal)';
            Description = 'beterna BL 30.07.2018';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#PRICAT';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Catalog Document No."; Text[35])
        {
            Caption = 'Catalog Document No.';
            ToolTip = 'Specifies the Catalog Document No.';
        }
        field(1003; "Message Function Code"; Text[2])
        {
            Caption = 'Message Function Code';
            ToolTip = 'Specifies the Message Function Code.';
        }
        field(1004; "Document Date"; Text[8])
        {
            Caption = 'Document Date';
            ToolTip = 'Specifies the Document Date.';
        }
        field(1005; "GLN Vendor"; Text[13])
        {
            Caption = 'GLN Vendor';
            ToolTip = 'Specifies the GLN of the vendor.';
        }
        field(1006; "Additional Partner ID Vendor"; Text[35])
        {
            Caption = 'Additional Partner ID Vendor';
            ToolTip = 'Specifies the Additional Partner ID Vendor.';
        }
        field(1007; "GLN Customer"; Text[13])
        {
            Caption = 'GLN Customer';
            ToolTip = 'Specifies the GLN of the customer.';
        }
        field(1008; "Additional Partner ID Customer"; Text[35])
        {
            Caption = 'Additional Partner ID Customer';
            ToolTip = 'Specifies the Additional Partner ID Customer.';
        }
        field(1009; "Product Group Type Code"; Text[3])
        {
            Caption = 'Product Group Type Code';
            ToolTip = 'Specifies the Product Group Type Code.';
        }
        field(1010; "Product Group Code"; Text[3])
        {
            Caption = 'Product Group Code';
            ToolTip = 'Specifies the Product Group Code.';
        }
        field(1011; "Product Group Text"; Text[35])
        {
            Caption = 'Product Group Text';
            ToolTip = 'Specifies the Product Group Text.';
        }
        field(1012; "Position No."; Text[6])
        {
            Caption = 'Position No.';
            ToolTip = 'Specifies the Position No.';
        }
        field(1013; "Action Request Code"; Text[3])
        {
            Caption = 'Action Request Code';
            ToolTip = 'Specifies the Action Request Code.';
        }
        field(1014; "Availability Advice Code"; Text[3])
        {
            Caption = 'Availability Advice Code';
            ToolTip = 'Specifies the Availability Advice Code.';
        }
        field(1015; EAN; Text[13])
        {
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN.';
        }
        field(1016; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(1017; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
            ToolTip = 'Specifies the Customer Item No.';
        }
        field(1018; "Size 1"; Text[35])
        {
            Caption = 'Size 1';
            ToolTip = 'Specifies the Size 1.';
        }
        field(1019; "Size 2"; Text[35])
        {
            Caption = 'Size 2';
            ToolTip = 'Specifies the Size 2.';
        }
        field(1020; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(1021; "Form-/Model Code"; Text[35])
        {
            Caption = 'Form-/Model Code';
            ToolTip = 'Specifies the Form-/Model Code.';
        }
        field(1022; "Tariff No."; Text[12])
        {
            Caption = 'Tariff No.';
            ToolTip = 'Specifies the Tariff No.';
        }
        field(1023; "Serial No."; Text[35])
        {
            Caption = 'Serial No.';
            ToolTip = 'Specifies the Serial No.';
        }
        field(1024; "Vendor Item Description"; Text[70])
        {
            Caption = 'Vendor Item Description';
            ToolTip = 'Specifies the Vendor Item Description.';
        }
        field(1025; "Origin Country Code"; Text[3])
        {
            Caption = 'Origin Country Code';
            ToolTip = 'Specifies the Origin Country Code.';
        }
        field(1026; "Starting Date Availability"; Text[8])
        {
            Caption = 'Starting Date Availability';
            ToolTip = 'Specifies the Starting Date Availability.';
        }
        field(1027; "Finish Date Availability"; Text[8])
        {
            Caption = 'Finish Date Availability';
            ToolTip = 'Specifies the Finish Date Availability.';
        }
        field(1028; "Catalog Price Purchase"; Text[17])
        {
            Caption = 'Catalog Price Purchase';
            ToolTip = 'Specifies the Catalog Price Purchase.';
        }
        field(1029; "Currency Code (Purch.)"; Text[3])
        {
            Caption = 'Currency Code (Purch.)';
            ToolTip = 'Specifies the Currency Code (Purch.).';
        }
        field(1030; "Suggested Retail Price"; Text[17])
        {
            Caption = 'Suggested Retail Price';
            ToolTip = 'Specifies the Suggested Retail Price.';
        }
        field(1031; "Currency Code (Sales)"; Text[3])
        {
            Caption = 'Currency Code (Sales)';
            ToolTip = 'Specifies the Currency Code (Sales).';
        }
        field(1032; "Label Price (LCY)"; Text[17])
        {
            Caption = 'Label Price (LCY)';
            ToolTip = 'Specifies the Label Price (LCY).';
        }
        field(1033; "Currency Code (Label)"; Text[3])
        {
            Caption = 'Currency Code (Label)';
            ToolTip = 'Specifies the Currency Code (Label).';
        }
        field(1034; "Minimum Order Quantity"; Text[15])
        {
            Caption = 'Minimum Order Quantity';
            ToolTip = 'Specifies the Minimum Order Quantity.';
        }
        field(1035; "Maximum Order Quantity"; Text[15])
        {
            Caption = 'Maximum Order Quantity';
            ToolTip = 'Specifies the Maximum Order Quantity.';
        }
        field(1036; "Measuring Unit of Order Qty."; Text[3])
        {
            Caption = 'Measuring Unit of Order Qty.';
            ToolTip = 'Specifies the Measuring Unit of Order Qty.';
        }
        field(1037; "No. of Consumer Units"; Text[15])
        {
            Caption = 'No. of Consumer Units';
            ToolTip = 'Specifies the number of Consumer Units.';
        }
        field(1038; "Packing Type"; Text[7])
        {
            Caption = 'Packing Type';
            ToolTip = 'Specifies the Packing Type.';
        }
        field(1039; "EAN of Substitutes"; Text[35])
        {
            Caption = 'EAN of Substitutes';
            ToolTip = 'Specifies the EAN of Substitutes.';
        }
        field(1040; Colour; Text[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the Colour.';
        }
        field(1041; "Form-/Model Description"; Text[35])
        {
            Caption = 'Form-/Model Description';
            ToolTip = 'Specifies the Form-/Model Description.';
        }
        field(1042; "Product Group Code Vendor"; Text[35])
        {
            Caption = 'Product Group Code Vendor';
            ToolTip = 'Specifies the Product Group Code Vendor.';
        }
        field(1043; "Product Group Code Customer"; Text[35])
        {
            Caption = 'Product Group Code Customer';
            ToolTip = 'Specifies the Product Group Code Customer.';
        }
        field(1044; "Product Group Code DTB"; Text[35])
        {
            Caption = 'Product Group Code DTB';
            ToolTip = 'Specifies the Product Group Code DTB.';
        }
        field(1045; "Purchasing Dept. Code"; Text[15])
        {
            Caption = 'Purchasing Dept. Code';
            ToolTip = 'Specifies the Purchasing Dept. Code.';
        }
        field(1046; "PLU Text"; Text[35])
        {
            Caption = 'PLU Text';
            ToolTip = 'Specifies the PLU Text.';
        }
        field(1047; "First Possible Order Date"; Text[8])
        {
            Caption = 'First Possible Order Date';
            ToolTip = 'Specifies the First Possible Order Date.';
        }
        field(1048; "Last Possible Order Date"; Text[8])
        {
            Caption = 'Last Possible Order Date';
            ToolTip = 'Specifies the Last Possible Order Date.';
        }
        field(1049; "Earliest Delivery Date"; Text[8])
        {
            Caption = 'Earliest Delivery Date';
            ToolTip = 'Specifies the Earliest Delivery Date.';
        }
        field(1050; "Latest Delivery Date"; Text[8])
        {
            Caption = 'Latest Delivery Date';
            ToolTip = 'Specifies the Latest Delivery Date.';
        }
        field(1051; "Sales Campaign Code"; Text[35])
        {
            Caption = 'Sales Campaign Code';
            ToolTip = 'Specifies the Sales Campaign Code.';
        }
        field(1052; "Sales Campaign Price"; Text[17])
        {
            Caption = 'Sales Campaign Price';
            ToolTip = 'Specifies the Sales Campaign Price.';
        }
        field(1053; "First Validity Date (Cmp. Pr.)"; Text[8])
        {
            Caption = 'First Validity Date (Cmp. Pr.)';
            ToolTip = 'Specifies the First Validity Date (Cmp. Pr.).';
        }
        field(1054; "Last Validity Date (Cmp. Pr.)"; Text[8])
        {
            Caption = 'Last Validity Date (Cmp. Pr.)';
            ToolTip = 'Specifies the Last Validity Date (Cmp. Pr.).';
        }
        field(1055; Season; Text[35])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the Season.';
        }
        field(1056; "Collection Code"; Text[35])
        {
            Caption = 'Collection Code';
            ToolTip = 'Specifies the Collection Code.';
        }
        field(1057; "Brand/Division"; Text[35])
        {
            Caption = 'Brand/Division';
            ToolTip = 'Specifies the Brand/Division.';
        }
        field(1058; Gender; Text[35])
        {
            Caption = 'Gender';
            ToolTip = 'Specifies the Gender.';
        }
        field(1059; "Special Item"; Text[1])
        {
            Caption = 'Special Item';
            ToolTip = 'Specifies the Special Item.';
        }
        field(1060; "Area Item"; Text[1])
        {
            Caption = 'Area Item';
            ToolTip = 'Specifies the Area Item.';
        }
        field(1061; NOS; Text[1])
        {
            Caption = 'NOS';
            ToolTip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
        }
        field(1062; Consignment; Text[1])
        {
            Caption = 'Consignment';
            ToolTip = 'Specifies if the item is a consignment item.';
        }
        field(1063; "Private Brand"; Text[1])
        {
            Caption = 'Private Brand';
            ToolTip = 'Specifies if the brand is a Private Brand.';
        }
        field(1064; Present; Text[1])
        {
            Caption = 'Present';
            ToolTip = 'Specifies the Present.';
        }
        field(1065; Length; Text[20])
        {
            Caption = 'Length';
            ToolTip = 'Specifies the Length.';
        }
        field(1066; Width; Text[20])
        {
            Caption = 'Width';
            ToolTip = 'Specifies the Width.';
        }
        field(1067; Height; Text[20])
        {
            Caption = 'Height';
            ToolTip = 'Specifies the Height.';
        }
        field(1068; "Measuring Unit of Dimensions"; Text[3])
        {
            Caption = 'Measuring Unit of Dimensions';
            ToolTip = 'Specifies the Measuring Unit of Dimensions.';
        }
        field(1069; "Gross Weight"; Text[21])
        {
            Caption = 'Gross Weight';
            ToolTip = 'Specifies the Gross Weight.';
        }
        field(1070; "Net Weight"; Text[21])
        {
            Caption = 'Net Weight';
            ToolTip = 'Specifies the Net Weight.';
        }
        field(1071; "Measuring Unit of Weights"; Text[3])
        {
            Caption = 'Measuring Unit of Weights';
            ToolTip = 'Specifies the Measuring Unit of Weights.';
        }
        field(1072; "Handling Instruction Code"; Text[3])
        {
            Caption = 'Handling Instruction Code';
            ToolTip = 'Specifies the Handling Instruction Code.';
        }
        field(1073; "Handling Instruction Descr."; Text[35])
        {
            Caption = 'Handling Instruction Descr.';
            ToolTip = 'Specifies the Handling Instruction Descr.';
        }
        field(1074; "Image No."; Text[35])
        {
            Caption = 'Image No.';
            ToolTip = 'Specifies the Image No.';
        }
        field(1075; Material; Text[35])
        {
            Caption = 'Material';
            ToolTip = 'Specifies the Material.';
        }
        field(1076; "Function"; Text[35])
        {
            Caption = 'Function';
            ToolTip = 'Specifies the Function.';
        }
        field(1077; "Care Instruction Code"; Text[35])
        {
            Caption = 'Care Instruction Code';
            ToolTip = 'Specifies the Care Instruction Code.';
        }
        field(1078; Design; Text[35])
        {
            Caption = 'Design';
            ToolTip = 'Specifies the Design.';
        }
        field(1079; "Product Group Code BTE"; Text[35])
        {
            Caption = 'Product Group Code BTE';
            ToolTip = 'Specifies the Product Group Code BTE.';
        }
        field(1080; "GLN Manufacturer"; Text[13])
        {
            Caption = 'GLN Manufacturer';
            ToolTip = 'Specifies the GLN Manufacturer.';
        }
        field(1081; "Manufacturer Item No."; Text[35])
        {
            Caption = 'Manufacturer Item No.';
            ToolTip = 'Specifies the Manufacturer Item No.';
        }
        field(1082; "Manufacturer Colour"; Text[35])
        {
            Caption = 'Manufacturer Colour';
            ToolTip = 'Specifies the Manufacturer Colour.';
        }
        field(1083; "Manufacturer Size"; Text[35])
        {
            Caption = 'Manufacturer Size';
            ToolTip = 'Specifies the Manufacturer Size.';
        }
        field(1084; "Manufacturer Purch. Price"; Text[17])
        {
            Caption = 'Manufacturer Purch. Price';
            ToolTip = 'Specifies the Manufacturer Purch. Price.';
        }
        field(1085; "Base Price Group"; Text[10])
        {
            Caption = 'Base Price Group';
            ToolTip = 'Specifies the Base Price Group.';
        }
        field(1086; "Base Price Group, Descr."; Text[35])
        {
            Caption = 'Base Price Group, Descr.';
            ToolTip = 'Specifies the description of the base price group.';
        }
        field(1087; "Rounding rule"; Text[2])
        {
            Caption = 'Rounding rule';
            ToolTip = 'Specifies the Rounding rule.';
        }
        field(1088; "Area"; Text[35])
        {
            Caption = 'Area';
            ToolTip = 'Specifies the Area.';
        }
        field(1089; Responsibility; Text[35])
        {
            Caption = 'Responsibility';
            ToolTip = 'Specifies the Responsibility.';
        }
        field(1090; VAT; Text[7])
        {
            Caption = 'VAT';
            ToolTip = 'Specifies the VAT.';
        }
        field(1091; Fedas; Text[35])
        {

            Caption = 'Fedas';
            Description = 'beterna BL 30.07.2018';
        }
        field(1092; "Picture No. 2"; Text[70])
        {

            Caption = 'Picture No. 2';
            Description = 'beterna BL 30.07.2018';
        }
        field(1093; "Picture No. 3"; Text[70])
        {

            Caption = 'Picture No. 3';
            Description = 'beterna BL 30.07.2018';
        }
        field(1094; "Picture No. 4"; Text[70])
        {

            Caption = 'Picture No. 4';
            Description = 'beterna BL 30.07.2018';
        }
        field(1095; "BTE Season Code"; Text[35])
        {

            Caption = 'BTE Season Code';
            Description = 'beterna BL 30.07.2018';
        }
        field(10001; "Time Archived"; Time)
        {
            Caption = 'Time Archived';
            ToolTip = 'Specifies the Archive Time.';
        }
        field(10002; "Date Archived"; Date)
        {
            Caption = 'Date Archived';
            ToolTip = 'Specifies the Archive Date.';
        }
        field(10003; "Archived By"; Code[50])
        {
            Caption = 'Archived By';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
            ToolTip = 'Specifies the user that has archived the document.';
        }
        field(10004; "Version No."; Integer)
        {
            Caption = 'Version No.';
            ToolTip = 'Specifies the Version No.';
        }
        field(5407700; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
            Description = 'BEDAV CZ 11.02.16';
            ToolTip = 'Specifies if the document was manually archived.';
        }
        field(5407701; "Item No. (internal)"; Code[20])
        {
            Caption = 'Item No. (internal)';
            Description = 'BEDAV CZ 11.02.16';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No. (internal).';
        }
        field(5407702; "Variant Code (internal)"; Code[10])
        {
            Caption = 'Variant Code (internal)';
            Description = 'BEDAV CZ 11.02.16';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No. (internal)"));
            ToolTip = 'Specifies the Variant Code (internal).';
        }
        field(5407703; "Size Run (internal)"; Code[10])
        {
            Caption = 'Size Run Code (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407704; "Size (internal)"; Code[10])
        {
            Caption = 'Size (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407705; "Colour (internal)"; Code[35])
        {
            Caption = 'Colour Code (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407706; "Brand (internal)"; Code[10])
        {
            Caption = 'Brand (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407707; "Season (internal)"; Code[10])
        {
            Caption = 'Season (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407708; "Item Category (internal)"; Code[10])
        {
            Caption = 'Item Category (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407709; "House Colour (internal)"; Code[10])
        {
            Caption = 'House Colour (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407710; "Product Group Code (internal)"; Code[10])
        {
            Caption = 'Product Group Code (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407711; "First Poss. Order Date (int.)"; Date)
        {
            Caption = 'First Poss. Order Date (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407712; "Last Poss. Order Date (int.)"; Date)
        {
            Caption = 'Last Poss. Order Date (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407713; "Earliest Delivery Date (int.)"; Date)
        {
            Caption = 'Earliest Delivery Date (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407714; "Latest Delivery Date (int.)"; Date)
        {
            Caption = 'Latest Delivery Date (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407715; "Vendor Colour (int.)"; Code[35])
        {
            Caption = 'Vendor Colour (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407716; "Colour Description (int.)"; Text[50])
        {
            Caption = 'Colour Description (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407717; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407718; "Country of Origin Code (int.)"; Code[10])
        {
            Caption = 'Country of Origin Code (int.)';
            Description = 'BEDAV CZ 11.02.16';
            TableRelation = "Country/Region";
        }
        field(5407719; "Currency Code (Purchase)"; Text[35])
        {
            Caption = 'Currency Code (Purchase)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407720; "Currency Code (Sale)"; Text[35])
        {
            Caption = 'Currency Code (Sale)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407721; "Starting Date Price (int.)"; Date)
        {
            Caption = 'Starting Date Price (int.)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407722; "Customer Price Group (int.)"; Code[10])
        {
            Caption = 'Debitorenpreisgruppe (intern)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407723; "EDI Partner Description"; Text[80])
        {

            CalcFormula = lookup("BET FN EDI Partner".Description where(Code = field("EDI Partner Code")));
            Caption = 'EDI Partner Description';
            Description = 'BEDAV CZ 11.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407724; "Gross Weight (int.)"; Decimal)
        {
            Caption = 'Gross Weight';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407725; "New Item Variant"; Boolean)
        {
            Caption = 'New Item Variant';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407726; "No Process"; Boolean)
        {
            Caption = 'Ignore Line';
            Description = 'beterna BL 10.05.2017';
            ToolTip = 'Specifies if line should not be processed.';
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