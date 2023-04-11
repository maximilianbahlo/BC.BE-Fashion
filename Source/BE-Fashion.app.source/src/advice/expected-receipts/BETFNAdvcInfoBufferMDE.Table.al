/// <summary>
/// [pmde]
/// Modules:
/// </summary>
table 5407681 "BET FN Advc Info Buffer MDE"
{
    // beterna WX MG 12.03.20  #29827

    Caption = 'Advice Information Buffer';
    TableType = Temporary;
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
        }
        field(2; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            Description = 'Order / AVIS';
            TableRelation = Vendor;
            DataClassification = CustomerContent;
        }
        field(3; "Buy-from Vendor Name"; Text[50])
        {
            Caption = 'Buy-from Vendor Name';
            Description = 'Order / AVIS';
            DataClassification = CustomerContent;
        }
        field(9; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            Description = 'Order / AVIS';
            DataClassification = CustomerContent;
        }
        field(11; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            Description = 'Order / AVIS';
            DataClassification = CustomerContent;
        }
        field(20; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Description = 'Order / AVIS';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(21; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Description = 'Order / AVIS';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(22; "Source Type Description Int."; Text[249])
        {
            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Source Type")));
            Caption = 'Source Type Description';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; "Source Type Description"; Text[50])
        {
            Caption = 'Source Type Description';
            Description = 'Order / AVIS';
            DataClassification = CustomerContent;
        }
        field(39; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            Description = 'Order / AVIS';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
            DataClassification = CustomerContent;
        }
        field(40; "Target Location Code"; Code[10])
        {
            Caption = 'Receiving Location Code';
            Description = 'AVIS';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
            DataClassification = CustomerContent;
        }
        field(42; "Buy-from Country/Region Code"; Code[10])
        {
            Caption = 'Buy-from Country/Region Code';
            Description = 'Order / AVIS';
            TableRelation = "Country/Region";
            DataClassification = CustomerContent;
        }
        field(43; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            Description = 'Order / AVIS, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
            DataClassification = CustomerContent;
        }
        field(44; "Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(45; "Target Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Target Location Code")));
            Caption = 'Target Location Name';
            Description = 'AVIS';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(46; "Purchaser Name"; Text[50])
        {
            CalcFormula = Lookup("Salesperson/Purchaser".Name WHERE(Code = FIELD("Purchaser Code")));
            Caption = 'Purchaser Name';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(49; "Order No. (First)"; Code[20])
        {
            Caption = 'Order No. (First)';
            Description = 'AVIS';
            Editable = false;
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
            DataClassification = CustomerContent;
        }
        field(58; "Shipping Agent Code"; Code[10])
        {
            Caption = 'Shipping Agent Code';
            Description = 'Order / AVIS';
            TableRelation = "Shipping Agent";
            DataClassification = CustomerContent;
        }
        field(59; "Shipping Agent Description"; Text[50])
        {
            CalcFormula = Lookup("Shipping Agent".Name WHERE(Code = FIELD("Shipping Agent Code")));
            Caption = 'Shipping Agent Description';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "Shipping Agent";
        }
        field(100; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Description = 'Order / AVIS';
            TableRelation = Item;
            DataClassification = CustomerContent;
        }
        field(101; "Item Description"; Text[100])
        {
            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            Description = 'Order / AVIS';
            DataClassification = CustomerContent;
        }
        field(103; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'Order / AVIS';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            DataClassification = CustomerContent;
        }
        field(104; "Colour Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "Order Type (variable)"; Code[80])
        {
            Caption = 'Order Type (variable)';
            Description = 'AVIS';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Purchase));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            DataClassification = CustomerContent;
        }
        field(201; "Transport Reference"; Text[30])
        {
            Caption = 'Transport Reference';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(202; "Est. Time of Departure ETD"; Date)
        {
            Caption = 'Est. Time of Departure ETD';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(203; "Port of Departure"; Code[10])
        {
            Caption = 'Port of Departure';
            Description = 'AVIS';
            TableRelation = "Entry/Exit Point";
            DataClassification = CustomerContent;
        }
        field(204; "Port of Arrival"; Code[10])
        {
            Caption = 'Port of Arrival';
            Description = 'AVIS';
            TableRelation = "Entry/Exit Point";
            DataClassification = CustomerContent;
        }
        field(205; "Estimated Time of Arrival ETA"; Date)
        {
            Caption = 'Estimated Time of Arrival ETA';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(206; "Bill of Lading No."; Code[20])
        {
            Caption = 'Bill of Lading No.';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(207; "Container No."; Code[20])
        {
            Caption = 'Information Container No.';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(208; "No. of Boxes"; Decimal)
        {
            BlankZero = true;
            Caption = 'No. of Boxes';
            DecimalPlaces = 0 : 2;
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(209; "Type of shipment"; Option)
        {
            Caption = 'Type of shipment';
            Description = 'AVIS';
            OptionCaption = ' ,Package,Palette';
            OptionMembers = " ",Package,Palette;
            DataClassification = CustomerContent;
        }
        field(210; "Unit Volume"; Decimal)
        {
            Caption = 'Unit Volume (m³)';
            DecimalPlaces = 0 : 5;
            Description = 'AVIS';
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(211; Weight; Decimal)
        {
            Caption = 'Weight (kg)';
            DecimalPlaces = 0 : 5;
            Description = 'AVIS';
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(212; "Customs Registration No."; Text[30])
        {
            Caption = 'Customs Registration No.';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(213; "Container Type"; Option)
        {
            Caption = 'Container Type';
            Description = 'AVIS';
            OptionCaption = ' ,20ft Container,40ft Container,40ft High Cube,LCL';
            OptionMembers = " ","20ft Container","40ft Container","40ft High Cube",LCL;
            DataClassification = CustomerContent;
        }
        field(214; "Transport Method"; Code[10])
        {
            Caption = 'Transport Method';
            Description = 'AVIS';
            TableRelation = "Transport Method";
            DataClassification = CustomerContent;
        }
        field(215; "Transport Method Desc."; Text[100])
        {
            CalcFormula = Lookup("Transport Method".Description WHERE(Code = FIELD("Transport Method")));
            Caption = 'Transport Method Description';
            Description = 'AVIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(216; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Category";
        }
        field(217; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(218; Division; Code[10])
        {
            Caption = 'Divison Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(219; "Item Category Description"; Text[100])
        {
            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(220; "Main Waregroup Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Main Waregroup".Description WHERE(Code = FIELD("Main Waregroup")));
            Caption = 'Main Waregroup Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(221; "Division Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Division".Description WHERE(Code = FIELD(Division)));
            Caption = 'Division Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1000; Identation; Integer)
        {
            Caption = 'Identation';
            Description = 'Identation';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Type", "Source No.", "Expected Receipt Date")
        {
        }
        key(Key3; "Expected Receipt Date")
        {
        }
    }

    fieldgroups
    {
    }

}

